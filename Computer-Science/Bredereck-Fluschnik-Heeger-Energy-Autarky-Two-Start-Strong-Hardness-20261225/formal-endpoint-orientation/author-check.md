# Energy Autarky by Scheduling: actual Lean finite reduction author receipt

25 December 2026. Pinned Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2; all nine dependency heads checked against the wrapper. Author independently elaborated the exact source bytes from stdin, EXIT0. Read-only permissions preclude writing a fresh object or running a standalone importer; the root should run the separate exact wrapper before marking public-source reproducibility. No external acceptance asserted.

## Artifacts
- EnergyAutarky.lean exact source: note `Energy-Autarky-Endpoint-Orientation-Lean-PASS-20261225.lean`, 9,920 UTF-8 bytes, SHA-256 e768b7d990dcd33efe051d5c57c0dac2551325945e2f7dbe6a6588f3bd24f390.
- Check.lean exact importer: note `Energy-Autarky-Endpoint-Orientation-Lean-Check-20261225.lean`, 878 UTF-8 bytes, SHA-256 427a4bb25565a472152e74a310c63fe13fdda6c7c8432e5bcbf4d2d959dc6a92.
- build.sh exact wrapper: note `Energy-Autarky-Endpoint-Orientation-Lean-Build-20261225.sh`, 1,642 UTF-8 bytes, SHA-256 497c30c5d57483dd1a3e48403d97e87409f85a63524f07aac4d7918eef6c5ef1. Set ENERGY_AUTARKY_DEPS to the pre-existing pinned package-directory path, LEAN_BIN to the pinned compiler. It checks dependency HEADs, copies exact proof/importer to an empty temp object directory, elaborates proof to EnergyAutarky.olean then standalone Check.lean. Root must verify logs and object after actual execution.

## Exact formal scope
Primary audited prose source: Bredereck–Fluschnik–Heeger Energy Autarky Strong Two Start Two Energies, exact audited manuscript SHA 2b6c0adcbaef5c9ac440fad173548782ae2dd3825400c65127d7b6440b93fa01, Section 2; original source ESA 2026 DOI 10.4230/LIPIcs.ESA.2026.10, §3 and §9. The Lean model has natural slots 1..T, integer releases/deadlines, positive duration, exact rational positive energy, release_pos, deadline_le and existence of a legal start. LegalStart is release≤s and s+length≤deadline+1; load is s≤t and t<s+length, equivalent to the inclusive source interval [s,s+length−1]. Flexibility computed by deadline+2−release−length, avoiding truncation at one-choice jobs.

The declarations one_choice_iff_flexibility, two_choices_iff_flexibility and at_most_two_choices establish precisely the fixed/flexible split for valid jobs with at most two allowed starts. one_choice_legal and two_choices_legal characterize those starts. delayed_job_endpoint_identity proves for every flexible job, legal start and any slot the direct interval activity equals strict-interior baseline plus one assigned-endpoint weight. total_load_identity sums over independent finite types for forced and flexible jobs, permitting arbitrary release overlap and parallel weighted edges. schedule_iff_orientation is the actual existence equivalence, with rational residual capacity forecast minus mandatory baseline, no assumptions about the sign of this residual. graph_to_schedule_iff constructs each edge job with duration b−a, release a, deadline b and weight w for arbitrary positive rational weights and ordered distinct endpoints in the horizon; the forecast is baseline plus residual capacity. It proves the converse actual existence equivalence for any finite edge index type. no_battery_zero_step proves the source recurrence with zero capacity, zero charging limit and unit efficiencies at incoming charge zero is nonnegative exactly when load≤forecast; every feasible such step remains zero because of the cap. No claims of formalized strong NP-completeness, polynomial bit encoding, flow algorithms, subset-sum, battery dynamic program or release/deadline multiplicity classification.

## Actual author elaboration output (EXIT0)
```
'EnergyAutarky.one_choice_iff_flexibility' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyAutarky.two_choices_iff_flexibility' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyAutarky.at_most_two_choices' depends on axioms: [propext, Quot.sound]
'EnergyAutarky.delayed_job_endpoint_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyAutarky.no_battery_zero_step' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyAutarky.total_load_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyAutarky.schedule_iff_orientation' depends on axioms: [propext, Classical.choice, Quot.sound]
'EnergyAutarky.graph_to_schedule_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorryAx or new axioms. Only standard Lean axioms appear. This is author direct source elaboration, not independently rebuilt object yet.
