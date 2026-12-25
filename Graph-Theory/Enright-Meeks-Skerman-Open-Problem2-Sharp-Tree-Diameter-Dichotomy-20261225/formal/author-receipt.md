# Lean partial certificate: EMS scheduling 3-PARTITION forward forcing

25 December 2026. Exact source: /agent_notes/Enright-Meeks-Skerman-Three-Partition-Scheduling-Exact-Bin-Forcing-Partial-Lean-20261225.lean; 9,838 UTF-8 bytes; SHA256 7bc7085a670a62e24b56017206c65affddf2840354a5e70553aa15403aa3edf2. Hash independently generated in shell on exact streamed source. Actual pinned Lean 4.19.0 (release 6caaee842e94), Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, existing cloud checkout at /tmp/fathom-lean-check/project. Source-only replay via lean --stdin with package paths; exit 0, no warnings. Final compiler transcript:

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

The final theorem uses actual finite nonidle schedule data, not merely unconstrained bucket totals: n jobs indexed by naturals i<n, real weights a_i, integer zero-based assigned rate r_i<m (actual processing time (r_i+1)a_i), positive B and strict input weight bounds B/4<a_i<B/2, total item weight n-sum = mB, and each job's cumulative completion time (sum of all processing through that job) meets deadline D_{r_i+1}=B(r_i+1)(r_i+2)/2. Each bucket j<m is defined by the finite set of jobs with r_i=j, and the theorem proves total weight exactly B and cardinality exactly three for every bucket. This actually proves a stronger necessary implication that does not require least-feasible-rate or rate monotonicity: positivity and the last job of any bucket-prefix suffice. The formal proof includes the Abel identity, monotone prefix bound, endpoint sum equality, exact grouped work/weight identities via commutation of finite sums, and maximum-index argument bounding grouped work by cumulative completion.

The certificate is the substantive forward scheduling-forces-3partition component from EMS manuscript Lemma 2. It does not formalize the reverse existence implication, exact tree load gadget, reversal equivalence, polynomial size, NP-hardness classification, or positive diameter≤5 algorithm. No full theorem/Lean verification claim; no fresh public-clone build; root may replay exact source independently.
