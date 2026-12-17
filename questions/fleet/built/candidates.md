# Machines, structures and systems: candidate questions (round one)

## BUILT-01 · Fewest gates in a circuit for the AES S-box

`kind: record` `reach: compute` `checker: P` `cost: seconds on a laptop`

**Question.** What is the smallest number of gates in a Boolean circuit that computes
the 8-bit AES S-box of FIPS 197 on all 256 inputs, when every gate is a two-input AND,
XOR or XNOR whose inputs are input bits or outputs of earlier gates, and any signal
may feed any number of later gates?

**Counts as an answer.** The end of this record is a circuit together with a
program-checkable proof that no circuit in this basis has fewer gates; none is expected
soon. Partial: any circuit of at most 112 gates in this basis that matches the FIPS 197
table on all 256 inputs. No partial credit for circuits that use other gate types
(NAND, NOR, OR, multiplexers, gates with three inputs), or for smaller chip area or
depth without a lower count in this basis.

**Checker.** A short script evaluates the circuit, written as a straight-line program,
on the 256 inputs, compares the outputs with the S-box table printed in FIPS 197, and
counts the lines. Seconds on a laptop. A claimed optimality proof would go to a proof
assistant or a SAT proof checker.

**Known.** 113 gates. Logic-minimisation heuristics of Boyar and Peralta took
Canright's 120-gate circuit to 115, then 114, then 113 gates [1][2]. A 2018 paper on
implementation records still names the 113-gate circuit as the smallest by gate count
[1]. Later records lowered silicon area or delay with other cell types, not this count
[1][3].

**Posed by.** Boyar and Peralta presented their circuit as the smallest known by gate
count [2]; NIST's circuit complexity project keeps such circuits public [4]. Sharpened
here: the gate basis, the exhaustive test and the bar of 112 gates.

**Why it matters.** The S-box is the only nonlinear step of AES; its gate count sets
the cost of AES in small chips and in masked and multi-party implementations.

**Status.** Open as of 2026-12-17. Searched: "smallest known AES S-box circuit gate
count record Boyar Peralta 113 gates newer result"; "AES S-box fewer than 113 gates new
smallest circuit SAT 2024 2025". Nearest result: nothing below 113 gates found; the
newest papers found date from 2018 and 2019 and target area or delay [1][3].

**Sources.**
1. Reyhani-Masoleh, Taha, Ashmawy. Smashing the Implementation Records of AES S-box. IACR Transactions on Cryptographic Hardware and Embedded Systems, 2018. https://tches.iacr.org/index.php/TCHES/article/view/884 (seen: search)
2. Boyar, Peralta. A new combinational logic minimization technique with applications to cryptology. IACR ePrint 2009/191. https://eprint.iacr.org/2009/191 (seen: search)
3. Maximov, Ekdahl. IACR ePrint 2019/802, on smaller and faster AES S-box circuits. https://eprint.iacr.org/2019/802 (seen: search)
4. NIST. Circuit Complexity Project, repository README. https://raw.githubusercontent.com/usnistgov/Circuits/master/README.md (seen: page)

## BUILT-02 · Fewest six-input lookup tables for the EPFL Sine circuit

`kind: record` `reach: compute` `checker: P` `cost: minutes on a laptop per claim`

**Question.** What is the smallest number of six-input lookup tables (LUT-6) in a
network that is combinationally equivalent to the Sine circuit (24 inputs, 25 outputs)
of the EPFL Combinational Benchmark Suite, with no limit on the number of levels?

**Counts as an answer.** The end of this record is a network together with a
program-checkable proof that no equivalent network has fewer LUT-6; none is expected.
Partial: any network of at most 993 LUT-6, given in BLIF format, that passes
combinational equivalence checking against the suite's original Sine circuit. No
partial credit for fewer levels without fewer lookup tables, or for lookup tables with
more than six inputs.

**Checker.** The suite's maintainers run combinational equivalence checking on each
submission and publish the circuits that pass, with the author's name [2]. Anyone can
repeat the check with the open-source ABC tool in minutes on a laptop.

**Known.** 994 LUT-6 at 115 levels, by F.-X. Reichl and F. Slivovsky with SAT-based
exact synthesis of subcircuits, in the maintainers' 2026 table of best results [1]. The
original circuit maps to 1,458 LUT-6 at 42 levels with ABC's standard mapping command
[2]. The same two authors hold 14 of the 20 size records for the suite's arithmetic
and control circuits in that table [1].

**Posed by.** The maintainers of the EPFL suite, which opened in 2015; they track the
best LUT-6 results and collect submissions each year before the International Workshop
on Logic Synthesis [2]. Sharpened here: one circuit, one measure and the bar of 993.

**Why it matters.** Logic synthesis tools for programmable chips are compared on this
suite, and each record has come with a method that others can reuse.

**Status.** Open as of 2026-12-17. Searched: "EPFL combinational benchmark suite best
results smallest LUT-6 count records 2025 2026"; then read the repository table "Best
LUT-6 Implementations - 2026" directly. Nearest result: 994 LUT-6 [1]; the 2027
submission cycle has not closed [2].

**Sources.**
1. EPFL benchmarks repository. Best LUT-6 Implementations - 2026. https://raw.githubusercontent.com/lsils/benchmarks/master/best_results/README.md (seen: page)
2. EPFL benchmarks repository. The EPFL Combinational Benchmark Suite, README. https://raw.githubusercontent.com/lsils/benchmarks/master/README.md (seen: page)

## BUILT-03 · A learned macro placer ahead of annealing on open testcases

`kind: exists` `reach: compute` `checker: P` `cost: days of compute per testcase`

**Question.** Is there a reinforcement-learning macro placer, with code, training data
and weights public, whose placements have lower routed wirelength than both the
simulated-annealing and the human-expert placements in the MacroPlacement repository
on all six of its Ariane, BlackParrot and MemPool Group testcases in the NanGate45 and
ASAP7 enablements, under the evaluation flow of the 2026 assessment?

**Counts as an answer.** Yes: the placer's code, training set, weights and six
placements are published, and a party other than its authors runs the stated flow and
finds lower routed wirelength than the best simulated-annealing and human-expert
placements held in the repository on the date of the claim, on all six testcases
(annealing alone where no human placement is held). No: cannot be shown; the question
stays open until a yes. Partial: the same against simulated annealing alone on all
six. No partial credit for wins on proxy cost only, or on designs that are not
public.

**Checker.** The flow scripts and all baseline placements are public in the repository
[2]; a third party re-runs them. The place-and-route tool that the 2026 assessment
used is commercial, so the re-run needs a licence; one testcase takes hours to days of
compute.

**Known.** The 2026 assessment fine-tuned Circuit Training from Google's August 2024
AlphaChip checkpoint and also trained it from scratch. Across nine cases (three
designs, three technologies) simulated annealing gave shorter routed wirelength than
fine-tuned AlphaChip in seven and lower proxy cost in six; AlphaChip had the better
timing (total negative slack) in six; human placements led on the two larger designs
in five of six cases [1]. The 2021 Nature paper had reported results superior to
annealing, on data and code that are not fully available [1].

**Posed by.** Cheng, Kahng and co-authors: "It remains an open research question
whether classical metaheuristic methods will continue to stay ahead of data-hungry
AI/ML methods such as RL" [1]. Sharpened here: six named testcases, one measure, and
public artifacts.

**Why it matters.** Chip design teams deciding whether to adopt learned placement, and
both sides of a dispute over the 2021 Nature result, need a comparison that others can
re-run.

**Status.** Open as of 2026-12-17. Searched: "updated assessment reinforcement learning
macro placement AlphaChip Kahng 2025 pre-trained checkpoint results simulated
annealing"; then read "An Updated Assessment of Reinforcement Learning for Macro
Placement" (version of 10 March 2026) directly. Nearest result: annealing and human
placements remain ahead of AlphaChip [1].

**Sources.**
1. Cheng, Kahng, Kundu, Wang, Wang. An Updated Assessment of Reinforcement Learning for Macro Placement. arXiv:2302.11014, version 3, 10 March 2026. (seen: page)
2. TILOS AI Institute. MacroPlacement repository, README. https://raw.githubusercontent.com/TILOS-AI-Institute/MacroPlacement/main/README.md (seen: page)

## BUILT-04 · Proof that a Linux-class RISC-V core matches the Sail model

`kind: exists` `reach: compute` `checker: P` `cost: days on a server to replay the proof`

**Question.** Is there a machine-checked proof, with no bound on the length of
execution, that the register-transfer-level design of an open-source 64-bit RISC-V
processor with supervisor mode and page-based virtual memory, one that boots Linux,
always produces the same stream of interactions with memory as the Sail RISC-V model
started in the same state?

**Counts as an answer.** Yes: design, properties and proof scripts are public; the
proof covers every instruction the core implements, with traps, interrupts and address
translation; no part of the design is replaced by an assumption about its behaviour;
and someone other than the authors replays it in a named tool. No: cannot be shown; a
design bug found on the way is not a no. Partial: such a proof for a core of this
class with one stated part left out, such as floating point or address translation.

**Checker.** Replaying the proof scripts in the named formal tool, hours to days on a
server, plus a qualified reader's check, in hours, that the proved property is the one
stated and that no assumption hides part of the design.

**Known.** For CHERIoT-Ibex, a 32-bit core with a three-stage pipeline and no virtual
memory, a 2025 proof in the Jasper tool shows that the design always produces the
stream of memory interactions specified in Sail, and adds liveness [1]. A 2021 study
of the 64-bit CHERI-Flute core against Sail covered the instruction set only in part
[2]. An open-source tool reports equivalence checks for the arithmetic unit of the
64-bit CVA6 core and bounded checks of the whole core [3].

**Posed by.** Partly new here. The CHERIoT-Ibex verifiers offer their method as a
route to comprehensive assurance and note that proofs for larger commercial cores give
weaker guarantees [1]. Sharpened here: the class of core, the reference model and the
no-bound rule.

**Why it matters.** Verified operating-system kernels and compilers assume that the
processor obeys its specification; builders of high-assurance systems need that
assumption discharged for a core that runs Linux.

**Status.** Open as of 2026-12-17. Searched: "formal verification RISC-V processor
against Sail specification Linux-capable 64-bit core complete proof CVA6 2025 2026";
then read "Comprehensive Formal Verification of Observational Correctness for the
CHERIoT-Ibex Processor" directly. Nearest result: a full proof for a 32-bit core
without virtual memory [1].

**Sources.**
1. Ploix, Armstrong, Melham, Lin, Wang, Courtney. Comprehensive Formal Verification of Observational Correctness for the CHERIoT-Ibex Processor. arXiv:2502.04738, 2025. (seen: page)
2. Gao, Melham. Study of the CHERI-Flute processor against the Sail CHERI-RISC-V specification. FMCAD 2021. https://cs.ox.ac.uk/tom.melham/pub/Gao-2021-EFV.pdf (seen: search)
3. rvsail, project documentation. https://docs.rs/crate/rvsail/latest (seen: search)

## BUILT-05 · Decoding the distance-7 surface-code data below 0.140% per cycle

`kind: predict` `reach: compute` `checker: P` `cost: hours on one machine to re-score`

**Question.** On the distance-7 surface-code memory data of Google's 2024
below-threshold experiment (Zenodo record 13273331), can a decoder fitted on the
even-numbered shots and scored on the odd-numbered shots, and the reverse, reach a
mean logical error per cycle below 0.140%?

**Counts as an answer.** Yes: the decoder's code and its prediction for every scored
shot are published; the logical error per cycle, computed by the fit described in the
experiment's supplement over both bases, is below 0.140% on the held-out halves; and a
second party reproduces the figure by running the code. Fitting may also use
simulated data and the calibration data in the record. No: cannot be shown; the
question stays open until a yes. No partial credit: a decoder fitted on shots it is
scored on does not count, nor does a result on simulated data.

**Checker.** Anyone can download the dataset, run the published decoder on the
held-out shots and recompute the fit; hours on one machine. That the decoder never saw
the scored shots is checked from its training code and logs by a qualified reader.

**Known.** Google's neural-network decoder reached (1.43 ± 0.03) × 10^-3 per cycle at
distance 7, against (1.71 ± 0.03) × 10^-3 for the Libra decoder, with an even/odd
split of the experimental shots for fine-tuning and testing [1]. On the 2023 Sycamore
data a decoder of the same kind gave 2.748 ± 0.015% at distance 5, ahead of a
tensor-network decoder at 2.915 ± 0.016% [2].

**Posed by.** New here as a fixed-data contest. The experiment's authors published the
data and compared three decoders on it [1]. The bar is their best value, 0.143%, minus
its stated uncertainty of 0.003%. It belongs because anyone with a computer can
attempt it.

**Why it matters.** Each gain in decoder accuracy lowers the number of physical qubits
a fault-tolerant machine needs; a fixed public dataset makes decoders comparable.

**Status.** Open as of 2026-12-17. Searched: "logical qubit error rate per cycle record
2026 surface code distance below threshold one in a million"; then read "Quantum error
correction below the surface code threshold" directly. A decoder-specific search could
not be run. Nearest result: 0.143% ± 0.003% [1].

**Sources.**
1. Google Quantum AI and Collaborators. Quantum error correction below the surface code threshold. arXiv:2408.13687, 2024; data at doi:10.5281/zenodo.13273331. (seen: page)
2. Bausch, Senior, Heras and co-authors. Learning to Decode the Surface Code with a Recurrent, Transformer-Based Neural Network. arXiv:2310.05900, 2023. (seen: page)

## BUILT-06 · A logical qubit with at most one error per million cycles

`kind: exists` `reach: lab` `checker: L` `cost: one device, weeks; re-decoding in days`

**Question.** Has a logical qubit, encoded in a code that corrects both bit-flip and
phase-flip errors, been held through repeated cycles of error correction with a
measured logical error per cycle at or below 10^-6, averaged over both logical bases,
with no shots discarded?

**Counts as an answer.** Yes: a memory experiment on hardware whose logical error per
cycle has a 95% upper confidence bound at or below 10^-6, with raw syndrome data
published so that others can decode it again. No: cannot be shown; the question stays
open until a yes. Partial: a new lowest logical error per cycle, below 1.43 × 10^-3,
under the same rules. No partial credit for repetition codes, for schemes in which the
code corrects one error type and the hardware only suppresses the other, for
simulations, or for runs that discard shots after seeing syndromes.

**Checker.** Another group decodes the published shots again and recomputes the fit of
logical error against cycle count, in days. Full confirmation is the same measurement
repeated on a second device or in a second laboratory.

**Known.** Google's 101-qubit distance-7 surface code: 0.143% ± 0.003% per cycle,
falling by a factor of 2.14 ± 0.02 for each step of two in distance; the authors
estimate that 10^-6 would need distance 27 and 1,457 physical qubits at those
component error rates [1]. Repetition codes on the same hardware went far below 10^-6
and showed a floor near 10^-10 from correlated error bursts [1]. A later Google
demonstration of dynamic surface codes reported a factor of 2.15 from distance 3 to 5
[2].

**Posed by.** Google Quantum AI gives a long-lived logical qubit with less than one
error per million cycles as its next milestone [2]. Sharpened here: both error types,
no discarded shots, the confidence bound and published data.

**Why it matters.** Useful algorithms need logical error rates far below 10^-6; this
is the first rung at which a logical qubit outlasts a million operations.

**Status.** Open as of 2026-12-17. Searched: "logical qubit error rate per cycle record
2026 surface code distance below threshold one in a million"; then read "Quantum error
correction below the surface code threshold" directly. Nearest result: 0.143% per
cycle for a full code; 10^-6 appears only as a goal or in simulation [1][2].

**Sources.**
1. Google Quantum AI and Collaborators. Quantum error correction below the surface code threshold. arXiv:2408.13687, 2024. (seen: page)
2. Google Research blog. Dynamic surface codes open new avenues for quantum error correction. https://research.google/blog/dynamic-surface-codes-open-new-avenues-for-quantum-error-correction/ (seen: search)

## BUILT-07 · One hundred household tasks in the BEHAVIOR-1K simulator

`kind: record` `reach: compute` `checker: P` `cost: machine-weeks per full evaluation`

**Question.** What is the highest q-score that one submission can reach across all 100
household tasks of the 2026 BEHAVIOR Challenge in the BEHAVIOR-1K simulator, measured
with the official evaluator on the organisers' private test instances under that
challenge's protocol?

**Counts as an answer.** The end of this record is a q-score of 1.0: every goal
predicate satisfied in every scored episode of every task. Partial: any score above
the top private-test score on the official final leaderboard of the 2026 challenge,
confirmed by the organisers, or by a third party running the official evaluator on
instances drawn after the submission was frozen. No partial credit for scores on a
subset of the tasks, on the public instances only, or by means that the challenge
rules do not allow.

**Checker.** The organisers re-evaluate top submissions on private test instances with
the official evaluator [1]. The simulator and evaluator are public, so anyone can
score a policy on public instances. The 2025 evaluation of 50 tasks, 500 episodes,
took about 10 days on one machine [2]; the 2026 set is twice as large.

**Known.** The 2026 challenge has 100 tasks with 200 teleoperated demonstrations each;
an episode scores 1 if all goal predicates hold and otherwise the fraction satisfied,
under a time limit of 1.5 times the mean demonstration length [1]. The ninth-placed
entry reports 0.446 on public instances with 27.3% full successes; its learned policy
alone scores 0.392, and 0.371 on the 50 tasks carried over from 2025, where the 2025
winner had 0.260 [1][2]. Eight entries ranked higher; their scores were not confirmed
here.

**Posed by.** The organisers of the BEHAVIOR Challenge at Stanford, run at NeurIPS
2025 with 50 tasks and again in 2026 with 100 [1][3]. Sharpened here: the 2026 task
set and protocol are frozen as the yardstick, and the end point is stated.

**Why it matters.** Builders of household robots use it to measure long-horizon
manipulation before hardware trials; a fixed simulator lets anyone test a policy.

**Status.** Open as of 2026-12-17. Searched: "2025 BEHAVIOR Challenge results winner
q-score 50 household tasks"; "BEHAVIOR Challenge 2026 results winning q-score".
Nearest result: a ninth-placed 2026 entry at 0.446 on public instances [1]; the
official 2026 leaderboard could not be opened, so the top score is not recorded here
[3].

**Sources.**
1. Larchenko, Zarin, Nair and co-authors. One Policy for 100 Household Tasks: Our Solution for the 2026 BEHAVIOR Challenge. arXiv:2611.14432, 2026. (seen: page)
2. Larchenko, Zarin, Karnatak. Task adaptation of Vision-Language-Action model: 1st Place Solution for the 2025 BEHAVIOR Challenge. arXiv:2512.06951, 2025. (seen: page)
3. BEHAVIOR Challenge, official leaderboard. https://behavior.stanford.edu/challenge/leaderboard.html (seen: search)

## BUILT-08 · Driverless vehicles against the human rate of fatal crashes

`kind: exists` `reach: campaign` `checker: O` `cost: years of fleet driving; hours to recompute`

**Question.** Is there a rider-only automated driving system, carrying passengers on
public roads with no human driver, whose vehicles are involved in fatal crashes at a
rate per mile below that of human-driven passenger vehicles on the same kinds of road
in the same areas, with a 95% confidence interval that excludes the human rate?

**Counts as an answer.** Yes: for one named system, the count of fatal crashes
involving its vehicles in rider-only operation, whoever was at fault, and its
rider-only mileage give a Poisson 95% interval wholly below a human benchmark built by
a published method from police-reported crashes for the same areas and road types; a
national average alone does not count. No: cannot be shown for all systems; an
interval wholly above the benchmark settles it against that system only.
No partial credit: results for less severe crashes do not count here.

**Checker.** Any analyst can recompute the interval in hours from the operator's
published mileage and from the crash reports that operators must file with the
national road-safety regulator. The inputs rest on years of fleet operation and on
complete reporting, which few can audit.

**Known.** Waymo reports 271.3 million rider-only miles through June 2026, with
serious-injury-or-worse crashes at 0.01 per million miles against a human benchmark of
0.21 [1]. Its researchers put the national rate of passenger vehicles in fatal crashes
on surface streets at 22.3 per billion miles and wrote that hundreds of millions to
billions of miles are needed to detect a difference in fatal crash rates [2]. The
peer-reviewed comparison at 56.7 million miles had few fatal events [3].

**Posed by.** Kalra and Paddock (2016), as cited by Kusano and co-authors, who restate
the statistical requirement [2]. Sharpened here: involvement whoever is at fault, a
benchmark matched by area and road type, and the interval rule.

**Why it matters.** Regulators deciding on permits for driverless services, and the
claim that such vehicles save lives, both rest on this comparison.

**Status.** Open as of 2026-12-17. Searched: "Waymo rider-only miles fatal crash rate
human benchmark statistical significance 2026"; then read "Comparison of Waymo
Rider-Only Crash Data to Human Benchmarks at 7.1 Million Miles" directly. Nearest
result: no source found shows a fatal-crash rate below the human one with statistical
support [1][3].

**Sources.**
1. Waymo. Safety Impact data hub. https://waymo.com/safety/impact/ (seen: search)
2. Kusano, Scanlon, Chen, McMurry, Chen, Gode, Victor. Comparison of Waymo Rider-Only Crash Data to Human Benchmarks at 7.1 Million Miles. arXiv:2312.12675, 2023. (seen: page)
3. Kusano and co-authors. Comparison of Waymo Rider-Only Crash Rates by Crash Type to Human Benchmarks at 56.7 Million Miles. Traffic Injury Prevention, 2025. doi:10.1080/15389588.2025.2499887 (seen: search)

## BUILT-09 · Cryogenic propellant moved between two spacecraft in orbit

`kind: exists` `reach: campaign` `checker: O` `cost: two launches and an agency review`

**Question.** Has cryogenic propellant (liquid oxygen, liquid methane or liquid
hydrogen) been transferred in orbit from the tanks of one spacecraft into the tanks of
a second spacecraft that was launched separately, with the mass that arrived in the
receiving tanks measured and reported?

**Counts as an answer.** Yes: the operator states that propellant flowed between two
separately launched, docked vehicles in orbit and gives the mass received, and a body
independent of the operator with access to the telemetry (for Starship, NASA) confirms
it. No: cannot be shown; the question stays open until a yes. Partial: such vehicles
dock in orbit without a completed transfer, or a transfer is announced without a
stated mass or without that confirmation. No partial credit for transfers between
tanks of one vehicle, for storable propellants such as hydrazine, or for tests on the
ground.

**Checker.** The commissioning agency's milestone review, from tank telemetry of both
vehicles; for Starship this is NASA's review under its lunar lander contract. The
public sees the agency's statement. Few can repeat the test.

**Known.** Not attempted as of 19 November 2026 [1][2]. SpaceX's ship-to-ship
demonstration was planned for March 2025, moved to 2026, and stood at early 2027 on a
NASA schedule shown in October 2026 [1][2]. The plan is two Starships launched three
to four weeks apart that meet in orbit [1]. Starship first reached orbit on its
fourteenth flight, on 28 September 2026 [2][3], and a ship was first caught at the
launch tower on return in November 2026 [3].

**Posed by.** NASA, whose Artemis lunar lander plan depends on refuelling Starship in
orbit and places the demonstration before a crewed landing [1][4]. Sharpened here: two
separately launched vehicles, cryogenic fluids, and a reported mass.

**Why it matters.** Plans to send large payloads and crews beyond low Earth orbit with
reusable vehicles depend on refuelling in orbit.

**Status.** Open as of 2026-12-17. Searched: "Starship ship-to-ship propellant transfer
demonstration status December 2026"; "Starship upper stage ship catch reflight reused
second stage 2026 first reuse of ship". Nearest result: the demonstration is scheduled
for early 2027; no report dated after 19 November 2026 was found [1][2].

**Sources.**
1. Wikipedia. Starship Propellant Transfer Demonstration. https://en.wikipedia.org/wiki/Starship_Propellant_Transfer_Demonstration (seen: search)
2. SpaceNexus. Starship Program Tracker. https://spacenexus.us/starship (seen: search)
3. Wikipedia. List of Starship launches. https://en.wikipedia.org/wiki/List_of_Starship_launches (seen: search)
4. Wikipedia. Starship HLS. https://en.wikipedia.org/wiki/Starship_HLS (seen: search)

## BUILT-10 · An orbital launch on which every stage had flown before

`kind: exists` `reach: campaign` `checker: O` `cost: one launch; public tracking confirms orbit`

**Question.** Has a launch vehicle reached Earth orbit on a flight in which every
propellant tank used during the ascent belonged to a stage whose tank structure had
already flown on an earlier launch?

**Counts as an answer.** Yes: the operator names the earlier flight of each stage, and
independent tracking confirms that the upper stage or its payload completed at least
one orbit. Replaced engines, heat-shield tiles or other parts do not disqualify a
stage; a new propellant tank does. No: cannot be shown; the question stays open until
a yes. Partial: an upper stage that has returned from orbit flies again, with a new
first stage or without reaching orbit. No partial credit for vehicles that discard a
tank on every flight.

**Checker.** Public launch records, the operator's serial numbers for each stage, and
independent orbit tracking, within days of the flight. Few can repeat the flight
itself.

**Known.** SpaceX had caught its Super Heavy booster at the launch tower three times
before it first caught a Starship upper stage, Ship 42, on 14 November 2026, after
about 22.5 hours in orbit on the fifteenth flight; that flight's booster was lost
[1][2]. The sources found report no reflight of a recovered ship; in August 2026 the
company's chief executive placed the first one at the end of 2026 or early 2027 [3].

**Posed by.** SpaceX, which plans to catch both stages at the launch tower for
inspection, refurbishment and reflight [2]. Sharpened here: one launch, every tank
structure previously flown, orbit reached.

**Why it matters.** Launch cost per kilogram depends on reusing the whole vehicle;
satellite builders and space agencies plan around it.

**Status.** Open as of 2026-12-17. Searched: "Starship upper stage ship catch reflight
reused second stage 2026 first reuse of ship"; "Starship ship-to-ship propellant
transfer demonstration status December 2026". Nearest result: first ship catch on 14
November 2026, reflight not yet reported [1][2].

**Sources.**
1. Wikipedia. List of Starship launches. https://en.wikipedia.org/wiki/List_of_Starship_launches (seen: search)
2. Intnews. Starship Recovery: SpaceX Catches the Ship With Its Tower. https://intnews.it/en/starship-recovery/ (seen: search)
3. Teslarati. Report on the timeline given for the first Starship catch attempt and reflight. https://www.teslarati.com/elon-musk-spacex-starship-catch-timeline/ (seen: search)

## BUILT-11 · The X-59's sonic thump against its 75 PLdB design target

`kind: value` `reach: campaign` `checker: O` `cost: a flight campaign over microphone arrays`

**Question.** Does the mean perceived level of the sonic thump measured on the ground
under the flight track of NASA's X-59 aircraft, in steady level flight at the
condition NASA designates as its design cruise (about Mach 1.4), lie at or below its
design target of 75 PLdB?

**Counts as an answer.** Yes: NASA publishes ground measurements from its acoustic
validation flights that give a mean perceived level under the track at that cruise
condition with a 95% interval wholly at or below 75 PLdB. No: such an interval wholly
above 75 PLdB. Partial: a published mean whose interval straddles 75 PLdB, or
measurements only at other speeds or away from the track. No partial credit for
predictions from simulation or wind-tunnel tests.

**Checker.** NASA's acoustic validation phase: arrays of ground microphones under the
flight path, with perceived level computed from the recorded pressure signatures.
Outside groups can recompute the metric from released signatures in hours; only NASA
can repeat the flights.

**Known.** The 75 PLdB figure is a design target derived from computational fluid
dynamics and wind-tunnel data; one report expects thumps of about 70 to 87 PLdB across
conditions [1][2]. The aircraft first flew supersonically in June 2026 and has reached
Mach 1.4 [1][3]. The reports found say that NASA had released no confirmed PLdB
readings, that chase-aircraft booms masked the X-59's sound on early flights, and that
NASA aimed to finish acoustic validation by the end of 2026 [1][2].

**Posed by.** NASA's Quesst mission, which built the X-59 to test whether supersonic
flight over land can be made quiet enough to permit [3]. Sharpened here: the cruise
condition, the under-track mean and the interval rule against the target.

**Why it matters.** Aviation regulators need measured loudness, and later community
response data, to replace the ban on supersonic flight over land with a noise limit.

**Status.** Open as of 2026-12-17. Searched: "X-59 supersonic flight acoustic
validation perceived level 75 PLdB measured results 2026"; a second query, "NASA X-59
phase 2 acoustic validation results sonic thump measured decibels December 2026",
could not be run. Nearest result: supersonic flights in June 2026 and no published
ground measurement [1][2].

**Sources.**
1. Aeronautics Magazine. NASA X-59 Flight Test Breaks Mach 1.4. https://aeronauticsmagazine.com/news/nasas-x-59-hits-mach-1-4-in-key-step-toward-quiet-supersonic-flight (seen: search)
2. Simple Flying. NASA's X-59 Quiet Supersonic Jet Completes Early Tests: What's Next? https://simpleflying.com/nasa-x-59-supersonic-jet-completes-early-tests-next/ (seen: search)
3. Wikipedia. Lockheed Martin X-59 Quesst. https://en.wikipedia.org/wiki/Lockheed_Martin_X-59_Quesst (seen: search)

## BUILT-12 · Human-powered flight over a marathon distance in one hour

`kind: exists` `reach: lab` `checker: O` `cost: one observed flight; official ratification`

**Question.** Has an aircraft powered only by the muscles of its crew flown the course
of the Royal Aeronautical Society's Kremer International Marathon Competition, a
marathon distance of about 26 miles, in one hour or less under that competition's
rules?

**Counts as an answer.** Yes: the Royal Aeronautical Society ratifies a flight as
meeting the rules of the competition. No: cannot be shown; the question stays open
until a yes. Partial: an officially observed human-powered flight over the full
marathon distance at a higher average speed than any such flight before it. No partial
credit for flights that use stored energy, a tow, or any power other than the crew's
muscles during the flight.

**Checker.** Official observers appointed under the competition rules time the flight
over the surveyed course, and the Society ratifies the result. One flying day once an
aircraft exists; the rules are a public text.

**Known.** Kremer prizes were won for the first figure-of-eight flight in 1977, for
the Channel crossing in 1979 and for a speed course in 1984 [1]. The marathon prize
and a prize for a sporting aircraft are described as unclaimed in the sources found,
together worth about £150,000 [1][2]. In 2013 the team that won the Sikorsky prize for
a human-powered helicopter named the Kremer marathon as one of two human-powered
challenges still to be won [3].

**Posed by.** The Royal Aeronautical Society, which administers the Kremer prizes [1].
Sharpened here: nothing in the task; the entry restates the prize rule as a question
and names the ratifying body as checker.

**Why it matters.** Designers of ultra-light structures and low-speed wings treat it
as the standing test of speed with endurance in human-powered flight.

**Status.** Open as of 2026-12-17. Searched: "Kremer International Marathon
Competition human-powered aircraft prize still unclaimed 26 miles one hour"; a second
query, "Royal Aeronautical Society Human Powered Flight Group Kremer marathon prize
2026 status", could not be run. Nearest result: the sources found, none recent, call
the prize unclaimed [1][3].

**Sources.**
1. Wikipedia. Kremer prize. https://en.wikipedia.org/wiki/Kremer_prize (seen: search)
2. Kitplanes. Alternative Energies. https://www.kitplanes.com/alternative-energies-19/ (seen: search)
3. Dezeen. Human-powered helicopter wins Sikorsky Prize. 2013. https://www.dezeen.com/2013/07/15/human-powered-helicopter-wins-sikorsky-prize/ (seen: search)

## BUILT-13 · Optical fibre with loss at or below 0.01 dB per kilometre

`kind: record` `reach: lab` `checker: L` `cost: one fibre draw; days to re-measure`

**Question.** What is the lowest attenuation at a wavelength of 1550 nm of an optical
fibre at least 15 km long, measured by the cutback method and confirmed by optical
time-domain reflectometry?

**Counts as an answer.** The end of this record is a measured loss at or below
0.01 dB/km, the level that the record holders say may be achievable. Partial: any
measured loss below 0.091 dB/km at 1550 nm on one fibre of at least 15 km, the length
of the record fibre, with repeated cutbacks and reflectometry agreeing within their
stated confidence levels. No partial credit for shorter fibres, for modelled values,
or for loss at other wavelengths.

**Checker.** Cutback and bi-directional reflectometry are routine fibre measurements;
a second laboratory given the fibre can repeat them in days. The record measurement
used four separate cutbacks and reflectometry on a 15 km fibre [1].

**Known.** 0.091 dB/km at 1550 nm, staying below 0.2 dB/km over 66 THz, in a
hollow-core fibre with nested glass tubes from Microsoft Azure Fiber and the
University of Southampton, against about 0.14 dB/km for silica fibre [1][2]. On an
earlier, shorter fibre three methods gave 0.055 to 0.11 dB/km, which the authors took
as a sign that longer fibres are needed for accuracy [1]. Their model predicts 0.033
and 0.018 dB/km for core diameters of 40 and 50 micrometres [1]. A 2026 modelling
preprint puts an optimised design near 0.04 dB/km [3].

**Posed by.** Petrovich, Numkam Fokoua and co-authors, who write that losses "towards
the 0.01 dB/km level might be realistically achievable" in stiffer fibres with larger
glass and coating diameters [1]. Sharpened here: the wavelength, the minimum length
and the two measurement methods.

**Why it matters.** Lower loss means fewer amplifiers on long-distance and undersea
links; network operators and cable builders plan spans around this figure.

**Status.** Open as of 2026-12-17. Searched: "hollow-core fibre attenuation record
below 0.08 dB/km 2026 DNANF"; an earlier query, "hollow-core fibre lowest loss record
dB/km 2026", could not be run. Nearest result: no measured loss below 0.091 dB/km on a
long fibre; lower figures are models or short-fibre averages [2][3].

**Sources.**
1. Petrovich, Numkam Fokoua, Chen and co-authors. First broadband optical fibre with an attenuation lower than 0.1 decibel per kilometre. arXiv:2503.21467, 2025. (seen: page)
2. The same work as published in Nature Photonics, 2025; University of Southampton repository copy. https://eprints.soton.ac.uk/504565/2/s41566-025-01747-5.pdf (seen: search)
3. Saber, Jiang. Beyond Silica Assumptions: Optical Network Design in the Hollow-Core Era. arXiv:2607.06877, 2026. (seen: page)
