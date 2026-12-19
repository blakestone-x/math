# Counting directional reservoirs with finite and asymptotic certificates

**Proposed refinement, 19 December 2026.** For a directional engine with one external mode at each lead, temperatures 2 and 1, and chemical potentials 0 and 2, the power ceiling is $P_*=\sqrt{4+\pi^2/3}-2$. Every probe is an independently balanced Fermi reservoir. The count allows any finite number of internal channels, measurable energy-dependent unitary scattering and no efficiency constraint.

| Target power | Earlier necessary and sufficient counts | New necessary and sufficient counts |
|---:|---:|---:|
| 0.6900 | 72–112 | **94–104** |
| 0.6990 | 815–1,097 | **1,032–1,052** |
| 0.6999 | 10,650–14,080 | **13,420–13,562** |

For $m(p)$ the least count reaching power $p$, the proposed interval is
$$
1.014909\le\liminf_{p\uparrow P_*}(P_*-p)m(p)\le\limsup_{p\uparrow P_*}(P_*-p)m(p)\le1.024972.
$$

The [bound and construction](bounds.md) use price jumps to control finite counts, an integral-kernel bound for each directed divergence, and a second-order correction for routing along short steps. The [spacing theorem](crossings.md) shows that the continuum density bound for any fixed line distribution is strict if separated ranges of slopes contribute overlapping ordinary densities on a region of positive area. This includes devices with simultaneous crossings and uneven spacings. It leaves open whether the best possible continuum density is realizable, and whether the asymptotic limits agree.

The underlying entropy identity, active-gap argument and finite-channel completion are from [the preceding directional papers](../2026-12-19-directional/README.md). The certificates count reservoirs. Internal mode counts or bandwidth may still be large.

[Brief](brief.pdf) · [Bounds paper (PDF)](bounds.pdf) · [Crossings paper (PDF)](crossings.pdf)

## Replay

Use Python 3.11 or later with assertions enabled and a C++17 compiler with signed 128-bit integer support. Only Python standard-library packages are needed. Run from this directory.

~~~sh
g++ -std=c++17 -O3 -Wall -Wextra -Wconversion -fsanitize=undefined -fno-sanitize-recover=all jump.cpp -o jump
python3 prices.py
python3 finite_bounds.py
python3 segments.py
python3 finite_design.py
python3 test_spacing.py
~~~

The two witness files are [prices](fine.txt) and [path vertices](paths120.json). [Replay output](replay.txt) includes the signed integer bounds and arithmetic checks. The 152 exact tests of the crossing calculation are diagnostics. They do not replace its proof.

## Independent check and limits

Run **python3 -B independent.py** with NumPy and SciPy to reconstruct the two witnesses by independent quadrature. This diagnostic assumes the certified line cap. It compares the exclusion costs at one below each necessary count and the routing costs at the sufficient counts on two grids. It does not replace the exact certificates. The analytic spacing argument takes its limit inferior along a subsequence realizing the stated measure and includes zero gaps from repeated lines.

The original question and the underlying entropy and completion arguments are credited to Blake Stone’s *How many floating probes are needed?* (17 December 2026). The open problem is a matching cost for discrete affine probe lines. These are AI-assisted proposals for independent review.
