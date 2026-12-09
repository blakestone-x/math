# Seventeen points: excluding diameter degree seven

**Proposition.** In the unresolved 17-point case of the first question of [Erdős–Pach #132](https://www.erdosproblems.com/132), the diameter graph has maximum degree at most six. This strengthens the prior obstruction without claiming to decide the 17-point case.

We use the [diameter-cover reduction](README.md): a putative counterexample has exactly eight distances, the greatest distance occurs at most ten times, and at least four vertices are needed to cover all diameters. We also use the [completed eight-circle obstruction](eight-circle-reductions.md): such a set has no eight concyclic points.

## Diameter structure

Every endpoint of a diameter is a strictly extreme point, since the complete set lies in the closed disk centered at its opposite endpoint. Any disjoint diameters cross, by the triangle inequality on the diagonal pair of their endpoint quadrilateral. Thus the graph on the diameter endpoints is a straight-line thrackle; in particular a triangle of diameters would itself cover all diameters, since a line segment disjoint from its vertices cannot cross all three sides. This is excluded by the cover obstruction.

For context, [Woodall's straight-thrackle structure, as stated in the proof of Cambie et al., Theorem 10](https://arxiv.org/pdf/2603.07088#page=6), further says that the diameter graph, ignoring isolates, is a union of caterpillars or one odd cycle with leaves attached directly to it. An odd cycle with any leaf satisfies \(\tau=\nu\): one may include a chosen leaf's owner in a minimum vertex cover (exchange an omitted owner for its leaves), while using that leaf edge in a matching, after which the rest is bipartite and König applies. Therefore \(\tau\ge4\) forces four disjoint, pairwise-crossing diameters, except for the bare seven-cycle. A five-cycle needs at least three attached leaves: if its support of leaf owners has at most two vertices, a minimum cycle cover containing the support has size three. In particular the graph is acyclic if there are only four, five or six diameters, and at four it is exactly a matching.

In any graph with \(t\) edges and a vertex of degree \(d\), the cover number is at most \(1+t-d\). Hence here \(d\le7\); if \(d=7\), there are exactly ten diameters and the three edges not incident to this vertex form a matching. It remains to exclude a degree-seven vertex.

## The circle arc and its five templates

Normalize the diameter to one and a degree-seven vertex to the origin. Its seven neighbors lie on the unit circle in an arc of span strictly less than \(\pi/3\). Indeed, each neighbor is within angular distance \(\pi/3\) of any chosen neighbor, placing all angles in an interval of length \(2\pi/3<\pi\), and the extremal pair then has difference at most \(\pi/3\). Equality creates a diameter triangle with the origin. Chord length is strictly increasing throughout this arc, so its seven angles, unwrapped to real numbers, have at most seven positive differences (apart from the unit diameter there are seven lengths).

Here is an elementary description of seven real numbers with at most seven positive differences. Translate to start at 0 and let \(a\) be the least positive element of the set, not necessarily the least positive difference. The positive differences include all six positive elements. If there is no extra difference, subtraction of \(a\) proves that the set is the full seven-term progression. Otherwise call the unique extra difference \(e\). Subtracting \(a\) from every larger element shows that the set is the union of the chain \(0,a,\ldots,pa\) and possibly the chain \(e+a,e+2a,\ldots,e+qa\): each chain head other than 0 must have its immediately preceding value equal to \(e\). In the latter case \(p+q=6\).

If \(e=ra\) with integer \(r\), then \(r\ge p+1\). If \(p\ge2\), the cross-chain differences run from \((r+1-p)a\) through \((r+q)a\), so \((r-1)a\) must be in the first chain: \(r\le p+1\). If \(p=1\), the second chain has five terms and its internal difference \(2a\) similarly forces \(r=2\). Thus the shape is an eight-term progression with one missing interior term.

If \(e/a\) is not integral, the internal differences of the second chain require \(q-1\le p\), and hence \(p\ge3\). If \(e/a\) is not a half-integer, no cross-chain difference can be negative: its absolute value would have residue \(-e\) modulo \(a\), not 0 or \(e\). But then the least cross-chain difference \(e+(1-p)a\) is positive and less than \(e\), also impossible. If \(e/a\) is a half-integer and \(e>a\), the consecutive cross-chain differences from \(e+(1-p)a\) to \(e+a\) also give a missing value: if the minimum is positive, it is below \(e\); otherwise they include \(a/2\), smaller than every positive difference in this case. Thus \(e=a/2\). In units \(a/2\) the two chains are the evens starting at 0 and the odds starting at 3. The largest even minus 3, if positive, must be no larger than the largest odd, giving \(p\le q+2\). Along with \(p+q=6\) and \(q-1\le p\), this gives \((p,q)=(3,3)\) or \((4,2)\). The first is the one-hole case already found. The second is the nine-term shape missing positions 1 and 7.

Up to reflection the five exponent sets \(B\) are as in the table below. Writing \(s=\max B\), the neighbors are \(z^b\) with \(b\in B\), \(|z|=1\), and \(0<\arg z<\pi/(3s)\). Their chord spectrum consists of squared lengths \(S_d=2-z^d-z^{-d}\) for positive difference steps \(d\) of \(B\), and the spokes have squared length 1. This is the **known** spectrum. All profiles except the full seven-term progression have seven positive difference steps, so the known spectrum is complete. The full progression allows one additional unknown squared length.

## Why a known radial point is necessary

There are nine points other than the origin and its seven diameter neighbors. Each has radial squared length below 1. In the complete-spectrum profiles every such length is a known chord. In the full-progression profile, not all nine points can have the same, unknown, radial squared length: that would put nine of them on a circle centered at the origin, contrary to the eight-circle obstruction. Thus in all five profiles at least one extra point \(p\ne0\) must have radial squared length \(S_d\) for one of the positive difference steps \(d\).

For the full progression, the circle about \(p\) of the unknown radius can meet the unit circle in at most two points, so at most two of its seven incidences to the neighbors are unknown. In particular at least two among the first four in arc order are known. In the other profiles take the first two, since all incidences are known.

## Exact phase certificate

Assign one allowed squared radius \(V=S_d\) and two known squared distances \(u,v\) to distinct anchors \(z^i,z^j\) selected as just described. Define \(T=1+V-u\), \(U=1+V-v\) and
\[
  \Delta=z^{j-i}-z^{i-j},\qquad
  P=Tz^j-Uz^i,\qquad Q=Uz^{-i}-Tz^{-j}.
\]
Here \(\Delta\ne0\) by the short arc. The two linear equations in \(p,\overline p\) require \(p=P/\Delta,\ \overline p=Q/\Delta\). In particular \(PQ-V\Delta^2=0\). The verifier constructs this exact norm polynomial over the integers after clearing a power of \(z\), then factors it and recomposes it to check the factorization. It removes only factors dividing \(z^m-1\) with \(m\le6s\), verified by exact division. Such factors vanish only at phase angles outside the allowed open interval. Every norm polynomial here is nonzero.

For another anchor \(z^k\), a prescribed known squared distance \(w\) requires
\[
       (1+V-w)\Delta-Pz^{-k}-Qz^k=0.
\]
Use residues modulo 1009 to rule out the remaining assignments. This is a necessary-condition test for exact complex phases, not a sampling argument. If an actual admissible phase satisfies a surviving exact norm polynomial and a chosen set of anchor equations, its minimal polynomial over \(\mathbb Q\), made primitive over \(\mathbb Z\), divides them after clearing powers of \(z\). Its reduction remains nonconstant because the verifier checks that the cleaned norm polynomial's leading and constant coefficients are nonzero modulo 1009. By Gauss's lemma its primitive factor keeps its degree and is not divisible by $z$ modulo 1009, so clearing Laurent monomial powers does not discard it. It therefore has a modular common polynomial factor with all chosen equations. For each further anchor the modular verifier uses the gcd with the product of its eight or seven known-distance equations, branching through the complementary factor only when missing a known incidence is permissible. It permits up to two misses in the full-progression profile and none otherwise. Any extra modular coincidences only make the test more permissive.

| Exponent template \(B\) | Initial radius and distance assignments | Nonconstant norm after exact stripping | Survivors |
|---|---:|---:|---:|
| \(0,1,2,3,4,5,6\) | 1,764 | 1,636 | 0 |
| \(0,2,3,4,5,6,7\) | 448 | 421 | 0 |
| \(0,1,3,4,5,6,7\) | 448 | 425 | 0 |
| \(0,1,2,4,5,6,7\) | 448 | 425 | 0 |
| \(0,2,3,4,5,6,8\) | 448 | 416 | 0 |

Thus the necessary known radial point cannot exist. Degree seven is excluded and the diameter degree is at most six.

**Replay.** With Python 3 and SymPy, run `python diameter-degree-seven.py | diff -u diameter-degree-seven-replay.txt -`. The computation enumerates only these five one-phase templates and 3,556 bounded radius/distance assignments, not planar point sets.
