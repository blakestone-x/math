# Power, stability and the size of probe components

[Plain-language brief](brief.pdf) · [Combined paper](paper.pdf) · [Triangle proof](triangles.md) · [Exact array](exact_grid.md)

**Proposed analytic results with an interval calculation.**
Can an engine approach its maximum power with a unique attracting state? Can the same performance scale coexist with many distinct attracting states at exactly the same heat input? This series studies those questions for reciprocal quantum transport with floating Fermi probes.

## Setting

The hot and cold lead temperatures are 2 and 1 with one mode per lead. The fixed scattering law acts independently at each energy on the full real line. In units $k_B=h_{\rm Planck}=1$, the reference heat is $Q_*=1.520925068455\ldots$, the heat at maximum direct power. We allow either $Q=Q_*$ or $0<Q\le Q_*$. The [matched saddle](../2026-12-19-support/matched_saddle.md) gives the unrestricted reciprocal power supremum $P_m=0.43162296413\ldots$. Write $\Delta=P_m-P$ for the shortfall.

The bounds cover steady states and means under compactly supported invariant probabilities for the instantaneous unit flat-density dynamics. Some attaining devices remain stable for a larger class of storage laws. Every limit is asymptotic. The results allow a different device for each budget. The stability statements concern the indicated model and give no fabrication tolerance, noise floor or finite-delay guarantee.

## How connectivity changes the cost

With at most $N$ one-mode probes, count connected components using only links between probes. The leads can contact many components.

| Allowed components | Best order of $\Delta$ | Attaining designs |
| --- | --- | --- |
| Singletons and pairs, even with both leads available | $N^{-1/2}$ | [Globally attracting pairs](stable.md) |
| Up to three probes each, at most one lead per probe | $N^{-1/2}$ | [Pairs and the averaged obstruction](active.md) |
| Triangles, one vertex allowed to meet both leads | $N^{-2}$ | [Shared contact allocation](triangles.md) and [local attraction](attract.md) |
| Four-cycles, one lead per probe | $N^{-2}$ | [Cycle construction](four.md) and [local attraction](attract.md) |

The [pair proof](stable.md) gives global convergence and uniqueness. The [averaged theorem](active.md) also allows a small set of exceptional probes and exhibits visible chaotic motion alongside high power. The faster cycle constructions use high probe temperatures and remote spectral bands. [One fixed array of four-cycles](grid.md) achieves an exact arithmetic progression of exponentially many locally attracting powers on the row $Q=Q_*$, all at inverse-square shortfall. Distinct output spacings shrink exponentially. The matching counting bound assumes fixed limits on the size of each component and its number of spectral pieces.

An [exact rational construction](exact_grid.md) realizes the entire output array with poles confined to one prescribed lower half-plane location. It adds a linear number of probes and allows unrestricted pole multiplicity and extra links between components. This result uses the [prescribed-pole gates](../2026-12-19-prescribed/one.md) and the instantaneous dynamics.

## Other resource limits

* [Bounded probe states](box.md) change the one-mode shortfall to order $1/N$ even on unrestricted graphs, for temperatures in $[1,2]$ and fixed sufficiently large bounds on probe potentials relative to the cold lead. With $E$ allowed internal links the order is $1/\min(N,\sqrt E)$.
* [The potential crossover](potential.md) describes larger mode budgets. With $M\ge N^7$ total probe modes, the unrestricted fourth-order loss $O(N^{-4})$ can be attained with a potential bound $2\log\log N+O(1)$. The lower bound shows why a growing potential range is necessary.
* [Compact-state stability](rigid.md) and [stability across the crossover](rapid.md) prove local decay estimates in the inventory storage divergence. At the indicated fourth-order design the decay rate is at least $c/N$ on a fixed small sublevel. The sharpness claim concerns this instantaneous divergence inequality.

### Related work

The unrestricted resource formula in [the four-probe paper](four.md) also appears in the concurrent [steady-emulation release](../2026-12-20-steady-emulation/README.md) (#104). Both arguments extend the [stationary resource law](../2026-12-19-resource-rates/resources.md) to invariant averages using gradients of storage functions. Count that conclusion once. The component thresholds, exact output array and stability constructions above address additional constraints.

## Reproduction

Build the papers with Pandoc and pdfLaTeX. Run the check with Python 3 and assertions enabled from this directory, with the sibling [support certificate](../2026-12-19-support/README.md) present.

```sh
PYTHONPATH=../2026-12-19-support python3 -B certify_triangles.py | diff -u certify_triangles.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
```

The [checker](certify_triangles.py) imports [single_band.py](../2026-12-19-support/single_band.py) and [matched_saddle.py](../2026-12-19-support/matched_saddle.py), which also uses [saddle.py](../2026-12-19-support/saddle.py). It verifies the shared allocation with directed integer bounds. See [the transcript](certify_triangles.txt) and [the proof, §4](triangles.md). The earlier saddle and contact results remain dependencies. The replay checks the new interval calculation only.

These AI-assisted mathematical derivations are intended for independent review.
