# Seven-cycle diameter trunks with deficit multiplicities 3,2,1,1

**Proposition.** In a planar set with at most eight distances, if a seven-cycle of diameter edges has turn-deficit multiplicities \(3,2,1,1\), the whole set has exactly the seven trunk vertices. Thus this multiplicity type cannot occur in a seventeen-point Erdős–Pach counterexample. No restriction on the maximum diameter degree is needed for this proposition.

## Two blocks between the singleton turns

Use the [odd-trunk angle reduction](diameter-odd-trunk-two-deficits.md): if the deficit is \(\theta\), the directed unit edge rotates by \(z=-e^{-i\theta}\), with \(0<\theta<\pi/3\) and all seven deficits summing to \(\pi\). Name the repeated deficits \(A,B\) with multiplicities three and two, and the singleton deficits \(C,D\). Modulo cyclic rotation, reversal and singleton relabeling, there are 18 words, enumerated directly in the checker.

Cut the directed edge list at \(C,D\). The two blocks have internal words \(x,y\) on \(A,B\), total internal length five; choose \(x\) no longer than \(y\). Write \(u=z_A,v=z_B\). Let \(S,T\) be the normalized block sums, beginning with edge direction \(1\) in each block and successively multiplying by \(u\) or \(v\). The shorter block has at most three edges and its sum cannot be zero: two distinct star edge directions cannot be antipodal, since their ratio is \((-1)^j e^{-i\Theta}\) with \(0<\Theta<\pi\); three unit vectors with sum zero would require an equilateral triple, whereas successive edges rotate by angles strictly between \(2\pi/3\) and \(\pi\). Both sums are therefore nonzero in a true closed trunk. Given \(u,v\), the second block's initial direction must be \(p=-S/T\), and closure is equivalent to
\[
 S(u,v)S(u^{-1},v^{-1})-T(u,v)T(u^{-1},v^{-1})=0.
\]
Clear only monomials and factor over \(\mathbb Q\). For a positive-\(v\)-degree factor \(H\), work in \(\mathbb Q(u)[v]/(H)\); its rational factorization over \(\mathbb Q[u,v]\), with primitive nonvertical factors, proves the needed irreducibility over \(\mathbb Q(u)\). The lone vertical factor \(u^2+u+1\) gives a boundary deficit \(A=\pi/3\), or lies outside the sector. Given \(p,p^{-1}=-S^\ast/T^\ast\), where \(\ast\) inverts \(u,v\), reconstruct both blocks and compute the last two turn steps by consecutive edge ratios.

On twelve of the remaining factors two turn steps agree identically; on two a step is \(-1\); on one two core vertices coincide. These exact algebraic identities hold at every physical point of their factors, not just generically: the original formulas have nonzero denominators \(u,v,S,T,S^\ast,T^\ast\) on the physical sector, and clearing them gives polynomials divisible by the primitive \(H\) by Gauss's lemma. The six other curves are as follows.

| Word | Formal squared labels | Potential \(A\)-phase rows |
|---|---:|---:|
| `AAABBCD` | 11 | 4 |
| `AABABCD` | 10 | 8 |
| `AABACBD` | 11 | 6 |
| `AABCABD` | 11 | 4 |
| `AACABBD` | 11 | 7 |
| `ABABCAD` | 9 | 25 |

## Necessary collision projections

The formal spectrum on each curve is obtained from the seven coordinates as reciprocal edge sums in \(\mathbb Q(u)[v]/(H)\). Every nonzero pairwise label difference has nonzero resultant with \(H\); isolate its possible \(u\)-phase roots by taking the numerator and its gcd with its reciprocal. Record for each irreducible projected factor which pairs of formal labels it could merge. At a root of that factor, give the shape the benefit of **all** these mergers, even ones requiring different \(v\)-branches. A shape with \(r\) formal labels requires at least \(r-8\) mergers. Equivalently, in the graph of possible equality edges, \(r\) minus the number of connected components must be at least \(r-8\). Retain only the factors passing this necessary condition, and also unconditionally retain all roots of possible quotient coefficient denominators and of the leading coefficient of \(H\). This accounts for special \(u\)-fibers where a reduced representation could have a pole. Because \(H\) is primitive, no such fiber makes every coefficient zero.

Substitute \(u=(-1+it)/(1+it)\) and isolate via the real-imaginary polynomial gcd in the inclusive rational window \(0\le t\le29/50\), which contains the physical \(0<t<1/\sqrt3\). This produces the 54 rows in the table, including \(t=0\) and the upper angular boundary handled exactly. For each minimal factor \(h(t)\), substitute \(v=(-1+iy)/(1+iy)\) in \(H\), clear the nonzero half-angle denominators, and reduce its real and imaginary components modulo \(h\). Select a nonzero component and use its resultant with \(h\) to cover every possible \(y\). If one component vanishes identically in \(y\) at this \(t\), use the other; they cannot both vanish identically, by primitivity and the invertible Möbius substitution. Isolate every real \(y\) in the same rational window, again removing exact \(B\)-boundary factors. Check the original closure, angle sectors, diameter and necessary palette against outward dyadic intervals. No root is discarded based on a numerical equality.

## The only nondegenerate fixed supports

Fifteen paired angle rows survive the interval stage. For each use the irreducible factor \(h(t)\) to form \(\mathbb Q(t)\), factor the retained angle polynomial in \(y\) there, and keep every factor consistent with the isolated real \(y\)-branch. This gives exact arithmetic in the corresponding number field for the two block sums, the four turn steps, and every anchor distance. Six rows have repeated angles and six have an angle exactly on the forbidden boundary. The remaining three are all word \(\mathrm{ABABCAD}\), and their exact trunk palettes have eight distinct squared distances.

For any new point on one of these three supports, its three distances to the first three anchors are drawn from this complete known palette. These anchors are noncollinear by strict convexity of diameter endpoints. For all \(8^3\) assignments solve by subtracting squared distances, check the first absolute distance, and require every anchor distance to lie in the palette. Diagonal-grid interval tests only reject provable failures; the final distances and identifications of existing anchors use exact equality in \(\mathbb Q(t,y)\). In all three supports there is no new point. This proves the proposition.

**Replay.** `python c7-four-deficits-3211.py | diff -u c7-four-deficits-3211-replay.txt -` with Python 3 and SymPy 1.14. Decimal tangents in the output are descriptive only; all tests are exact or use outward intervals.
