# Verification record

January 2, 2027. Independent internal mathematical research; no external peer review or settled external priority.

## Frozen proof and audits

- Original degree-two, characteristic-two proof: exact 7,278 UTF-8 bytes, independently cold-audited FULL PASS by root and Jordan. It exhibits a single minimal copy of L/E with strict extra residue E/F. The explicit separator and exact ordinary/trace quotient proof are valid for all fields with two independent square classes as stated.
- Generalized tQ companion construction: exact 11,057-byte source, arbitrary modular degree n and any finite height-one E/F subject to irreducibility of X^n−c. Independent cold proof review by Binary FULL PASS, including all index cases, height-one derivations, mixed separable/inseparable norm descent, generic domain and exact trace center. Root independent reconstruction FULL PASS.
- Consolidated polished manuscript: 28,859 UTF-8 bytes prior to any layout-only adjustments. The original degree-two TeX is superseded and not a separate publication. The consolidated result credits that precursor and generalizes it.
- Scope verified: n divisible by p, height-one E/F, c∈F with irreducible X^n−c over E; no higher-height assertion, arbitrary non-binomial center, arbitrary Brauer classes in single-copy regime, or full multitrace classification.

## Mathematical audit checkpoints

1. Each finite height-one extension has p-basis z_i with ordinary partial derivations over F, simultaneous kernel F. The companion jet x=X(c+u)+tQ, y_i=s_iP, a_i=z_iI+t y_i, truncated at total variable degree three, has residue faithful regular representation of L=E(w).
2. Exact E-valued separator per partial derivation. No-y words cancel derivative of constant entry against cyclic trace coefficient; >=2 y annihilated by variable degree; exactly one y reduces to scalar times x^a P x^b. For a=nA+r, b=nB+s, the sole support at (r,-s mod n) has exponent e=A+B+1_(s>0) in (c+u). Selected r+s≡1, d=1_(s>0)−floor((r+s)/n)∈{0,1}, gives off-diagonal combination H c^H. Companion relation x^n=c+t x^(n−1) at u=0 yields trace derivative also H c^H only R0=1. The first x^R0 derivative vanishes at entry00 by shift count and Q00=0. All cases rigorous even when n has prime-to-p factor. Scalar traces vanish since p|n.
3. Generic degree-n split marked Azumaya domain: Amitsur generic matrix domain and Donkin invariant coefficient ring, reduced trace Gram of evaluated units nonzero, inverse Gram gives free basis over localized center, multiplication map determinant nonzero at marked split point gives Azumaya. No root-of-unity condition. Inverse image of jet with conductor, Artin–Tate and central cancellation give finite-over-center affine domain. Ordinary kernel sixth power in I²O⊂mA.
4. Azumaya reduced polynomial basechange recovers t,u,s_i from trace/determinant of lifts modulo conductor. a_i−t y_i recovers base z_i, hence E and ambient B0. Thus Z(T)=B exactly, unique q residue E. Semisimple trace fiber L by the same nilpotent kernel sixth power.
5. For n=p^h q and w^n=c irreducible over E, θ=w^(p^h) has irreducible separable polynomial X^q−c over E and F, and E(θ) is the maximal separable subfield of L/E. For ℓ=Σ e_j w^j, ℓ^(p^h)∈F(θ) because E^p⊂F. Norm basechange F(θ)→E(θ) proves every specialized characteristic coefficient comes from F. Exact single minimal norm degree n (one copy), K=F. No counting of geometric copies as minimal copies.
6. Unbounded degree corollary: F=F_p(c,a_i), E=F(a_i^(1/p)), independent variables; E/F degree p^m, binomial Eisenstein at c over F_p(a_i^(1/p))[c]. Fixed F with countably many independent variables gives unbounded degree at every fixed modular n.

## Executed diagnostics

- Degree-two exact symbolic checker (4,437 bytes) executed via V8 with only final output formatting replaced, computational body unchanged: PASS ambient dimension 80, jet span rank40, augmented scalar span rank50, adding zI rank51; 40 processed basis vectors, 120 closure products, 18 scalar perturbations, separator on entire generated basis. Fraction-free arithmetic over F_2(c,A0), no floating point or finite-field sampling.
- Root independently executed general companion coefficient checker check_companion.py: 24 finite modular fixtures, 11,466 one-y word-pair derivative identities, PASS. Includes mixed degrees (p,n)=(2,6),(3,6),(5,10) and pure-power degrees. The checker and JSON receipt are included separately by root. This is not a field irreducibility or universal proof test.

Analytic proof is complete independently of all diagnostics. No formal Lean verification claim.

## Primary and current-repository novelty gate

- Braun (1985) DOI10.1016/0021-8693(85)90020-1; Brown–Yakimov (2018) DOI10.1016/j.aim.2018.10.024 §2.1 Eq(2.2) trace ring. No claim of a first historical arithmetic solution or other Brown–Yakimov error.
- Norm multiplicities: Chenevier arXiv:0809.0415v2 Lemma2.17 and Procesi arXiv:2011.04909v1 Thms3.19/3.23. Generic split neighborhood: Procesi arXiv:2008.02222v2 Thm2.1.7, Def2.1.8, Thm2.1.9, and arXiv:2011.04909v1 Prop3.9. These classical results explicitly credited.
- Direct predecessor repository pin a8a7d107e3735730a7786c7538ca895fc5530b4a includes the split descent-jet and nonsplit arbitrary-center one-row papers. Nonsplit README explicitly requires >=2 minimal norm copies and excludes the general single-copy larger-center case. Earlier scalar and split examples have more than one minimal copy at degree divisible by characteristic.
- Current main pinned 3894ac2fee2f461827d49c32c8e6c6e6199376f0. Default branch searches “companion jet single minimal norm copy” (5, no Braun hit), “companion scalar separator residue excess” (7, no Braun hit), “height one residue excess trace center” (24, only prior nonsplit >=2-copy paper), “single copy binomial norm trace residue” (13, no Braun hit), no exact companion construction.
- Fresh rolling 90-day and older targeted searches on minimal norm, trace-center residue, purely inseparable extension, companion matrix and cubic jet found standard arithmetic norm/PI theory and unrelated topics, no exact all-degree companion separator or strict single-minimal-copy residue construction. Bounded searches cannot establish universal novelty; external review and priority remain provisional.

No novelty claimed for arithmetic norm/divisibility, companion regular representation, Artin–Tate, generic matrix or Azumaya ingredients. Proposed advance is the exact primitive one-copy domain realization and the explicit scalar separators, with all modular degrees and unbounded height-one excess. No GitHub write by author lane. Independent final fidelity passed. Root executed the unchanged JavaScript checker via Node, reproducing every listed result, and executed the Python checker, reproducing 24 fixtures and 11,466 word pairs. Both JSON receipts included. Parent compiled the final manuscript and visually inspected every page.

