# Wall-priced reflection excludes all larger connected ten-square corner pockets (2817)

Let \(Q=(0,1)^2\), prescribe ten label areas \(a=1/10\), and minimize internal perimeter \(L\) among all labeled BV partitions, counting each interior interface once and no wall length. Work with an actual global minimizer having **one geometric chamber per label**. In the regular representative of [2673][reg], let \(x\) be the number of corner interface components and \(q\) the total number of original wall-free chambers, in the notation of [2700][top].

**Theorem.** If \(q=0\) and \(x>0\), then necessarily \(x=1\) and its pocket is a single-label quarter-disk centered at a square corner. In particular the two-corner-component branch and the two- and three-label single-corner pockets are impossible in this all-wall situation. The single quarter-disk branch with all chambers touching walls is left open. The result does not assert connectedness of all minima, identify a global perimeter, or certify any optimum or uniqueness.

The proof is a separate wall-priced lower bound on the actual unequal-area filled dominant chambers. It uses no graph-family archive or candidate certificate for any other branch.

## 1. Physical filling and wall prices

By [2726][two], \(x\le2\), and when \(x=2\) the two corner components are at distinct corners. By [2747][pocket], if \(x=2\) both pockets are single-label quarter-disks; if \(x=1\) its size \(k\) is at most three. A size-one disk in the corner is the usual quarter-disk: its outer path is one arc by the component, degree and distinct-adjacency counts of [2747, §3][pocket]; stationarity makes that arc perpendicular to both walls, and its circle center is their corner. Put \(p=\sqrt{\pi a}\), its internal length.

Use the geometric Jordan pocket \(D_G\), its exterior crosscut and its actual exterior label from [2700, §1][top]. The pocket contains exactly its \(k\) complete labels. For the distinct-corner case the disks are disjoint in their interiors, as proved in [2747, §1][pocket]. Their actual exterior chambers are distinct. Filling each disk into its own exterior chamber removes exactly its corner component and extends both of that label's existing adjacent-wall traces through the corner; the unaffected labels and their wall traces do not change. A surviving owner cannot own two corners, since its original sides would then include a pair of opposite sides, excluded by [2543][upper]. The only original non-owners reaching two adjacent sides were precisely the exterior labels being filled, by the special-chamber bijection of [2700][top]. Consequently the new unequal-area partition has four different corner owners and every other remaining chamber touches just one side. The assumption \(q=0\) ensures there are no surviving wall-free chambers. This is a comparison partition obtained by literal filling, not a minimizer or equal-area competitor.

Fix the wall price \(t=3/5\). For a filled chamber \(F\) of area \(u\) and total positive wall trace \(w_F\), use the clipped-disk bounds of [2708, §1][price]:
\[
  P(F;Q)+t w_F \ge
  \begin{cases}
     B\sqrt{u}&\text{for a corner owner},\\
     C\sqrt{u}&\text{for one wall}, 
  \end{cases}
\]
where
\[
 B=2\sqrt{\pi/4+\arcsin t+t\sqrt{1-t^2}+t^2},\qquad
 C=2\sqrt{\pi/2+\arcsin t+t\sqrt{1-t^2}}.
\]
These individual inequalities have no mass upper cap and do not require the unequal-area partition to minimize: extend \(F\) by zero and use the unit disk clipped at support \(t\) in the one or two wall normals. The support is at most one on internal boundaries and at most \(t\) on the relevant wall portions. For one wall the clipped area is a half disk plus the strip integral. For adjacent walls it is a quarter disk plus two strip integrals and the full \(t\)-by-\(t\) square, which lies in the disk since \(2t^2<1\). The resulting area formula and the plane anisotropic isoperimetric inequality give the bounds above. In the filled partition every wall still has one labeled chamber almost everywhere, so \(\sum w_F=4\). Thus the wall contribution to subtract from the weighted sum is precisely \(4t\), without making any estimate of a changed tip position.

If the pocket sizes are \(k_1,\ldots,k_x\), write \(L_{\rm dom}\) for the length of the surviving dominant component. The \(x\) filled owners have areas \((k_j+1)a\), the \(4-x\) other owners have area \(a\), and the \(6-\sum k_j\) ordinary wall chambers have area \(a\). Therefore
\[
 2L_{\rm dom} \ge
 B\left(\sum_{j=1}^x\sqrt{(k_j+1)a}+(4-x)\sqrt a\right)
       + C(6-\textstyle\sum k_j)\sqrt a-4t .                \tag{1}
\]
The old length is exactly \(L=L_{\rm dom}+\sum_jL_{G_j}\).

## 2. The three strict comparisons

For two one-label pockets, \(\sum_j L_{G_j}=2p\). A single three-label pocket has, by the reflected pocket estimate [2747, Eq. (1)][pocket],
\[
      2L_G\ge p(1+2\sqrt2+\sqrt3).
\]
For a single two-label pocket we use the stronger public local estimate \(L_G>5797/5000=1.1594\) from [2747, §§2–3][pocket]. To specify its exact dependence, the opening of §2 there imposed \(q_D=1\) for the *global comparison*, but its two-cell component count \(e_G=N_G+2,\ N_G+W_G=4,\ e_G\le3\) uses only \(x=1,k=2\) and the common physical exterior chamber. Its three-arc Y is thus identical in the present \(q_D=0\) case. The local turn equations (3) of that source, the pressure cancellation locating the centered arc, the normalized two area equalities (4), the scalar bracket for \(\alpha\), and the resulting \(L_G>5797/5000\) involve only that Y and its two prescribed area-\(a\) chambers. Neither \(q_D\) nor any global perimeter debit enters those local identities or their numerical check. Only the *last* dominant reflected lower bound in that proof uses \(q_D=1\); it is not imported here, and is replaced by (1). The exact published checker and replay are pinned for inspection of this scalar estimate.

For the present arithmetic take the strict lower rationals
\[
 B>3.012,\quad C>3.282,\quad
 \sqrt a>.3162,\quad \sqrt{2a}>.4472,\quad
 \sqrt{3a}>.5477,\quad \sqrt{4a}>.6324,\quad
 p>.56,\quad \sqrt2>1.414,\quad \sqrt3>1.732.
\]
The first two follow by squaring with \(\pi>3.14159,\ \arcsin(3/5)>.643\), and \(t\sqrt{1-t^2}=.48\); the latter arcsine comparison follows from the upper quintic sine truncation at .643. The remaining floors are by rational squares. Inserting these in (1) and the pocket costs gives:
\[
\begin{array}{c|c|l}
x& \text{pocket sizes}&\text{strict lower bound for }2L\\ \hline
2&(1,1)&8.5897952\\
1&(3)&8.5888772\\
1&(2)&8.5767292 .
\end{array}
\]
All three exceed \(2(4.229706)=8.459412\), whereas [2543][upper] supplies a true equal-area competitor below that value. Thus only \(x=1,k=1\) remains when \(q=0,x>0\).

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\), comparing \(\texttt{replay.txt}\). The included standard-library rational checker verifies the strict wall-price constants and three tabulated comparisons. The local Y estimate has its own independently inspectable published proof and exact replay. No claim is made about \(q>0\) here, the one-quarter all-wall alternative, any fragmented-label case, or the minimizing value.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[two]: https://github.com/blakestone-x/math/blob/5e09667aad733fa74868cd3a513896a7defa7683/Square-Partitions/ten-square-connected-x2-q1-fourier-defect-2726/theorem.md
[pocket]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
[price]: https://github.com/blakestone-x/math/blob/fb4f52214f0788adbebec1c0d6297ba30e7271a5/Square-Partitions/ten-square-near-mass-penalty-fragment-floor-2708/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
