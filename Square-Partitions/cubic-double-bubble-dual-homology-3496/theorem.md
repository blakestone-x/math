# A homology obstruction to non-slab double bubbles in the cubic three-torus

## Statement

Write \(T^3=(\mathbb R/\mathbb Z)^3\) with unit metric periods and count every interface once. Set
\[
                      a_{\mathrm f}=\frac{4}{3\pi\sqrt3}<\frac14 .
\]
Let \(A,B,C\) be any finite-perimeter partition of \(T^3\) into three positive-volume labels with \(|C|\ge a_{\mathrm f}\). Suppose that for some coordinate direction almost every circular fiber contains a positive length of **each** of \(A\) and \(B\). Then the total interface area is at least \(3\). Equality holds exactly for three consecutive slabs perpendicular to this direction, one slab of the prescribed volume for each label, modulo null sets.

This hypothesis follows if \(A\) and \(B\) contain, up to null sets, disjoint open sets whose inclusion maps on \(H_2(-;\mathbb Z)\) into \(H_2(T^3;\mathbb Z)\) both have nonzero image. In particular, whenever all three chamber volumes are at least \(a_{\mathrm f}\), an area-at-most-\(3\) competitor with two such ambient homology carriers is a Double Slab. Thus a non-slab global minimizer in that mass region has at most one chamber carrying such a class in its open interior representative. No regularity, stationarity, purity on a common flat cut, flatness of the carrier cycles, or coordinate-axis orientation of their classes is assumed.

In particular the entire symmetric cubic crossover interval \(0.543\le 2u\le 0.544\), with volumes \((u,u,1-2u)\), satisfies the mass hypothesis. This is a restriction on the topology of possible unrestricted competitors, not an assertion that all other topologies lose.

## 1. The two-label fiber flux

Take the chosen coordinate to be \(z\), with base \(N=T^2\). Put \(b(y)=|C\cap(\{y\}\times S^1)|\), \(S=|\{b>0\}|\), and \(a=\int_N b=|C|\). The fiber hypothesis implies \(b<1\) a.e. BV slicing means that for a.e. \(y\) the fiber is a finite cyclic list of constant-label intervals, consecutive labels distinct. Write \(n_C\) for the number of transitions involving \(C\) and \(n_{AB}\) for the other transitions. These counts include the periodic seam.

The horizontal derivative of \(b\) is the pushforward of the horizontal distributional derivative of \(\boldsymbol1_C\), so \(b\in BV(N)\). Push the vector \((-\nu_y,|\nu_z|)\) on \(\partial^* C\) forward to \(N\), where \(\nu\) is the outer normal. The resulting vector measure is \((Db,n_C\,dy)\), by horizontal testing and one-dimensional BV slicing. Its total variation is at most \(P(C)\). The \(A\)–\(B\) interface contributes at least \(\int_N n_{AB}\) by the same axial slicing. Therefore the total interface area \(P\) satisfies
\[
 P\ge\int_N\left(n_{AB}+\sqrt{n_C^2+|\nabla b|^2}\right)dy+|D^s b|(N).       \tag{1}
\]
Here \(\nabla b\) denotes the density of the absolutely continuous derivative.

Put \(s=\sqrt3/2\). On a positive fiber, \(n_C\ge2\); if \(n_{AB}=0\), then \(n_C\ge4\). In fact deleting all \(C\) intervals leaves both ordinary labels, so avoiding direct ordinary transitions requires at least two intervening \(C\) intervals. Consequently for \(0\le p\le s\), \(c_p=\sqrt{1-p^2}\ge1/2\) and
\[
                n_{AB}+c_p n_C\ \ge\ 1+2c_p.                        \tag{2}
\]
This accounts for fibers with no direct \(A\)–\(B\) transition; treating them as if they had one would be incorrect for steep slopes. On a zero fiber \(n_{AB}\ge2\) and \(n_C=0\). Pairing (1) with \((c_p,p)\) on each positive fiber proves
\[
 P\ \ge\ 2+\Psi(b),\qquad
 \Psi(b)=\int_{\{b>0\}}\sup_{0\le p\le s}
         \left(2\sqrt{1-p^2}-1+p|\nabla b|\right)dy
                       +|D^s b|(N).                               \tag{3}
\]
No per-fiber contiguity of any label or regularity of the projected boundary was imposed.

## 2. Rank calibration for the capped density

The scalar square-torus profile is
\[
             g(m)=2\min\{\sqrt{\pi m},1,\sqrt{\pi(1-m)}\}.
\]
We use only the lower bound \(P_{T^2}(G)\ge g(|G|)\). For completeness, a regular minimizing set with an essential boundary loop must have at least two such loops by cancellation in integral homology, each of length at least \(1\). If all boundary loops are contractible their maximal bounded disks have disjoint interiors, and the connected common exterior lies in one of the two labels. Thus the disks cover the other label, their total area is at least \(\min(m,1-m)\), and the Euclidean disk inequality in their lifts gives at least \(2\sqrt{\pi\min(m,1-m)}\). Existence and two-dimensional regularity reduce the lower bound for arbitrary finite-perimeter sets to these cases.

Assume \(0<S<1\), and put
\[
 c=\frac{s g(S)}S,\qquad p(m)=\frac{c m}{g(m)}\ (0<m\le S),\qquad
 p(0)=0 .
\]
The ratio \(m/g(m)\) is increasing, so \(p(m)\le s\) on this range. For \(t\ge0\) let \(m(t)=|\{b>t\}|\), and define the increasing \(s\)-Lipschitz function
\[
                     H(t)=\int_0^t p(m(v))\,dv .
\]
It is strictly increasing up to the essential supremum of \(b\). At every positive value without a mass atom, \(p(m(t))\) is continuous in \(t\), and is \(H'(t)\). The BV chain rule gives \(\nabla H(b)=p(m(b))\nabla b\) at these values and \(|D^s H(b)|\le s|D^s b|\). On the positive value atoms the approximate gradients of both functions vanish. Coarea and the scalar torus bound give
\[
        |D H(b)|(N)
       =\int_0^\infty p(m(t))P_N(\{b>t\})\,dt
       \ \ge\ c\int_0^\infty m(t)\,dt=c a .                          \tag{4}
\]
Outside the range of positive mass the integrand is zero.

For the zeroth-order part of (3), choose \(p=p(m(b(y)))\) on values without atoms and \(p=0\) on value atoms. This supplies a horizontal derivative integral equal to \(\int |\nabla H(b)|\). It supplies zeroth-order integral at least
\[
                \int_0^S \left(2\sqrt{1-p(m)^2}-1\right)dm .
\]
One precise rank justification is to place the atom \(\{b=t\}\) uniformly on the rank interval \([m(t),m(t)+|\{b=t\}|]\) and every non-atom at \(m(b)\). The resulting rank measure is Lebesgue measure on \((0,S)\), by the distribution-function inverse. On an atom the chosen constant \(1\) is at least the average of \(2\sqrt{1-p^2}-1\) on its rank interval. Combining with the whole singular derivative in (3) covers (4) including jumps and Cantor parts. Finally, for \(p\le s\),
\[
          2\sqrt{1-p^2}-1
            =1-\frac{2p^2}{1+\sqrt{1-p^2}}\ \ge\ 1-\frac43p^2 .
\]
Thus
\[
 \Psi(b)\ge S+c a-\frac43 c^2 J(S),\qquad
 J(S)=\int_0^S\left(\frac{m}{g(m)}\right)^2dm .                       \tag{5}
\]

## 3. All support sizes: an elementary exact margin

Define \(B(S)=(1-S)/c+(4/3)c J(S)\); we prove \(B(S)<a_{\mathrm f}\) for every \(S\in(0,1)\). Put \(r=1/\pi\).

* For \(0<S\le r\), \(c=\sqrt{3\pi/S}\) and \(J=S^2/(8\pi)\), so \(B(S)=\sqrt{S/(3\pi)}(1-S/2)\le1/(\pi\sqrt3)<a_{\mathrm f}\).
* For \(r\le S\le1-r\), \(c=\sqrt3/S\) and \(J=S^3/12+1/(24\pi^3)\). Hence
  \[
    \sqrt3 B(S)=S-\frac23S^2+\frac1{6\pi^3S}
          \le \frac38+\frac1{6\pi^2}<\frac{4}{3\pi}.
  \]
  The last inequality follows from \(3<\pi<22/7\).
* Suppose \(1-r\le S<1\). Write \(\delta=1-S=r t^2\), \(0<t\le1\), and
  \[
  L=4\pi J(1-r)=\frac{\pi}{3}(1-r)^3+\frac{r^2}{6}<\frac{19}{50}.
  \]
  Indeed \(3/10<r<1/3\) and \(L<(22/21)(7/10)^3+1/54<19/50\). Integrate \(m^2/(4\pi(1-m))\) from \(1-r\) to \(S\); this gives
  \[
  \pi\sqrt3\,B(S)=t(1-r t^2)
    +\frac{t\bigl(L-2\log t-2r(1-t^2)+\tfrac{r^2}{2}(1-t^4)\bigr)}
           {1-r t^2}.
  \]
  The numerator of the fraction is nonnegative because it is \(4\pi t J(S)\). Use \(-2t\log t\le1-t^2\), which follows from \(\sinh x\ge x\) for \(x=-\log t\); use \(r>3/10\) and \(r<1/3\) in their indicated signed terms. This bounds the display above by
  \[
  t(1-\tfrac3{10}t^2)+
    \frac{1-t^2+t\bigl(\tfrac{19}{50}-\tfrac35(1-t^2)+\tfrac1{18}(1-t^4)\bigr)}
         {1-t^2/3}
  =\frac{1+\tfrac{188}{225}t-t^2-\tfrac1{30}t^3+\tfrac{2}{45}t^5}{1-t^2/3}.
  \]
  Since \(t^5\le t^3\le t^2\), the numerator is at most \(1+(188/225)t-(89/90)t^2\). This is strictly less than \((4/3)(1-t^2/3)\): their difference is
  \[
            \frac13-\frac{188}{225}t+\frac{49}{90}t^2>0
  \]
  by its negative discriminant and positive leading coefficient. Thus \(\pi\sqrt3\,B(S)<4/3\) as desired.

The claimed \(a_{\mathrm f}<1/4\) follows from \(\pi>157/50\) and \(\sqrt3>17/10\), which give \(\pi\sqrt3>16/3\). These estimates are analytic; no numerical checker or regularity assumption on \(b\) is used.

## 4. Equality and homology

For \(S<1\), (5) gives \(\Psi(b)\ge1+c(a-B(S))>1\), and \(P>3\). The case \(S=0\) cannot occur at positive volume. If \(S=1\), a.e. fiber contains all three labels and therefore at least three transitions. Directly integrating axial counts gives \(P\ge3\). Equality forces exactly three transitions on a.e. fiber and \(|\nu_z|=1\) almost everywhere on all interfaces: the difference between area and projected count is the integral of \(1-|\nu_z|\). Each phase indicator then has zero horizontal distributional derivative. Since \(N\) is connected, testing in \(z\) and using that a distribution constant in both base coordinates has only its zero horizontal Fourier mode shows that each indicator depends only on \(z\), modulo null sets. Exactly three transitions and three positive lengths give the stated consecutive-slab classification. Conversely those slabs attain \(3\) and meet the hypotheses.

For the homology assertion, choose one compact singular cycle with nonzero ambient class in each of the indicated open sets. They can be taken smooth as singular cycles or perturbed inside their disjoint open neighborhoods; the intersection product of their ambient classes is zero since the supports are disjoint. Under Poincaré duality on \(T^3\) the two nonzero classes correspond to integral covectors, and their exterior product is zero. Thus the two covectors are proportional over \(\mathbb Q\) and there is a common coordinate circle on which both evaluate nontrivially. Projection that forgets that circle maps both two-cycles to nonzero classes in \(H_2(T^2;\mathbb Z)\), by the exterior-basis computation for the product torus. The image under this projection of the support of either cycle cannot miss any point of \(T^2\): a punctured two-torus has zero \(H_2\). Each fiber therefore meets both open sets. Openness gives an interval in each, of strictly positive length. Fubini transfers this statement to the phase indicators a.e., because the two open sets are contained in the respective phases modulo null sets. This supplies precisely the fiber hypothesis, not a flat-cut hypothesis.

A Cylinder String has only its exterior among the three labels carrying ambient two-homology, so this obstruction does not exclude it. The cases with zero or one carrier, including possible rank-three winding without ambient two-homology, are not settled by this argument.

## References

* L. Ambrosio, N. Fusco and D. Pallara, [Functions of Bounded Variation and Free Discontinuity Problems](https://doi.org/10.1093/oso/9780198502456.003.0003), Chapter 3: slicing, coarea, and the Lipschitz BV chain rule.
* M. Carrión Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://arxiv.org/abs/math/0208120): original phase conjecture and terminology.
* [The rectangular capillary profile, including the three-dimensional lens](https://github.com/blakestone-x/math/blob/6dc97beea126b1db907fea33cafd6a8acf877695/Square-Partitions/full-rectangular-capillary-profile-three-phases-3472/theorem.md): related but uncapped one-seam problem, not used as a lower bound for (3).
* [The cubic half-support crossover](https://github.com/blakestone-x/math/blob/0beb5050bd97c8e516f352088d7caa6c6a42ba57/Square-Partitions/cubic-half-support-crossover-and-separation-3478/theorem.md): independent support restriction and definition of the crossover window.
  
Literature screen December 17, 2026: primary cubic and planar double-bubble sources and homology/periodic capillarity searches. No assertion of historical priority, formal verification or external peer review.
