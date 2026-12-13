# Unit coercivity for the stochastic heat residual · 13 December 2026

[Proof and exact certificates](../transport-correction/unit-interior-gap/README.md) · [Review record](../transport-correction/unit-interior-gap/REVIEW.md) · [Correction project](../transport-correction/README.md)

**Status.** AI-generated computer-assisted theorem, reconstructed independently
and subjected to a separate hostile audit. External specialist review,
proof-assistant formalization and priority confirmation remain pending.

## Result

For the frozen optimal two-wall weight and residual quadratic form

$$
R_k(w)=\frac18\int_0^1\left(\frac{(w'')^2}{k^2}+2(w')^2+k^2w^2\right)dz
-\int_0^1H_a^2w^2\,dz,
$$

the new certificate proves, subject to the analytic dependencies stated in
the proof package,

$$
R_k(w)\ge\int_{1/3}^{2/3}w^2\,dz
\qquad\text{for every real }k\ge1.
$$

This improves the preceding quantitative compact-interior coefficient from
`1/1000` to `1`. The proof is a closed three-range cover: a strict projected
estimate through `k^2=37973/10000`, a 13-cell directed continuum certificate
through `k^2=344`, and an exact high-frequency contradiction using multipliers
`(324,274)`. All 26 endpoint matrices passed two implementations.

The inherited correction insertion then gives the conditional bound

$$
c_*>-2.552682487,
$$

and hence the proposed internally checked enclosure
`-2.552682487<c_*<-2.445`. The finite unit theorem does not depend on the
insertion/limit chain; the displayed correction endpoint does.

## Corrections made during the run

Two proof-audit corrections materially changed the route:

1. The frozen spectral quantity is `lambda(k)=inf R_k/int_J w^2`, with no
   extra factor of `k^2`. Restoring that normalization strengthened the
   feasible coefficient rather than weakening the earlier theorem.
2. The Schur-reduced blocks are not affine in the parameter. The valid
   transfer is applied before elimination: the lifted matrix is
   Loewner-concave because `min(C(t),0)` is concave, and so dominates endpoint
   interpolation.

An earlier report also called the bridge “twelve-cell”; fourteen endpoints
define thirteen cells. The source always used all thirteen, and the release
corrects the wording.

## Verification and limitations

The primary program uses exact rational assembly and 100-digit directed
block `LDL`. The independent program uses a separately written interval type
and explicit `2 x 2` Schur recurrence. A hostile checker independently
recomputed branch signs, wall factors, tangent identities, range junctions
and the high-tail matrix. Two differently ordered 512-band implementations
agree on the correction gain.

The theorem imports optimizer enclosures, the residual identity, projected
low coefficient, potential envelopes, the averaged-operator and
joint-boundary tests, the Hermite complementarity lemma and the density
passage. It is not claimed sharp. A bounded primary-literature search found no
direct normalized collision but cannot establish priority, especially for a
recent source problem.

## Reserve progress

In the separate minimum-driver problem, an exact signed-coordinate quotient
eliminated every orbit for the shell partition `(5,2,2,2,1)` in rank six.
This excludes that partition only; other total-12 partitions remain, so it
does not yet prove a seven-driver lower bound.

## Next proof obligations

1. Have an external analyst reconstruct the inherited residual and
   complementarity lemmas from the manuscript, not merely replay the matrices.
2. Formalize the finite rational synthesis and interval recurrence.
3. Audit the complete insertion/limit chain before treating the correction
   endpoint as unconditional.
4. Search for the optimal compact coefficient and determine whether a larger
   interval than `[1/3,2/3]` admits a useful uniform bound.
5. Complete the rank-six exclusion over the remaining total-12 shell
   partitions.

