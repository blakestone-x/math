# Candidates: software, computing systems and machine learning

Round one, written 2026-12-17. Twelve entries. Where a Status paragraph says that the
search budget ran out or that no web search was possible, the artifact itself
(repository file, leaderboard table) was read instead and a referee should search.

## CODE-01 · Memory safety of the node module of Rust's BTreeMap

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool approved in the verify-rust-std
repository, that every public function containing unsafe code in the module
`alloc::collections::btree::node` of the Rust standard library is free of the four
undefined behaviours listed in that repository's Challenge 4, with no bound on
recursion depth or loop count?

**Counts as an answer.** Yes: a solution merged into model-checking/verify-rust-std
whose proofs pass in the repository's CI, cover all such functions, are unbounded for
the recursive and looping functions the challenge names, and after which the
challenge file reads Resolved. No: cannot be shown; an undefined behaviour found
through the safe interface is a bug report, not an answer. Partial: merged proofs for
some of the functions; bounded proofs of the recursive ones; or a complete proof by a
tool not yet approved there.

**Checker.** The repository's CI reruns the proofs with the approved tools (Kani,
ESBMC, VeriFast, Flux, KMIR, RAPx) on its copy of the library [2]; a review committee
checks that the contracts say what the challenge asks [3]. Hours of machine time,
days of reading.

**Known.** The challenge opened on 2024-07-01 with a reward of 10,000 USD and its
file reads Open [1]. Of the 31 challenges in the book, 10 read Resolved and 21 Open
on the day of writing; Challenge 5, on the linked list, another pointer-based
recursive structure, is Resolved [2]. A survey of the effort dated October 2025 lists
no progress on Challenge 4; its table classes the challenge as not needing unbounded
proofs, whereas the challenge text demands them for the recursive and looping
functions [1][4].

**Posed by.** The Rust standard library verification effort, Challenge 4, tracking
issue 77 [1]. Sharpened here: the acceptance procedure is named as the test, and a
proof by an unapproved tool is ruled partial.

**Why it matters.** BTreeMap is used throughout Rust software; its node module is
dense with raw-pointer code, and a proof removes a class of memory errors from every
program that uses it.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge BTreeMap node OR smallsort OR Arc resolved 2026" (one query; the budget ran out); also
read the challenge file at branch main, which shows "Status: Open". Nearest result: a
survey of October 2025 that lists no progress on this challenge [4].

**Sources.**
1. Rust standard library verification book. Challenge 4: Memory safety of BTreeMap's btree::node module. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0004-btree-node.md (seen: page)
2. The same book, table of contents with the 31 challenges; the status line of each challenge file was read. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/SUMMARY.md (seen: page)
3. The same book, general rules and solution requirements. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)

## CODE-02 · A proof that the small-sort routines of Rust's library sort

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool approved in the verify-rust-std
repository, that the three `small_sort` implementations in the module
`core::slice::sort::shared::smallsort` of the Rust standard library leave their slice
ordered and a permutation of its input, without undefined behaviour, for slices of
every valid length?

**Counts as an answer.** Yes: a solution to Challenge 8 merged into
model-checking/verify-rust-std whose contracts state both properties (ordered under
the comparison; a permutation of the input), whose proofs pass in the repository's CI
for arbitrary length, and which also proves the seven listed functions free of the
listed undefined behaviours. No: cannot be shown; a counterexample input is a bug
report. Partial: the memory-safety half alone; ordering without the permutation
property; or proofs for bounded lengths only.

**Checker.** The repository's CI reruns the proofs with its approved tools; a review
committee reads the contracts [3]. A reader can confirm in an hour that the merged
contracts state ordering and permutation. Hours of machine time.

**Known.** The challenge opened on 2024-08-17 with a reward of 10,000 USD and its
file reads Open [1]. It asks first for absence of undefined behaviour in seven public
functions and then for contracts showing that three of them "actually sort the
slices", for all slices of arbitrary valid length [1]. A survey of October 2025
records partial progress with Kani, a bounded model checker, and counts this among
the two challenges that require functional correctness [4].

**Posed by.** The Rust standard library verification effort, Challenge 8, tracking
issue 56 [1]. Sharpened here: "actually sort" is read as ordered and a permutation of
the input, and a merged solution lacking either is ruled partial.

**Why it matters.** These routines are the base case of every sort call in Rust
programs; a functional proof of hand-optimised sorting code would be a model for
verifying performance-critical library code.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge BTreeMap node OR smallsort OR Arc resolved 2026" (one query; the budget ran out); also
read the challenge file at branch main, which shows "Status: Open". Nearest result:
partial progress with a bounded model checker, reported in October 2025 [4].

**Sources.**
1. Rust standard library verification book. Challenge 8: Contracts for SmallSort. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0008-smallsort.md (seen: page)
2. The same book, table of contents with the 31 challenges; the status line of each challenge file was read. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/SUMMARY.md (seen: page)
3. The same book, general rules and solution requirements. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)

## CODE-03 · Safety of Rust's atomically reference-counted pointer, with races

`kind: exists` `reach: compute` `checker: P` `cost: one CI run, hours; committee review, days`

**Question.** Is there an automated proof, by a tool approved in the verify-rust-std
repository, that the twelve public unsafe functions of `Arc` and `Weak` in
`alloc::sync` named in that repository's Challenge 27 satisfy stated safety contracts,
and that at least 75% of the challenge's listed safe functions with unsafe bodies are
free of the listed undefined behaviours, data races included?

**Counts as an answer.** Yes: a solution merged into model-checking/verify-rust-std
that meets both conditions with proofs passing in the repository's CI, after which
the challenge file reads Resolved. As the challenge allows, proofs may be limited to
primitive element types and to the standard library's own allocators. No: cannot be
shown. Partial: merged contracts and proofs for the twelve unsafe functions only; or
proofs of the safe functions that leave out data races; or a complete proof by a tool
not yet approved there.

**Checker.** The repository's CI reruns the proofs with its approved tools; a review
committee checks the contracts against the challenge text [3]. Hours of machine time,
days of reading.

**Known.** The challenge opened on 2025-06-01 with a reward of 10,000 USD and its
file reads Open [1]. Its text says a solution must in part prove absence of data
races in methods that use atomic types, and names this as a main difficulty shared
with Challenge 7 on atomic types, which has read Open since 2024-10-30 [1][2]. A
survey of October 2025 lists no progress on Challenge 27 and marks it as concurrent,
with VeriFast as the suggested tool [4].

**Posed by.** The Rust standard library verification effort, Challenge 27, tracking
issue 383 [1]. Sharpened here: a proof that omits data races, and a proof by an
unapproved tool, are both ruled partial.

**Why it matters.** `Arc` is how Rust programs share data between threads; an error
in its counting frees memory still in use, in any program, however carefully written.

**Status.** Open as of 2026-12-17. Searched: "verify-rust-std challenge BTreeMap node OR smallsort OR Arc resolved 2026" (one query; the budget ran out); also
read the challenge file at branch main, which shows "Status: Open" and an unfilled
"Solution" field. Nearest result: a survey of October 2025 that lists no progress [4].

**Sources.**
1. Rust standard library verification book. Challenge 27: Verify atomically reference-counted Cell implementation. Branch main, read 2026-12-17. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0027-arc.md (seen: page)
2. The same book. Challenge 7: Safety of Methods for Atomic Types and Atomic Intrinsics. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/challenges/0007-atomic-types.md (seen: page)
3. The same book, general rules and solution requirements. https://raw.githubusercontent.com/model-checking/verify-rust-std/main/doc/src/general-rules.md (seen: page)
4. Le Blanc, Lam. Lessons Learned So Far From a Community Effort to Verify the Rust Standard Library (work-in-progress). Version 3, October 2025. arXiv:2510.01072 (seen: page)

## CODE-04 · A functional-correctness proof for multicore seL4

`kind: exists` `reach: compute` `checker: P` `cost: rebuilding the proof in Isabelle, hours to days`

**Question.** Is there a proof, checked by Isabelle/HOL, that the C code of the seL4
microkernel built in its symmetric multiprocessing configuration, in which two or
more cores share one kernel image and its state under the kernel lock, refines the
kernel's abstract specification on at least one architecture that seL4 supports?

**Counts as an answer.** Yes: public proof sources that build in Isabelle/HOL without
`sorry` against a tagged seL4 release, with a top-level theorem of refinement from
the abstract specification to the C code for a configuration of at least two cores
sharing kernel state, interleaving between cores modelled. The hardware memory model
must be stated; sequential consistency is accepted. No: cannot be shown. Partial: a
proof for a multikernel configuration whose cores share no kernel state; or a proof
that stops at the design-level specification; or one covering the lock alone.

**Checker.** Isabelle/HOL rebuilds the proof session from the public sources, hours to
days on a large workstation. A reader then checks in about a day that the top-level
statement, the kernel build configuration and any added axioms are as required.

**Known.** The proof repository builds proofs for five architecture settings [2]; a
2026 lecture describes the kernel as verified for uniprocessor only [6]. The project's
proofs page names multicore SMP as an unverified configuration in which defects have
been found [1]. The kernel's lock algorithm has a rely/guarantee verification under weak memory
models [3]. A 2024 roadmap talk names kernel-to-kernel concurrency as the main
difficulty [4].

**Posed by.** The seL4 developers: a Trustworthy Systems project to complete multicore
verification is described as on hold while seeking funding [5]. Sharpened here: the
configuration, the theorem required, the memory-model rule, and the ruling that a
multikernel proof is partial.

**Why it matters.** Nearly all current hardware is multicore; users of seL4 must now
choose between the proof and the extra cores.

**Status.** Open as of 2026-12-17. Searched: "seL4 multicore verification proof status
2026 functional correctness SMP"; "seL4 Summit 2026 multicore verification Proofcraft
progress multicore proof roadmap". Nearest result: the mixed-criticality
configuration proved on RISC-V; no SMP proof announced [7].

**Sources.**
1. seL4 Foundation. seL4 Proofs. https://sel4.systems/Verification/proofs.html (seen: search)
2. seL4 project. README of the proof repository l4v, branch master, read 2026-12-17. https://raw.githubusercontent.com/seL4/l4v/master/README.md (seen: page)
3. Colvin, Hayes, Heiner, Höfner, Meinicke, Su. Practical Rely/Guarantee Verification of an Efficient Lock for seL4 on Multicore Architectures. 2024. arXiv:2407.20559 (seen: page)
4. Multikernel roadmap. Slides, seL4 Summit 2024. https://sel4.systems/Summit/2024/slides/multikernel-roadmap.pdf (seen: search)
5. Trustworthy Systems. Multicore seL4 Verification, project page in the archive of old projects. https://trustworthy.systems/projects/OLD/multicore-sel4 (seen: search)
6. TU Dresden operating systems group. Lecture slides on seL4, summer term 2026. https://os.inf.tu-dresden.de/Studium/MkK//SS2026/sel4.pdf (seen: search)
7. seL4 Foundation. News. https://www.sel4.systems/news/ (seen: search)

## CODE-05 · All 100 projects of CRUST-bench translated from C to safe Rust

`kind: record` `reach: compute` `checker: P` `cost: build and test 100 projects, hours on one machine`

**Question.** What is the largest number of the 100 C projects of CRUST-bench (dataset
version 1.0.0) that one fully automatic system translates into Rust that follows the
benchmark's given interface, builds, passes every provided test, and contains no
`unsafe` code outside the provided test files?

**Counts as an answer.** The end of this record is 100 of 100. A claim counts when
the system and its 100 outputs are public, the outputs were produced by one system
with no human edits, and the benchmark's build and tests pass on a clean machine. The
system may use the provided tests while it translates. Partial: any count above 48
under the same conditions. No partial credit for results on a subset of the projects,
for function-level success rates, or for outputs that use `unsafe`.

**Checker.** `cargo build` and `cargo test` on each output with the benchmark's
interfaces and tests, and a text search for `unsafe` outside the test files: hours on
one machine. That the run was automatic is checked by rerunning the published system,
at the price of its model calls.

**Known.** The benchmark's authors report that their best configuration, OpenAI's o3
with repair from compiler errors and from test failures, passes the tests on 48 of
the 100 projects, and 19 in a single shot [1]. Later systems report on subsets: one
on 24 of the projects [3], one at function level on 50 [4]. The repository's README
carries no newer leaderboard [2].

**Posed by.** Khatry and co-authors, who built the benchmark and state that 48%
leaves room for future systems [1]. Sharpened here: one system for all 100, the
explicit test for `unsafe`, and the rule that outputs be public.

**Why it matters.** Owners of legacy C code want it moved to a memory-safe language;
a translator whose output passes real project tests in safe Rust is the missing tool.

**Status.** Open as of 2026-12-17. Searched: "CRUST-bench C to safe Rust transpilation
benchmark best success rate 2026" (one query; the budget ran out); also read the
repository's "README.md". Nearest result: 48 of 100 [1].

**Sources.**
1. Khatry, Zhang, Pan, Wang, Chen, Durrett, Dillig. CRUST-Bench: A Comprehensive Benchmark for C-to-safe-Rust Transpilation. COLM 2025, version 3. arXiv:2504.15254 (seen: page)
2. CRUST-bench repository README, dataset version 1.0.0, branch main, read 2026-12-17. https://raw.githubusercontent.com/anirudhkhatry/CRUST-bench/main/README.md (seen: page)
3. ORBIT: Guided Agentic Orchestration for Autonomous C-to-Rust Transpilation. 2026. arXiv:2604.12048 (seen: search)
4. SACTOR: LLM-Driven Correct and Idiomatic C to Rust Translation with Static Analysis and FFI-Based Verification. arXiv:2503.12511 (seen: search)

## CODE-06 · The 53 formulas no solver settled at SAT Competition 2024

`kind: census` `reach: compute` `checker: P` `cost: seconds per assignment; hours per proof check`

**Question.** For each of the Main Track benchmark formulas of SAT Competition 2024
that no participating solver solved within the 5000-second limit (53 of the 400, by
the published results table), is the formula satisfiable or unsatisfiable?

**Counts as an answer.** The full list: for each of the 53, either a satisfying
assignment or a proof of unsatisfiability in a format for which an independent proof
checker exists (DRAT, LRAT, or another format the competition accepts). Partial: each
formula settled in this way. A solver's report of UNSAT without a checked proof does
not count. A formula settled by anyone, with any solver and any amount of time,
counts once its witness is public.

**Checker.** For an assignment: substitute and evaluate the clauses, seconds. For
unsatisfiability: an independent proof checker, such as drat-trim or a formally
verified LRAT checker; checking can take as long as solving and proofs can be very
large.

**Known.** The 2024 results table gives the virtual best solver 347 formulas solved,
168 satisfiable and 179 unsatisfiable, and the best single solver, kissat-sc2024, 306
[1]. The benchmark suite had 400 instances [2], which leaves 53. The time limit was
5000 seconds [3]. In 2025 the best single solver solved 327 of that year's 400 [2].
Which of the 53 have been settled since, in the 2025 competition or elsewhere, was not
established in this run.

**Posed by.** The SAT Competition organisers, who publish the benchmark set and the
results each year and offer a choice of proof checkers in the Main Track [3][4].
Sharpened here: the unsolved set as a census with a checkable witness on both sides.

**Why it matters.** Each such formula is a concrete instance on which a new solving
idea can be shown to work where every competing solver failed; SAT solvers carry much
of hardware and software verification.

**Status.** Open as of 2026-12-17. Searched: "SAT Competition 2025 main track unsolved
instances number no solver solved proceedings"; "SAT Competition 2025 results
instances unsolved by all solvers main track 400 benchmarks virtual best solver".
Nearest result: per-solver counts for 2025 only, so the 2024 table was read from the
competition's repository [1].

**Sources.**
1. SAT Competition 2024. Results page, branch main, read 2026-12-17. https://raw.githubusercontent.com/satcompetition/2024/main/results.html (seen: page)
2. Yu, Liang, Ho, Ren. Autonomous Code Evolution Meets NP-Completeness. 2025. arXiv:2509.07367 (seen: page)
3. SAT Competition 2024. Tracks page, branch main. https://raw.githubusercontent.com/satcompetition/2024/main/tracks.html (seen: page)
4. SAT Competition 2024. Index page, with the benchmark downloads. https://raw.githubusercontent.com/satcompetition/2024/main/index.html (seen: page)

## CODE-07 · The AES S-box with fewer than 32 AND gates

`kind: exists` `reach: compute` `checker: P` `cost: seconds on a laptop`

**Question.** Is there a Boolean circuit built only from two-input AND, XOR and XNOR
gates and NOT gates that computes the 8-bit S-box of the Advanced Encryption Standard
(FIPS 197) on all 256 inputs and uses at most 31 AND gates?

**Counts as an answer.** Yes: the circuit as a gate list whose eight outputs equal
the S-box table of FIPS 197 on all 256 inputs; XOR, XNOR and NOT gates are not
limited. No: a proof that every such circuit needs at least 32 AND gates, in a form a
program can check, such as an exhaustive search with a checkable certificate.
Partial: a program-checkable lower bound on the number of AND gates that exceeds
every bound published before it. No partial credit for a circuit with 32 AND gates
and fewer gates in total.

**Checker.** A script of a few lines evaluates the gate list on the 256 inputs,
compares with the table and counts AND gates: seconds. A lower-bound proof is checked
by the checker for its format, for a SAT-based search a DRAT or LRAT checker, which
may take days.

**Known.** The best circuit listed by NIST has 113 gates, 32 of them AND and 81 XOR
or XNOR; its nonlinear part is three multiplications in GF(16) at 9 AND gates each
and one inversion in GF(16) at 5, and that inversion is known to be optimal [1]. A
circuit with 32 AND gates dates from 2009 [2]. NIST notes that finding AND-optimal
circuits is intractable by known techniques for most functions of more than 6 inputs
[1]. Quantum compilation work takes 32 as given [3].

**Posed by.** The NIST Circuit Complexity project, which asks whether the AES S-box
can be implemented with fewer than 32 nonlinear gates [1]. Sharpened here: the gate
basis, the table that defines correctness, and the form of a negative answer.

**Why it matters.** AND gates set the cost of AES in masked hardware, multi-party
computation, homomorphic encryption and fault-tolerant quantum circuits; one gate
fewer is saved in every S-box of every round.

**Status.** Open as of 2026-12-17. Searched: "AES S-box circuit fewest AND gates 32
multiplicative complexity record gate count"; "AES S-box fewer than 32 AND gates new
circuit 2025 OR 2026 multiplicative complexity lower bound". Nearest result: the
32-AND circuits of 2009 and after; none with fewer found [1][2].

**Sources.**
1. NIST Computer Security Resource Center. Circuit Complexity project. https://csrc.nist.gov/projects/circuit-complexity (seen: search)
2. Boyar, Peralta. IACR ePrint report 2009/191, describing an S-box circuit with 32 AND gates and 115 gates in total. https://eprint.iacr.org/2009/191 (seen: search)
3. Meuli, Soeken, Campbell, Roetteler, De Micheli. The Role of Multiplicative Complexity in Compiling Low T-count Oracle Circuits. 2019. arXiv:1908.01609 (seen: page)

## CODE-08 · The smallest self-extracting archive of enwik9

`kind: record` `reach: compute` `checker: P` `cost: one decompression run on one machine`

**Question.** What is the smallest total size, in bytes, of a compressed file plus the
program that restores from it the 1 GB Wikipedia extract enwik9 exactly, among
entries that keep within the time, memory and disk limits of the Hutter Prize rules?

**Counts as an answer.** The end of this record is a proof of a lower bound equal to
the best total; none is expected. Partial: any entry that the prize committee
confirms as a new record, that is, a total below 100,424,672 bytes reproduced under
the rules. No partial credit for totals reached outside the resource limits, on other
files, or not yet reproduced by the committee.

**Checker.** The prize committee, or anyone holding the published entry: run the
decompressor on hardware of the class the rules name, compare its output with enwik9
byte for byte, add the sizes of archive and decompressor, and confirm the limits were
kept [4]. One run on one machine.

**Known.** 100,424,672 bytes, by Vladimir Ivanov's fx2-cmix-T, listed as awarded on 24
July 2026 [1]. One tracker says progress up to May 2026 totalled 5% over the baseline
and that entries of June and July 2026 tripled it to 15% [2]. A transformer-only
compressor is reported at 105,388,353 bytes on the related Large Text Compression
Benchmark ranking [3].

**Posed by.** Marcus Hutter's prize for compressing human knowledge, with enwik9 as
the test file [4][5]. Sharpened here: nothing in substance; the entry restates the
prize's own measure and names the standing record.

**Why it matters.** Lossless compression of a fixed text under fixed resources is a
measure of language modelling that leaves no room for leaked test data.

**Status.** Open as of 2026-12-17. Searched: "Hutter Prize enwik9 current record bytes
2026" (one query; the budget ran out). Nearest result: the record above [1]; the
prize's own page was reported as still showing "about 110MB", so the figure needs
confirming there.

**Sources.**
1. Wikipedia. Hutter Prize, table of winners. https://en.wikipedia.org/wiki/Hutter_Prize (seen: search)
2. Epoch AI. Hutter Prize data page, updated 6 October 2026. https://epoch.ai/data/hutter-prize (seen: search)
3. Glitchwire. Tufazip compresses 1 GB of Wikipedia to 105 MB using only a transformer. 2026. https://glitchwire.com/news/tufazip-compresses-1-gb-of-wikipedia-to-105-mb-using-only-a-transformer/article.md (seen: search)
4. Hutter. Prize rules. https://www.hutter1.net/prize/hrules.htm (seen: search)
5. Mahoney. About the test data. https://cs.fit.edu/~mmahoney/compression/textdata.html (seen: search)

## CODE-09 · Exact count of attack-proof test images for a public MNIST model

`kind: value` `reach: compute` `checker: P` `cost: seconds per attack image; GPU-days to recheck proofs`

**Question.** On exactly how many of the 10,000 MNIST test images does the
adversarially trained network released as the "secret" model of the MadryLab MNIST
challenge output the correct label for every input that the challenge's
`run_attack.py` accepts as within its bound, each pixel changed by at most 0.3?

**Counts as an answer.** A split of the 10,000 images into (a) images with an input
within the bound that the model misclassifies, each exhibited and accepted by the
challenge's `run_attack.py`, and (b) images certified to have no such input by a
sound and complete verifier whose run can be repeated. Images misclassified without
any change belong to (a); an exhibited input overrides a certificate. The count is
the size of (b). Partial: a larger certified set (b) than any published; or an attack
that brings accuracy below 88.04%. There is no negative side.

**Checker.** Side (a): `run_attack.py` from the challenge repository, seconds. Side
(b): rerun the published verifier configuration, and run a second, independently
written sound verifier on a random sample of at least 100 certified images; the two
must agree. Hours to weeks of GPU time.

**Known.** The lowest accuracy on the challenge's white-box leaderboard is 88.04%
(October 2020), against 89.62% for the first entry with random restarts in 2017, so
at most 8,804 images qualify [1]. The network was trained against an iterative
adversary with the same bound [1][2]. No certified count for this model appears in
the files read.

**Posed by.** Madry and co-authors, who released the model and keep a leaderboard of
the strongest attacks on it [1][2]. New here: the two-sided form, in which
certificates meet the attacks; it belongs because attacks alone have moved the figure
by under two points since 2017.

**Why it matters.** It decides, on one fixed public network, whether adversarial
training gave real protection or only protection against known attacks, and it gives
verifier builders a concrete large target.

**Status.** Open as of 2026-12-17. Searched: no web search was possible for this
entry; read instead the challenge's "README.md", whose latest white-box entry is
dated "Oct 28, 2020". Nearest result: the 88.04% attack [1]. A referee should search
for complete verification of this model.

**Sources.**
1. MadryLab. MNIST Adversarial Examples Challenge, README with both leaderboards, branch master, read 2026-12-17. https://raw.githubusercontent.com/MadryLab/mnist_challenge/master/README.md (seen: page)
2. Madry, Makelov, Schmidt, Tsipras, Vladu. Towards Deep Learning Models Resistant to Adversarial Attacks. Version 4, 2019. arXiv:1706.06083 (seen: page)

## CODE-10 · CIFAR-10 accuracy under the standard attack suite, towards 90%

`kind: record` `reach: compute` `checker: P` `cost: hours on one GPU`

**Question.** What is the highest accuracy on the 10,000 CIFAR-10 test images that a
classifier keeps under the standard AutoAttack ensemble with L-infinity radius 8/255,
as listed on the public leaderboard that standardises this evaluation [1]?

**Counts as an answer.** The end of this record is 90%, the level at which the
current record holders place both their estimate of human accuracy on the attacked
images and the plateau of their scaling laws [2]. Partial: any classifier with public
weights, whatever its training data, that the leaderboard lists above 73.71%. A model that the maintainers flag,
for instance because another attack lowers its accuracy, does not count. No partial
credit for other datasets, radii or norms.

**Checker.** The RobustBench library: load the model and run standard AutoAttack at
radius 8/255 on the test set, hours on one GPU for the largest models. The
maintainers add further attacks where the standard one is in doubt [1][3].

**Known.** 73.71%, by a WideResNet-94-16 of Bartoldson and co-authors with clean
accuracy 93.68%; next are 73.10% and 71.59% [1]. The same authors fit scaling laws in
model size, dataset size and synthetic-data quality that plateau near 90%, estimate
human accuracy on the attacked images at about 90%, and estimate that reaching it by
scale alone would need roughly 10^30 floating-point operations [2].

**Posed by.** Bartoldson and co-authors, who ask why the CIFAR-10 problem is unsolved
and call for more efficient algorithms and architectures rather than scale [2]; the
leaderboard is the field's standing record [3]. Sharpened here: the 90% end and the
rule on flagged models.

**Why it matters.** If a ten-class toy dataset cannot be defended, defences for large
models are in doubt; a jump above the scaling-law curve would show a new idea rather
than more compute.

**Status.** Open as of 2026-12-17. Searched: "RobustBench CIFAR-10 Linf 8/255
leaderboard top robust accuracy AutoAttack 2026" (one query; the budget ran out);
also read the leaderboard table in the repository's "README.md". Nearest result:
73.71%, an entry of 2024 [1].

**Sources.**
1. RobustBench repository README, CIFAR-10 Linf leaderboard table, branch master, read 2026-12-17. https://raw.githubusercontent.com/RobustBench/robustbench/master/README.md (seen: page)
2. Bartoldson, Diffenderfer, Parasyris, Kailkhura. Adversarial Robustness Limits via Scaling-Law and Human-Alignment Studies. ICML 2024, version 2. arXiv:2404.09349 (seen: page)
3. Croce and co-authors. RobustBench: a standardized adversarial robustness benchmark. arXiv:2010.09670 (seen: search)

## CODE-11 · Fastest training to 3.28 validation loss on eight H100 GPUs

`kind: record` `reach: compute` `checker: P` `cost: minutes on 8 rented H100 GPUs per run`

**Question.** What is the shortest wall-clock time in which a program trains a neural
network on 8 NVIDIA H100 GPUs to a mean cross-entropy loss of at most 3.28 on the
FineWeb validation set, under the rules of the modded-nanogpt speedrun as written in
its repository?

**Counts as an answer.** The end of this record cannot be shown: no lower bound on
the time is known. Partial: each run merged into the repository's record table with a
time below 0.665 minutes. The rules it must meet: data pipelines unchanged, enough
run logs to show mean validation loss at most 3.28 at significance p < 0.01, no extra
compiler flags, and a time below the prior record on the same hardware. No partial
credit for other hardware or other loss targets.

**Checker.** Rerun the submitted script on 8 H100 GPUs, as the maintainers do on
rented machines for official records, and read the logged time and validation loss
over enough runs for the significance test [1]. Minutes of GPU time per run, plus
compilation.

**Known.** 0.665 minutes: record 92, of 30 August 2026, which lists a sampled softmax
in the early stages, 8-bit floating point in the MLP, a hashed n-gram table of 84.6
million rows and a new optimizer stack; record 91 was 1.126 minutes [1]. The baseline
of May 2024 took 45 minutes [1]. A tracker gives 114 seconds for the end of 2025 [2].

**Posed by.** Keller Jordan and the contributors to modded-nanogpt, who keep the
rules and the record table [1]. Sharpened here: nothing in substance; acceptance into
the table is named as the test.

**Why it matters.** Each record is a reproducible claim about what speeds up the
training of language models, tested on equal terms; few such claims in the field are.

**Status.** Open as of 2026-12-17. Searched: "modded-nanogpt speedrun world record
3.28 validation loss 8xH100 current record minutes 2026" (one query; the budget ran
out); also read the record table in the repository's "README.md". Nearest result:
record 92 [1].

**Sources.**
1. Jordan and contributors. modded-nanogpt README, rules and world record history, branch master, read 2026-12-17. https://raw.githubusercontent.com/KellerJordan/modded-nanogpt/master/README.md (seen: page)
2. Epoch AI. NanoGPT speedrun record time, updated 6 October 2026. https://epoch.ai/data/nanogpt-speedrun-record-time (seen: search)

## CODE-12 · A perfect score on ARC-AGI-3 inside the competition's limits

`kind: predict` `reach: compute` `checker: P` `cost: one Kaggle submission, scored by the organisers`

**Question.** Is there a program that, run inside the limits of the ARC Prize Kaggle
competition (no internet access, the competition's fixed compute, code released as
open source), scores 100% on the private evaluation set of ARC-AGI-3 under that
benchmark's relative human action efficiency score?

**Counts as an answer.** Yes: a submission that the ARC Prize Foundation scores at
100% on the private set and confirms as eligible for its grand prize. No: cannot be
shown. Partial: an eligible submission that scores above 72.56% on the private set.
Scores obtained outside the competition's limits, or on the public or semi-private
sets, do not count, whatever their value.

**Checker.** The Foundation's scoring on Kaggle: the agent plays the hidden
environments offline; each level's score is the squared ratio of the second-best of
ten human testers' action count to the agent's, capped at 100% and averaged within and
across environments [1]. The private set is not public, so only the organisers can
run it.

**Known.** At launch in March 2026 frontier systems scored below 1%, while the
designers report that people solve every environment [1]. The 2026 rules set the
grand prize at 100% on the evaluation and carry it over if unclaimed [2]. A report of
the December 2026 results gives 72.56% as the top private score and says the grand
prize went unclaimed [3].

**Posed by.** The ARC Prize Foundation, through the written rules of its 2026
competition [2]. Sharpened here: only that scores obtained outside the competition's
limits are excluded.

**Why it matters.** It tests whether a program can learn unfamiliar interactive tasks
with as few actions as untrained people, at a fixed and modest compute budget.

**Status.** Open as of 2026-12-17. Searched: "ARC-AGI-3 competition 2026 results top
score December 2026"; "ARC-AGI-3 grand prize threshold score required rules Kaggle
2026 unclaimed". Nearest result: 72.56%, from a secondary report; the official
announcement was not seen [3].

**Sources.**
1. ARC Prize Foundation. ARC-AGI-3: A New Challenge for Frontier Agentic Intelligence. March 2026. arXiv:2603.24621 (seen: page)
2. ARC Prize. ARC-AGI-3 competition, 2026. https://arcprize.org/competitions/2026/arc-agi-3 (seen: search)
3. Let's Data Science. Report on the ARC Prize 2026 results. https://letsdatascience.com/blog/four-teams-cracked-arc-agi-2-offline-last-year-best-24 (seen: search)
