# Analytic dependency audit

**13 December 2026 · internal reconstruction for external review**

This audit reconstructs the inherited analytic steps used by the finite
certificate. It found no fatal defect, but it narrows the two remaining
imported proof surfaces.

## Residual identity and local constants

For either inward coordinate `t=z` or `t=1-z`, define

$$
P_tw=w''-\frac4t w'+\left(\frac6{t^2}-k^2\right)w.
$$

Multiplying the exact inward square identity by the complementary weight and
pairing the two walls gives

$$
k^2\left(E_k-8\int H_a^2w^2\right)=
\sum_t\int\left[a(P_tw)^2-\frac{4a'}t(w')^2
-\frac{6a''}{t^2}w^2\right].
$$

The curvature terms are nonnegative after the two walls are paired. On
`I=[1/4,3/4]`, the certified central affine weight has `a>11/100` and
`-a'>3/2`. Dividing by eight yields

$$
k^2R_k(w)\ge\frac{11}{800}
\left(\|P_zw\|_I^2+\|P_{1-z}w\|_I^2\right)
+3\|w'\|_I^2.
$$

An independent polynomial projection reconstructs the strict low coefficient

$$
A_*=\frac{1253886083008548}{330204102986651}
>\frac{37973}{10000}.
$$

The averaged-operator coefficients `16/3,160/3` and the joint-boundary
Cauchy test were also re-derived exactly. These are the inputs used by the
high-frequency multiplier argument.

## Singular density passage

The potential is not bounded: `H_a(z)=1/z` near a wall. An `L^infinity`
density shortcut would therefore be false. For clamped `H^2_0(0,1)` functions
the needed continuity instead follows from Hardy--Rellich estimates,

$$
\|w'/z\|_2^2\le4\|w''\|_2^2,
\qquad
\|w/z^2\|_2^2\le\frac{16}{9}\|w''\|_2^2,
$$

and the first-order Hardy bound for `w/z`. Thus `H_aw` and `P_zw` depend
continuously on the clamped `H^2` norm, and smooth clamped functions are dense.

## Correction transfer

Once `C=lim(P(T)-4T)` exists and is physically identified, summing the
three-halves theorem gives

$$
E/8\ge\int(H_a^2+\tfrac32\mathbf1_J)q.
$$

The exact scalar minimization

$$
\min_{q\ge0}\left(\alpha q+\frac1{q+e^{-T}}\right)
$$

adds, in the limit, twice the integral of
`sqrt(H_a^2+3/2)-H_a` over `J`. Division by eight produces the factor `1/4`
in the correction. The insertion bridge and reciprocal estimates are used to
establish existence of `C`; they are not invoked again in this corollary.

## Remaining inherited obligations

The smallest remaining finite analytic input is the certified
**optimizer-shape lemma**: existence of a complementary piecewise `C^1`
weight in the stated parameter boxes with the required concavity. The
computer-assisted bridge separately imports the universal Hermite continuum
remainder lemma. For the correction constant, the principal external-review
risk remains the quantifier-heavy uniform reciprocal and finite-approximation
step in correction-limit existence.

## Prior-art boundary

The transport-specific normalized theorem and constants were not found in a
bounded primary-source search. General verified fourth-order Hermite and
complementarity enclosures are established technology; see Wieners,
[DOI 10.1007/BF02684402](https://doi.org/10.1007/BF02684402), and the abstract
complementarity literature. The stochastic effective-conductivity identity
comes from Flandoli, Lange and Nobili,
[arXiv:2611.41078](https://arxiv.org/abs/2611.41078). No priority claim is
made for either the general numerical method or that stochastic reduction.

