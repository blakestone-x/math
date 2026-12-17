# Notes: software, computing systems and machine learning (round one, 2026-12-17)

## How this run went

- Web search: 20 queries ran; the shared search budget was used up after the 19th and
  five further queries were refused. Later entries rest on files opened directly
  (GitHub raw files, arXiv PDFs) and say so in their Status paragraph.
- Entries with two real web queries: CODE-04, 06, 07, 12 (for CODE-06 the queries were
  about the 2025 competition; the entry was then moved to 2024, whose results table
  could be read and gives the count). With one query plus a file read: CODE-01, 02,
  03, 05, 08, 10, 11. With no web query, only the artifact read: CODE-09. A referee
  should search for these eight first.
- Downloads are in `scratch/` (challenge files, READMEs, PDFs and their text).

## (a) Existing lists, blind tests, benchmarks and prizes found

- Rust standard library verification challenges. https://github.com/model-checking/verify-rust-std — 31 numbered challenges with written success criteria, rewards and a tracking issue each; checker is the repository's CI with approved tools plus a review committee. 10 Resolved, 21 Open on 2026-12-17 (read from the challenge files). A survey with a progress table: arXiv:2510.01072.
- seL4 proofs. https://github.com/seL4/l4v and https://sel4.systems/Verification/proofs.html — Isabelle/HOL proofs of the kernel; the proofs page names the unverified configurations (multicore SMP among them).
- CRUST-bench. https://github.com/anirudhkhatry/CRUST-bench (arXiv:2504.15254) — 100 C projects with hand-written safe Rust interfaces and tests; checker is `cargo build` and `cargo test`.
- CLEVER. arXiv:2505.13938 — 161 Lean 4 problems (specification, implementation, proof); checker is Lean. Reported near saturation in 2026 (arXiv:2605.23772).
- SAT Competition. https://satcompetition.github.io/2025/ (files also in https://github.com/satcompetition/2024) — 400 Main Track formulas a year, 5000-second limit, a choice of proof checkers; results table with a virtual-best-solver row (2024: 347 of 400).
- SMT-COMP. https://smt-comp.github.io/2025/ — per-logic results on SMT-LIB benchmarks (seen in search results only).
- SV-COMP (software verification competition) — named in the leads; its site was not reachable in this run, nothing confirmed.
- MIPLIB 2017. https://miplib.zib.de/ — 1,065 mixed-integer programs; a versioned list of "open" instances (not yet reported solved); the maintainers accept new solutions.
- NIST Circuit Complexity project. https://csrc.nist.gov/projects/circuit-complexity — best known circuits for standard functions (AES S-box: 113 gates, 32 AND) and a written open question; checker is evaluating the circuit.
- Hutter Prize. https://www.hutter1.net/prize/hrules.htm — smallest archive plus decompressor for enwik9 under resource limits; the committee reruns entries.
- Large Text Compression Benchmark. https://cs.fit.edu/~mmahoney/compression/textdata.html — the same file without the prize's limits.
- RSA Factoring Challenge. https://en.wikipedia.org/wiki/RSA_Factoring_Challenge — published numbers to factor; checker is one multiplication. RSA-260 reported factored in September 2026.
- ARC Prize. https://arcprize.org/competitions/2026 — written prize thresholds on hidden test sets, scored on Kaggle under compute limits (ARC-AGI-2: 85%; ARC-AGI-3: 100%).
- RobustBench. https://github.com/RobustBench/robustbench (arXiv:2010.09670) — leaderboards of accuracy under the standard AutoAttack suite, with a model zoo so anyone can rerun.
- MadryLab challenges. https://github.com/MadryLab/mnist_challenge and https://github.com/MadryLab/cifar10_challenge — one fixed public network each, a leaderboard of attacks, `run_attack.py` as checker.
- modded-nanogpt speedrun. https://github.com/KellerJordan/modded-nanogpt — record table for training time to 3.28 validation loss on 8 H100 GPUs, with rules; also a medium track and an optimization track (fewest steps).
- AlphaDev sorting routines. https://github.com/google-deepmind/alphadev — assembly routines for sorting 3 to 8 elements with instruction counts and a correctness test.
- InterpBench. arXiv:2407.14494 — 86 transformers with known circuits; scores circuit-discovery methods by AUROC against the known circuit.
- MIB, a mechanistic interpretability benchmark. arXiv:2504.13151 — two tracks (circuit localization, causal variable localization), four tasks, five models.
- Open Problems in Mechanistic Interpretability. arXiv:2501.16496 — the field's own list; downloaded, not mined in this run.
- Epoch AI trackers. https://epoch.ai/data/hutter-prize and https://epoch.ai/data/nanogpt-speedrun-record-time — record histories for two of the above.

## (b) Ideas dropped, with the reason

- The same census for SAT Competition 2025: the number of formulas unsolved by every solver could not be found (only per-solver counts); the 2024 table has it.
- ARC-AGI-2 at 85% under Kaggle limits: reported answered (91.25%, results of 4 December 2026).
- Factoring RSA-260: reported done on 3 September 2026; also close to the list's harm line.
- CLEVER, all 161 problems certified end to end: a 2026 study reports about 98% on the self-consistent entries and bugs in the rest; the benchmark no longer separates systems.
- MIPLIB 2017 open instances as a census: wanted and checkable, but the size and version of the current open list could not be confirmed (two search summaries disagreed).
- Shortest program sorting 5 values in registers (AlphaDev: 43 instructions; optimum of 20 proven for 4 values in a 2024 enumeration paper): the instruction model of that paper could not be opened, so the question could not be stated exactly.
- Census of SV-COMP tasks no verifier solved: results site not reachable, no count.
- SMT-LIB benchmarks of unknown status: no count found; no uniform proof checker for the unsatisfiable side.
- Recover the known circuit exactly in all InterpBench models: no threshold with an origin; the "known" circuit is itself the product of a training method.
- A record on the MIB leaderboard: the metric has no natural end and no number with an origin.
- Linear mode connectivity up to permutation for ImageNet ResNet-50: needs two named public checkpoints trained the same way; none identified.
- Verified assembling and linking for CompCert: current state could not be confirmed without search.
- Proof of soundness of the Linux eBPF verifier: the checker would rest on a hand-made model of the C code; too loose to referee.
- Verified file system or network stack at a stated fraction of unverified speed: no agreed benchmark, no threshold with an origin.
- Exact value for the MadryLab CIFAR-10 model: same kind as CODE-09, and complete verifiers do not reach that network size, so one side has no checker.
- CIFAR-10 training-speed record (airbench): same kind as CODE-11; kept one.
- modded-nanogpt optimization track (fewest steps): same repository as CODE-11; kept one.
- enwik9 without resource limits (Large Text Compression Benchmark): overlaps CODE-08.
- The Hutter Prize's minimum step for a payout as a yes/no target: the rule's numbers could not be confirmed in this run, so CODE-08 is a plain record.
- SWE-bench Verified to 100%: near saturation, labels disputed; a forecast in disguise.
- Deterministic certified accuracy record on CIFAR-10 at 8/255: no leaderboard reachable in this run.
- Scaling-law exponents for language models (data versus parameters): no fixed public artifact and score.
- Rank of matrix multiplication tensors, optimal sorting networks, busy beaver values: pure mathematics, held by other lists.
- Rust challenges other than 4, 8 and 27: same source; three were kept that differ in kind (pointer structure, functional correctness, concurrency).

## Search queries run (all of them)

Hutter Prize enwik9 current record bytes 2026 · seL4 multicore verification proof
status 2026 functional correctness SMP · ARC Prize 2026 ARC-AGI-2 grand prize 85% top
score Kaggle results · MIPLIB 2017 number of open instances 2026 unsolved · AES S-box
circuit fewest AND gates 32 multiplicative complexity record gate count · ARC-AGI-3
competition 2026 results top score December 2026 · SAT Competition 2025 main track
unsolved instances number no solver solved proceedings · CRUST-bench C to safe Rust
transpilation benchmark best success rate 2026 · CLEVER benchmark Lean 4 verified code
generation 161 problems state of the art solved 2026 · RobustBench CIFAR-10 Linf 8/255
leaderboard top robust accuracy AutoAttack 2026 · AES S-box fewer than 32 AND gates
new circuit 2025 OR 2026 multiplicative complexity lower bound · RSA-260 factored? RSA
factoring challenge largest factored RSA-250 status 2026 · "Synthesis of Sorting
Kernels" Ullrich Hack shortest sorting kernel instructions AlphaDev optimal n=5 ·
ARC-AGI-3 grand prize threshold score required rules Kaggle 2026 unclaimed · MIPLIB
2017 collection instances status "open" count (two more variants) · SAT Competition 2025
results instances unsolved by all solvers (variant) · modded-nanogpt speedrun world
record 3.28 validation loss 8xH100 current record minutes 2026 · seL4 Summit 2026
multicore verification Proofcraft progress "multicore" proof roadmap · verify-rust-std
challenge BTreeMap node OR smallsort OR Arc resolved 2026.
