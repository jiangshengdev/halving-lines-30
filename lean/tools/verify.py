"""Clean verification of the checked-in Lean inputs, using only the standard library."""
from concurrent.futures import ThreadPoolExecutor
from difflib import unified_diff
from hashlib import sha256
import argparse
import json
import os
from pathlib import Path
import re
from subprocess import PIPE, STDOUT, run
from tempfile import TemporaryDirectory

BASE = Path(__file__).resolve().parents[1]
RECEIPTS = BASE.parent / "audit"
def git(path, *args):
    return run(["git", "-C", path, *args], check=True, text=True, stdout=PIPE).stdout.strip()


def fetch(work):
    packages = json.loads((work / "lake-manifest.json").read_bytes())["packages"]
    for pkg in packages:
        name, rev, url = (pkg[k] for k in ("name", "rev", "url"))
        if (pkg["type"] != "git" or not re.fullmatch(r"[\w-]+", name) or
                not re.fullmatch(r"[a-f0-9]{40}", rev) or
                not re.fullmatch(r"https://github.com/leanprover(?:-community)?/[\w.-]+", url)):
            raise ValueError("Expected a pinned Lean dependency")
        path = work / ".lake" / "packages" / name
        path.mkdir(parents=True)
        print(f"Fetching {name} {rev}", flush=True)
        git(path, "init", "--quiet")
        git(path, "remote", "add", "origin", url)
        git(path, "fetch", "--quiet", "--no-tags", "--depth=1", "origin", rev)
        git(path, "checkout", "--quiet", "--detach", rev)
    return packages


def check_dependencies(work, packages):
    for pkg in packages:
        path = work / ".lake" / "packages" / pkg["name"]
        if (git(path, "rev-parse", "HEAD") != pkg["rev"] or
                git(path, "status", "--porcelain", "--untracked-files=no")):
            raise ValueError(f"Changed dependency {pkg['name']}")
    if (work / "lake-manifest.json").read_bytes() != (BASE / "lake-manifest.json").read_bytes():
        raise ValueError("Lake changed the lock file")


def compare(name, text):
    expected = (RECEIPTS / name).read_text()
    if text != expected:
        delta = unified_diff(expected.splitlines(True), text.splitlines(True),
                             fromfile=f"audit/{name}", tofile="fresh run")
        raise ValueError("Receipt mismatch\n" + "".join(delta))



from subprocess import Popen
from sys import executable

BATCHES = {
    'exact': ('H30.halving_lines_30_exact :', 98, 32482),
    'literal': ('H30.Literal.to_sweep {', 21, 32465),
    'windows': ('word_upper70 dependency closure', 5, 1633),
}


def verify_output(label, text):
    start, count, size = BATCHES[label]
    if re.search(r'PANIC|uncaught exception|error:|<not imported>|declaration uses .sorry.', text):
        raise ValueError('Compiler diagnostics in ' + label)
    prefix, body = text.split('Kernel replay from an empty environment, ')
    audit = prefix[prefix.index(start):].split('REPLAY lean')[0]
    compare(label + '-audit.txt', audit)
    replay = 'Kernel replay from an empty environment, ' + body.split('PASS ')[0]
    compare(label + '-replay.txt', replay)
    lines = replay.splitlines()
    if len(lines) != count+1 or not lines[0].endswith(f', {size} declarations'):
        raise ValueError('Wrong replay size')
    names = []
    printed = re.findall(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$",
                         audit, flags=re.MULTILINE)
    if len(printed) != {'exact': 98, 'windows': 5, 'literal': 7}[label]:
        raise ValueError('Incomplete direct axiom report')
    checked = {}
    for line in lines[1:]:
        m = re.fullmatch(r'verified (\S+)  axioms #\[(.*)\]', line)
        if not m or not set(m[2].split(', ')) <= {'', 'Classical.choice', 'propext', 'Quot.sound'}:
            raise ValueError(line)
        names.append(m[1])
        checked[m[1]] = set(m[2].split(', '))
    for name, axioms in printed:
        if name not in checked or checked[name] != set(axioms.split(', ')):
            raise ValueError('Direct and replayed axioms differ for ' + name)
    if label == 'exact' and [name for name, _ in printed] != names:
        raise ValueError('Wrong direct axiom report order')
    if len(set(names)) != count:
        raise ValueError('Repeated root')
    if label == 'exact':
        if names != (BASE/'Sharp/exact.roots').read_text().split()[1:]:
            raise ValueError('Wrong exact roots')
        records = sorted(x for x in text.splitlines(True) if x.startswith(('INPUT ', 'SOURCE ')))
        compare('generated.txt', ''.join(records))
        expected = sorted('Sharp.' + p.stem for p in (BASE/'Sharp').glob('*.lean'))
        built = re.findall(r'^BUILT (Sharp\.\w+) ', text, re.M)
        if len(built) != 177 or sorted(built) != expected:
            raise ValueError('Incomplete build')
    print(f'PASS strict {label} audit and replay, {count} roots, {size} declarations', flush=True)


def batch(label, work, *cmd, on_replay=None):
    rows = []
    with Popen(cmd, cwd=work, stdout=PIPE, stderr=STDOUT, encoding='utf8') as p:
        for row in p.stdout:
            print(row, end='', flush=True)
            rows.append(row)
            if on_replay and row.startswith('REPLAY lean -j1 -s65536 --run Replay.lean Sharp.Audit '):
                on_replay()
                on_replay = None
        if p.wait():
            raise RuntimeError(label + ' exited with ' + str(p.returncode))
    verify_output(label, ''.join(rows))


def check_batches(work, parallel):
    # The list proof needs Sharp.Exact. Start it only when the exact compiler
    # and its direct audit have exited. Buffer its output for ordered checks.
    literal = ('bash', '../word/verify.sh', 'full')
    pending = None
    with ThreadPoolExecutor(max_workers=1) as pool:
        def launch():
            nonlocal pending
            pending = pool.submit(run, literal, cwd=work, stdout=PIPE, stderr=STDOUT, encoding='utf8')
        batch('exact', work, executable, '-B', '-S', 'sharp.py', 'exact',
              on_replay=launch if parallel else None)
        if parallel and pending is None:
            raise ValueError('Missing replay command')
        batch('windows', work, 'bash', '../windows/check.sh')
        if pending is None:
            batch('literal', work, *literal)
        else:
            result = pending.result()
            print(result.stdout, end='', flush=True)
            result.check_returncode()
            verify_output('literal', result.stdout)


def copy_inputs(tmp, copy):
    lines = []
    for line in (RECEIPTS/'inputs.sha256').read_text().splitlines():
        digest, name = line.split('  ', 1)
        rel = Path(name)
        if rel.is_absolute() or '..' in rel.parts or rel.parts[0] not in ('lean','windows','word','supplement'):
            raise ValueError(name)
        src = BASE.parent/rel if copy else tmp/rel
        data = src.read_bytes()
        if src.is_symlink() or sha256(data).hexdigest() != digest:
            raise ValueError(name)
        if copy:
            dst = tmp/rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            with dst.open('xb') as f:
                f.write(data)
        lines.append(name)
    print('Checked',len(lines),'inputs',flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--parallel-replay', action='store_true',
                        help='run the exact and literal kernel processes concurrently')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--source', action='store_true', help='build locked dependency sources (default)')
    mode.add_argument('--cache', action='store_true', help='request scoped official Mathlib cache')
    mode.add_argument('--packages', type=Path, help='use local locked dependency checkouts with their build cache')
    args = parser.parse_args()
    for key in ('LEAN_PATH','LEAN_SRC_PATH','LEAN_SYSROOT','LEAN_OPTS','LAKE_HOME',
                'PYTHONPATH','PYTHONOPTIMIZE','PYTHONHOME','CI'):
        os.environ.pop(key, None)
    os.environ.update(LEAN_NUM_THREADS='2', MATHLIB_NO_CACHE_ON_UPDATE='1',
                      GIT_TERMINAL_PROMPT='0', PYTHONNOUSERSITE='1')
    with TemporaryDirectory(prefix='halving30-') as temp:
        tmp = Path(temp)
        copy_inputs(tmp, True)
        work = tmp/'lean'
        version = run(['lean','--version'],cwd=work,check=True,text=True,stdout=PIPE).stdout
        print(version,flush=True)
        if 'version 4.37.0,' not in version or 'commit 8ace68f13a4e75a6379035dc8cb6366221ca8c1d' not in version:
            raise ValueError('Use the pinned official Lean release')
        if args.packages:
            print('Dependency mode: existing local packages', flush=True)
            packages = json.loads((work/'lake-manifest.json').read_bytes())['packages']
            (work/'.lake').mkdir()
            (work/'.lake/packages').symlink_to(args.packages.resolve(strict=True), target_is_directory=True)
        else:
            print('Dependency mode:', 'official Mathlib cache' if args.cache else 'source', flush=True)
            packages = fetch(work)
        check_dependencies(work, packages)
        if args.cache:
            imports = sorted({s.split()[2] for p in work.rglob('*.lean') if '.lake' not in p.parts
                              for s in p.read_text().splitlines() if s.startswith('public import Mathlib.')})
            if not imports:
                raise ValueError('Missing scoped Mathlib imports')
            run(['lake','exe','cache','get', *imports], cwd=work, check=True)
            check_dependencies(work, packages)
        if (work/'.lake/build').exists():
            raise ValueError('Project output not fresh')
        run(['lake','build','H30','H30.Lower70','H28.Finite.DataLoader'], cwd=work,check=True)
        check_batches(work, args.parallel_replay)
        check_dependencies(work, packages)
        copy_inputs(tmp, False)
        for path in work.rglob('*.lean'):
            if '.lake' not in path.parts and path.name != 'Replay.lean':
                target = work/'.lake/build/lib/lean'/path.relative_to(work).with_suffix('.olean')
                if not target.is_file():
                    raise ValueError(str(target))
    print('PASS  Clean build, statements, generated inputs, routes, axioms and three strict replays match.')


if __name__ == '__main__':
    main()
