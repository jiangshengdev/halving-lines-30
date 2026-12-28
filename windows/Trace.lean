module

public meta import Replay
public meta import Lean.Util.Path

@[expose] public section

/- Inventory only. This file is deliberately not imported by the proofs. -/
open Lean

set_option maxHeartbeats 0 in
meta def traceRoutes : IO Unit := do
  initSearchPath (← findSysroot)
  let env ← importModules #[{module := `Sharp.Exact}] {} (trustLevel := 0)
  let (_, upper) ← (H28Replay.visit env `H30.word_upper70).run {}
  let (_, exact30) ← (H28Replay.visit env `H30.halving_lines_30_exact).run {}
  IO.println s!"word_upper70 dependency closure {upper.size}, halving_lines_30_exact {exact30.size}"
  for n in [`H30.word_upper70, `H30.Word.large30, `H30.Word.balance, `H30.Ledger.exclude,
      `H30.Scene.no_positive, `H30.Scene.pair_gain, `H30.Scene.last_group, `H30.Scene.wing,
      `H30.Scene.sorted_profile, `H30.Scene.tight_bands, `H30.Scene.tight_exits,
      `H30.Scene.aligned_words, `H30.Scene.align_prefix, `H30.Scene.legal_move,
      `H30.Scene.screen_move, `H30.Scene.screen_start, `H30.Scene.screen_end,
      `H30.Scene.record_u, `H30.Scene.record_v, `H30.Scene.edge_gain, `H30.Scene.edge_debit,
      `H30.Scene.edge_ticket, `H30.Leg.hidden, `H30.Leg.swipe_le, `H30.Align.Check.forward,
      `H30.Align.Check.selected_ok, `H30.Join.small_gain, `H30.Join.end_checked,
      `H30.Scene.free_cases, `H30.Scene.free_tight, `H30.Scene.mixed_bound,
      `H30.Chain.zz_total, `H30.Scene.earned_vector, `H30.Scene.second_vector,
      `H30.Scene.vector_mem, `H30.Scene.ticket_lt, `H30.SharpProfile.strict,
      `H30.SharpProfile.caps, `H30.Align.Check.sound, `H30.Align.Check.outgoing_all,
      `H30.Align.Check.start_unique, `H30.Join.adjustment_checked, `H30.Join.finish_le,
      `H30.terminal_verified] do
    unless upper.contains n && exact30.contains n do
      throw <| IO.userError s!"missing dependency {n}"
    IO.println s!"present in both {n}"
  for n in [`H30.real_to_word, `H30.halving_lines_30_lower, `H30.Henriksson.distinct,
      `H30.Henriksson.position, `H30.Henriksson.count] do
    unless exact30.contains n && !upper.contains n do
      throw <| IO.userError s!"incorrect routing of {n}"
    IO.println s!"present in real theorem only {n}"
  for n in [`H30.Join.rows, `H30.Join.row_checks, `H30.residual_verified] do
    unless env.contains n && !upper.contains n && !exact30.contains n do
      throw <| IO.userError s!"incorrect separation of supplementary check {n}"
    IO.println s!"separate from both {n}"

#eval traceRoutes
