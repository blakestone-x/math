# Notes for the field "machines, structures and systems" (round one)

Written 17 December 2026. The web search budget shared by the fleet ran out about six
minutes into the run. After that, facts were confirmed only by opening arXiv papers
and files of public GitHub repositories. Entries whose Status paragraph names one
search and one document read directly are in that position; the referee should search
again for BUILT-05, BUILT-11 and BUILT-12 first. A late search showed that my first
draft of BUILT-07 was a year stale (a 2026 edition of the challenge exists), so the
same risk applies to the other one-search entries. BUILT-07 still lacks the top score
of the 2026 leaderboard, which this machine could not open; its partial-credit bar is
named but not given as a number.

## (a) Existing lists, blind tests, benchmarks and prizes with written criteria

- EPFL Combinational Benchmark Suite, best-results tables. https://github.com/lsils/benchmarks . Smallest LUT-6 count and fewest levels for 23 circuits; maintainers run equivalence checking; yearly cycle before the International Workshop on Logic Synthesis.
- NIST Circuit Complexity Project. https://github.com/usnistgov/Circuits . Public small circuits (straight-line programs) for cryptographic functions such as the AES S-box; a circuit is checked by exhaustive evaluation.
- MacroPlacement repository (TILOS AI Institute). https://github.com/TILOS-AI-Institute/MacroPlacement . Open testcases, flows and baseline placements for macro placement; post-route wirelength, timing, power.
- Hardware Model Checking Competition. https://hwmcc.github.io/2025 , data at https://zenodo.org/records/17428464 . Model checkers on hardware benchmarks; counterexamples and safety certificates are mandatory in the bit-level track, so every verdict is machine-checkable.
- Google surface-code shot data. doi:10.5281/zenodo.13273331 (2024 experiment) and https://zenodo.org/record/6804040 (2023 experiment). Public syndrome data on which decoders are compared by logical error per cycle.
- "Scalable logical qubits" (Troyer, Nayak, Martinis). arXiv:2609.20549 . A proposed definition of logical-qubit milestones along reliability, scale, capability and performance.
- BEHAVIOR Challenge (Stanford). https://behavior.stanford.edu/challenge . Household tasks in simulation (50 in 2025, 100 in 2026), q-score with partial credit, private test instances for the top entries.
- Beijing E-Town humanoid half-marathon. https://en.wikipedia.org/wiki/Beijing_E-Town_Half-Marathon . Written race rules for humanoid robots, with a time penalty factor of 1.2 for remote control.
- Waymo Safety Impact data hub, with crash reports filed with the US road-safety regulator. https://waymo.com/safety/impact/ . Crash rates by severity against human benchmarks matched by city.
- Kremer prizes of the Royal Aeronautical Society. https://en.wikipedia.org/wiki/Kremer_prize . Human-powered flight tasks with written rules and official observers.
- IARPA MIST programme metrics. https://www.iarpa.gov/research-programs/mist . DNA data storage: write 1 terabyte and read 10 terabytes a day with random access, under $1,000 and 1 kilowatt, on a table top.
- High Lift Prediction Workshop (NASA, AIAA). https://hiliftpw.larc.nasa.gov . Blind predictions of lift near stall against wind-tunnel data for a shared aircraft model.
- NASA lunar lander milestones for Starship, including the propellant transfer demonstration. https://en.wikipedia.org/wiki/Starship_Propellant_Transfer_Demonstration . Agency milestone review.
- NASA Quesst acoustic validation of the X-59. https://en.wikipedia.org/wiki/Lockheed_Martin_X-59_Quesst . Ground microphone arrays, perceived level in PLdB.
- Sail RISC-V model and bounded checks of processor designs against it (rvsail, riscv-formal). https://docs.rs/crate/rvsail/latest . A formal reference for what a RISC-V core must do.

## (b) Ideas dropped, with the reason

- Humanoid robot runs a half-marathon faster than the human record: answered in April 2026 (50:26 with autonomous navigation, though with a battery swap and a fall).
- DNA storage at the IARPA MIST rates: the targets are sourced, but the best result so far could not be sourced; the second search was refused.
- Prediction of maximum lift of the high-lift research model by simulation: one search gave an accuracy goal ("within 5%") and blind results "within 1 to 2%" that I could not reconcile without reading the NASA memorandum.
- Census of the benchmarks no model checker solved at HWMCC 2025: the count and list sit in a Zenodo record this machine cannot open.
- RoboCup's goal of a humanoid team beating the World Cup winners: not searched; no stated partial steps.
- Wirelength records on older placement contest benchmarks: less wanted than the macro placement dispute; one placement entry is enough.
- Best known error-correcting codes at stated lengths: pure mathematics, held by existing code tables.
- Antenna or filter designs scored by a fixed simulator: no standing public benchmark found.
- Largest integer factored on quantum hardware: the "no prior knowledge of the factors" clause is hard to check, and the subject sits close to breaking deployed cryptography.
- Classical simulation of quantum-advantage experiments: the score cannot be computed cheaply, so the checker fails the standard.
- Proof of quantumness with a cheap classical verifier at classically hard sizes: no threshold with a clear origin.
- Cement-free concrete meeting a strength standard: not searched; my recollection is that performance standards are already met by alternative cements and that the open part, durability over decades, has no short test.
- Longest span and tallest structure: forecasts, or settled by opinion.
- Electric aircraft range at a stated payload: no standard protocol found in the time available.
- Largest structure built atom by atom: the search was refused and I could not confirm the record.
- Fusion energy gain measured at the wall plug: not searched; probably belongs to another field's writer.
- Autonomous racing car against a professional driver: not searched.
- Injury crash rates of driverless vehicles: the operator's analyses already report large reductions; the fatal-crash rate is the open part and is the entry.
- Multiplicative complexity of the AES S-box (fewest AND gates): a good second circuit question; the search was refused, so the known bounds are unconfirmed.
- Fewest levels on the EPFL suite: same checker as BUILT-02; one entry per suite.
- Blind prediction contests for shake-table tests of full-scale buildings: the search was refused. Civil engineering and manufacturing are therefore not covered by any entry.
- Energy per operation of supercomputers (Green500): record with no natural end.
- First reflight of a recovered Starship upper stage alone: merged into BUILT-10.
- Storage density records for tape, disk and glass: vendor claims without an independent checker.
- Logical two-qubit gate fidelity above physical fidelity: not searched; BUILT-06 covers the memory milestone.

## Scratch

`scratch/` holds the papers and repository files opened in this run (arXiv 2302.11014v3,
2310.05900v1, 2312.12675v1, 2408.13687v1, 2502.04738v1, 2503.21467v1, 2512.06951v1,
2607.06877v1, 2609.20549v1, 2611.14432v1, and README files of the EPFL, MacroPlacement and NIST
repositories).
