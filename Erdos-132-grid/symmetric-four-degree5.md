# Symmetric four-point gaps: no degree-six ratios

**Theorem (computer-assisted).** In a planar set with at least 17 points and at most eight distinct positive distances, every symmetric four-point gap ratio \(t=b/a\) is algebraic of degree at most five.

The [degree-six result](symmetric-four-degree6.md) excludes larger degrees and transcendental values. This note closes the degree-six stratum exactly, without numerical real-root or geometric sampling. It does not classify the remaining ratios of degree at most five.

## Proof

Assume the actual ratio \(\tau\) has degree six. The five-collinear case gives a quadratic ratio and is irrelevant here. By the affine projection, the realized palette system has rank four, and by the independent-sum-row result a Cramer basis can use at least two independent sum rows. Its denominator has degree at most two and its color numerators have degree at most four. Each realized radius equation therefore has a residual numerator of degree at most five, and its vanishing at \(\tau\) makes the identity hold formally. Thus the configuration lies in a generic full-rank critical palette, exactly as in the degree-six proof.

Repeat the decisive-nonedge projection from that proof, with two changes. First, include the palettes with four independent sum rows: their canceled edge guard may have degree six, which now matters. Second, retain all candidate nonzero edge-guard factors of degree at least six after the same square-free, denominator and sign tests. As before, a field nonedge assigned to an actual edge is possible only when such a nonzero guard polynomial vanishes at the real ratio; otherwise the paired squared equality transfers with its actual choice of sign. All labels are preserved even when their field coordinates coincide. The two real sides use the same certified intervals and coefficient sign tests.

| Side | Critical palettes by sum rank 2 / 3 / 4 | Rejected by order | Rejected by height count | Geometry graphs | Decisive nonedges | Retained polynomials |
|---|---|---:|---:|---:|---:|---:|
| \(t>1\) | 20 / 3,762 / 2,016 | 5,504 | 19 | 275 | 2,687 | 88 |
| \(t<1\) | 25 / 2,766 / 1,747 | 4,331 | 17 | 190 | 2,079 | 54 |

All 142 retained polynomials are sextic, but none has an irreducible degree-six factor. Exact factorization gives these numbers of irreducible factors, with multiplicity:

| Side | Linear | Quadratic | Cubic | Degree ≥4 |
|---|---:|---:|---:|---:|
| \(t>1\) | 30 | 30 | 146 | 0 |
| \(t<1\) | 13 | 13 | 95 | 0 |

A degree-six \(\tau\) cannot be a zero of any retained polynomial, since its minimal polynomial would have to divide it. Therefore all decisive nonedges remain absent in the lifted finite-field graph, contradiction.

## Replay

Run [verify_symmetric_degree5_projection.js](verify_symmetric_degree5_projection.js) with Node.js 18 or newer, piping its two JSON records to [factor_symmetric_degree6_guards.py](factor_symmetric_degree6_guards.py) using Python with SymPy. The latter checks every source polynomial and the exact factor-degree counts. All earlier verifiers and manuscripts are unchanged.
