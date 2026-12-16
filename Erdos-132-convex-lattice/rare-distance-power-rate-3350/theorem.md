# A stronger power bound for rarely occurring distances in the plane

**Theorem.** There are absolute constants \(c>0\) and \(n_0\) such that every set \(P\) of \(n\ge n_0\) distinct planar points determines at least \(c n^{1/6006}\) positive distances that each occur in at most \(n\) unordered pairs.

This is an improvement to the exponent \(1/32768\) in [Cinna Davis's rate proof][D], which builds on [Dwij Mehta's divergence argument][M]. We use Davis's geometric lemmas at the indicated sections and give the changes to the estimates below. This is an asymptotic lower bound, not a nearly linear bound, a formal verification, or a claim to have proved the two original Erdős–Pach statements. Jiacheng Shi's [registered Lean result][S] proves those statements and does not state this exponent. The argument below received independent internal mathematical review, not external peer review.

## 1. Notation and the long-shell bound

Write \(K\) for the number of rare attained distances; call an attained distance **rich** otherwise. Set \(\eta=1/13\) and \(J=\lfloor n^{1/6006}\rfloor\). We may assume \(K\le J/2\), since otherwise the theorem follows. Counting pairs gives \(|D(P)|\le n/2+K\). Fixing two distinct points and intersecting their distance circles gives \(n\le2+2|D(P)|^2\), so there are at least \(J\) attained distances for large \(n\). As in [D, §§2–6][D], let \(\Lambda\) consist of the \(J\) largest distances, let \(r,D\) denote its minimum and maximum, let \(F\) join pairs with length in \(\Lambda\), and let \(G\) be the union of the 2-cores of the individual length graphs in \(F\).

We first prove that every circle contains \(O(n^{1-\eta})\) points. Fix any center and suppose its largest positive shell has at least \(L=Cn^{1-\eta}\) sites, with \(C\) a large absolute constant. Davis's overlap estimate (1) holds for spectra obtained by measuring distances from a pin to all sites on a shell. For two such spectra on shells of sizes \(m,m'\), with different unordered shell–pin radius pairs, it bounds overlap by
\[
O\!\left(1+n^{4/3}(mm')^{-1/3}+n^2/(mm')\right).
\]
This estimate uses only \(|D(P)|=O(n)\). Each spectrum has at least \((m-1)/2\) elements because the pin is not the center. If there are at least \(\lceil4n/L\rceil\) positive shells, choose that many pins of different radii and use the largest shell for all of them. Their spectra give \(2n-o(n)\) distinct distances after subtracting the pairwise overlaps: the total overlap is at most
\[
O\!\left((n/L)^2(1+n^{4/3}L^{-2/3}+n^2L^{-2})\right)=o(n).
\]
This exceeds \(n/2+K\). Hence there are \(O(n/L)\) positive shells, with an absolute constant independent of \(C\).

Discard the shells with fewer than \(T=n^{1-2\eta}\) sites, at a loss of \(O(n^{1-\eta}/C)\) sites, and omit the center if present. Use one pin in each remaining shell to form its own spectrum. If there is another positive shell (even one just discarded), also measure from a pin on it to the largest shell. All unordered radius pairs used are distinct, and all varying shells have size at least \(T\). The total pairwise overlap is
\[
O\!\left((n/L)^2(1+n^{4/3}T^{-2/3}+n^2T^{-2})\right)
=O(n^{1-\eta}/C^2).
\]
Here \(2/3+(10/3)\eta=1-\eta\) and \(6\eta<1-\eta\). Subtracting the overlaps and the \(O(n/L)\) rounding losses, there are at least \(n/2+L/2-O(n^{1-\eta}/C+n^{1-\eta}/C^2+1)\) distinct distances, again more than \(n/2+K\) when \(C\) is sufficiently large. If there is just one positive shell, its distances are all rare except possibly the center-to-shell length: every circle point has at most two neighbors at each chord length on that circle. A pin on the shell determines at least \((n-2)/2\) positive chord lengths. This also contradicts \(K\le J/2\). This proves the asserted circle bound.

Davis's chain argument [D, §1, estimate (2)][D] now gives \(O_{c_0}(n^{1-\eta/21})\) sites in a convex chain whose sites are mutually at least \(c_0 s\) apart and each have an incident edge of length \(s\) to \(P\). In its final step, \(b\) is a positive constant times \((m/n)^2\), and \(b^{10}m=O(n^{1-\eta})\) gives precisely the stated chain bound. The long-edge estimates in [D, §2][D] therefore give \(r>D/2\), \(\Delta(G)=O(J^2)\), \(|E(F)|=O(J^2n)\), and \(O(Jn^{1-\eta})\) irregular points as defined there. In the argument for \(r>D/2\), the at most \(2J\) covering circles would contain \(O(Jn^{1-\eta})=o(n)\) sites.

## 2. A smaller label palette and pooled conflicts

First sharpen the size of the length set \(\mathcal L\) in [D, §3][D] from \(O(J^{19})\) to \(O(J^{15})\), for the same two properties. Property 1 uses six labels. For property 2, fix the particular two contacts whose separation we want. If the common-neighbor set has no five collinear sites, start with these two contacts and extend to five with no three collinear. At a stage with \(k\le4\) selected sites, the selected sites and their pair-lines contain at most \(k+2\binom{k}{2}\le16\) candidate sites: outside the selected sites each pair-line contains at most two. There are at least 25 candidates. Davis's calibration of the three pins therefore uses five contacts **including the two desired ones**. Their labels to two distinct pins are already among the 15 used in the calibration. Once the pin separation is fixed up to boundedly many possibilities, intersections of two circles give boundedly many candidate distances, without four more labels. In the case of five collinear sites, Davis's other calibration uses nine labels (three contacts to \(p,w,a\) in his notation); adding up to four labels to locate the two desired contacts uses at most 13. Taking the union over all labels and the boundedly many role choices gives the claimed palette.

 For each exceptional point \(p\), choose one witness \(q,z,y\) as in [D, §4, condition (5)][D]: \(pq,pz\) are edges of \(G\), \(s=|q-y|\in\mathcal L\), \(|z-q|\ge s/100\), and the sine of the angle between \(q-p\) and \(z-q\) has absolute value at least \(1/100\). Partition the exceptional points by \(s\), the sign of \(\det(q-p,z-q)\), and a direction bin of width \(10^{-5}\) for \(q-p\). There are \(O(J^{15})\) classes; the lengths \(|p-q|\) need not be the same in a class.

In each class put an edge between two centers if one has an \(F\)-edge to either chosen contact of the other. Write \(m_i,e_i\) for the class size and conflict-edge count. For an independent set in such a class, the selected contacts \(q\) are distinct and strictly convex: each contact is uniquely farthest from its own center among these contacts, because its own edge is in \(F\) but the cross edges are not. For two selected centers \(p,p'\) put \(u=(p'-p)/|p'-p|\), \(v=(p+p')/2\), and \(a=(q-p)/|q-p|\), \(a'=(q'-p')/|q'-p'|\). The cross-distance comparisons give \((q-v)\cdot u,(z-v)\cdot u>0\) and \((q'-v)\cdot u,(z'-v)\cdot u<0\). Comparison of the squared distances from \(q\), respectively \(q'\), to the centers also gives \(a\cdot u>0>a'\cdot u\). Since \(|a-a'|\le10^{-5}\), both radial projections have magnitude at most \(10^{-5}\), regardless of their radial lengths. The perpendicular components of \(u\) in the two oriented radial frames have the same sign and magnitude greater than \(0.99\).

Consequently \((z-q)\cdot u\) and \((z'-q')\cdot u\) have the same sign, by the fixed determinant sign, and each has magnitude greater than \((0.99/100-10^{-5})s/100>s/20000\). If \(|q-q'|<10^{-6}s\), the opposite signs of \((q-v)\cdot u\) and \((q'-v)\cdot u\) put both within \(10^{-6}s\) of zero; either common sign for the two increments contradicts one of the strict inequalities for the \(z\)'s. Thus the contacts are mutually \(10^{-6}s\)-separated. Covering them by six convex chains, each with its chosen witnesses of length \(s\), gives independent-set size \(O(n^{1-\eta/21})\). The elementary independence bound \(m_i^2/(2e_i+m_i)\) therefore implies
\[
m_i^2\ll n^{1-\eta/21}(2e_i+m_i).
\]

Write \(E=|E(G)|\), not yet bounded linearly in \(n\). Crucially, \(\sum_i e_i\ll J^2(Jn+E)\). Across *all* classes any site \(x\) occurs as a selected contact in at most \(2\deg_G(x)\) roles. Summing this bound times \(\deg_F(x)\) counts every within-class conflict at least once. In forming \(G\) from \(F\), each of \(J\) length graphs loses at most \(n\) edges, hence \(|E(F)|\le Jn+E\). Cauchy–Schwarz over the classes gives
\[
\sum_i m_i
\ll n^{(1-\eta/21)/2}\sqrt{J^{15}}\sqrt{\sum_i(2e_i+m_i)}
\ll J^{17/2}n^{(1-\eta/21)/2}\sqrt{Jn+E}.
\]
Discarding all \(G\)-edges incident to exceptional points costs at most a constant times this bound multiplied by \(\Delta(G)\ll J^2\). The other deletion costs in [D, §5][D] are \(O(J^5 n^{1-\eta})=o(n)\). After these deletions, the rest of Davis's collinear-neighborhood argument removes \(O(n)\) edges, and the radial/transverse charging in [D, §6][D] bounds the surviving incidences by \(O(n)\). In particular neither uses a prior linear estimate for \(E\); these steps use the geometric exclusion at nonexceptional sites and the linear collection of neighborhood triples. Combining the losses gives, with \(\epsilon=\eta/21\),
\[
E\ll n+J^{21/2}n^{(1-\epsilon)/2}\sqrt{Jn+E}.
\]
For \(J=\lfloor n^{1/6006}\rfloor\) one has \(J^{11}\le n^{\epsilon/2}\), since \(6006=13\cdot21\cdot22\). Thus the second term is at most \(\sqrt{n/J}\sqrt{Jn+E}\le n+\sqrt{nE}\), and \(E\ll n+\sqrt{nE}\) implies \(E=O(n)\) by solving the quadratic in \(\sqrt{E/n}\).

## 3. A linear degree bound for the shortest rich graph

Let \(\delta\) be the smallest rich attained distance. It exists because at least \(J\) distances are attained and \(K\le J/2\). At a vertex \(p\), partition the circle of its \(\delta\)-neighbors into six half-open arcs of angle \(\pi/3\). Measured from the first neighbor of a nonempty arc, the chords to the other neighbors on that arc are distinct, positive and strictly shorter than \(\delta\), by strict chord monotonicity on this angular interval. They are therefore globally rare. Each arc contains at most \(K+1\) neighbors, and the \(\delta\)-graph has maximum degree at most \(6(K+1)\).

Let \(B_J\) be the first \(J\) convex layers. Every \(F\)-edge lies inside \(B_J\) [D, §7][D]. A disk of radius \(\delta\) contains \(O((K+1)^2)\) points by covering it with a bounded number of squares of diameter at most \(\delta\), then using the two-pin count on the at most \(K+1\) distances in a square. The packing and chain argument in [D, §7][D] thus bounds the number of sites in \(B_J\) incident to a \(\delta\)-edge by \(O(J(K+1)^2 n^{1-\eta/21})\). Multiplying by the linear degree bound, the number of \(\delta\)-edges meeting \(B_J\) is \(O(J(K+1)^3 n^{1-\eta/21})=o(n)\), since \(4/6006<1/(13\cdot21)\). Richness leaves at least \(n/2\) such edges entirely outside \(B_J\) for all sufficiently large \(n\). By the degree bound, \(n-|B_J|\ge n/[6(K+1)]\).

Each rich length in \(\Lambda\) gives more than \(n\) edges wholly in \(B_J\). Deleting vertices of degree at most one cannot decrease edges minus vertices, so each such 2-core contributes at least \(n-|B_J|\) edges. There are at least \(J-K\ge J/2\) rich lengths in \(\Lambda\), and their edges in \(G\) are disjoint. It follows that
\[
O(n)\ \ge\ |E(G)|\ \ge\ (J-K)(n-|B_J|)\ \ge\ \frac{Jn}{12(K+1)}.
\]
Thus \(K+1\gg J\), and since \(J\to\infty\), \(K\gg n^{1/6006}\).

[D]: https://github.com/1337isnot1337/solved-conjectures/blob/66011b0f6f3f049f730395861fbfef963a824fca/results/erdos-132-rare-distances/rate.md
[M]: https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md
[S]: https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-16-000044&version=1
