# A four-chamber bound for strip onset and a four-label junction gate (2972)

Count each internal interface once and do not charge the walls of \(Q_W=(0,W)\times(0,1)\). For \(k\ge4\) equal-area labels let \(W_*(k)\) be the strip-onset aspect in [2940]. Set
\[
g=\frac{\pi}{6}+\frac{\sqrt3}{4},\qquad R_0=6-4g.
\]

**Theorem.** For all \(k\ge4\),
\[
 W_*(k)\ge k(3/2-g).
\]
For \(k=10\) this lower bound is about \(5.433885225\). For four labels and \(W\ge2\), every minimizer has at most three interior triple junctions, including when labels are fragmented. At \(W=R_0\), a minimizer without junctions must consist of three vertical interface segments dividing the rectangle into four equal full-height strips. The theorem does not identify the exact onset or rule out minimizers with one, two, or three junctions.

## Competitor

For \(R\ge1\) write \(f(y)=\sqrt{1-\min(y,1-y)^2}\) and draw
\[
x_L(y)=R/4+g-f(y),\qquad x_R(y)=R-x_L(y).
\]
Add the horizontal segment between these graphs at \(y=1/2\). The left graph lies to the right of the wall because \(x_L\ge R/4+g-1>0\); symmetry gives the right wall margin. Their separation is at least \(R/2-2g+\sqrt3>0\), since \(g\in(3/4,1)\) and \(\sqrt3>3/2\). The partition has four connected chambers. By direct integration \(2\int_0^{1/2}\sqrt{1-y^2}\,dy=g\). The two exterior chambers each have area \(R/4\); the center chamber splits into equal halves by reflection at \(y=1/2\). Each graph consists of two radius-one circular arcs turning through \(\pi/6\); the connector has length \(R/2-2g+\sqrt3\). Thus total interface length is \(R/2+2g\), below \(3\) on \(1\le R<R_0\).

In width \(W\) put this block at one end with \(R=4W/k\); add \(k-4\) full-height strips of width \(W/k\). This costs exactly \(k-4\) extra vertical interfaces, including the interface between the block and the remaining strips if \(k>4\). The resulting equal-area competitor beats \(k-1\) for \(W\) sufficiently close from below to \(kR_0/4\), which proves the onset bound by [2940]. Equality of this competitor with strips at the endpoint does not show either is optimal there.

## Junction count

Use the regular finite graph for any minimizer from [2673]. For four equal labels each area is \(a=W/4\). Write \(\lambda_i\) for whole-label relative perimeters, \(L\) for length, and \(N\) for the number of interior triples. Horizontal compression to the unit square preserves area fraction and does not increase interface lengths. Applying the oriented signed-wall cut bound [2599] with fraction \(1/4\) gives each \(\lambda_i\ge\sqrt{\pi}/2>7/8\), regardless of fragmentation. The strips give \(L\le3\), so \(\sum_i\lambda_i=2L\le6\). Convex maximization on the translated nonnegative simplex (put all excess in one coordinate) gives \(S=\sum_i\lambda_i^2\le219/16\).

For \(q_i=p_i-\tfrac14\sum_jp_j\) with stationary label pressures \(p_i\), [2671] gives \(XY/W=a\sum_i q_i^2-\tfrac12\sum_i\lambda_i q_i+N\sqrt3/4\), where \(X+Y=L\) and \(X,Y\ge0\). Center the perimeter vector at \(L/2\) and complete the square. The subtraction is \((S-L^2)/(16a)\), which, combined with \(XY/W\le L^2/(4W)=L^2/(16a)\), gives \(N\sqrt3/4\le S/(16a)\). Consequently \(N\le219/(16\sqrt3W)<4\) if \(W\ge2\).

## The zero-junction sector at \(R_0\)

For \(N=0\) use the unbranched component classification recalled in [2951, §2]: every arc is either a spanning orthogonal segment or a proper corner quarter-circle; distinct maximal corner caps are disjoint, and caps at the same corner are nested. This classification uses the finite regular graph and the component-side theorem [2693], not the three-label bound on junctions. Spanning segments are mutually parallel and divide the rectangle into slabs. In a slab the region outside the maximal caps is one chamber. If there are \(j<3\) spanning segments, there are at most \(j+1\) such outside chambers, each of area at most \(a\) even if labels repeat. The other chambers, which are layers in the same-corner cap chains, therefore have total area at least \((3-j)a\). A layer of area \(u\le a\) has outer arc length at least \(\sqrt{\pi u}\ge\sqrt\pi\,u/\sqrt a\). Charge each layer to its own outer arc once. Then \(L\ge j+(3-j)\sqrt{\pi a}>3\) since here \(R_0>2\). If there are three or more spanning segments, \(L\le3\) permits just three vertical unit segments and no other arcs. The area constraints then give the equal widths. This also explains why an exclusion of length below \(3\) in the three remaining junction counts, at this single aspect, would identify the exact onset via [2940].

For background on numerical confined-bubble competitors see [Cox–Flikkema]. No historical priority claim is made for the drawing. The result here is the explicit bound for equal fractions and the stated narrow structural gate, not a proof of four-region optimality.

[2940]: https://github.com/blakestone-x/math/blob/d076a9ea92d367d9c4101561c5ba7a5e1ee56ede/Square-Partitions/rectangle-metric-concavity-strip-transition-2940/theorem.md
[2951, §2]: https://github.com/blakestone-x/math/blob/024cfa1acadee45f91ca33ffe8a15572b8a87b2e/Square-Partitions/three-equal-rectangle-global-minimum-2951/theorem.md
[2599]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[2671]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[Cox–Flikkema]: https://doi.org/10.37236/317
