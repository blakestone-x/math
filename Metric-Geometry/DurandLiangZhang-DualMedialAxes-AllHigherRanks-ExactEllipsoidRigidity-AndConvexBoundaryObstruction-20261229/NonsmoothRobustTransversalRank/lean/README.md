# Lean 4 robust contact inequalities and exact singleton rank

The checked module proves bounded covector-set directional evaluation Lipschitz estimates, one-sided set-closeness transfer of infimum and supremum, common intersection of finite evaluation intervals and its failure under robust separation. The actual `family_cone_exclusion` proves the nearest-displacement contradiction from endpoint supporting covector inequalities with the stated margin and upper-semicontinuity premises. The actual `smooth_rank_upper` and `smooth_rank_attain` prove dimension bounds/attainment via the annihilator of the difference span for arbitrary possibly infinite indexed singleton covectors. 

The geometric existence and compactness of norming sets, upper semicontinuity via closed graph, finite contact witness, Lindelöf localization, and global countable Lipschitz graph cover remain prose. This is not a formal proof of the full rectifiability theorem.

Rebuild with `LEAN_DEPS=/path/to/pinned/packages LEAN_BIN=/path/to/lean bash build.sh`. Root independently compiled Full.lean and reimported Check.lean with the pinned Lean and Mathlib revisions; 26 declarations / 52 standard-or-fewer axiom reports, no warnings, native_decide, new axioms or admissions.
