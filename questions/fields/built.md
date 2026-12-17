# Machines, structures and systems

12 open questions, admitted under [the standard](../STANDARD.md). "Open" means: as far as the recorded searches found on the date given in each entry.

## BUILT-01 · Smallest total gate count in a circuit for the AES S-box

`kind: record` `reach: compute` `checker: P` `cost: seconds on a laptop`

**Question.** What is the smallest total number of gates, counting every AND, XOR and XNOR gate alike, in a Boolean circuit that computes the 8-bit forward S-box of AES (FIPS 197) on all 256 inputs, when every gate has two inputs, each an input bit or the output of an earlier gate, and any signal may feed any number of gates?

**Counts as an answer.** The end of this record is a circuit together with a program-checkable proof that no circuit in this basis has fewer gates; none is expected. Partial: any circuit of at most 112 gates, one fewer than the smallest known, each a two-input AND, XOR or XNOR, that matches the FIPS 197 table on all 256 inputs under a stated bit order. No partial credit for circuits with any other gate (inverters, constants, NAND, NOR, OR, multiplexers), for fewer AND gates or smaller area or depth without a lower total, or for a lower bound short of the best circuit.

**Checker.** A short script evaluates the circuit, written as a straight-line program with one line per gate, on the 256 inputs, compares the outputs with the S-box table printed in FIPS 197, and counts the lines. Seconds on a laptop. A claimed optimality proof would go to a proof assistant or a SAT proof checker.

**Known.** 113 gates. Logic-minimisation heuristics of Boyar and Peralta took Canright's 120-gate circuit to 115, then 114, then 113 gates [1][2]. A 2018 paper on implementation records still names the 113-gate circuit as the smallest by gate count [1]. Later records lowered silicon area or delay with other cell types, not this count [1][3].

**Posed by.** Boyar and Peralta presented their circuit as the smallest known by gate count [2]; NIST's circuit complexity project keeps such circuits public [4]. Sharpened here: the gate basis, the total count as the one measure, the exhaustive test and the bar of 112 gates.

**Why it matters.** The S-box is the only nonlinear step of AES; its gate count sets the cost of AES in small chips. The count of AND gates alone, which matters for masked implementations, is a separate question.

**Status.** Open as of 2026-12-17. Searched: "smallest known AES S-box circuit gate count record Boyar Peralta 113 gates newer result"; "AES S-box fewer than 113 gates new smallest circuit SAT 2024 2025". Nearest result: nothing below 113 gates found; the newest papers found date from 2018 and 2019 and target area or delay [1][3].

**Sources.**
1. Reyhani-Masoleh, Taha, Ashmawy. Smashing the Implementation Records of AES S-box. IACR Transactions on Cryptographic Hardware and Embedded Systems, 2018. https://tches.iacr.org/index.php/TCHES/article/view/884 (seen: search)
2. Boyar, Peralta. A new combinational logic minimization technique with applications to cryptology. IACR ePrint 2009/191. https://eprint.iacr.org/2009/191 (seen: search)
3. Maximov, Ekdahl. IACR ePrint 2019/802, on smaller and faster AES S-box circuits. https://eprint.iacr.org/2019/802 (seen: search)
4. NIST. Circuit Complexity Project, repository README. https://raw.githubusercontent.com/usnistgov/Circuits/master/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "AES S-box circuit fewer than 113 gates AND XOR XNOR total gate count new record": nothing newer found. Sources: the referee opened and confirmed 1 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-02 · Fewest six-input lookup tables for the EPFL Sine circuit

`kind: record` `reach: compute` `checker: P` `cost: minutes on a laptop per claim`

**Question.** What is the smallest number of lookup tables, each with at most six inputs and one output (LUT-6), in a network that is combinationally equivalent to the Sine circuit (24 inputs, 25 outputs; file arithmetic/sin.blif) of the EPFL Combinational Benchmark Suite as it stood on 17 December 2026, with no limit on the number of levels?

**Counts as an answer.** The end of this record is a network together with a program-checkable proof that no equivalent network has fewer LUT-6; none is expected. Partial: any network of at most 993 LUT-6, one fewer than the best in the maintainers' 2026 table, published in BLIF format, that passes combinational equivalence checking against that file. A public file that passes counts whether or not the maintainers have listed it. No partial credit for fewer levels without fewer lookup tables, for lookup tables with more than six inputs, or for a count announced without the network.

**Checker.** Anyone can run combinational equivalence checking of the published BLIF file against arithmetic/sin.blif [3] with the open-source ABC tool and count the tables, in minutes on a laptop. The suite's maintainers also check submissions once a year and publish the circuits that pass, with the author's name [2].

**Known.** 994 LUT-6 at 115 levels, by F.-X. Reichl and F. Slivovsky with SAT-based exact synthesis of subcircuits, in the maintainers' 2026 table of best results [1]. The original circuit maps to 1,458 LUT-6 at 42 levels with ABC's mapping command `if -K 6` [2]. The same two authors hold 14 of the 20 size records for the suite's arithmetic and control circuits in that table [1].

**Posed by.** The maintainers of the EPFL suite, which opened in 2015; they track the best LUT-6 results and collect submissions each year before the International Workshop on Logic Synthesis [2]. Sharpened here: one circuit, one measure, the file pinned by date and hash, and the bar of 993.

**Why it matters.** Logic synthesis tools for programmable chips are compared on this suite, and each record has come with a method that others can reuse.

**Status.** Open as of 2026-12-17. Searched: "EPFL combinational benchmark suite best results smallest LUT-6 count records 2025 2026". Read: the repository table "Best LUT-6 Implementations - 2026" [1]. Nearest result: 994 LUT-6 [1]; results for the 2027 cycle are to be collected before the 2027 workshop [2].

**Sources.**
1. EPFL benchmarks repository. Best LUT-6 Implementations - 2026. https://raw.githubusercontent.com/lsils/benchmarks/master/best_results/README.md (seen: page)
2. EPFL benchmarks repository. The EPFL Combinational Benchmark Suite, README. https://raw.githubusercontent.com/lsils/benchmarks/master/README.md (seen: page)
3. EPFL benchmarks repository. The original Sine circuit, as read on 17 December 2026 (SHA-256 872bf88733e99ca72681c22a18951a59cef99fcaa36e598dcf1fa42e384771a3). https://raw.githubusercontent.com/lsils/benchmarks/master/arithmetic/sin.blif (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "EPFL combinational benchmark sine LUT-6 fewer than 994 lookup tables new best result": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-03 · A learned macro placer ahead of annealing on open testcases

`kind: exists` `reach: compute` `checker: P` `cost: GPU-days per testcase; commercial tool licence`

**Question.** Is there a macro placer, its macro positions chosen by a policy trained by reinforcement learning and its code, training data and weights public, whose placements have lower routed wirelength than both the simulated-annealing and the human-expert placements in Table III of arXiv:2302.11014 version 3 on all six Ariane, BlackParrot and MemPool Group testcases in NanGate45 and ASAP7?

**Counts as an answer.** Yes: the code, training data and weights are public; an independent party produces the six placements from them, runs these through the MacroPlacement repository's Cadence flow (Genus 21.1, Innovus 21.1) and finds routed wirelength below both Table III values on every testcase. No: cannot be shown. Partial: the same, below the simulated-annealing value on all six but not below every human-expert value. No partial credit for results that only the authors have run, for wins on fewer than six testcases or on proxy cost only, for another tool or version, or for placements later adjusted by annealing or by hand.

**Checker.** The flow scripts and the baseline placements are public in the repository [2][3]; a third party re-runs them. The flow uses the commercial tools Cadence Genus 21.1 and Innovus 21.1, so the check needs a licence and is not open to everyone [1]. The 2026 runs of the learned placer took 36 to 113 hours per testcase on eight GPUs, before place and route [1][3].

**Known.** Table III gives routed wirelength in micrometres for annealing and for the human expert: Ariane-NanGate45 3,976,569 and 4,681,178; BlackParrot-NanGate45 28,937,792 and 25,915,520; MemPool-NanGate45 115,229,509 and 107,597,894; Ariane-ASAP7 886,776 and 1,182,350; BlackParrot-ASAP7 7,266,869 and 6,521,501; MemPool-ASAP7 26,898,162 and 24,573,102 [1][3]. AlphaChip fine-tuned from Google's August 2024 checkpoint was longer than annealing on five of the six and longer than the human placement on five [1][3]. With another cell placer inside it reached 26,288,842 on MemPool-ASAP7: below annealing, above the human value [3].

**Posed by.** Cheng, Kahng and co-authors: "It remains an open research question whether classical metaheuristic methods will continue to stay ahead of data-hungry AI/ML methods such as RL" [1]. Sharpened here: six named testcases, twelve fixed numbers to beat, one flow, and a re-run by others.

**Why it matters.** Chip design teams deciding whether to adopt learned placement, and both sides of a dispute over the 2021 Nature result, need a comparison that others can re-run.

**Status.** Open as of 2026-12-17. Searched: "updated assessment reinforcement learning macro placement AlphaChip Kahng 2025 pre-trained checkpoint results simulated annealing". Read: "An Updated Assessment of Reinforcement Learning for Macro Placement", version of 10 March 2026 [1]; the repository's results page of January 2026 [3]. Nearest result: annealing and human placements remain ahead of AlphaChip [1].

**Sources.**
1. Cheng, Kahng, Kundu, Wang, Wang. An Updated Assessment of Reinforcement Learning for Macro Placement. arXiv:2302.11014, version 3, 10 March 2026. (seen: page)
2. TILOS AI Institute. MacroPlacement repository, README. https://raw.githubusercontent.com/TILOS-AI-Institute/MacroPlacement/main/README.md (seen: page)
3. TILOS AI Institute. MacroPlacement repository, results of Circuit Training with DREAMPlace, branch CT-AC-DP. https://raw.githubusercontent.com/TILOS-AI-Institute/MacroPlacement/CT-AC-DP/Docs/CT_AC_DP_Results/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "reinforcement learning macro placement beats simulated annealing and human expert routed wirelength MacroPlacement benchmarks Ariane BlackParrot MemPool independent evaluation 2026": nothing newer found. Sources: the referee opened and confirmed 3 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-04 · Unbounded proof that a Linux-capable RISC-V core matches Sail

`kind: exists` `reach: compute` `checker: P` `cost: days on a server; commercial tool licence likely`

**Question.** Is there a machine-checked proof, with no bound on the length of execution, that the register-transfer-level design of an open-source 64-bit RISC-V processor that boots Linux, with supervisor mode and page-based virtual memory, executes every instruction with the same effect on registers, control registers and memory as a named release of the Sail RISC-V model started in the same state?

**Counts as an answer.** Yes: design, properties and proof scripts are public; the proof covers every instruction the core implements, with traps, interrupts and address translation; the core's translation buffers, page-table walker and caches are inside the proof; assumptions are made only about signals that enter the core from outside; and a party other than the authors replays it in a named tool. No: cannot be shown. Partial: all of that, except that exactly one named unit of the core is replaced by an assumption. No partial credit for bounded proofs, for cores without virtual memory, or for proofs nobody else has replayed.

**Checker.** Replaying the proof scripts in the named formal tool, hours to days on a server. If the tool is commercial, as it was for the nearest result [1], the replay needs a licence and is not open to everyone. A qualified reader then checks, in hours, that the proved property is the one stated, that the reference was generated from the named Sail release, and that every assumption concerns an outside signal.

**Known.** For CHERIoT-Ibex, a 32-bit core with a three-stage pipeline and no virtual memory, a 2025 proof in the commercial Jasper tool shows that the design always produces the stream of memory interactions specified in Sail, and adds liveness; plain Ibex was verified likewise [1]. An earlier study of the 64-bit CHERI-Flute core verified its CHERI instructions only for executions that do not fail [1][2]. The Sail model covers Sv39 paging and can boot Linux [4]. An open-source tool reports equivalence checks for the arithmetic unit of the 64-bit CVA6 core and bounded checks of the whole core [3].

**Posed by.** Partly new here. The CHERIoT-Ibex verifiers hope that their method can be adapted to RISC-V processors in general, and note that verifications of much larger Arm cores obtained only bounded proofs [1]. Sharpened here: the class of core, the reference model, the no-bound rule and what may be assumed.

**Why it matters.** Verified operating-system kernels and compilers assume that the processor obeys its specification; builders of high-assurance systems need that assumption discharged for a core that runs Linux.

**Status.** Open as of 2026-12-17. Searched: "formal verification RISC-V processor against Sail specification Linux-capable 64-bit core complete proof CVA6 2025 2026". Read: "Comprehensive Formal Verification of Observational Correctness for the CHERIoT-Ibex Processor" [1]. Nearest result: a full proof for a 32-bit core without virtual memory [1].

**Sources.**
1. Ploix, Armstrong, Melham, Lin, Wang, Courtney. Comprehensive Formal Verification of Observational Correctness for the CHERIoT-Ibex Processor. arXiv:2502.04738, 2025. (seen: page)
2. Gao, Melham. Study of the CHERI-Flute processor against the Sail CHERI-RISC-V specification. FMCAD 2021. https://cs.ox.ac.uk/tom.melham/pub/Gao-2021-EFV.pdf (seen: search)
3. rvsail, project documentation. https://docs.rs/crate/rvsail/latest (seen: search)
4. RISC-V International. Sail RISC-V model, repository README. https://raw.githubusercontent.com/riscv/sail-riscv/master/README.md (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged low; audit search on 2026-12-17, "unbounded formal proof 64-bit RISC-V core CVA6 OR Rocket OR BOOM against Sail model end-to-end verification virtual memory": nothing newer found. Sources: the referee opened and confirmed 2 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-05 · Decoding the distance-7 surface-code data below 0.140% per cycle

`kind: predict` `reach: compute` `checker: P` `cost: hours on one machine to re-score`

**Question.** On the distance-7 surface-code memory data of Google's 2024 below-threshold experiment (from its 105-qubit processor; Zenodo record 13273331), can a decoder fitted on the even-numbered shots of each data file and scored on the odd-numbered shots, and the reverse, reach a logical error per cycle, averaged over both halves and both bases, below 0.140%?

**Counts as an answer.** Yes: the decoder's code and its prediction for every scored shot are published; the logical error per cycle, by the supplement's fit of ln(1−2p) against cycle count in each basis, averaged over both bases and both held-out halves, is below 0.140% as a point value; and a second party reproduces the figure by running the code. Fitting may use simulated data and any data in the record except the shots being scored. No: cannot be shown. No partial credit: none for a decoder fitted on shots it is scored on, nor for results on simulated data or another dataset.

**Checker.** Anyone can download the dataset, run the published decoder on the held-out shots and recompute the fit; hours on one machine. A qualified reader checks from the training code and logs that the decoder was not fitted on the shots it is scored on. The data have been public since 2024, so the checker cannot rule out choices tuned against the scored halves; the margin below the standing figure is the only guard.

**Known.** Google's neural-network decoder reached (1.43 ± 0.03) × 10^-3 per cycle at distance 7, against (1.71 ± 0.03) × 10^-3 for the Libra matching decoder, with an even/odd split of the experimental shots for fine-tuning and testing [1]. The Zenodo record also holds those decoders' predictions [1]. On the 2023 Sycamore data a decoder of the same kind gave 2.748 ± 0.015% at distance 5, ahead of a tensor-network decoder at 2.915 ± 0.016% [2].

**Posed by.** New here as a fixed-data contest. The experiment's authors published the data, compared decoders on it and named others worth testing [1]. The bar is their best value, 0.143%, minus its stated uncertainty of 0.003%. It belongs because anyone with a computer can attempt it.

**Why it matters.** Each gain in decoder accuracy lowers the number of physical qubits a fault-tolerant machine needs; a fixed public dataset makes decoders comparable.

**Status.** Open as of 2026-12-17. Searched: "logical qubit error rate per cycle record 2026 surface code distance below threshold one in a million". Read: "Quantum error correction below the surface code threshold" [1]. No search for newer decoders on this dataset was run. Nearest result: 0.143% ± 0.003% [1].

**Sources.**
1. Google Quantum AI and Collaborators. Quantum error correction below the surface code threshold. arXiv:2408.13687, 2024; data at doi:10.5281/zenodo.13273331. (seen: page)
2. Bausch, Senior, Heras and co-authors. Learning to Decode the Surface Code with a Recurrent, Transformer-Based Neural Network. arXiv:2310.05900, 2023. (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "decoder results on Google 105-qubit distance-7 surface code experimental dataset logical error per cycle below 0.143% neural decoder": nothing newer found. Sources: the referee opened and confirmed 2 of 2. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-06 · A logical qubit with at most one error per million cycles

`kind: exists` `reach: lab` `checker: L` `cost: one device, weeks; re-decoding in days`

**Question.** Has a logical qubit, encoded in a code that corrects both bit-flip and phase-flip errors, been held through repeated cycles of error correction with a measured logical error per cycle whose 95% upper confidence bound is at or below 10^-6, averaged over both logical bases, with no shots discarded?

**Counts as an answer.** Yes: a memory experiment on hardware; logical error per cycle fitted to the decay over runs of several lengths, in both bases; a 95% upper confidence bound at or below 10^-6; and raw syndrome data published, from which a second group has recomputed that bound. No: cannot be shown. Partial: under the same rules, a logical error per cycle below 1.43 × 10^-3 and below every earlier such result. No partial credit for repetition codes or other codes correcting only one error type, for simulations, for runs that discard shots after seeing syndromes, or for figures nobody else has recomputed.

**Checker.** Another group decodes the published shots again and recomputes the fit of logical error against cycle count, in days. A cycle is one round of syndrome extraction. Full confirmation is the same measurement repeated on a second device or in a second laboratory.

**Known.** Google's 101-qubit distance-7 surface code: 0.143% ± 0.003% per cycle, falling by a factor of 2.14 ± 0.02 for each step of two in distance; the authors estimate that 10^-6 would need distance 27 and 1,457 physical qubits at those component error rates [1]. Repetition codes on the group's 72-qubit processor went far below 10^-6 and showed a floor near 10^-10 from correlated error bursts [1]. A 2026 toric-code memory on neutral atoms fitted 0.56 ± 0.01% per cycle for one error type and about 3% for the other [3].

**Posed by.** Google Quantum AI gives a long-lived logical qubit with less than one error per million cycles as its next milestone [2]. Sharpened here: both error types, no discarded shots, the confidence bound, and published data that a second group has decoded again.

**Why it matters.** Useful algorithms need logical error rates far below 10^-6; this is the first rung at which a logical qubit outlasts a million cycles of correction.

**Status.** Open as of 2026-12-17. Searched: "logical qubit error rate per cycle record 2026 surface code distance below threshold one in a million". Read: "Quantum error correction below the surface code threshold" [1]; "Quantum error correction with the toric code" [3]. Nearest result: 0.143% per cycle for a full code; 10^-6 appears only as a goal or in simulation [1][2].

**Sources.**
1. Google Quantum AI and Collaborators. Quantum error correction below the surface code threshold. arXiv:2408.13687, 2024. (seen: page)
2. Google Research blog. Dynamic surface codes open new avenues for quantum error correction. https://research.google/blog/dynamic-surface-codes-open-new-avenues-for-quantum-error-correction/ (seen: search)
3. Atom Computing and Collaborators. Quantum error correction with the toric code. arXiv:2606.04079, 2026. (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "logical qubit memory experiment lowest logical error per cycle record 2026 below 0.143% without postselection": nothing newer found. Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-08 · Driverless vehicles against the human rate of fatal crashes

`kind: exists` `reach: campaign` `checker: O` `cost: years of fleet driving; hours to recompute`

**Question.** Is there a rider-only automated driving system, carrying passengers on public roads with no human driver, whose vehicles are involved in fatal crashes at a rate per mile below that of human-driven passenger vehicles on the same kinds of road in the same areas, with a 95% confidence interval that excludes the human rate?

**Counts as an answer.** Yes: for one named system, the count of fatal crashes involving its vehicles in rider-only operation, whoever was at fault, and its rider-only mileage, both up to a stated cut-off date, give a two-sided Poisson 95% interval wholly below a human benchmark built by a method published before that date from police-reported crashes for the same areas and road types; a national average alone does not count. No: cannot be shown; if one system's interval lies wholly above the benchmark, the question stays open for other systems. No partial credit: results for less severe crashes do not count here.

**Checker.** Any analyst can recompute the interval in hours from the operator's published mileage and from the crash reports that operators must file with the national road-safety regulator. The inputs rest on years of fleet operation and on complete reporting, which few can audit.

**Known.** Waymo reports 271.3 million rider-only miles through June 2026, with serious-injury-or-worse crashes at 0.01 per million miles against a human benchmark of 0.21 [1]. Its researchers put the national rate of passenger vehicles in fatal crashes on surface streets at 22.3 per billion miles and wrote that hundreds of millions to billions of miles are needed to detect a difference in fatal crash rates [2]. The peer-reviewed comparison at 56.7 million miles had few fatal events [3].

**Posed by.** Kalra and Paddock (2016), as cited by Kusano and co-authors, who restate the statistical requirement [2]. Sharpened here: involvement whoever is at fault, a benchmark matched by area and road type and fixed before the cut-off, and the interval rule.

**Why it matters.** Regulators deciding on permits for driverless services, and the claim that such vehicles save lives, both rest on this comparison.

**Status.** Open as of 2026-12-17. Searched: "Waymo rider-only miles fatal crash rate human benchmark statistical significance 2026". Read: "Comparison of Waymo Rider-Only Crash Data to Human Benchmarks at 7.1 Million Miles" [2]. Nearest result: no source found shows a fatal-crash rate below the human one with statistical support [1][3].

**Sources.**
1. Waymo. Safety Impact data hub. https://waymo.com/safety/impact/ (seen: search)
2. Kusano, Scanlon, Chen, McMurry, Chen, Gode, Victor. Comparison of Waymo Rider-Only Crash Data to Human Benchmarks at 7.1 Million Miles. arXiv:2312.12675, 2023. (seen: page)
3. Kusano and co-authors. Comparison of Waymo Rider-Only Crash Rates by Crash Type to Human Benchmarks at 56.7 Million Miles. Traffic Injury Prevention, 2025. doi:10.1080/15389588.2025.2499887 (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Waymo rider-only fatal crash rate compared with human benchmark confidence interval statistically significant 2026": nothing newer found. Sources: the referee opened and confirmed 1 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-09 · Cryogenic propellant moved between two spacecraft in orbit

`kind: exists` `reach: campaign` `checker: O` `cost: two launches and an agency review`

**Question.** Has cryogenic propellant (liquid oxygen, liquid methane or liquid hydrogen) been transferred in orbit from the tanks of one spacecraft into the tanks of a second spacecraft that was launched separately, with the mass that arrived in the receiving tanks measured and reported?

**Counts as an answer.** Yes: the operator states that propellant flowed between two separately launched, docked vehicles in orbit and gives the mass received, and a body independent of the operator with access to the telemetry, such as the agency that commissioned the test, confirms it. Any mass counts if it is stated. No: cannot be shown. Partial: such vehicles dock in orbit without a completed transfer, or a transfer is announced without a stated mass or without that confirmation. No partial credit for transfers between tanks of one vehicle, for hydrazine or other storable propellants, for other fluids, or for ground tests.

**Checker.** A review of the test by the agency that commissioned it, or by another body independent of the operator, from the tank telemetry of both vehicles; for SpaceX's Starship this is NASA's review under its lunar lander contract. The public sees that body's statement. Few can repeat the test.

**Known.** Not attempted as of 19 November 2026 [1][2]. SpaceX's ship-to-ship demonstration was planned for March 2025, moved to 2026, and stood at early 2027 on a NASA schedule shown in October 2026 [1][2]. The plan is two Starships launched three to four weeks apart that meet in orbit [1]. Starship first reached orbit on its fourteenth flight, on 28 September 2026 [2][3], and a ship was first caught at the launch tower on return in November 2026 [3].

**Posed by.** NASA, whose Artemis lunar lander plan depends on refuelling Starship in orbit and places the demonstration before a crewed landing [1][4]. Sharpened here: two separately launched vehicles, cryogenic fluids, and a reported mass.

**Why it matters.** Plans to send large payloads and crews beyond low Earth orbit with reusable vehicles depend on refuelling in orbit. The hard part is settling, chilling and gauging boiling liquids in weightlessness.

**Status.** Open as of 2026-12-17. Searched: "Starship ship-to-ship propellant transfer demonstration status December 2026"; "Starship upper stage ship catch reflight reused second stage 2026 first reuse of ship". Nearest result: the demonstration is scheduled for early 2027; no report dated after 19 November 2026 was found [1][2].

**Sources.**
1. Wikipedia. Starship Propellant Transfer Demonstration. https://en.wikipedia.org/wiki/Starship_Propellant_Transfer_Demonstration (seen: search)
2. SpaceNexus. Starship Program Tracker. https://spacenexus.us/starship (seen: search)
3. Wikipedia. List of Starship launches. https://en.wikipedia.org/wiki/List_of_Starship_launches (seen: search)
4. Wikipedia. Starship HLS. https://en.wikipedia.org/wiki/Starship_HLS (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "first cryogenic propellant transfer between two spacecraft in orbit ship-to-ship demonstration completed mass transferred": nothing newer found. Sources: the referee opened and confirmed 0 of 4. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-10 · An orbital launch on which every stage had flown before

`kind: exists` `reach: campaign` `checker: O` `cost: one launch; public tracking confirms orbit`

**Question.** Has a launch vehicle reached Earth orbit on a flight in which every propellant tank that fed an engine during the ascent belonged to a stage whose tank structure had already flown, in the same position in the stack, on an earlier launch?

**Counts as an answer.** Yes: the operator names the earlier flight of each stage, and independent tracking confirms that the upper stage or its payload completed at least one orbit. The earlier flight need not have reached orbit; a hop by one stage alone does not count. Replaced engines, heat-shield tiles or other parts do not disqualify a stage; a new propellant tank does. No: cannot be shown. Partial: a flight that meets all of this, except that the first stage is new, or no orbit is completed, or both. No partial credit for vehicles that discard a tank on every flight.

**Checker.** Public launch records, the operator's serial numbers for each stage, and independent orbit tracking, within days of the flight. Few can repeat the flight itself.

**Known.** SpaceX had caught its Super Heavy booster at the launch tower three times before it first caught a Starship upper stage, Ship 42, on 14 November 2026, after about 22.5 hours in orbit on the fifteenth flight; that flight's booster was lost [1][2]. The sources found report no reflight of a recovered ship; in August 2026 the company's chief executive placed the first one at the end of 2026 or early 2027 [3].

**Posed by.** SpaceX, which plans to catch both stages at the launch tower for inspection, refurbishment and reflight [2]. Sharpened here: one launch, every tank structure previously flown in a stacked launch, orbit reached.

**Why it matters.** Launch cost per kilogram depends on reusing the whole vehicle; satellite builders and space agencies plan around it. The hard part is an upper stage that survives re-entry from orbit fit to fly again.

**Status.** Open as of 2026-12-17. Searched: "Starship upper stage ship catch reflight reused second stage 2026 first reuse of ship"; "Starship ship-to-ship propellant transfer demonstration status December 2026". Nearest result: first ship catch on 14 November 2026, reflight not yet reported [1][2].

**Sources.**
1. Wikipedia. List of Starship launches. https://en.wikipedia.org/wiki/List_of_Starship_launches (seen: search)
2. Intnews. Starship Recovery: SpaceX Catches the Ship With Its Tower. https://intnews.it/en/starship-recovery/ (seen: search)
3. Teslarati. Report on the timeline given for the first Starship catch attempt and reflight. https://www.teslarati.com/elon-musk-spacex-starship-catch-timeline/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "first reflight of a recovered orbital upper stage on a reused booster fully reused rocket reaches orbit": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-11 · A supersonic aircraft with a ground thump at or below 75 PLdB

`kind: exists` `reach: campaign` `checker: O` `cost: a flight campaign over microphone arrays`

**Question.** Has a crewed aircraft in steady level flight at Mach 1.4 or faster produced a sonic boom whose mean perceived level, measured on the ground under the flight track, is at or below 75 PLdB, the design target of NASA's X-59?

**Counts as an answer.** Yes: ground measurements under the track, published with the flight conditions, give a mean perceived level for such flight with a 95% confidence interval wholly at or below 75 PLdB. No: cannot be shown; if one aircraft's interval lies wholly above it, the question stays open for other aircraft. Partial: such a published mean at or below 75 PLdB, with no confidence interval or one that reaches above 75 PLdB. No partial credit for predictions from simulation or wind tunnels, for measurements away from the track, in a dive or other manoeuvre, or below Mach 1.4, or for uncrewed vehicles.

**Checker.** Arrays of ground microphones under the flight path, with perceived level computed from the recorded pressure signatures, as planned for the acoustic validation phase of the X-59. Outside groups can recompute the metric from released signatures in hours; only the operator can repeat the flights.

**Known.** The 75 PLdB figure is the X-59's design target, derived from computational fluid dynamics and wind-tunnel data; one report expects thumps of about 70 to 87 PLdB across conditions [1][2]. The aircraft first flew supersonically in June 2026 and has reached Mach 1.4 [1][3]. The reports found say that NASA had released no confirmed PLdB readings, that chase-aircraft booms masked the X-59's sound on early flights, and that NASA aimed to finish acoustic validation by the end of 2026 [1][2].

**Posed by.** NASA's Quesst mission, which built the X-59 to test whether supersonic flight over land can be made quiet enough to permit [3]. Sharpened here: any crewed aircraft counts; the speed (the X-59's cruise), the under-track mean and the interval rule are fixed.

**Why it matters.** Aviation regulators need measured loudness to replace the ban on supersonic flight over land with a noise limit. The hard part is keeping shock waves from merging into one boom on the way down.

**Status.** Open as of 2026-12-17. Searched: "X-59 supersonic flight acoustic validation perceived level 75 PLdB measured results 2026". Not run: "NASA X-59 phase 2 acoustic validation results sonic thump measured decibels December 2026". Nearest result: supersonic flights of the X-59 in June 2026 and no published ground measurement [1][2].

**Sources.**
1. Aeronautics Magazine. NASA X-59 Flight Test Breaks Mach 1.4. https://aeronauticsmagazine.com/news/nasas-x-59-hits-mach-1-4-in-key-step-toward-quiet-supersonic-flight (seen: search)
2. Simple Flying. NASA's X-59 Quiet Supersonic Jet Completes Early Tests: What's Next? https://simpleflying.com/nasa-x-59-supersonic-jet-completes-early-tests-next/ (seen: search)
3. Wikipedia. Lockheed Martin X-59 Quesst. https://en.wikipedia.org/wiki/Lockheed_Martin_X-59_Quesst (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged high; audit search on 2026-12-17, "X-59 acoustic validation results measured sonic thump perceived level PLdB ground microphones": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-12 · Human-powered flight over a marathon distance in one hour

`kind: exists` `reach: lab` `checker: O` `cost: one observed flight; official ratification`

**Question.** Has a human-powered aircraft flown the course of the Royal Aeronautical Society's Kremer International Marathon Competition, a marathon distance of about 26 miles, in one hour or less, under that competition's rules as in force on 17 December 2026?

**Counts as an answer.** Yes: the Royal Aeronautical Society ratifies a flight as meeting the rules of the competition. No: cannot be shown; the question stays open until a yes. No partial credit: a flight that the Society has not ratified does not count, whatever its time, distance or course. Closing the competition without a winner is not an answer.

**Checker.** Official observers appointed under the competition rules time the flight over the surveyed course, and the Society ratifies the result. One flying day once an aircraft exists; the rules are a public text. If the Society has closed the competition, this entry has no checker and is to be withdrawn.

**Known.** Kremer prizes were won for the first figure-of-eight flight in 1977, for the Channel crossing in 1979 and for a speed course in 1984 [1]. The marathon prize and a prize for a sporting aircraft are described as unclaimed in the sources found, together worth about £150,000 [1][2]. In 2013 the team that won the Sikorsky prize for a human-powered helicopter named the Kremer marathon as one of two human-powered challenges still to be won [3].

**Posed by.** The Royal Aeronautical Society, which administers the Kremer prizes [1]. Sharpened here: nothing in the task; the entry restates the prize rule as a question, pins the rules by date and names the ratifying body as checker.

**Why it matters.** Designers of ultra-light structures and low-speed wings treat it as the standing test of speed with endurance in human-powered flight. The hard part is holding high speed for a full hour on muscle power.

**Status.** Open as of 2026-12-17. Searched: "Kremer International Marathon Competition human-powered aircraft prize still unclaimed 26 miles one hour". Not run: "Royal Aeronautical Society Human Powered Flight Group Kremer marathon prize 2026 status". Nearest result: the sources found, none recent, call the prize unclaimed [1][3].

**Sources.**
1. Wikipedia. Kremer prize. https://en.wikipedia.org/wiki/Kremer_prize (seen: search)
2. Kitplanes. Alternative Energies. https://www.kitplanes.com/alternative-energies-19/ (seen: search)
3. Dezeen. Human-powered helicopter wins Sikorsky Prize. 2013. https://www.dezeen.com/2013/07/15/human-powered-helicopter-wins-sikorsky-prize/ (seen: search)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "Kremer International Marathon Competition human-powered aircraft prize status won OR withdrawn OR closed Royal Aeronautical Society": nothing newer found. Sources: the referee opened and confirmed 0 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.

## BUILT-13 · Optical fibre with loss at or below 0.01 dB per kilometre

`kind: record` `reach: lab` `checker: L` `cost: one fibre draw; days to re-measure`

**Question.** What is the lowest attenuation at a wavelength of 1550 nm of an optical fibre at least 15 km long, measured by the cutback method and confirmed by optical time-domain reflectometry?

**Counts as an answer.** The end of this record is a loss at or below 0.01 dB/km, the level that the record holders say may be achievable, measured as set out under Partial. Partial: any measured loss below 0.091 dB/km at 1550 nm on one fibre of at least 15 km, the length of the record fibre, taken as the mean of at least four cutbacks, with the reflectometry value inside the 95% confidence band of the cutbacks. No partial credit for shorter fibres, for modelled values, for loss at other wavelengths, or for a value from one method alone.

**Checker.** Cutback and bi-directional reflectometry are routine fibre measurements; a second laboratory given the fibre can repeat them in days. The record measurement used four separate cutbacks and reflectometry on a 15 km fibre [1].

**Known.** 0.091 dB/km at 1550 nm in a hollow-core fibre with nested glass tubes from Microsoft Azure Fiber and the University of Southampton, against about 0.14 dB/km for silica fibre [1][2]. On an earlier 4.12 km fibre three methods gave 0.055 to 0.11 dB/km, which the authors took as a sign that longer fibres are needed for accuracy [1]. Their model predicts 0.033 and 0.018 dB/km for core diameters of 40 and 50 micrometres [1]. A review preprint of July 2026 still names 0.091 dB/km as the latest record and puts an optimised design near 0.04 dB/km [3].

**Posed by.** Petrovich, Numkam Fokoua and co-authors, who write that losses "towards the 0.01 dB/km level might be realistically achievable" in stiffer fibres with larger glass and coating diameters [1]. Sharpened here: the wavelength, the minimum length and the two measurement methods.

**Why it matters.** Lower loss means fewer amplifiers on long-distance and undersea links; network operators and cable builders plan spans around this figure.

**Status.** Open as of 2026-12-17. Searched: "hollow-core fibre attenuation record below 0.08 dB/km 2026 DNANF". Not run: "hollow-core fibre lowest loss record dB/km 2026". Read: "Beyond Silica Assumptions: Optical Network Design in the Hollow-Core Era" [3]. Nearest result: no measured loss below 0.091 dB/km on a long fibre; lower figures are models or short-fibre values [1][3].

**Sources.**
1. Petrovich, Numkam Fokoua, Chen and co-authors. First broadband optical fibre with an attenuation lower than 0.1 decibel per kilometre. arXiv:2503.21467, 2025. (seen: page)
2. The same work as published in Nature Photonics, 2025; University of Southampton repository copy. https://eprints.soton.ac.uk/504565/2/s41566-025-01747-5.pdf (seen: search)
3. Saber, Jiang. Beyond Silica Assumptions: Optical Network Design in the Hollow-Core Era. arXiv:2607.06877, 2026. (seen: page)

*Vetting.* Referee: revised; risk that an answer already exists judged medium; audit search on 2026-12-17, "hollow-core fibre attenuation record below 0.09 dB/km at 1550 nm measured cutback 2026": nothing newer found. Sources: the referee opened and confirmed 2 of 3. Wording: two blind readers agreed with the referee's key on 5 of 5 test cases.
