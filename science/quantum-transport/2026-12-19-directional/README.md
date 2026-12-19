# The cost of approaching a directional power ceiling

**Tighter bounds.** The [refined directional count](../2026-12-19-probe-count/README.md) now gives 13,420–13,562 reservoirs at power 0.6999.

**19 December 2026 · Proposed bounds with rational and integer certificates**

At fixed temperatures 2 and 1, chemical potentials 0 and 2, one mode per external lead and $k_B=h=1$, directional transmission can approach power $P_*=\sqrt{4+\pi^2/3}-2=0.6999755802\ldots$. How many floating reservoirs does it need? There is no efficiency constraint. A probe may have any finite number of channels and must balance particle and energy currents separately.

[Brief](brief.pdf) · [Finite bounds and completion proof](counts.md) · [Asymptotic refinement](affine.md) · [Earlier table audit](audit.md)

| Target power | Earlier range, Dec 17 | Necessary | Sufficient |
|---:|---:|---:|---:|
| 0.6900 | 19–180 | 72 | 112 |
| 0.6990 | 234–1,600 | 815 | 1,097 |
| 0.6999 | 3,209–20,000 | 10,650 | 14,080 |

If $m(p)$ is the least count reaching at least $p$, the proposed asymptotic bounds are

$$
1.00756\le\liminf_{p\uparrow P_*}(P_*-p)m(p)
\le\limsup_{p\uparrow P_*}(P_*-p)m(p)\le1.02523 .
$$

The finite counts come from a separate argument. Rounding the asymptotic formula at a particular target would not produce a certified bound.

## How the bounds changed

The earlier entropy identity and internal balancing construction are credited to Blake Stone's *How many floating probes are needed?* (17 December 2026). [The first paper](counts.md) reconstructs them and counts shared occupations on both paths. When the paths traverse the same occupation range in opposite directions, some of that travel can be removed.

[The second paper](affine.md) uses the fact that one Fermi state supplies one affine function of energy. An integer calculation bounds what any line can contribute across 1,020 regions. A construction allocates probes along two paths with 20 segments apiece. These steps narrow the first paper’s asymptotic interval by about 93% in width. Whether the two limits coincide remains open. In particular, a continuous density of lines need not give evenly spaced occupations at each energy.

The counts concern reservoirs only. The balance construction can require many additional internal modes and permits energy-dependent directed permutations. There is no estimate here of total modes, equilibration time, bandwidth or cost. This problem differs from the [reciprocal high-efficiency limit](../2026-12-19-mode-law/README.md).

## Checks

Run in a clean copy with Python 3.11 or newer and assertions enabled, and a C++17 compiler supporting signed 128-bit integers. The final independent integration uses mpmath.

~~~sh
python3 audit_inherited.py
python3 verify_counts.py
python3 verify_limit.py
g++ -std=c++17 -O3 -Wall -Wextra -Wconversion -fsanitize=undefined -fno-sanitize-recover=all wedge.cpp -o wedge
python3 rays.py
python3 route.py
python3 independent.py
~~~

The inputs are [polygon prices](prices.txt) and [path vertices](paths.json). The geometry check must resolve 1,113,697 terminal slope intervals at 1,211 vertices. All finite exclusions should succeed on the third pass. The quadrature is diagnostic. The mathematical reductions, finite-count certificates and asymptotic arguments require independent scrutiny. AI-assisted research draft.
