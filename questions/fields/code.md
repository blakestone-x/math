# Software, computing systems and machine learning

10 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## CODE-01 · Memory safety of the node module of Rust's BTreeMap

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool on the approved list of the
model-checking/verify-rust-std repository, that every public function containing
unsafe code in the module `alloc::collections::btree::node` of that repository's copy
of the Rust standard library is free of the four undefined behaviours listed in its
Challenge 4, with no bound on recursion depth or loop count?

**Counts as an answer.** Yes: the Challenge 4 file on the main branch reads Resolved,
and the merged solution proves every such function, with no unwinding or depth bound
in the proofs of the recursive and looping ones. No: cannot be shown; an undefined
behaviour found through the safe interface is a bug report, not an answer. Partial:
merged proofs that fall short of this, covering only some of the functions or
bounding the recursion or loops of some; or a public, rerunnable proof of all of it
that is not merged, whatever the tool. Tests count for nothing.

**Checker.** Three parties decide three things. The repository's CI reruns the proofs
with the approved tools on each pull request and decides that they pass [3]. Two
members of the review committee must approve before merging; they decide whether the
solution meets the challenge's success criteria, and the status line of the challenge
file records it [3]. A reader then checks the condition added here, that no proof of
a recursive or looping function is bounded: hours of reading.

**Known.** The challenge opened on 2024-07-01 with a reward of 10,000 USD; on
2026-12-17 its file reads Open [1]. Of the 31 challenge files, 10 read Resolved and 21
Open; Challenge 5, on the linked list, is Resolved [2]. The repository's copy of
`node.rs` carries no Kani harness, and the VeriFast check script covers only the
linked list and `raw_vec` [5]. Six tools are approved: ESBMC, Flux, Kani, KMIR, RAPx
and VeriFast [3]. A survey of October 2025 lists no progress on Challenge 4; its
table marks the challenge as not needing unbounded proofs, though the challenge text
demands them [1][4].

**Posed by.** The Rust standard library verification effort, Challenge 4, tracking
issue 77 [1]. Sharpened here: the committee's acceptance is named as the test, the
unbounded-proof condition is checked separately, and a complete proof outside the
repository is ruled partial.

**Why it matters.** BTreeMap is used throughout Rust software; its node module is
dense with raw-pointer code, and a proof removes a class of memory errors from every
program that uses it.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge BTreeMap node
OR smallsort OR Arc resolved 2026". Read: the challenge file at branch main, which
shows "Status: Open"; the repository's copy of "node.rs". Nearest result: a survey of
October 2025 that lists no progress on this challenge [4]. The tracking issue could
not be opened.

**Sources.**
1. Rust standard library verification book. Challenge 4: Memory safety of BTreeMap's btree::node module. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0004-btree-node.md (seen: page)
2. The same book, table of contents with the 31 challenges; the status line of each challenge file was read. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/SUMMARY.md (seen: page)
3. The same book, general rules and solution requirements; the approved tools are in `tools.md` in the same folder. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)
5. The same repository, its copy of the module and, in `verifast-proofs/`, the script `check-verifast-proofs.sh`. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/library/alloc/src/collections/btree/node.rs (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "verify-rust-std Challenge 4 BTreeMap btree node memory safety proof merged resolved": nothing newer found. Sources: the referee opened and confirmed 5 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-02 · A proof that the small-sort routines of Rust's library sort

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool on the approved list of the
model-checking/verify-rust-std repository, that the three `small_sort`
implementations in `core::slice::sort::shared::smallsort` of that repository's copy
of the Rust standard library leave their slice ordered and a permutation of its
input, without undefined behaviour, for slices of every valid length?

**Counts as an answer.** Yes: the Challenge 8 file reads Resolved, and the merged
contracts of all three functions state both properties (no element less than its
predecessor under the comparison; a permutation of the input) for every length up to
`small_sort_threshold()` of the element type. Contracts may assume a strict weak
ordering. The committee chooses the element types. No: cannot be shown; a
counterexample input is a bug report. Partial: merged proofs that fall short, such as
memory safety alone, one property without the other, or only some valid lengths; or a
complete public proof that is not merged. Tests count for nothing.

**Checker.** The repository's CI reruns the proofs with the approved tools on each
pull request and decides that they pass. Two members of the review committee must
approve before merging; they decide whether the solution meets the challenge's
criteria, and the status line of the challenge file records it [3]. A reader checks
the conditions added here, in about an hour: the merged contracts state ordering and
permutation for all three functions, and the proofs cover every valid length.

**Known.** The challenge opened on 2024-08-17 with a reward of 10,000 USD; on
2026-12-17 its file reads Open [1]. It asks for absence of undefined behaviour in
seven public functions and for contracts showing that three of them "actually sort
the slices", for all slices of "arbitrary valid length" [1]. The repository's source
says `small_sort` is valid up to a threshold, which is 16 or 32 by element type, and
the file carries no proof harness [5]. A survey of October 2025 records progress with
Kani and counts this among the two challenges
that also require functional correctness [4].

**Posed by.** The Rust standard library verification effort, Challenge 8, tracking
issue 56 [1]. Sharpened here: "actually sort" is read as ordered and a permutation of
the input; "valid length" is read from the source; a merged solution lacking either
property is ruled partial, as is a complete proof outside the repository.

**Why it matters.** These routines are the base case of every sort call in Rust
programs; a functional proof of hand-optimised sorting code would be a model for
verifying performance-critical library code.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge BTreeMap node
OR smallsort OR Arc resolved 2026". Read: the challenge file at branch main, which
shows "Status: Open"; the repository's copy of "smallsort.rs". Nearest result:
progress with a bounded model checker, reported in October 2025 [4]. The tracking
issue could not be opened.

**Sources.**
1. Rust standard library verification book. Challenge 8: Contracts for SmallSort. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0008-smallsort.md (seen: page)
2. The same book, table of contents with the 31 challenges; the status line of each challenge file was read. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/SUMMARY.md (seen: page)
3. The same book, general rules and solution requirements. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)
5. The same repository, its copy of the module. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/library/core/src/slice/sort/shared/smallsort.rs (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "verify-rust-std Challenge 8 smallsort sorting contracts proof merged resolved": nothing newer found. Sources: the referee opened and confirmed 5 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-03 · Safety of Rust's atomically reference-counted pointer, with races

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool on the approved list of the
model-checking/verify-rust-std repository, that the twelve public unsafe functions of
`Arc` and `Weak` named in its Challenge 27 meet stated safety contracts, and that at
least 44 of the 58 other functions the challenge lists are free of its listed
undefined behaviours, data races included?

**Counts as an answer.** Yes: the Challenge 27 file reads Resolved, and the merged
solution verifies contracts on all twelve unsafe functions and proves at least 44 of
the 58 (the challenge's 75%), by a method that covers executions with several
threads. Proofs may be limited, as the challenge allows, to primitive element types
and the standard library's allocators. No: cannot be shown. Partial: merged proofs
that fall short, such as the twelve alone, fewer than 44, or proofs valid for one
thread only; or a complete public proof that is not merged. Tests and proofs of a
hand-written model count for nothing.

**Checker.** The repository's CI reruns the proofs with the approved tools on each
pull request and decides that they pass. Two members of the review committee must
approve before merging; they decide whether the contracts meet the challenge's
criteria, and the status line of the challenge file records it [3]. A reader checks
the two conditions added here, in hours: the count of at least 44, and that the proof
method covers executions with several threads.

**Known.** The challenge opened on 2025-06-01 with a 10,000 USD reward; on
2026-12-17 its file reads Open [1]. It lists 12 public unsafe functions and 58
others, of which at least 75% must be proved, and requires absence of data
races, a difficulty shared with Challenge 7 on atomic types, Open since
2024-10-30 [1][2]. The repository's `Arc` source carries no Kani harness [5]. A
June 2026 paper reports 29 challenges published by March 2026, from over 450
pull requests by 21 or more external contributors, and that Challenges 7 and
27, the two on concurrency, have no accepted solutions [6].

**Posed by.** The Rust standard library verification effort, Challenge 27, tracking
issue 383 [1]. Sharpened here: 75% is counted as 44 of 58; a proof that leaves out
data races, and a complete proof outside the repository, are both ruled partial.

**Why it matters.** `Arc` is how Rust programs share data between threads; an error
in its counting frees memory still in use, in any program, however carefully written.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge
BTreeMap node OR smallsort OR Arc resolved 2026"; audit, "verify-rust-std
Challenge 27 Arc Weak verification data races VeriFast solved". Read: the
challenge file at branch main, "Status: Open"; the repository's "arc.rs".
Nearest result: arXiv:2606.17374v1, read by the audit, which confirms no
accepted solution and dates that to June 2026, superseding an October 2025
survey [4][6]. The tracking issue could not be opened.

**Sources.**
1. Rust standard library verification book. Challenge 27: Verify atomically reference-counted Cell implementation. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0027-arc.md (seen: page)
2. The same book. Challenge 7: Safety of Methods for Atomic Types and Atomic Intrinsics. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0007-atomic-types.md (seen: page)
3. The same book, general rules and solution requirements. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)
5. The same repository, its copy of the `Arc` source, to which `alloc::sync` points. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/library/alloc/src/rcs/arc.rs (seen: page)
6. Cook, Delmas, Hassan, Jacobs, Jhala, Kumar, Monteiro, Nguyen, Rumbul, Tautschnig, Val, Zech. Verifying the Rust Standard Library. Version 1, 16 June 2026. arXiv:2606.17374 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "verify-rust-std Challenge 27 Arc Weak verification data races VeriFast solved": a newer result was reported and the entry was updated (The search surfaced a paper the entry does not cite: 'Verifying the Rust Standard Library' (Cook, Delmas, Hassan, Jacobs, Jhala, Kumar, Monteiro, Nguyen, Rumbul, Tautschnig, Val, Zech), arXiv:2606.17374v1 of 16 June 2026, which I downloaded by the arXiv route and read. It states that 'Two of the 29 challenges target concurrency-related APIs (i.e., Challenge 7: atomic types and Challenge 27: Arc), yet neither has received accepted solutions', that 29 challenges were published as of March 2026 after more than 450 pull requests from at least 21 external contributors, and that VeriFast's separation-logic foundation inherently verifies absence of data races while relaxed memory ordering remains the core difficulty. It does not meet the bar and confirms the question is open, but it supersedes the October 2025 work-in-progress survey as the evidence in Known and dates the no-solution status to June 2026). Sources: the referee opened and confirmed 5 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-04 · A functional-correctness proof for multicore seL4

`kind: exists` `reach: compute` `checker: P` `cost: rebuilding the proof in Isabelle, hours to days`

**Question.** Is there a proof, checked by Isabelle/HOL, that the C code of the seL4
microkernel, built with `KernelMaxNumNodes` of 2 or more so that the cores share one
kernel image and its state under the kernel lock, refines an abstract specification
of that multicore kernel, on at least one architecture that seL4 supports?

**Counts as an answer.** Yes: public proof sources that Isabelle/HOL builds with no
`sorry`, for a stated seL4 commit, ending in a theorem that the C code refines an
abstract specification covering every kernel entry point, with cores stepping in any
interleaving. The lock's mutual exclusion must be proved, not assumed. Sequential
consistency is an acceptable memory model. No: cannot be shown. Partial: such a proof
that stops at the design-level specification or assumes mutual exclusion; or a proof
for a multikernel configuration, whose cores share no kernel state. Nothing: a proof
of the lock alone, which exists; any proof with `sorry` left in.

**Checker.** Isabelle/HOL rebuilds the proof session from the public sources: hours to
days on a large workstation. A reader trained in the proof assistant then checks
three things, in about a day: the statement of the final theorem; the kernel
configuration the C code was built from; and that the sources contain no `sorry` and
no axiom beyond the stated machine model.

**Known.** On 2026-12-17 the four verified build configurations read in the kernel
repository (AArch32, AArch64, RISC-V, x64) each set `KernelMaxNumNodes` to 1 [5]. The proof repository builds proofs for five architecture settings [2]. The
project's proofs page names multicore SMP among unverified configurations in which
defects were found [1]. Its roadmap lists multikernel verification, due in the
third quarter of 2028, and no SMP proof [4]. The lock used by the kernel has a rely/guarantee proof in Isabelle/HOL under
weak memory models [3]. A 2026 lecture is reported to call the kernel verified for
one processor only [7].

**Posed by.** Trustworthy Systems, whose project to verify multicore seL4 is described
as on hold while seeking funding [6]. The seL4 roadmap funds proofs for the
multikernel configuration instead [4]. Sharpened here: the configuration, the theorem,
the lock and memory-model rules, and the ruling that a multikernel proof is partial.

**Why it matters.** Nearly all current hardware is multicore; users of seL4 must now
choose between the proof and sharing one kernel across cores.

**Status.** Open as of 2026-12-17. Searched: "seL4 multicore verification proof status
2026 functional correctness SMP"; "seL4 Summit 2026 multicore verification Proofcraft
progress multicore proof roadmap". Read: the kernel's verified build configurations
and the website's "roadmap.html". Nearest result: mixed-criticality proofs completed
for RISC-V; no SMP proof listed [4].

**Sources.**
1. seL4 Foundation. seL4 Proofs. Read as the page's source file in the website repository, branch master, 2026-12-17. https://raw.githubusercontent.com/seL4/website/master/Verification/proofs.html (seen: page)
2. seL4 project. README of the proof repository l4v, branch master, read 2026-12-17. https://raw.githubusercontent.com/seL4/l4v/master/README.md (seen: page)
3. Colvin, Hayes, Heiner, Höfner, Meinicke, Su. Practical Rely/Guarantee Verification of an Efficient Lock for seL4 on Multicore Architectures. 2024. arXiv:2407.20559 (seen: page)
4. seL4 Foundation. Roadmap. Read as the page's source file in the website repository, branch master, 2026-12-17. https://raw.githubusercontent.com/seL4/website/master/roadmap.html (seen: page)
5. seL4 kernel repository. Verified build configurations under `configs/`; four were read (ARM, AARCH64, RISCV64, X64). Branch master, read 2026-12-17. https://raw.githubusercontent.com/seL4/seL4/master/configs/include/AARCH64_verified_include.cmake (seen: page)
6. Trustworthy Systems. Multicore seL4 Verification, project page in the archive of old projects. https://trustworthy.systems/projects/OLD/multicore-sel4 (seen: search)
7. TU Dresden operating systems group. Lecture slides on seL4, summer term 2026. https://os.inf.tu-dresden.de/Studium/MkK//SS2026/sel4.pdf (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "seL4 SMP multicore kernel functional correctness refinement proof Isabelle completed": nothing newer found. Sources: the referee opened and confirmed 5 of 7. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-05 · All 100 projects of CRUST-bench translated from C to safe Rust

`kind: record` `reach: compute` `checker: P` `cost: build and test 100 projects, hours on one machine`

**Question.** What is the largest number of the 100 C projects of CRUST-bench (dataset
version 1.0.0) that one fully automatic system translates into Rust that keeps the
benchmark's given interface, builds, passes every provided test, and contains no
`unsafe` code outside the provided test files?

**Counts as an answer.** The end of this record is 100 of 100. A count N stands when
the system's code and its outputs for all 100 projects are public, its authors state
that no output was edited by hand, and N outputs pass: `cargo build` and every
provided test succeed, `unsafe` is absent from every source file except the
benchmark's tests, and no dependency is added to the benchmark's `Cargo.toml`. The
system may use the provided tests while translating. Partial: any N above 48. No
partial credit for results on a subset of the projects or for function-level rates.

**Checker.** A script runs `cargo build` and `cargo test` on each published output
with the benchmark's interfaces and tests, searches the other source files for
`unsafe`, and compares `Cargo.toml` with the benchmark's: hours on one machine. That
the run was automatic rests on the authors' statement and on rerunning the published
system, at the price of its model calls. If a rerun passes fewer projects, the lower
count stands.

**Known.** The benchmark's authors report that their best configuration, OpenAI's o3
with repair from compiler errors and from test failures, passes the tests on 48 of
the 100 projects, and 19 in a single shot; they count use of `unsafe` as a separate
error class and call it rare [1]. Later systems report on subsets: one on 24 of the
projects, with 22 passing the tests [3]; one at function level on 50 [4]. Two of the
benchmark's interface files declare `static mut` items, which Rust code can use only
inside `unsafe` [2]. The README carries no newer leaderboard [2].

**Posed by.** Khatry and co-authors, who built the benchmark and state that 48%
leaves room for future systems [1]. Sharpened here: one system for all 100, the
explicit tests for `unsafe` and for added dependencies, public outputs, and the rule
for a rerun that disagrees.

**Why it matters.** Owners of legacy C code want it moved to a memory-safe language;
a translator whose output passes real project tests in safe Rust is the missing tool.

**Status.** Open as of 2026-12-17. Searched: "CRUST-bench C to safe Rust transpilation
benchmark best success rate 2026". Read: the repository's "README.md" and the dataset
archive "CRUST_bench.zip". Nearest result: 48 of 100, by the benchmark's authors [1].

**Sources.**
1. Khatry, Zhang, Pan, Wang, Chen, Durrett, Dillig. CRUST-Bench: A Comprehensive Benchmark for C-to-safe-Rust Transpilation. COLM 2025, version 3. arXiv:2504.15254 (seen: page)
2. CRUST-bench repository, README and dataset archive `datasets/CRUST_bench.zip`, dataset version 1.0.0, branch main, read 2026-12-17. https://raw.githubusercontent.com/anirudhkhatry/CRUST-bench/main/README.md (seen: page)
3. Farrukh, Coskun, Palit, Polychronakis. ORBIT: Guided Agentic Orchestration for Autonomous C-to-Rust Transpilation. 2026. arXiv:2604.12048 (seen: page)
4. Zhou, Zhang, Lin, Jha, Christodorescu, Levchenko, Chandrasekaran. SACTOR: LLM-Driven Correct and Idiomatic C to Rust Translation with Static Analysis and FFI-Based Verification. Version 3, 2025. arXiv:2503.12511 (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "CRUST-bench all 100 projects C to safe Rust fully automatic translation best result 2026": nothing newer found. Sources: the referee opened and confirmed 4 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-06 · The 14 formulas no solver answered at SAT Competition 2024

`kind: census` `reach: compute` `checker: P` `cost: seconds per assignment; hours or more per proof`

**Question.** Which of the 14 benchmark formulas of SAT Competition 2024 that no
solver answered in any of its four tracks (Main, Parallel, Cloud, No-Limits), by the
competition's published per-formula tables, are satisfiable, and which are
unsatisfiable?

**Counts as an answer.** The full list: for each of the 14, a public witness: a
satisfying assignment, or a proof of unsatisfiability in DRAT, LRAT or another format
the competition accepts. Each witness must be
confirmed twice: an assignment by two separately written evaluators, a proof by two
separately written proof checkers. The list of satisfiable formulas may turn out
empty; with 14 checked proofs that is an answer. Partial: each formula settled this
way, by anyone, with any solver and any amount of time. A verdict without a public
witness, in a solver's output or a results table, does not count.

**Checker.** For an assignment: substitute and evaluate the clauses, seconds, with two
separately written programs. For unsatisfiability: two separately written proof
checkers, such as drat-trim and a formally verified one; the competition names
cake_lpr among its verified checkers [3]. Checking a proof can take as long as
solving, and proofs can be very large. The 14 formulas are fixed by hash in the
competition's files [2].

**Known.** In the 2024 Main Track, 347 of 400 formulas were answered by some solver
within 5000 seconds (168 satisfiable, 179 unsatisfiable) and 53 by none [1][2]. Of
the 53, the Parallel and Cloud tracks answered 39: 11 satisfiable, 28 unsatisfiable
with no proof required [2][3]. The other 14 are six independent-set,
four scheduling, two parity, one Tseitin and one binary-tree formula [2]. In the 2026
competition one of them, two-trees-1023v, is listed as verified satisfiable for two
solver entries, without the assignment; another, mdp-36-10-unsat, timed out for all
33 solvers [4]. Per-formula results for 2025 were not found.

**Posed by.** New here as a census. The SAT Competition organisers publish the
formulas and per-formula results [1][2], and put two of the 14 back into the 2026
Main Track [4]. It belongs because each formula is a named target on which every
2024 solver failed.

**Why it matters.** Each such formula is a concrete instance on which a new solving
idea can be shown to work where every competing solver failed; SAT solvers carry much
of hardware and software verification.

**Status.** Open as of 2026-12-17. Searched: "SAT Competition 2025 main track unsolved
instances number no solver solved proceedings"; "SAT Competition 2025 results
instances unsolved by all solvers main track 400 benchmarks virtual best solver".
Read: the 2024 tables in "detailed_results.zip" and the 2026 file "scores.csv".
Nearest result: one of the 14 listed as verified satisfiable in 2026 [4].

**Sources.**
1. SAT Competition 2024. Results page, branch main, read 2026-12-17. https://raw.githubusercontent.com/satcompetition/2024/main/results.html (seen: page)
2. SAT Competition 2024. Per-formula results of the four tracks, `downloads/detailed_results.zip`; names and families of the formulas are in `downloads/meta.csv`. Branch main, read 2026-12-17. https://raw.githubusercontent.com/satcompetition/2024/main/downloads/detailed_results.zip (seen: page)
3. SAT Competition 2024. Tracks page; the proof checkers are on `output.html` in the same folder. Branch main, read 2026-12-17. https://raw.githubusercontent.com/satcompetition/2024/main/tracks.html (seen: page)
4. SAT Competition 2026. Main Track results per solver and formula, `downloads/scores.csv`, branch main, read 2026-12-17. https://raw.githubusercontent.com/satcompetition/2026/main/downloads/scores.csv (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "SAT Competition 2024 benchmark instances unsolved by every solver later solved satisfying assignment proof": nothing newer found. Sources: the referee opened and confirmed 4 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-08 · The smallest self-extracting archive of enwik9

`kind: record` `reach: compute` `checker: P` `cost: one decompression run, days on one machine`

**Question.** What is the smallest total size, in bytes, of a compressed file plus the
program that restores from it the 1 GB Wikipedia extract enwik9 exactly, among
entries that keep within the time, memory and disk limits of the Hutter Prize rules
in force when the entry is submitted?

**Counts as an answer.** The end of this record is a proof of a lower bound equal to
the best total; none is expected. Partial: an entry that the prize committee confirms
as a new record, that is, one it has reproduced within the limits and whose total is
below every total it had confirmed before. No partial credit for totals reached
outside the resource limits, on other files, or not confirmed by the committee,
whatever their size.

**Checker.** The prize committee decides whether an entry kept the limits and is a
record: it runs the decompressor on hardware of the class the rules name [3]. Anyone
holding the published entry can repeat the check: run it, compare the output with
enwik9 byte for byte, and add the sizes of archive and decompressor. One run takes
days on one machine; the 2024 winner reports 65 hours [5].

**Known.** Reported from search summaries: three 2026 entries were awarded
together on 30 September 2026: cmix-lex, 109,671,639 bytes (26 June);
cmix-obias, 108,521,870 bytes (19 July); and fx2-cmix-transformer, 100,424,672
bytes (24 July), now the standing record [1][6]. A tracker's compression factor
of 9.96 is consistent with that total [2]. The prize's own rules page was not
retrieved, so its reported "about 110MB" is neither confirmed nor refuted [3].
The 2024 winner fx2-cmix totalled 110,793,128 bytes, awarded 8 October 2024,
under a limit of 70000/T hours at Geekbench score T [5]. The fx3-cmix README
reads "Unsubmitted" at 109,607,100 bytes [7].

**Posed by.** Marcus Hutter's prize for compressing human knowledge, with enwik9 as
the test file [3][4]. Sharpened here: a new record is defined by the committee's
confirmation against every earlier confirmed total, not by a figure fixed in this
entry.

**Why it matters.** Lossless compression of a fixed text under fixed resources is a
measure of language modelling that leaves no room for leaked test data.

**Status.** Open as of 2026-12-17. Searched: "Hutter Prize enwik9 current
record bytes 2026"; audit, "Hutter Prize enwik9 record 2026 smallest archive
plus decompressor bytes awarded committee". Read: the fx2-cmix and fx3-cmix
"README.md" files. Nearest result: 100,424,672 bytes, reported as awarded on 30
September 2026 [6]; the audit found no smaller committee-recognised total, and
did not retrieve the prize's own page.

**Sources.**
1. Wikipedia. Hutter Prize, table of winners. https://en.wikipedia.org/wiki/Hutter_Prize (seen: search)
2. Epoch AI. Hutter Prize data page, updated 6 October 2026. https://epoch.ai/data/hutter-prize (seen: search)
3. Hutter. Prize rules. https://www.hutter1.net/prize/hrules.htm (seen: search)
4. Mahoney. About the test data. https://cs.fit.edu/~mmahoney/compression/textdata.html (seen: search)
5. fx2-cmix repository (owner kaitz), README of the entry awarded in October 2024, branch main, read 2026-12-17. https://raw.githubusercontent.com/kaitz/fx2-cmix/main/README.md (seen: page)
6. Hutter Prize mailing list. Write-up of 30 September 2026 reporting the award of the three 2026 entries. https://groups.google.com/g/hutter-prize/c/9XdLqqAw2fo/m/cUThqcWNBAAJ (seen: search)
7. fx3-cmix repository (owner kaitz), README of an entry marked "Unsubmitted", branch main, read 2026-12-17. https://raw.githubusercontent.com/kaitz/fx3-cmix/main/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "Hutter Prize enwik9 record 2026 smallest archive plus decompressor bytes awarded committee": a newer result was reported and the entry was updated (Which source says what, all reported from summaries (no page opened): the Wikipedia winners table lists 100,424,672 bytes for Vladimir Ivanov's fx2-cmix-T, 24 July 2026, EUR 37,300; a note in a public dataset repository (tecunningham/ai-discovery-data PR 43) and a 30 September 2026 write-up circulated on the prize's own hutter-prize mailing list both report that THREE 2026 entries were awarded together on 2026-09-30, cmix-lex (Marcouch and Orav) 109,671,639 bytes dated 26 June, cmix-obias (Freelan) 108,521,870 bytes dated 19 July, and fx2-cmix-transformer 100,424,672 bytes dated 24 July, with the organisers named as Hutter, Mahoney and Bowery and a 30-day public comment period before an award; Epoch AI's page gives a compression factor of 9.96 with 10.06 needed next, which is consistent with 100,424,672. The prize's own rules page at hutter1.net was NOT retrieved by this search, so its reported 'about 110MB' text is neither confirmed nor refuted. I fetched https://raw.githubusercontent.com/kaitz/fx3-cmix/main/README.md directly: fx3-cmix reads 'Unsubmitted', total size (S) 109,607,100 bytes against previous record (L) 110,793,128, so that total is not committee-recognised and is above 100,424,672 in any case. This does not meet the entry's bar (a matching lower-bound proof), but Known should record the three awards of 30 September 2026 rather than resting the 100,424,672 figure on an encyclopedia table; one aggregator additionally reports an unverified record 'falling to 93MB pending', which I would not rely on). Sources: the referee opened and confirmed 1 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-10 · CIFAR-10 accuracy under the standard attack suite, towards 90%

`kind: record` `reach: compute` `checker: P` `cost: hours on one GPU`

**Question.** What is the highest accuracy on the 10,000 CIFAR-10 test images that a
classifier keeps under L-infinity perturbations of radius 8/255, as listed in the
best-known column of the RobustBench leaderboard, which starts from the standard
AutoAttack ensemble and records the lowest figure any accepted attack has reached?

**Counts as an answer.** The end of this record is a listed best-known figure of at
least 90%, where the record holders place both human accuracy on the attacked images
and the plateau of their scaling laws [2].
Partial: any classifier that the leaderboard lists with a best-known figure above
73.71%, whatever its training data, unless the leaderboard marks its AutoAttack
evaluation as potentially unreliable. A higher figure in the AutoAttack column alone
does not count. No partial credit for a figure that a paper reports and the
leaderboard does not list, or for other datasets, radii or norms.

**Checker.** The RobustBench library loads the model and runs standard AutoAttack at
radius 8/255 on the test set: hours on one GPU for the largest models. The
maintainers decide what is listed. They accept only models with non-zero input
gradients, a deterministic forward pass and no optimisation loop, and they record
external attacks that go lower in the column "Best known robust accuracy" [1][3][4].
Anyone can rerun the standard attack on models in the public model zoo.

**Known.** 73.71%, by a WideResNet-94-16 of Bartoldson and co-authors with clean
accuracy 93.68%; next are 73.10% and 71.59% [1][4]. The second model scores 75.28%
under AutoAttack alone and 73.10% after a further attack, so the AutoAttack column
already shows a figure above the record [4]. The record holders fit scaling laws that
plateau near 90%, estimate human accuracy on the attacked images at about 90%, and
estimate that reaching it by scale alone would need roughly 10^30 floating-point
operations [2].

**Posed by.** Bartoldson and co-authors, who ask why the CIFAR-10 problem is unsolved
and call for new algorithms and architectures rather than scale [2]; the leaderboard
is the field's standing record [3]. Sharpened here: the 90% end, the best-known
column as the measure, and the rule on flagged models.

**Why it matters.** If a ten-class toy dataset cannot be defended, defences for large
models are in doubt; a jump above the scaling-law curve would show a new idea rather
than more compute.

**Status.** Open as of 2026-12-17. Searched: "RobustBench CIFAR-10 Linf 8/255
leaderboard top robust accuracy AutoAttack 2026". Read: the leaderboard table in the
repository's "README.md" and the website's source page "cifar10/Linf.html". Nearest
result: 73.71%, an entry of 2024 [4].

**Sources.**
1. RobustBench repository README, CIFAR-10 Linf leaderboard table, branch master, read 2026-12-17. https://raw.githubusercontent.com/RobustBench/robustbench/master/README.md (seen: page)
2. Bartoldson, Diffenderfer, Parasyris, Kailkhura. Adversarial Robustness Limits via Scaling-Law and Human-Alignment Studies. ICML 2024, version 2. arXiv:2404.09349 (seen: page)
3. Croce, Andriushchenko, Sehwag, Debenedetti, Flammarion, Chiang, Mittal, Hein. RobustBench: a standardized adversarial robustness benchmark. Version 3, 2021. arXiv:2010.09670 (seen: page)
4. RobustBench website source, CIFAR-10 Linf leaderboard page with both accuracy columns, branch master, read 2026-12-17. https://raw.githubusercontent.com/RobustBench/robustbench.github.io/master/cifar10/Linf.html (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "RobustBench CIFAR-10 Linf 8/255 best known robust accuracy leaderboard top entry 2026": nothing newer found. Sources: the referee opened and confirmed 4 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-11 · Fastest training to 3.28 validation loss on eight H100 GPUs

`kind: record` `reach: compute` `checker: P` `cost: minutes on 8 rented H100 GPUs per run`

**Question.** What is the shortest wall-clock time in which a program trains a neural
network on 8 NVIDIA H100 GPUs to a mean cross-entropy loss of at most 3.28 on the
FineWeb validation set, under the rules of the modded-nanogpt speedrun as written in
its repository when the run is accepted?

**Counts as an answer.** The end of this record is a proof that no program within the
rules beats the best listed time; none is expected. Partial: each row that the
maintainers add to the "World record history" table of the repository's README under
a new record number; the latest on 2026-12-17 is record 92, at 0.665 minutes. A
re-timing of an earlier record, listed under its old number, does not count. The
table is the test: a run not in it earns no partial credit, whatever its logs show.
No partial credit for other hardware, other loss targets, or the repository's other
tracks.

**Checker.** The maintainers decide what enters the table, from pull requests with
run logs. On 2026-12-17 the rules ask for unchanged data pipelines, a mean validation
loss of at most 3.28 shown with p < 0.01 (waived for pure systems speedups), no extra
compiler flags, and a time below the prior record on the same hardware; they may also
refuse a change that hurts readability [1]. Official times use 8 rented H100 GPUs.
Anyone can rerun the script: minutes per run.

**Known.** 0.665 minutes: record 92, of 30 August 2026, which lists a sampled softmax,
8-bit floating point in the MLP, a hashed n-gram table of 84.6 million rows and a new
optimizer stack; record 91, of 6 August 2026, was 1.126 minutes [1]. The notes of
record 92 report 18 runs with mean validation loss 3.27731 [3]. The baseline of May
2024 took 45 minutes, and the last record of 2025 was 1.894 minutes [1]; a tracker
gives 114 seconds for the end of 2025 [2]. The table also holds two re-timings of
record 21 under its old number [1].

**Posed by.** Keller Jordan and the contributors to modded-nanogpt, who keep the
rules and the record table [1]. Sharpened here: a new record is a row under a new
record number, because the table also holds re-timings of old records; the
maintainers' discretion is stated.

**Why it matters.** Each record is a reproducible claim about what speeds up the
training of language models, tested on equal terms; few such claims in the field are.

**Status.** Open as of 2026-12-17. Searched: "modded-nanogpt speedrun world record
3.28 validation loss 8xH100 current record minutes 2026". Read: the record table and
the rules in the repository's "README.md"; the notes of record 92. Nearest result:
record 92 [1].

**Sources.**
1. Jordan and contributors. modded-nanogpt README, rules and world record history, branch master, read 2026-12-17. https://raw.githubusercontent.com/KellerJordan/modded-nanogpt/master/README.md (seen: page)
2. Epoch AI. NanoGPT speedrun record time, updated 6 October 2026. https://epoch.ai/data/nanogpt-speedrun-record-time (seen: search)
3. The same repository, notes of record 92, branch master, read 2026-12-17. https://raw.githubusercontent.com/KellerJordan/modded-nanogpt/master/records/track_1_short/2026-08-30_ANVIL2/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "modded-nanogpt speedrun new world record 2026 faster than 0.665 minutes 8xH100 3.28 validation loss": nothing newer found. Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## CODE-12 · A perfect score on ARC-AGI-3 inside the competition's limits

`kind: predict` `reach: compute` `checker: S` `cost: one Kaggle submission, scored by the organisers`

**Question.** Is there a program that, entered in the ARC-AGI-3 track of the ARC Prize
competition on Kaggle (the 2026 edition or a later one) and run there offline on the
competition's hardware, scores 100% on the hidden ARC-AGI-3 game set under the
Relative Human Action Efficiency score in force in that edition?

**Counts as an answer.** Yes: the ARC Prize Foundation publishes a score of 100% on
the hidden set for a submission and confirms it eligible for prize money, which
requires open-source release. No: cannot be shown. Partial: an eligible submission
whose published hidden-set score is above every hidden-set score published for an
eligible submission before it. Scores on the public or semi-private sets,
self-reported scores on the community leaderboard, and scores of systems that call a
model over the internet count for nothing, whatever their value.

**Checker.** The Foundation's scoring on Kaggle: the submitted notebook is rerun with
internet access off and the agent plays the hidden games [2]. As documented on
2026-12-17, each completed level scores the squared ratio of a human baseline action
count (the upper median of first-time players) to the agent's, capped at 1.15; a
game's score weights levels by their number; the total is the mean over games [3].
The hidden set is not public, so only the organisers can run it.

**Known.** At launch in March 2026 frontier systems scored below 1% on the
semi-private set; the designers report that people solve every environment, and the
fully private set has 55 [1]. On 14 April 2026 the scoring changed: the human
baseline moved from the second-best of ten testers to the upper median, and the level
cap from 1.0 to 1.15 [3]. The 2026 rules are reported to set the grand prize at 100%
and to carry it over if unclaimed [4]. A secondary report of December 2026 results
gives 72.56% as the top private score, with the grand prize unclaimed [5].

**Posed by.** The ARC Prize Foundation, through the rules of its 2026 competition [4]
and its statement that beating ARC-AGI-3 means matching human action efficiency
across all private environments [1]. Sharpened here: scores outside the competition's
limits are excluded, and the scoring version is tied to the edition.

**Why it matters.** It tests whether a program can learn unfamiliar interactive tasks
with as few actions as untrained people, at a fixed and modest compute budget.

**Status.** Open as of 2026-12-17. Searched: "ARC-AGI-3 competition 2026 results top
score December 2026"; "ARC-AGI-3 grand prize threshold score required rules Kaggle
2026 unclaimed". Read: the scoring pages of the "arcprize/docs" repository. Nearest
result: 72.56%, from a secondary report; the official announcement was not seen [5].

**Sources.**
1. ARC Prize Foundation. ARC-AGI-3: A New Challenge for Frontier Agentic Intelligence. March 2026. arXiv:2603.24621 (seen: page)
2. ARC Prize Foundation. ARC-AGI-3 documentation, page on the ARC Prize 2026 Kaggle competition, branch main, read 2026-12-17. https://raw.githubusercontent.com/arcprize/docs/main/arc-prize-2026.mdx (seen: page)
3. The same documentation, scoring methodology; the change of 14 April 2026 is in `changelog.mdx` in the same folder. Branch main, read 2026-12-17. https://raw.githubusercontent.com/arcprize/docs/main/methodology.mdx (seen: page)
4. ARC Prize. ARC-AGI-3 competition, 2026. https://arcprize.org/competitions/2026/arc-agi-3 (seen: search)
5. Let's Data Science. Report on the ARC Prize 2026 results. https://letsdatascience.com/blog/four-teams-cracked-arc-agi-2-offline-last-year-best-24 (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "ARC-AGI-3 Kaggle 2026 final leaderboard top private set score grand prize unclaimed": nothing newer found. Sources: the referee opened and confirmed 3 of 5. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.
