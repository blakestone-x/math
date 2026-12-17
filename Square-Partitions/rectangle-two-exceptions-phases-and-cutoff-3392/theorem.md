# Two exceptions: phase diagram, critical imbalance and a unit-area cutoff

This note builds on the [two-exception profile](https://github.com/blakestone-x/math/blob/9f109d4ccca648c8322b1ff8096c75bed8c8e0df/Square-Partitions/rectangle-two-arbitrary-exceptional-areas-3388/theorem.md), abbreviated [P]. We give all transitions and two critical area ratios. We also lower the sufficient ordinary-area hypothesis from \(166\) to **one** (in fact slightly less). The shape theorem of [P] is used only in its already established large-area range.

Normalize the rectangle height to one. Use \(r\ge2\) ordinary labels and two exceptions \(0<a\le b\), with no connectedness assumption. Write
\[
 K=\sqrt{4\pi/3-\sqrt3},\quad h=K^{-2},\quad
 g=\pi/6+\sqrt3/4,\quad
 \phi(v)=\min(1,K\sqrt v),\quad P=\phi(a)+\phi(b).
\]
In the notation of [P, §§1–2], \(D=2H(b/2,a/2)-1\) is the paired-Y score on the short chart, infinite if absent, and \(T=\min(P,D)\). The four types are two caps (**CC**), cap and strip (**CS**), two strips (**SS**), and the paired drawing (**Y**). We count types here, not placements; [P, §1] gives all placements including ties.

## 1. Statements

Put \(d_-\) equal to the smaller positive solution of \(2a+2g-1=2K\sqrt a\), and \(d_+=3/2-g\). There is a unique \(a_0\in(0,h)\) such that \(D(a_0,h)=1+K\sqrt{a_0}\), and a unique \(b_1>h\) such that \(D(h,b_1)=2\). Rational brackets are
\[
\begin{aligned}
 .02077806&<a_0<.02077809,& .14957118&<d_-<.14957119,\\
 .4070435802&<h<.4070435803,& .54338852&<d_+<.54338853,\\
 .69189549&<b_1<.69189562 .
\end{aligned}
\]

**Phase theorem.** In the wedge \(0<a\le b\) there are exactly two triple points:
\[
 (a_0,h):\quad CC=CS=Y,\qquad (h,b_1):\quad CS=SS=Y .
\]
The paired type wins precisely on the following closed region, with ties on the transition curves:
\[
 a_0\le a\le d_+,\qquad
 \begin{cases}
       U(a)\le b\le V(a), & a\le d_-,\\
       a\le b\le V(a),    & a\ge d_- .
 \end{cases}
\]
Here \(U\) decreases strictly from \((a_0,h)\) to \((d_-,d_-)\) along \(D=K(\sqrt a+\sqrt b)\). The upper boundary \(V\) increases strictly from \((a_0,h)\) to \((h,b_1)\) along \(D=1+K\sqrt a\), then decreases strictly to \((d_+,d_+)\) along \(D=2\). All graph pieces are continuous and analytic on their open intervals. On the open diagonal segment \(d_-<a=b<d_+\) only Y wins.

Elsewhere use the independent choices in \(P\), including at the ties with Y. Namely CC means \(b\le h\), CS means \(a\le h\le b\), SS means \(h\le a\); allow each of these whose condition holds when \(P=T\).

**Ratio theorem.** Fix \(R=b/a\ge1\) and increase \(a\) along that ray. Write
\[
 R_0=h/a_0\in(19.59003,19.59007),\qquad
 R_1=b_1/h\in(1.6998069,1.6998073).
\]
For \(1\le R<R_0\) the paired phase occupies one nondegenerate closed interval and is strictly better in its interior. It enters from CC and exits into SS for \(R<R_1\), through the second triple point for \(R=R_1\), and into CS for \(R>R_1\). At \(R=R_0\) the paired phase occurs only at the first triple point. For \(R>R_0\) it never occurs. Thus a \(19:1\) imbalance can admit a uniquely winning paired type; a \(20:1\) imbalance cannot.

![Numerical illustration of the four types, the transition curves and the two triple points.](phases.svg)

**Cutoff theorem.** Put
\[
 \alpha=\sqrt{2\pi},\qquad c=2K-\alpha,\qquad
 q_0=c(\sqrt{a_0}+\sqrt h),\qquad
                   \tau=\frac{(2+q_0)^2}{2\pi}.
\]
Then \(.98782<\tau<.98783\). Whenever every ordinary area is at least \(\tau\), the exact minimum is \(r-1+T(a,b)\), and the drawings in [P, §1] give every minimizer and all the stated phases. This is a sufficient cutoff, not a claim that \(\tau\) itself is sharp for the partition problem.

## 2. Fixed smaller area and rays

We first reason about scores, independent of the ordinary areas. Use the chart notation of [P, §2]. On its active part \(D\le P\) we have
\[
  D_a=p_a=\sin(v_-)/z>0,\qquad D_b=p_b=\sin(v_+)/y>0,\qquad
           \sqrt a\,p_a,\ \sqrt b\,p_b<K/2.                            \tag{1}
\]
The strict bounds are proved for the paired entry in [P, §3]. The active set is relatively closed in the positive wedge by [P, §2], each active point has a locally analytic continuation, and every active point has \(b<.692\). Thus a strict win continues locally and there is no disappearance of an active branch at a chart boundary.

On the diagonal the paired expression, where present, is \(2a+2g-1\), with \(x=a-M(\pi/6)/2\). This lies on the short chart throughout \([d_-,d_+]\): \(M(\pi/6)/2\in(.09,.091)\). For \(a\le h\) the difference from \(2K\sqrt a\) decreases strictly since \(2-K/\sqrt a\le2-K^2<0\). It vanishes at \(d_-\). For \(a\ge h\) compare with 2, giving the root \(d_+\). A missing chart cannot win. Hence the diagonal winners are exactly as stated.

At fixed \(a\le h\), any paired win continues towards \(b=h\), strictly after the starting point: as \(b\) increases below \(h\) the difference \(D-P\) has strictly negative derivative by (1), and above \(h\) it has strictly positive derivative. If \(a>h\), the same argument continues every win down to \(b=a\). The continuation follows by closedness and the indicated one-sided strict derivative at any putative first stop. Thus every nonempty winning section is a closed interval containing \(b=\max(a,h)\), possibly a singleton.

On the line \(b=h\), a paired win continues strictly as \(a\) increases to \(h\) by (1). It cannot hold near zero, since \(2H\ge2\pi/3>2\) but \(1+P\to2\). At \(a=d_-\) there is strict victory at \(b=h\) by continuing from the diagonal. Hence there is exactly one tie \(a_0\in(0,d_-)\). These facts prove the section description, including both triple points. The implicit function theorem and (1) give the claimed analytic pieces and strict derivative signs. Continuity at junctions follows from relative closedness, the uniform upper bound on \(b\) and uniqueness of each indicated tie in its section.

Clearly \(U(a)/a\) and the descending piece \(V(a)/a\) decrease strictly. On the ascending piece, set \(t=2y-1,\ \delta=v_+-\pi/6\) as in [P]. Direct substitution using \(J(w)-2\sin(w)M(w)=\cos w\) gives
\[
 H-ap_a-bp_b=(\sqrt3/2-x)\cos\delta-(t/2)\sin\delta=:Q<1 .
\]
At \(b=V(a),\ H=1+K\sqrt a/2\). Implicit differentiation yields
\[
           aV'(a)-V(a)=\frac{K\sqrt a/2-ap_a-bp_b}{p_b}
                       =\frac{Q-1}{p_b}<0.
\]
This proves the ray description, since the two boundaries meet only at \((a_0,h)\).

### Numerical enclosures

The diagonal brackets use the defining equations. For the two triple points the four rational chart witnesses below are sufficient. Each row yields a pair \((a,b)=(2B,2A)\) via [P, (2)]. The first two \(a\)'s are inside the stated bracket for \(a_0\) and the last two \(b\)'s inside the bracket for \(b_1\).
\[
\begin{array}{c|c|c|c|c}
 &x&y&\text{coordinate}&\text{score}\\\hline
 C_-&.0496724466&.85398734&.407<b<h&D>1+K\sqrt a\\
 C_+&.0496724825&.85398727&h<b<.408&D<1+K\sqrt a\\
 S_-&.4479390021&.60930092&h<a<.408&D<2\\
 S_+&.4479390487&.60930096&.407<a<h&D>2
\end{array}
\]
The short chart exists along the short coordinate segments connecting these witnesses to the stated \(h\)-lines. Indeed the first pair of segments has \(.21<(a+b)/2<.22\), the second \(.54<(a+b)/2<.56\). In [3079, §4][Y] the excluded smaller-area endpoint is zero for the first pair and below \(.182(.56-.4)^2<.005\) for the second; both totals lie between \(M(\pi/6)\) and one. Also \(x<(a+b)/2-.09<.5\) by [3079, (10)][Y]. Monotonicity in the moved coordinate now certifies the brackets: move \(b\) to \(h\) in the first pair and \(a\) to \(h\) in the second, preserving the indicated strict signs. No sampled graph is used as a proof.

## 3. A pressure ordering and the exact peak of the deficit

We need the following strict comparison on the paired chart when \(a<b\):
\[
                         \sqrt a\,p_a<\sqrt b\,p_b .                     \tag{2}
\]
This says that at fixed \(\sqrt a+\sqrt b\) the paired score increases with imbalance. To see it, let \(s=\sin\delta,\ X=x(p_a+p_b)/2\), so \(xp_b=X-s/2\) and \(xp_a=X+s/2\). Using [P, (2)] gives
\[
 \begin{aligned}
 \tfrac12(bp_b^2-ap_a^2)
 &= x(p_b\sin v_+-p_a\sin v_-)
    +\tfrac12[F(v_+)-F(v_-)]
    -M(\delta)x^2(p_b^2+p_a^2)\\
 &=\sqrt3 Xs+M(\delta)(3s^2/2-2X^2),
                       \qquad F(w)=w-\sin w\cos w .
 \end{aligned}
\]
Indeed the first term is \(\sqrt3 Xs-s\cos\delta/2\), the second \(\delta-s\cos\delta/2\). Since \(p_b\le1\), \(0<X\le x+1/4<3/4\). Also \(M(\delta)\le.38\delta\le.38(\pi/3)s\). The expression is strictly positive as claimed.

Define
\[
      j(v)=\min(2,\alpha\sqrt v),\qquad
      \Delta(a,b)=2T(a,b)-j(a)-j(b).
\]
**Sharp score inequality.** The maximum of \(\Delta\) is \(q_0\), attained in the ordered wedge only at \((a_0,h)\). Here \(.4913<q_0<.4914\).

First, \(2\phi(v)-j(v)\) increases strictly as \(c\sqrt v\) up to \(h\), decreases strictly to zero at \(2/\pi\), and stays zero thereafter. Thus \(T\le P\) gives the claim for \(a\le a_0\) and for \(b\ge2/\pi\), with strictness except at the stated triple point. It suffices to examine an absolute maximizer in the compact remainder \(a_0\le a\le b\le2/\pi\). At a point off the two outer bounds, \(P<D\) cannot maximize: move both coordinates a little towards \(h\), strictly increasing the sum of independent deficits; the only exception \(a=b=h\) has \(D<P\). Likewise \(D<P\) cannot maximize: keep \(\sqrt a+\sqrt b\) fixed and increase the imbalance a little. By (2) this strictly increases \(D\), also starting from equal areas by integration off the diagonal, while \(j(a)+j(b)\) is unchanged. Strict wins persist locally. Thus only the transitions require inspection.

* **CC to Y.** On the lower tie \(b=U(a)\), (1)–(2) give
  \[
   \frac{d\sqrt b}{d\sqrt a}
       =-\frac{K/2-\sqrt a\,p_a}{K/2-\sqrt b\,p_b}<-1
  \]
  off the diagonal. Hence \(\Delta=c(\sqrt a+\sqrt b)\) decreases strictly from the triple point.

* **SS to Y.** On the entire active chart one has
  \[
                         D\le a+b+2g-1 .                                \tag{3}
  \]
  Indeed continue \(H\) at fixed total towards equal areas as in [P, §2], using the full chart of [3079][Y] even if \(x\) crosses \(1/2\). Its total \((a+b)/2<.692\) stays fixed, the admissible smaller area runs up to equality by the inverse test, and \(p_a\ge p_b\) makes the score nondecreasing. At this tie \(D=2\), so \(a+b\ge3-2g\). As \(b<2/\pi<.637\), this gives \(a>.449,\ b>.543\), hence \(\Delta\le4-\alpha(\sqrt{.449}+\sqrt{.543})<.491\).

* **CS to Y.** On \(b=V(a),\ a\le h\) we have
  \[
        \Delta=2+c\sqrt a-\alpha\sqrt b,\qquad
        b\ge 2-2g+K\sqrt a-a
  \]
  using (3). For \(.09\le a\le h\) the resulting upper bound
  \(2+cr-\alpha\sqrt{2-2g+Kr-r^2}\) is convex in \(r=\sqrt a\), and below \(.491\) at both \(r=.30,1/K\). If \(a\le.09,\ b\ge.46\), use \(2+.30c-\alpha\sqrt{.46}<.491\).

  It remains to inspect the initial piece \(a\le.09,\ h\le b\le.46\). Here \(x<(a+b)/2-.09\le.185\). Also \(t>.19\): otherwise [P, §3] gives \(A-B\le.74t\), whereas \((b-a)/2>(.407-.09)/2\). We have \(p_b<.912\). Indeed use
  \[
     p_b\le1-\frac{zt}{\sqrt3 x+2yz}
  \]
  from [P, §3] on \([.19,.81]\) and \([.81,.90]\); respectively \(zt\ge .07695,.045\) and the denominators are below \(.821,.493\). Above \(.90\), use \(p_b\le\sqrt3/1.90\). Thus \(\sqrt b\,p_b<.912\sqrt{.46}<\alpha/4\). By (2),
  \[
      \frac{d\sqrt b}{d\sqrt a}
       =\frac{K/2-\sqrt a\,p_a}{\sqrt b\,p_b}
       >\frac{K/2-\alpha/4}{\alpha/4}=\frac c\alpha .
  \]
  Consequently the deficit decreases strictly on this initial piece too.

This proves the sharp score inequality.

## 4. A perimeter alternative without a topology assumption

Extend an individual label \(E\) by zero across the two short ends, viewing it as a bounded set in \(\mathbb R\times(0,1)\). Write \(p(E)\) for its perimeter relative to this strip. Thus the two end traces are charged but the horizontal walls remain free. Put \(v=|E|\) and \(f(x)=|E_x|\), the one-dimensional measure of its vertical section.

If \(\{x:f(x)=1\}\) has positive measure, then \(p(E)\ge2\): almost every horizontal section has positive length by Fubini, and is bounded, so contributes at least two jumps. Otherwise
\[
                              p(E)\ge\sqrt{2\pi v}.                      \tag{4}
\]
In particular \(p(E)\ge j(v)\) in both cases.

Here is a direct BV proof of (4). Let \(\lambda\) be the projection of \(|D_y\chi_E|\) onto the \(x\)-axis. By slicing, \(\lambda\ge \mathbf1_{\{f>0\}}dx\) since almost every occupied vertical slice has length strictly below one. The total variation of the vector measure \((Df,\lambda)\) is at most \(p(E)\): project \((D_x\chi_E,|D_y\chi_E|)\), whose variation has exactly this mass. Thus
\[
          p(E)\ \ge\ \int_{\{f>0\}}\sqrt{1+(f'_{\rm ac})^2}\,dx
                                 +|D^s f|(\mathbb R).
\]
Twice the right side bounds from above the perimeter of \(Z=\{(x,y):|y|<f(x)\}\) in the plane. To verify this, test against a compactly supported smooth vector field \((u,w)\) of norm at most one. For \(B(x,s)=\int_{-s}^s u(x,y)\,dy\), integrate the derivative of \(B(x,f(x))\) on the line. The one-dimensional BV chain rule gives
\[
 \int_Z \operatorname{div}(u,w)\le
  \int_{\{f>0\}}\!\!\left[w(x,f)-w(x,-f)
         -(u(x,f)+u(x,-f)) f'_{\rm ac}\right]dx +2|D^s f|(\mathbb R).
\]
Indeed \(|B_s|\le2\) bounds both the jump and Cantor contributions, and \(f'_{\rm ac}=0\) almost everywhere where \(f=0\). The integrand is at most \(2\sqrt{1+(f'_{\rm ac})^2}\) by the two unit-vector bounds. Taking the supremum and using planar isoperimetry at area \(|Z|=2v\) proves (4).

## 5. Lowering the sufficient ordinary areas

Take ordinary areas at least \(\tau\). Every active drawing in [P] fits at these areas. Indeed \(\tau>.98>2h\) clears the two largest possible cap offsets on either side of any ordinary strip. An exceptional strip has at most one cap neighbor to accommodate, as in [P, §2]. The same-cut fit test of [P] is unchanged. A paired half needs an ordinary width only greater than \(1/3\) by [3079, §4][Y] (its farthest tip has abscissa less than its exceptional area plus \(1/3\)). Hence \(L\le r-1+T(a,b)\) for a minimizer.

The end traces of all labels together sum to two. For each ordinary \(O_i\), (4) and the positive-pure-section alternative give \(p(O_i)\ge2\) since \(\tau>2/\pi\). Thus
\[
       2(r-1)+p(O_i)+j(a)+j(b)
          \le \sum_E p(E)=2L+2\le 2r+2T(a,b),
\]
so \(p(O_i)\le2+q_0\). If \(O_i\) has no positive measure of pure vertical sections, (4) gives \(p(O_i)\ge\alpha\sqrt\tau=2+q_0\). Equality throughout is necessary.

Even equality is impossible. By §3 the exceptions would have areas \(a_0,h\), with end-charged perimeters \(j(a_0),j(h)<2\), so neither has a positive measure of pure sections. Every other ordinary label has end-charged perimeter exactly two and a positive measure of pure sections by (4). There is at least one such other ordinary label since \(r\ge2\). Each such label is a vertical strip: its horizontal-section jump bound already accounts for all its perimeter, forcing zero vertical derivative, and the resulting one-dimensional set has only two end-charged jumps.

Consider a vertical side between the union of these finitely many strips and its nonempty complement, in the interior of the rectangle. In the regular representative [2673][R] that side is a whole straight interface with no triple point, since two collinear rays cannot meet at a triple. Its tips are single perpendicular contacts. The neighboring color is constant along it and occupies a positive-width pure collar on the other side by finiteness and disjointness from all other edges up to the tips. This is impossible: all colors not among the strips lack a positive measure of pure sections. Therefore every ordinary label has a positive measure of pure vertical sections.

Choose one trace-good pure cut per ordinary label as in [3359, §1][B]. Insert at each a homogeneous strip of width \(166\) of that label. No internal length is added or lost, and the resulting areas meet [P]'s hypotheses. Therefore \(L\ge r-1+T(a,b)\). Equality in [P] now applies to the enlarged partition. Removing just the inserted strips preserves the listed shapes, shrinking the corresponding ordinary starting widths to their prescribed values. Conversely all winning placements already fit, proving the cutoff theorem.

## Reproduction and limits

Run `node verify-phases.js` to check the rational enclosures and numerical inequalities. The phase illustration is not an input to the proof. The exact score inequality does not imply that the sufficient threshold \(\tau\) is necessary. The arguments use standard BV slicing, traces, the chain rule and planar isoperimetry. No formal verification, external peer review or priority is asserted.

[Y]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[B]: https://github.com/blakestone-x/math/blob/267cc2873fadae9c7ca17f0ab6aa72467a9057fd/Square-Partitions/rectangle-annexed-block-profiles-3359/theorem.md
