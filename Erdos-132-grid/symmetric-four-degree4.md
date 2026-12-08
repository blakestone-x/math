# Symmetric four-point gaps: no degree-five ratios

**Theorem (computer-assisted).** In a planar set with at least 17 points and at most eight distinct positive distances, every symmetric four-point gap ratio \(t=b/a\) is algebraic of degree at most four.

This sharpens the [degree-five bound](symmetric-four-degree5.md). The exception set of possible ratios of degree at most four is not classified.

## Proof

Assume the actual ratio \(\tau\) has degree five. The [quintic radius projection](symmetric-quintic-radius-projection.md) proves that this ratio's actual radius tuples already fit a generic full-rank affine palette over \(\mathbb Q(t)\). This includes the only possible exceptional-radius branch, where exactly two sum rows are independent. The case with a five-point line anywhere is separately quadratic by the earlier squared-spectrum classification.

Apply the generic decisive-nonedge projection of [the degree-six proof](symmetric-four-degree6.md) to these palettes. As in the [sextic closure](symmetric-four-degree5.md), keep palettes with four independent sum rows as well. This time retain nonzero edge guards of degree at least five after removing any repeated factors and factors supported on the Cramer denominator, and after the exact real coefficient sign tests. No positivity or ordering is imposed after modular specialization, and colliding slots remain labeled separately.

An actual signed edge missing in the finite-field graph would require one of the retained guards to vanish at \(\tau\). To see this, the canceled edge-vs-color polynomial vanishes at each real equality. If it vanishes identically, the positive real heights identify its correct sign branch, and that signed equality transfers to the field. Otherwise it has a factor of degree at least five if it vanishes at a ratio of degree five; the sign and denominator tests do not remove such a root. The decisive nonedges suffice to exclude a clique of size 13 unless one of those factors vanishes.

The same 275 and 190 geometric graphs give 2,687 and 2,079 decisive nonedges on the upper and lower sides of 1, respectively. Factoring every retained polynomial gives:

| Side | Polynomials of degree at least five | Linear factors | Quadratic factors | Cubic factors | Degree ≥4 factors |
|---|---:|---:|---:|---:|---:|
| \(t>1\) | 123 | 100 | 66 | 157 | 0 |
| \(t<1\) | 78 | 43 | 55 | 97 | 0 |

Factors are counted with multiplicity. No retained polynomial can vanish at a degree-five ratio. This preserves all decisive modular nonedges and gives the contradiction, completing the degree-five stratum.

**Replay:** In Node.js 18 or newer and Python with SymPy, run `node verify_symmetric_degree4_projection.js | python factor_symmetric_quintic_geometry_guards.py`. The earlier quintic radius pipeline is independent and must also be verified. No previous source has changed.
