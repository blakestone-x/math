# One quarter-pocket and one interior chamber cannot coexist in a connected ten-square minimum (2755)

Let \(Q=(0,1)^2\) and let a global minimizer among labeled BV partitions of \(Q\) of ten equal areas \(a=1/10\) have exactly one geometric chamber per label. Internal perimeter \(L\) counts each internal interface once, without square walls. Let \(x\) count the corner components and \(q_D\) count wall-free chambers outside the corner disks, as in [2700][2700] and [2747][2747].

**Theorem.** There is no such minimizer with \(x=1,q_D=1\). The exact marked-octagon lower bound is \(4.230081\), against the exact equal-area upper bound \(4.229706\) of [2543][2543]. The conclusion does not extend to \(q_D=0\) or to fragmented labels.

## 1. Fill the one quarter-disk and retain its wall traces

By the public theorem [2747][2747], the premise \(x=1,q_D=1\) forces exactly one quarter-disk pocket, with radius \(r=\sqrt{2/(5\pi)}\) and perimeter \(P_0=\sqrt{\pi/10}\). Thus there is precisely one original wall-free chamber. By [2700, §1][2700], its unique actual exterior chamber \(J\) touches the same adjacent walls, with trace extending beyond both pocket tips. Fill the quarter-disk into \(J\), removing just its quarter-circle interface and its two tips. It now is a corner owner of area \(2a\) and its trace on **each of these two actual walls has length at least \(r\)**: filling transfers the whole wall interval from the corner to the old tip to that trace. Its old trace is already on the same two sides, so no additional side is acquired. The other surviving chambers have unchanged masses \(a\) and traces. The resulting four owners are distinct, and all eight wall chambers have exactly one cyclic wall run by the original wall-run and exterior-chamber description. No two surviving exterior chambers merge or gain a new adjacency.

By [2700, (1)][2700], the original \(m=10,x=1,q=1\) graph has eight triples, ten tips and seventeen edges. Removal of the pocket leaves the connected dominant component with eight triples, eight wall tips and sixteen edges, dividing nine filled chambers. Its augmentation by the square wall is bridgeless: the wall edges are on the wall cycle and the remaining internal edges have two distinct incident faces. Its maximum degree is three so it has no cut vertex. The corresponding filled chamber boundaries are Jordan. Compare [2673][2673], [2681][2681], and the original component geometry of [2700][2700]. No minimizing or stationarity property is assumed of the auxiliary unequal-area partition.

## 2. The marked octagon and its complete representatives

Place one dual vertex in each wall run and one in the sole wall-free chamber. Across each internal edge choose one crossing and join it to the two chosen vertices, within their respective Jordan disks; the paths in a chamber can be drawn disjoint except at their common vertex by transfer of chords (or radii) from a round disk. For a wall chamber the paths toward its two wall-tip edges bound the part of the disk adjacent to its wall run: choose those crossings closest to the run on the two sides in the cyclic boundary order. The paths toward all other crossings can be drawn to the interior side of the first two. These wall-tip dual edges therefore give the outer cycle through the eight boundary vertices. No two dual edges join the same geometric chamber pair by [2694][2694]. Every internal edge of the dominant graph has at least one triple endpoint, since a single edge with two tips would be a separate component. Its dual edge thus belongs to a triangle of three distinct local chambers. In particular there are no dual bridges. The plane graph has nine vertices, sixteen edges and an eight-edge outer cycle, so its eight bounded faces have total boundary degree 24 and all are triangles.

The only interior vertex has a cyclic set of at least three distinct wall neighbors. Every consecutive neighbor pair bounds a triangle with the center; the rest of the disk decomposes into the polygonal sectors between those pairs and their intervening wall runs. To enumerate the sectors, root a polygon at its closing edge and choose its unique incident triangle; the two remaining subpolygons are checked recursively, down to their two-vertex segments. Enumerating the center neighbor sets and every independent sector triangulation gives exactly 1,287 different edge masks. This is the enumeration in the verifier, not one supplied by the witness generator.

Give the filled owner mark 2, the other three owners mark 1 and the four ordinary wall runs mark 0. The mass units \(u_i=|F_i|/a\) are \(\max(1,w_i)\) for a wall run of mark \(w_i\) and 1 for the interior chamber. Starting with the bottom wall and traversing the runs counterclockwise, mark zero touches the current side only, and each nonzero mark touches the current and the next side, advancing by one. Thus a change of starting run or orientation is a square isometry on the wall incidences, also when the initial run owns a corner. We quotient words by this eight-position dihedral action and, at each word, triangulations only by the stabilizer of that exact word. The verifier generates nineteen marked words. The unique 2 rules out any nonidentity stabilizer rotation. Exactly 00100121, 00111002 and 01010102 admit a stabilizing reflection; each has 659 graph representatives (31 raw graphs fixed by reflection). Each other word has 1,287. The total is 22,569 graph representatives out of 24,453 raw word/triangulation pairs.

## 3. Integer weighted Wulff score with the quarter-disk trace charge

Assign to each of the nine filled chambers a nonempty convex hull \(K_i\) of integer planar points in units scaled by \(D=10^6\), with support \(h_i\) and doubled lattice area \(S_i\). Planar anisotropic isoperimetry on the group extended by zero outside the square, as in [2721, §2][2721], gives \(\sqrt{u_i S_i/5}\le\int_{\partial^*F_i}h_i(\nu_i)\,d\mathcal H^1\). Translating the body does not affect the full integral by zero total normal flux, and degenerate hulls follow by parallel-body approximation. If all pairwise distances between a vertex of \(K_i\) and one of \(K_j\) are at most \(D\), the support sum \(h_i(n)+h_j(-n)\le D\) for all unit \(n\). This bounds the combined internal interface integral for that pair.

Let \(Z_s\) be the maximum support \(h_i(n_s)\) among chambers with trace on side \(s\) of outward normal \(n_s\). The \(J\) trace on each side it touches has length \(\tau\ge r\), so on that side the wall integral is at most
\[
     Z_s-\tau(Z_s-h_J(n_s))\le Z_s-r_0(Z_s-h_J(n_s)),
     \qquad r_0=0.356824<r .
\]
The remaining sides have their unmodified \(Z_s\) bound, because their traces sum to one. This is valid for negative as well as nonnegative supports. Summing group inequalities and adding back the removed quarter-circle, we get
\[
\begin{split}
 DL\ \ge\
 &\sum_i\operatorname{isqrt}\!\left(\left\lfloor u_iS_i/5\right\rfloor\right)
      -\sum_sZ_s+\operatorname{isqrt}\!\left(\left\lfloor D^2\pi_0/10\right\rfloor\right)\\
 &+\sum_{s:J\ \mathrm{touches}\ s}\left\lfloor r_0(Z_s-h_J(n_s))\right\rfloor ,
\end{split}
\]
where \(\pi_0=3.141592653589<\pi\) and \(\operatorname{isqrt}\) is integer downward square root. The verifier checks \(\pi_0<\pi\) and \(r_0<r\) by Machin's formula with alternating rational bounds. The extra trace credits are particular to the true quarter-disk fill; an arbitrary heavier corner owner need not have these guaranteed traces.

## 4. Static certificate

The exact verifier reconstructs the integer hulls from plain JSON Lines of explicit vertices. It checks shoelace areas, wall support maxima, trace credits and the integer lower score above. It accepts coverage of a target only if every graph edge passes its pair's exact squared-distance test. This is a static arithmetic check independent of the floating-point witness proposal procedure. The exact census below follows from replay of every pool. No all-wall result is used.

| Weighted word | Targets | Body lists | Weakest certified floor |
|---|---:|---:|---:|
| 00001112 | 1,287 | 197 | 4.230084 |
| 00001121 | 1,287 | 331 | 4.230081 |
| 00010112 | 1,287 | 392 | 4.230082 |
| 00010121 | 1,287 | 506 | 4.230086 |
| 00010211 | 1,287 | 491 | 4.230086 |
| 00011012 | 1,287 | 623 | 4.230082 |
| 00011021 | 1,287 | 723 | 4.230082 |
| 00011102 | 1,287 | 407 | 4.230082 |
| 00100112 | 1,287 | 490 | 4.230082 |
| 00100121 | 659 | 333 | 4.230086 |
| 00101012 | 1,287 | 738 | 4.230084 |
| 00101021 | 1,287 | 802 | 4.230084 |
| 00101102 | 1,287 | 705 | 4.230083 |
| 00101201 | 1,287 | 728 | 4.230083 |
| 00102011 | 1,287 | 799 | 4.230083 |
| 00110012 | 1,287 | 838 | 4.230081 |
| 00110102 | 1,287 | 779 | 4.230082 |
| 00111002 | 659 | 304 | 4.230083 |
| 01010102 | 659 | 470 | 4.230082 |
| **Total** | **22,569** | **10,656** | **4.230081** |

Every target is covered. The strict comparison \(4.230081>4.229706\) contradicts global minimality in this branch.

**Separate consequence.** By this theorem and the published [2751][2751], the \(x=1\) case cannot have \(q_D\ge1\). Since [2726][2726] bounds \(x\le2\) and gives no wall-free chamber when \(x=2\), a connected-label minimizer with a wall-free chamber outside its pockets must have \(x=0\). Nothing just proved excludes \(q_D=0\).

## Reproduction

Run:

```bash
sha256sum -c SHA256SUMS
python3 -IB verify.py | diff -u replay.txt -
```

The [archive ledger](archive.md) gives the exact plaintext word format and hashes. The supporting generate.py is the optional floating-point proposal search, not needed by the proof checker. The [antecedent ledger](antecedents.tsv) gives the exact published inputs. No external peer review or originality priority is asserted.

[2543]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2681]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[2694]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[2700]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[2721]: https://github.com/blakestone-x/math/blob/97b514b7a00f13036361aac9e57dae046b9000c5/Square-Partitions/ten-square-connected-all-wall-tree-2721/theorem.md
[2726]: https://github.com/blakestone-x/math/blob/5e09667aad733fa74868cd3a513896a7defa7683/Square-Partitions/ten-square-connected-x2-q1-fourier-defect-2726/theorem.md
[2747]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
[2751]: https://github.com/blakestone-x/math/blob/5eb3b09355c9c0e2f422079b1db8ada838a31aff/Square-Partitions/ten-square-quarter-pocket-q2-virial-fourier-2751/theorem.md
