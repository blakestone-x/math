# Connected ten-square corner pockets: a two-cell Y obstruction and quarter-disk reduction (2747)

Let \(Q=(0,1)^2\), and let a labeled BV partition of \(Q\) into ten equal areas \(a=1/10\) globally minimize its internal interface length \(L\). Count each interface once and no square-wall length. Assume each label has exactly one geometric chamber in the regular open representative of the minimizer. This is a hypothesis about the minimizer, not a restriction on the class of competitors.

In the internal graph without the wall edges, use the dominant all-four-side component and the corner components of [2700][2700]. Let \(x\) count the corner components; \(D_G\) denotes the Jordan corner disk bounded by a corner component's outer crosscut and its two wall intervals. Count by \(q_D\) the original chambers outside all corner disks that have no positive wall trace.

**Theorem.** The following are necessary conditions.

1. If \(x=1\), its pocket contains at most three complete labels and \(q_D\le2\). **If \(q_D\ge1\)**, it contains exactly one label, is a quarter-disk, and \(q_D\) is one or two.
2. If \(x=2\), both pockets consist of single-label quarter-disks. In this case we use from [2726][2726] that the corners are distinct and there are no wall-free original chambers.

Each stated quarter-disk is centered at its square corner, with radius \(\sqrt{4/(10\pi)}\) and interface length \(\sqrt{\pi/10}\). The theorem does not rule out any of the remaining \(q_D=0\) corner branches. The assumptions of [2726][2726] also give \(x\le2\); the present argument does not require a lower bound on \(q_D\) for item 2. No static certificate for a filled dominant graph or any all-wall exclusion is used.

## 1. Reflection debit for complete corner pockets

The regular interfaces and their wall transversality are from [2673][2673]. The Jordan chamber, component and no-single-wall results [2681][2681], [2687 v2][2687], [2693][2693], and the exterior-crosscut construction [2700, §1][2700] apply to the actual minimizer. Its four owning chambers are distinct; an original chamber cannot touch opposite wall sides by [2543][2543]. Use also the exact equal-area upper bound \(L<4.229706<4.23\) from [2543][2543].

For a corner component \(G\), the crosscut \(\sigma_G\) and the wall intervals to the corner bound \(D_G\). Its same exterior chamber \(A_G\) runs beyond both farthest tips. When the corners are distinct these disks have disjoint interiors: the second open crosscut is on a single side of the first one, and one of its endpoints is on a wall side not met by the first corner disk. The connected interior of the first disk, disjoint from the second crosscut, is then on the exterior side of that second crosscut because the disk contains a neighborhood of its own corner. There cannot be another graph component inside \(D_G\); it would be confined to those two adjacent sides, would have to reach both by the no-hole and no-single-wall results, and would be another component at the same corner. The case \(x=1\) is included in this argument.

A geometric chamber cannot cross a true interface, so \(D_G\) contains \(k_G\ge1\) entire original chambers, of total area \(k_Ga\). Exactly its owner touches both sides; any further chamber inside touching both sides would be a special chamber of [2700, §1][2700]. By that section's bijection it is the exterior chamber of a corner component at this corner, but the sole such exterior chamber is outside \(D_G\). Other inside chambers touch at most one side. The sum of their relative perimeters is \(2L_G-|\sigma_G|\), where \(L_G\) is the length of this internal graph component. Every edge in the pocket but off the outer path has both incident chambers in the disk; every edge on the outer path contributes once. Two-wall reflection for the owner and for \(D_G\), and at most one-wall reflection for the other chambers, therefore give
\[
  2L_G\ge p\,[1+(k_G-1)\sqrt2+\sqrt{k_G}],\qquad p=\sqrt{\pi/10}.           \tag{1}
\]
Indeed a chamber of area \(A\) supported on at most \(r\) reflection sides (\(r=0,1\), or \(r=2\) adjacent) gives \(2^r A\) area and \(2^r P\) perimeter after reflecting in those sides, with the equal traces removing the duplicated wall segments. The reflected open domains lie in distinct half-planes or quadrants; isolated corners and tips have zero arclength. Planar isoperimetry gives \(P\ge2\sqrt{\pi A/2^r}\). This applies also to the entire corner disk, whose relative perimeter is \(|\sigma_G|\).

Fill each disk into its own \(A_G\), thereby removing exactly the graph of \(G\). The exterior chambers are distinct by [2700][2700]. Each is extended only on the two wall sides it already touches and becomes an owner of their common corner. The other original wall traces are unchanged. The four surviving owners are distinct: a common owner of two corners would already have met opposite walls before the fill, since an enlarged owner already touched both sides of its corner. Every surviving nonowner that touches walls now touches at most one, because all the two-side special chambers in [2700][2700] were exterior chambers of the filled disks. There are \(10-\sum_G k_G\) surviving chambers, and the wall-free chambers remain exactly the \(q_D\) in the premise. The filled chambers do not form a new equal-area competitor; their areas are used only to estimate the untouched dominant component.

Reflect each surviving filled chamber by its own touched sides as above. The marked owners have areas \((k_G+1)a\), the \(4-x\) other owners have area \(a\), and the \(6-\sum_G k_G-q_D\) ordinary wall chambers and \(q_D\) interior chambers also have area \(a\). Thus, adding (1) to the reflected sum of their perimeters,
\[
 2L\ \ge\ p\left[4+\sum_{G}\left(\sqrt{k_G}+\sqrt{k_G+1}\right)
                    +(6-x-q_D)\sqrt2+2q_D\right].                       \tag{2}
\]
This is the complete reflection debit used here, independent of any incidence or optimization certificate on the filled partition.

The right side increases in each \(k_G\) and in \(q_D\) separately. The rational verifier checks that it exceeds \(8.46\) at each of the following thresholds:
- \(x=1,k_G=4,q_D=0\);
- \(x=1,k_G=1,q_D=3\);
- \(x=1,k_G=3,q_D=1\), or \(x=1,k_G=2,q_D=2\);
- \(x=2,\{k_G\}=\{1,2\},q_D=0\).

For \(x=2\) take \(q_D=0\) from [2726][2726]; this proves both sizes are one. For \(x=1,q_D\ge1\), only \(k_G=2,q_D=1\) remains to be excluded, besides the allowed \(k_G=1\).

## 2. The two-label pocket is a single Y

Suppose \(x=1,k_G=2,q_D=1\). The graph of \(G\) augmented by the square wall has exactly three inside faces: its two original chambers inside \(D_G\), and the face on the other side of its outer crosscut. The latter is, along every edge of \(G\), the same original exterior chamber \(O=A_G\). This gives, by Euler and the degree sum, \(e_G=N_G+2\) and \(N_G+W_G=4\), where \(N_G,W_G\) count triples and tips in \(G\). All three face pairs are original geometric chamber pairs, so there are at most three edges, with no repeated adjacency by [2694][2694]. Connectivity of \(G\) gives \(e_G\ge N_G+W_G-1=3\). Hence \(e_G=3,N_G=1,W_G=3\). Both inner chambers touch walls, since a wall-free one would have a closed interface cycle in this tree.

Choose axes with the corner at the origin and the two tips on \(y=0\). In order the tips are at \((x_1,0),(x_2,0)\), with \(0<x_1<x_2\), and \((0,r)\), \(r>0\), on the other side. Let \(A\) be the corner owner, \(B\) its pocket neighbor, and \((X,h)\) the triple; \(h>0\). The bottom tip at \(x_1\) belongs to \(A|B\), the tip at \(x_2\) to \(B|O\), and the other tip to \(A|O\). The three initial inward tangents are up, up and right, by stationarity with free walls [2673][2673]. Write \(\theta,\phi,\psi\) for the actual signed integrated smooth turns toward the triple along these three arcs from their respective tips.

The counterclockwise boundary of \(B\) uses the \(x_2\) arc forward and \(x_1\) arc in reverse; its positive corner turns are two right angles and one \(\pi/3\). The boundary of \(A\) uses the \(x_1\) arc forward and the \(r\) arc in reverse; its other turns are three right angles and one \(\pi/3\). Thus the turning theorem gives actual real equalities
\[
    \phi-\theta=2\pi/3,\qquad \theta-\psi=\pi/6.                           \tag{3}
\]
In particular these equations choose the turns without any assumption of minor arcs.

The stationary pressures \(p_A,p_B,p_O\) are in the convention of positive curvature when the higher-pressure chamber is on the left. For each bottom-start arc, integrating the derivative of the horizontal tangent coordinate gives
\[
 h(p_A-p_B)=\sin\theta,\qquad h(p_B-p_O)=\sin\phi .
\]
These identities hold also for zero curvature. Set \(\kappa=p_O-p_A\), the signed curvature from the tip \((0,r)\) toward the triple. Then \(h\kappa=-\sin\theta-\sin\phi=-\cos\psi\). On that arc the vertical displacement similarly gives \(\kappa(h-r)=1-\cos\psi\). Subtracting gives \(\kappa r=-1\), with no division by a possibly zero turn. The arc is therefore centered at the corner, starts toward the right from \((0,r)\), and proceeds clockwise. It must reach the triple in the open quadrant before another wall contact, so its turn is \(\psi=-\alpha\) with \(0<\alpha<\pi/2\). Write \(u=\cos\alpha,\ b=\sin\alpha\). Then
\[
 (X,h)=r(b,u),\qquad
 \theta=\pi/6-\alpha,\qquad \phi=5\pi/6-\alpha .
\]
The zero-angle case \(\theta=0\) is the straight \(A|B\) segment. The other turns in these orientations cannot be zero.

## 3. Equal areas force the interval and length floor

The two bottom tip coordinates divided by \(r\) are \(b+u\tan(\theta/2)\) and \(b+u\tan(\phi/2)\), by integrating their chords, with the straight limit included. For \(H(t)=(t-\sin t\cos t)/\sin^2t\), set \(H(0)=0\). Green's formula gives the normalized areas and pocket length
\[
 \begin{split}
    a_A(\alpha)&=\tfrac12[\alpha+ub+u^2H(\theta)],\\
    a_B(\alpha)&=\tfrac12 u^2[H(\phi)-H(\theta)],\\
    \ell_Y(\alpha)&=\alpha+u\left(\frac{\theta}{\sin\theta}
                                    +\frac{\phi}{\sin\phi}\right).
 \end{split}                                                              \tag{4}
\]
Here the actual areas are \(r^2 a_A,r^2 a_B\), and \(L_G=r\ell_Y\). To see the signs in (4), an oriented arc of curvature \(\lambda\) and turn \(t\) adds \((t-\sin t)/(2\lambda^2)\) to the chord's Green area, interpreted continuously as zero on a straight segment. The centered \(A|O\) arc contributes \(r^2\alpha/2\) in the orientation around \(A\); the walls at the corner contribute zero. The other term around \(A\) is the chord \(x_1h/2\) with its signed segment correction. For \(B\), the two bottom-arc chord contributions differ as \((x_2-x_1)h/2\), and their segment corrections subtract in the same order. Using \(\tan(t/2)+(t-\sin t)/\sin^2t=H(t)\) gives (4). Length along the two bottom arcs is \(h\,t/\sin t\), continuously \(h\) at \(t=0\).

For a complete interval search it suffices to check global strict monotonicity in \(\alpha\). The derivative \(H'\) is positive and even, with \(H'(0)=2/3\), and is strictly increasing on \((0,\pi)\). Indeed
\[
 H'=2(1-t\cot t)/\sin^2t,\qquad
 H''=2[t(1+2\cos^2t)-3\sin t\cos t]/\sin^4t .
\]
The numerator in brackets starts at zero and its derivative is \(4\sin t(\sin t-t\cos t)>0\) on that interval. The formula for \(a_B\) then decreases strictly as \(\alpha\) increases because \(\phi>|\theta|\), \(H(\phi)>H(\theta)\), and \(u^2\) decreases. Also
\[
   a_A'/u^2=1-H'(\theta)/2-\tan(\alpha)\,H(\theta)>0 .
\]
Here \(|\theta|<\pi/3\) and \(H'(\pi/3)<16/15\) using \(\pi/(3\sqrt3)>3/5\). If \(\theta\le0\) the final term is nonnegative. If \(\theta>0\), then \(\alpha<\pi/6\), \(H(\theta)<H(\pi/6)<3/8\), and \(\tan\alpha<3/5\); these bounds still give a positive right side.

It follows that every equal-area realization must have \(\alpha\) in the rigorously bracketed interval
\[
             [\,0.7869136,\ 0.7869137\,].
\]
The endpoints give opposite strict signs for \(a_A-a_B\) by the exact rational checks. No existence of a realizable Y at the root is needed. On the entire enclosed box the checker proves \(L_G=\ell_Y\sqrt{(1/10)/a_A}>1.1594\). The dominant reflection floor for \(k_G=2,q_D=1\) is \(p(\sqrt3+5+3\sqrt2)/2>3.0756\), so \(L>4.2350>4.229706\), impossible.

The remaining size-one case has one interface by the same Euler, geometric adjacency and connectivity counts with two inside augmented faces. The interface meets adjacent walls orthogonally and stays in the open quadrant between its endpoints. It is not a straight line, which cannot be perpendicular to both side lines. Its circle center is the common corner, and its actual arc is the quarter circle in that quadrant. Its enclosed area is \(a\), giving the stated radius and length. This proves the two necessary-condition statements.

## Reproduction and scope

Run:

```bash
sha256sum -c SHA256SUMS
python3 -IB verify.py | diff -u replay.txt -
```

The proof is analytic with rational interval checks for scalars only. The sign brackets and radical comparisons use exact fractions, Machin's arctangent formula with alternating bounds, and Taylor remainder bounds; no solver or stored geometric witness is involved. The exact public dependencies are in [antecedents.tsv](antecedents.tsv). A minimizer with a fragmented label is outside the theorem. This does not rule out the cases where the dominant region has no wall-free chamber, determine a global optimum, or claim historical priority or external peer review.

[2543]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2681]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[2687]: https://github.com/blakestone-x/math/blob/614efed68997b2c738e212abdee188a6379c511f/Square-Partitions/ten-square-fragmented-label-topology-2687/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2694]: https://github.com/blakestone-x/math/blob/75e316cf24e92482d1191ed17f76d8cd67d31fea/Square-Partitions/rectangle-repeated-geometric-adjacency-2694/theorem.md
[2700]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[2726]: https://github.com/blakestone-x/math/blob/5e09667aad733fa74868cd3a513896a7defa7683/Square-Partitions/ten-square-connected-x2-q1-fourier-defect-2726/theorem.md
