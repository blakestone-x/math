# Lean verification: Gaba class-number correction and optimal congruence prediction

This package verifies two substantial finite mathematical components of the accompanying research, based on Gaba arXiv:2612.45192v1 §13. The arithmetic and finite prediction proofs are fully formalized in their respective stated scopes. The algebraic number theory and Galois/Chebotarev interpretation are prose, not formalized.

## Arithmetic.lean (26 checked theorems)

Actual positive magnitudes d=−D of the negative quadratic-order discriminants are modeled by natural numbers. The precise arithmetic candidate predicate requires integers t,u with 0<t<2p, p∤t, u>0, d>0, u²d+t²=4p², D mod 4 in {0,1}, integral primitive coordinate (t−u(D mod 4))/2, and p∤d. The gcd condition uses the absolute value of this signed integer coordinate.

- The exact candidate lists for p=2, 3, 5 are proved as universal equivalences for every natural d. Bounding t,u,d first makes the exhaustive finite decision valid; no arbitrary search truncation is assumed.
- A strictly reduced primitive nonambiguous form is modeled by actual natural coefficients [a,b,c] satisfying 0<b<a<c, gcd(a,b,c)=1 and 4ac=d+b². The proof derives 3a²<d and hence the required exhaustive bound a<6 for d<100, with c recovered by the exact quotient (d+b²)/(4a). It then proves no such form exists for any candidate in all three small-prime lists.
- A genuine finite table of the source 12 explicit form witnesses is checked (each witness satisfies the complete candidate and strict form predicates). Coverage is checked for every prime p between 7 and 52, not just the listed numbers. The small finite cases use ordinary kernel `decide`, not `native_decide`.
- The generic trace set uses exactly 1≤t<2p, t≠p. Its cardinality is exactly 2p−2, and t↦4p²−t² is proved injective on it. The proof derives all candidate arithmetic and residue conditions for each such t for any prime p. Therefore for p≥53 and any finite exceptional set of at most 103 magnitudes, some actual candidate lies outside it. Voight's unconditional 103 bound itself is a cited number-theoretic input in the accompanying proof, not formalized.
- `norm_rigidity` proves for integers m≥1, 0≤d≤m, u≠0 satisfying 4d²=t²+(4m²−1)u², that d=m, u=±1 and t=±1. The proof is genuine arbitrary-integer arithmetic.
- `extremal_composite_form` establishes the literal strict primitive form [p²,1,q²] at D=1−4(pq)² for 2≤p<q. The number-theoretic use of least prime p and q=m/p, and the interpretation of these reduced forms and norm coordinates as ideal classes, remain prose. The formal arithmetic does not assert the class-field classification of the source correction.

## Prediction.lean (21 checked theorems)

This module proves a general finite classification/decision theorem, independently of any Galois assumptions. Given arbitrary finite sets G,Q,S, a quotient-label map q:G→Q and a value map c:G→S, define the actual counts

    score(y,s) = #{x ∈ G : q(x)=y and c(x)=s},
    best(y) = max_s score(y,s),
    bestTotal = sum_y best(y).

For a predictor f:Q→S, correct is the literal count of x with c(x)=f(q(x)). The formalized results are:

- Every correct count is at most bestTotal, and a predictor attains exactly bestTotal provided the value space S is nonempty.
- bestTotal=|G| iff c factors through q. Otherwise the integer error is at least 1, so normalized error is at least 1/|G| for nonempty G.
- Any coarser label map a∘q has optimal count no larger than the finer map q.
- The actual finite joint compatible-pair count for maps a:Q→I and b:B→I is modeled by the literal double sum over x∈G and z∈B satisfying a(q(x))=b(z). Count successful pairs by adding c(x)=f(z). If each fiber {z:b(z)=a(y)} has a common size C, the total count is exactly C|G| and every predictor's success count is at most C bestTotal. The proof expands the actual scores and reorders finite sums.
- With a=id and the common-fiber assumption, some predictor using B attains exactly C bestTotal. The normalized joint error lower bound is proved explicitly with C>0 and |G|>0, and the nonfactor case proves the strictly positive uniform bound 1/|G|.

These statements verify the entire finite-counting part of the optimal congruence prediction theorem. The source's application takes G to be a finite Galois group, q its abelianization quotient and the compatible-pair counts supplied by the compositum. The group-theoretic, Kronecker–Weber and Chebotarev identifications are not encoded, so the full prime-density theorem is not claimed Lean-verified.

## Build

Pinned Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact manifest dependencies. After usual pinned dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script compiles the two actual mathematical modules into a new temporary directory and imports each independently in its checker. It compares the exact 26+21=47 source reports to 47 importer reports, rejecting diagnostics, untrusted axioms, mismatched dependency versions, and report mismatches. Both original pinned standalone compilations passed cleanly. The arithmetic kernel exhaustive checks may take longer than the finite prediction module; this is normal. Independent fresh replay is performed before release.
