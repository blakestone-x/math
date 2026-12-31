# Verification

Two independent cold mathematical audits passed the local division-algebra representation, odd-degree Brauer invariant, reduced norm/trace, residue maps, low-degree finite norm-one relations, rational converse, and precise scope.

- Independent audit (fresh exact): analytic reconstruction including general quaternion metrics and maximum-degree-four result; classical Schoof–van der Vlugt 1991 coding prior directly inspected.
- Independent audit (formal): analytic reconstruction and exact Python replay for finite fields of residue sizes 2,4,8,16,32,64. Distinct unordered norm-one pair counts 3,10,36,136,528,2080 checked, with pair-sum uniqueness; F₂-projection diagnostics agree with the old cutoff.
- The supplemental code is `verify-finite-conic.py`; the finite checks are not used to infer the arbitrary-field proof.

Direct priority sources cited in paper: Fischer 1990, Benda–Perles 2000, Voight 2021 chapter 13, Schoof–van der Vlugt 1991, and the external primary repository kooshi/hadwiger-nelson (commit 302a57356, LEDGER row 123, explicitly F₂-linear finite norm-one projection threshold). The rational necessity and finite projection cutoff are prior; new scope is the higher-degree local and low-degree flow criteria. Not Lean-formalized or externally peer reviewed; priority remains provisional.

