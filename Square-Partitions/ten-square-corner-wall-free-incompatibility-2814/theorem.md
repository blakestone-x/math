# Corner components and wall-free chambers cannot coexist in a connected ten-square minimum (2814)

Let \(Q=(0,1)^2\) and minimize internal perimeter \(L=\frac12\sum_i P(E_i;Q)\) among labeled BV partitions into ten equal areas \(a=1/10\). Assume every label has exactly one geometric chamber in the regular open representative of an actual global minimizer. Following [2700][top], let \(x\) be the number of corner components of the internal interface graph, let \(q\) be the number of **all** original wall-free chambers, and let \(q_D\) count the original wall-free chambers outside all corner disks.

**Theorem.** If \(x>0\), then \(q=0\). Equivalently an actual global minimizer with connected labels and any wall-free chamber has no corner component. In particular, using separately published [2794][one] and [2721][tree], \(q=1\) is impossible and the only remaining possibilities are \(x\in\{1,2\},q=0\) or \(x=0,q\ge2\). This does not exclude any of those remaining cases, prove label connectedness, or identify a global perimeter or optimizer.

The new step is a wall-reflection estimate that counts wall-free chambers **inside** a corner pocket as well as outside. We use no all-wall certificate on a filled graph and no pending or held result.

## 1. One pocket, with all wall-free chambers counted

By [2726][two], \(x\le2\), and \(x=2\) already implies \(q=0\). Suppose \(x=1\), with corner interface component \(G\), corner Jordan disk \(D_G\) and its outer crosscut \(\sigma_G\), as in [2700, §1][top] and [2747, §1][pocket]. Set \(k\) equal to the number of original chambers inside this disk. Each is a full label: a chamber is connected and cannot cross the actual interface. The unique exterior chamber on the outer crosscut touches the same two sides beyond both farthest tips. The interior corner owner is unique. Any other chamber inside touching both adjacent sides would be special, hence the exterior neighbor of another corner component at that same corner by [2700][top]; this is impossible since the sole exterior neighbor described by that bijection is outside \(D_G\). Thus all \(k-1\) non-owning inside chambers touch at most one side. Let \(r\) of them be wall-free. In particular \(q=q_D+r\); no original wall-free chamber is lost in this accounting.

Write \(P=\sqrt{\pi a}\). A planar chamber of area \(A\) touching at most \(j\) reflection sides, for \(j=0,1,2\) and an adjacent pair in the last case, has internal perimeter at least \(2\sqrt{\pi A/2^j}\). Reflect across the stated lines: the copies have disjoint interiors, the matching wall traces remove those boundary contributions, and planar isoperimetry yields the stated lower bound. The same double reflection of the entire corner disk gives \(|\sigma_G|\ge P\sqrt{k}\). The sum of the relative perimeters of its inside chambers equals \(2L_G-|\sigma_G|\), where \(L_G\) counts the original interface arcs on and inside the pocket once. Therefore
\[
 2L_G\ \ge\ P\big[1+(k-1-r)\sqrt2+2r+\sqrt{k}\big].            \tag{1}
\]
The owner costs \(P\), an inside chamber reaching a single side costs at least \(\sqrt2 P\), and a wall-free one costs at least \(2P\). The last term is the added outer crosscut.

Fill \(D_G\) into its physical exterior chamber, removing exactly \(G\) and leaving the original dominant component, of length \(L_{\rm dom}\). As in [2747, §1][pocket], the filled owner has mass \((k+1)a\) and no new contacted side; the four filled corner owners remain distinct, since a prefill chamber owning two corners after this edit would already touch opposite walls. Every surviving nonowner that touches a wall touches just one side, because the only original special chamber was the exterior chamber being filled. There are three unchanged corner owners of area \(a\), \(6-k-q_D\) other one-wall chambers of area \(a\), and \(q_D\) wall-free chambers of area \(a\). The filled chambers form an auxiliary **unequal-area** partition, used only for these reflection estimates:
\[
 2L_{\rm dom}\ \ge\ P\big[\sqrt{k+1}+3+(6-k-q_D)\sqrt2+2q_D\big].
                                                               \tag{2}
\]
Adding (1) and (2) gives the desired total-\(q\) estimate:
\[
       2L\ \ge\ P\big[4+\sqrt{k}+\sqrt{k+1}+(5-q)\sqrt2+2q\big].
                                                               \tag{3}
\]
A wall-free chamber creates the same extra debit \(P(2-\sqrt2)>0\) whether originally inside or outside the pocket.

## 2. Closing \(x=1,q\ge1\)

Assume \(q\ge1\). By [2747][pocket], \(k\le3\). If \(k=3\), (3) is smallest for \(q=1\) in this range and already exceeds \(8.46\):
\[
 P(8+\sqrt3+4\sqrt2)>(.56)(8+1.73+4\cdot1.41)=8.6072>8.46 .
\]
The rational floors follow from \(\pi>3.14\) and exact squaring. This contradicts \(L<4.229706<4.23\) from [2543][upper].

If \(k=2\), the graph of \(G\) augmented by the square wall has its two inside faces and the one outside face. This is the counting step of [2747, §2][pocket], which uses \(x=1,k=2\) and the common exterior chamber, not the location of a wall-free chamber. For completeness let \(N_G,W_G,e_G\) be its interior triples, wall tips and internal edges. Euler and the degree sum give \(e_G=N_G+2\) and \(N_G+W_G=4\). The three face pairs are three distinct actual geometric chamber pairs, so \(e_G\le3\) by [2694][adj]. Connectivity gives \(e_G\ge N_G+W_G-1=3\). Thus \(G\) is a tree with three edges. No inside chamber is wall-free: by the Jordan-boundary statement [2681][holes] its entire closed boundary would be a cycle of this tree. Consequently \(r=0\), so \(q=q_D\ge1\). But [2747][pocket] already forces \(k=1\) when \(x=1,q_D\ge1\).

It follows that \(k=1\) in every \(x=1,q\ge1\) case. The pocket is its corner-owning chamber, so \(r=0\) and \(q=q_D\). By [2747][pocket] it is the one-label quarter-disk, and \(q_D=1\) or 2. Public [2751][qtwo] excludes \(q_D=2\) under these hypotheses; public [2755][qone] excludes \(q_D=1\). This contradiction proves the theorem including the case in which it was not initially known whether the interior chamber lay inside the corner disk.

## Reproduction and limits

The proof is analytic and the small standard-library \(\texttt{verify.py}\) checks only the stated rational reflection threshold. Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\), comparing \(\texttt{replay.txt}\). All geometric inputs are cited above at immutable commits. In particular no proof about \(x=0,q=2\) or \(q=3\) is used. No additional placement claim for \(q=0,x>0\) follows.

[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[two]: https://github.com/blakestone-x/math/blob/5e09667aad733fa74868cd3a513896a7defa7683/Square-Partitions/ten-square-connected-x2-q1-fourier-defect-2726/theorem.md
[pocket]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[adj]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[qtwo]: https://github.com/blakestone-x/math/blob/5eb3b09355c9c0e2f422079b1db8ada838a31aff/Square-Partitions/ten-square-quarter-pocket-q2-virial-fourier-2751/theorem.md
[qone]: https://github.com/blakestone-x/math/blob/a562b2ca38d83d7a9a7dbb081567ad7c1a6b7738/Square-Partitions/ten-square-one-quarter-one-inner-2755/theorem.md
[one]: https://github.com/blakestone-x/math/blob/ab333e424f4e3138be2e53b715b815fb5711f1f9/Square-Partitions/ten-square-connected-one-interior-all-words-2794/theorem.md
[tree]: https://github.com/blakestone-x/math/blob/97b514b7a00f13036361aac9e57dae046b9000c5/Square-Partitions/ten-square-connected-all-wall-tree-2721/theorem.md
