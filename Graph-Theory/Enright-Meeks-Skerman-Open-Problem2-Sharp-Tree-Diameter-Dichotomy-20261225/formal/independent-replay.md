# Independent actual Lean replay: EMS three-partition scheduling exact bin forcing

Date Dec25 2026. Exact frozen partial arithmetic Lean source /agent_notes/Enright-Meeks-Skerman-Three-Partition-Scheduling-Exact-Bin-Forcing-Partial-Lean-20261225.lean; independent on-disk /tmp/release0440/emslean/EMSScheduling.lean, 9,838 bytes SHA256 7bc7085a670a62e24b56017206c65affddf2840354a5e70553aa15403aa3edf2 as independently verified by sha256sum and wc. No authorship of this formalization. Read-only attached cloud computer, no public edits.

Lean identity 4.19.0 x86_64-unknown-linux-gnu commit6caaee842e94 Release; Mathlib git HEAD c44e0c8ee63ca166450922a373c7409c5d26b00b agrees pinned project manifest. Actual source-only command:
```bash
export LEAN_PATH=$(printf '%s:' /tmp/fathom-lean-check/project/.lake/packages/*/.lake/build/lib/lean)
/tmp/fathom-lean-check/lean-4.19.0-linux/bin/lean /tmp/release0440/emslean/EMSScheduling.lean
```
Exit 0, no warning/error, all 10 explicit axiom checks only standard axioms:
```
'EMS.abel' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.prefix_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.bucket_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.work_bucket_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.total_bucket_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.deadline_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.schedule_work_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.schedule_forces_exact_bins' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.exact_bin_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'EMS.schedule_forces_three_partition_bins' depends on axioms: [propext, Classical.choice, Quot.sound]
```
No sorry/admit/axiom/unsafe declarations found in source scan, no sorryAx in reports.

Statement inspection: final theorem schedule_forces_three_partition_bins takes real item weights a_i, rate assignments rate_i:N, B>0 and n,m:N. Assumptions each i<n has B/4<a_i<B/2 and rate_i<m, every partial processing prefix through i+1 meets deadline B(rate_i+1)(rate_i+2)/2, total sum a_i=B*m. Conclusion every j<m has bucketWeight exactly B and cardinality of filtered items exactly3. Intermediate theorems formalize Abel summation prefix bounds, exact bucket weight forcing, schedule processing relation, then bounds on cardinality. This is real exact mathematical schedule-to-3-Partition forcing for abstract sequence data; no graph construction, source temporal-list legality extraction, backwards reduction, computational complexity class membership, or complete NP-hardness theorem formalized. Label partial Lean component only. Exact local source replay with pinned existing dependencies independently passed, not fresh public build or external review.
