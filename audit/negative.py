"""Mutation tests on a real completed verification log. No kernel run is simulated."""
from pathlib import Path
import runpy
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
checker = runpy.run_path(str(root/'lean/tools/verify.py'))
if len(sys.argv) != 2:
    raise SystemExit("usage: python3 -I -B -S audit/negative.py /path/to/full-verification.log")
log = Path(sys.argv[1]).read_text()
if "PASS  Clean build," not in log:
    raise ValueError("Expected a successful full verification log")


def reject(why, op, *args):
    try:
        op(*args)
    except ValueError:
        print("Rejected", why)
        return
    raise ValueError("Accepted mutation " + why)


for label in ('exact', 'windows', 'literal'):
    text, log = log.split('PASS strict '+label+' audit and replay, ', 1)
    check = checker['verify_output']
    check(label, text)
    start, count, size = checker['BATCHES'][label]
    markers = {
        "header": (f"{size} declarations", f"{size+1} declarations"),
        "statement or route": (start, "altered"),
        "axiom": ("axioms #[", "axioms #[new_axiom, "),
        # Anchor at a replay row. The command can contain "Budget.verified H30." too.
        "root": ("\nverified H30.", "\nverified Other."),
    }
    if label == 'exact':
        markers['generated input'] = ('INPUT ', 'ALTERED ')
        markers['module'] = ('BUILT Sharp.', 'ALTERED Sharp.')
    for key, (before, after) in markers.items():
        if before not in text:
            raise ValueError(f"Missing trigger {before}")
        reject(label + ' ' + key, check, label, text.replace(before, after, 1))

with tempfile.TemporaryDirectory() as tmp:
    copy = checker['copy_inputs']
    copy(Path(tmp), True)
    path = Path(tmp)/'lean/H30/HenrikssonQ.lean'
    path.write_bytes(path.read_bytes() + b' ')
    reject('changed witness source', copy, Path(tmp), False)
print("PASS all receipt and input mutations rejected")
