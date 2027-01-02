# Verification receipt — split arithmetic multitrace excess

January 2, 2027. Exact theorem: arbitrary finite arithmetic trace residue extensions and specified determinant laws on a semisimple F-algebra, provided supported semisimple trace-row factors are full matrix algebras over the actual trace residue field. Infinite F, arbitrary characteristic. No unrestricted nonsplit necessity/sufficiency claim.

## Mathematical audit

Frozen proof note (15,637 bytes) underwent two independent cold mathematical audits, both FULL PASS, followed by root independent proof PASS. The following ingredients were checked:

- Necessity of scalar-span condition: T=A D, D specializes to K, so the semisimple trace quotient is spanned over K by the image of A; its radical image is nilpotent and disappears. Therefore actual residue E acts centrally already within K-span of S, not just after E extension. Scalar characteristic polynomial bounds E/K purely inseparable.
- Geometric distinctness and connectedness use completion, finite étale separation of separable labels and lifted block rank 0/n; no purely inseparable generic basechange. Full-degree Azumaya exception credited to regular central polynomial / Artin–Procesi.
- Local diagonal factor H of E⊗F E handles arbitrary separable parts of E/F. Nilpotent generator differences, homogeneous sign-monomial reduction and truncation ideal's vanishing degree-zero part establish faithful H degree0. Full P/Q sign-matrix units need not commute with rho(S), but disjoint block support kills mixed-sign words, pure signs are nonzero degree, so shared degree-zero remains exactly rho(S).
- Global polynomial quotient onto product finite local jets, generic Azumaya domain and conductor pullback. Semisimple central fiber S faithful by coverage. Ordinary scalar compatibility field is purely inseparable from geometric incidence, and its tensor square embeds faithfully into one local diagonal factor (finite free, nonzero projective direct summand over local tensor square), forcing equalizer F.
- Degree-zero characteristic coefficient subalgebra has residue product K_j because distinct geometric laws and purely inseparable E_j/K_j give distinct coefficient kernels. Idempotents lift across nilpotent ideal and equal exact row projectors.
- Traces of rank-one matrix sign generators recover scalar u,v in each row, then eps times every block-diagonal matrix unit. For z∈E, the necessary K-span expression lifts to degree-zero t_z with scalar residue. Products eps^alpha e_ab t_z span each quotient of the nilpotent matrix filtration; descending finite induction recovers the entire block-diagonal nil ideal. Subtraction recovers exact scalar z; u,v then generate the full local jet scalar ring. Mod conductor this gives all B, hence actual trace center B. All trace residue fields and specialized coefficients are exact; local sign generators vanish at residue.
- Example: F=F_p(t), L=F_{p²}(t), beta=t^(1/p), E=L(beta), S=F(beta)×E. Two rows multiplicities (p,2p),(2p,p), n=3p, each coefficient K=F(E^p)=L, actual residue E. Geometric rows connected via common pure beta column and distinct. E is K-span but not raw common scalar S-image, demonstrating new correction beyond earlier single-row construction.

The final exact 27,696-byte manuscript passed independent mathematical fidelity review, including the example in characteristic two (constant-field Frobenius is an automorphism). Root compiled twice and visually inspected all eight pages. No numerical, Lean or formal verification claim; this is a fully written internally audited proof. No external peer review or priority certification.

## Prior and no-duplicate check

Classical Chenevier arXiv:0809.0415v2 Lemma2.17 and Procesi arXiv:2011.04909v1 Thm3.23 classify the arithmetic determinant laws; generic matrix/norm order sources credited; Braun 1985 and Brown–Yakimov 2018 original specialization/trace framework and Rowen regular Formanek central polynomial credited. No novelty claim for classical determinant factor divisibility or Artin–Procesi.

Canonical main checked 1a242ccdeb32290022386411bac0fc3ee4db22ff, root tree b7d0d47bc020120a800dc882110a7dc4f59d6c0c. Recursive untruncated Algebra 3778 entries, Archive20, Operator-Algebras42, Representation-Theory32. Relevant path matches only earlier F-rational multitrace, coefficient-generated multitrace geometric tensor-jet theorem, and arbitrary inseparable single-row/sharp multiplicity descent jets; manuscript explicitly cites both latest predecessor packages. No exact simultaneous split excess reconstruction path matched.

Rolling last 90 days from October 3, 2026 plus older targeted primary-source search on multibranch PI trace residues, characteristic coefficient excess, arithmetic central quotients, generic matrix order gluing and Cayley–Hamilton descent jets found adjacent general theory, not precise simultaneous realization and nilpotent matrix correction. External priority remains provisional.

