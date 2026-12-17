# A contact-scale proof of optimal regularity for membranes with different fluxes

## Abstract

We prove interior \(C^{1,1}\) regularity of ordered stationary
membranes with bounded individual first variations. Each sheet
may have its own quasilinear divergence operator. We require the
symmetric principal matrices, normalized by their traces, to agree
only where neighboring graphs touch. The proof freezes at a point
and descends through at most one scale per separation of a block.
It uses no a priori second differentiation of the graphs. In
particular, complete-wetting interfaces with spatially varying
layer costs in the companion ordered-interval theorem [T] have
local \(C^{1,1}\) layers at almost every such contact.

## 1. Statement and comparison

Let \(d\ge1\), \(\Omega\subset\mathbb R^d\) open, and
\(u_1\le\cdots\le u_M\) in \(C^{1,\alpha}_{\rm loc}(\Omega)\),
\(0<\alpha<1\). Use \(0<\beta\le1\). For each \(j\), let
\[
 Q_j u_j=-\operatorname{div} F_j(y,u_j,Du_j)+G_j(y,u_j,Du_j),
 \qquad
 F_j\in C^{1,\beta}_{\rm loc},\quad G_j\in C^{0,\beta}_{\rm loc},
\]
where the fluxes are vector valued and the second terms scalar.
The coefficient domains need only be open neighborhoods of the
respective graph data \((y,u_j(y),Du_j(y))\). All equations
below are distributional. Define at these data
\[
 A_j(y)=\operatorname{sym} D_p F_j(y,u_j(y),Du_j(y)),
 \quad a_j(y)=\operatorname{tr} A_j(y),\qquad
 B_j(y)= A_j(y)/a_j(y) ,
\]
where \(p\) denotes the slope argument. Assume the \(A_j\)
are positive definite; all ellipticity bounds used are local on
compact sets. Assume:

1. \(Q_j u_j=f_j\) for \(f_j\in L^\infty_{\rm loc}\).
2. On every open subset on which a consecutive block
   \(J=\{k,\ldots,l\}\) is strictly separated from its outside
   neighbors, \(\sum_{j\in J} f_j=0\). The separation inequalities
   are \(u_{k-1}<u_k\) if \(k>1\) and \(u_l<u_{l+1}\) if \(l<M\);
   there is no internal separation requirement.
3. At every point where \(u_j=u_{j+1}\),
   \(B_j=B_{j+1}\).

**Theorem.** Under these assumptions
\(u_j\in C^{1,1}_{\rm loc}(\Omega)\) for all \(j\).

Wang and Zhou [WZ, Theorem 1.2] give \(C^{1,1}\) regularity for a
common quasilinear operator with sheet-dependent sources, a
subsystem condition and a bounded first variation hypothesis.
We retain the last two hypotheses, but the fluxes may differ and
only their normalized principal matrices must agree at contact.
For a common flux that agreement follows from equality of the
gradients at contact. Our conclusion is qualitative local
regularity, not the precise homogeneous estimate of [WZ].
For a different framework involving two operators, including
nonlocal ones, see [CDS]. We do not address arbitrary unrelated
contact symbols or infer individual first variation bounds from
the subsystem condition alone.

The exponent is sharp. On \((-1,1)\) take
\[
 F_1=p,\quad F_2=(1+y^2)p,\quad G_1=-2,\quad G_2=2,\qquad
 u_1=-(y_+)^2,\quad u_2=\log(1+(y_+)^2).
\]
The fluxes on the graphs are \(-2y_+,2y_+\). Both equations
vanish on the positive side, and the individual right sides on
the negative side are \(-2,2\). There are no point masses.
These graphs even minimize the sum of the convex integrals
with densities \(p^2/2-2z\), \((1+y^2)p^2/2+2z\),
respectively, among ordered graphs with the same endpoint values:
the first variation toward any competitor on the coincidence
set is twice its nonnegative height gap, integrated there, and
vanishes elsewhere. Neither graph is \(C^2\) at zero.

## 2. Two frozen estimates

Write \(L=-B:D^2\) for a constant positive definite symmetric
matrix \(B\) with fixed upper and lower eigenvalue bounds.
All balls \(B_s(x)\) in an estimate have the same center unless
otherwise specified. For a continuous function \(v\) let
\[
             E_v(x,s)=\inf_{\ell\ {\rm affine}}
                            \|v-\ell\|_{L^\infty(B_s(x))}.
\]
We give the estimates to track precisely the smallest scale
at which coefficient control is needed.

If \(Lv=g+\operatorname{div}H\) on \(B_R(x)\) with bounded
sources, take the constant-coefficient fundamental solution
\(\Gamma\) and form
\[
 P=\Gamma*(g\,\mathbf1_{B_R})
          +\sum_i\partial_i\Gamma*(H_i\,\mathbf1_{B_R}).
\]
Then \(v-P\) is \(L\)-harmonic and
\[
 \operatorname{osc}_{B_R} P
      \le C(R^2\|g\|_\infty+R\|H\|_\infty).                    \tag{1}
\]
In fact after a fixed linear change the kernel is a multiple of
\(|y|^{2-d}\) for \(d\ge3\), \(\log|y|\) for \(d=2\), and
\(|y|\) for \(d=1\). In dimension two subtract the constant
logarithmic scale before estimating the first term. The kernel
and its first derivatives are locally integrable, giving
continuity and (1) by scaling. For sources on a shell
\(s\le |y-x|<2s\), truncated if necessary, its potential has
Hessian bounded on \(B_{s/2}(x)\) by
\[
                  C(\|g\|_{\infty,{\rm shell}}+
                          s^{-1}\|H\|_{\infty,{\rm shell}}).     \tag{2}
\]
Indeed the second and third kernel derivatives there cost
\(Cs^{-d}\) and \(Cs^{-d-1}\) before integration. We use the
ordinary interior Hessian bound and positive Harnack inequality
for constant-coefficient harmonic functions, obtained from the
corresponding harmonic estimates by a fixed linear change and
interior covering.

**Estimate I (contact).** If \(v\ge0\) on \(B_R(x)\), vanishes
somewhere in \(B_{R/2}(x)\), and
\(\|g\|_\infty+R^{-1}\|H\|_\infty\le C_0\), then
\(\sup_{B_{R/2}(x)}v\le C C_0 R^2\).
Indeed subtract a constant from the potential so it is
nonpositive with magnitude bounded by (1). The harmonic
remainder is nonnegative and at the zero has that same upper
bound. Apply Harnack.

**Estimate II (propagation down to a cutoff).** Let
\(0\le r\le R\le1\) and
\[
 Lv=c_0+g+\operatorname{div}H,\qquad
 E_v(x,R)\le K R^2,\quad |c_0|\le C_0 .
\]
Suppose for each \(r\le s\le R,\ s>0\), with \(\varepsilon>0\),
\[
 \|g\|_{\infty,B_s}\le C_0 s^\varepsilon,\qquad
 \|H\|_{\infty,B_s}\le C_0 s^{1+\varepsilon}.
\]
Then for \(r\le t\le R,\ t>0\),
\[
                      E_v(x,t)\le C(K+C_0)t^2.                  \tag{3}
\]
Here constants may depend on \(\varepsilon\), not on \(r,R\).
Remove \(c_0\) by a quadratic polynomial with bounded Hessian
of order \(C_0\). Subtract the potential for the remaining
sources on \(B_R\). Up to an affine function the harmonic
remainder is bounded there by \(C(K+C_0)R^2\) by (1), so has
interior Hessian bounded by \(C(K+C_0)\) on \(B_{R/2}\).
For \(t<R/4\) the potential of \(B_{2t}\) has oscillation
\(O(C_0 t^{2+\varepsilon})\) on \(B_t\) by (1). On the dyadic
shells starting at \(s=2t\) up to \(R\), (2) bounds the
Hessians by \(C C_0 s^\varepsilon\), a summable geometric
sequence with sum bounded independently of \(t\). Taylor
approximation for the far and harmonic parts proves (3).
Larger \(t\) use the original affine bound directly.

We recall why uniform affine errors \(E_v(x,t)\le C t^{1+\gamma}\)
at all sufficiently small radii, locally uniformly in \(x\),
give \(C^{1,\gamma}\) for \(0<\gamma\le1\) here. Slopes of
approximating affine functions at \(t,t/2\) differ by at most
\(C' t^\gamma\), by comparing on \(B_{t/2}\). Sum down the
dyadic scales; the limit is the given derivative by
differentiability. At two nearby points take radius twice their
distance and compare the two affine functions on a common ball
of half that radius. This bounds the difference of the
derivatives by a constant times the distance to power \(\gamma\),
including \(\gamma=1\).

## 3. Freezing the equations and increasing the exponent

All estimates are on compact interior sets with room for slightly
larger balls. Write \(G_j[u_j](y)=G_j(y,u_j(y),Du_j(y))\),
likewise for \(F_j\), and a star for evaluation at the data
at \(x\). For each sheet,
\[
 \begin{split}
 F_j[u_j](y)&=F_j^*+C_j^*(y-x)
      +D_p F_j^*(Du_j(y)-Du_j(x))+R_{j,x}(y),\\
 C_j^*&=D_y F_j^*+D_z F_j^*\otimes Du_j(x),\qquad
             |R_{j,x}(y)|\le C|y-x|^{\delta},\quad
                  \delta=\alpha(1+\beta).                      \tag{4}
 \end{split}
\]
The Taylor error from the coefficient map uses the
\(\alpha\)-Hölder slope. The additional linearization error
in the height is \(O(|y-x|^{1+\alpha})\), which suffices.
The constant skew part of a matrix has zero contraction with
a distributional Hessian. Therefore
\[
 -a_j(x) B_j(x):D^2u_j
   =f_j-G_j[u_j]+\operatorname{tr} C_j^*
                           +\operatorname{div} R_{j,x}.         \tag{5}
\]

First we can assume \(\delta>1\). Indeed (5), divided by
\(a_j(x)\), has bounded scalar source and vector source
\(O(|y-x|^\delta)\). For a fixed small interior radius \(R\)
and \(0<t<R/4\), the same decomposition as in Estimate II,
now with just the bounded scalar source, gives
\[
 E_{u_j}(x,t)\le C_R t^2+C(t^2+t^{1+\delta})
            + C t^2 \!\!\sum_{\substack{s=2^l t<R\\l\ge1}}
                                      (1+s^{\delta-1}) .
\]
Here the first term is the harmonic remainder, the next terms
the near potential, and the sum follows from (2). In particular
the error is \(O(t^{1+\gamma})\) for every
\(0<\gamma<\min(1,\delta)\), also in the logarithmic borderline
case. By the affine criterion this improves the local Hölder
exponent whenever \(\delta\le1\). For example, while
\(\alpha(1+\beta)\le1\) replace \(\alpha\) by
\((1+\beta/2)\alpha\). After finitely many steps
\(\delta>1\). All constants remain uniform on compact subsets
by using slightly larger compact neighborhoods at the finitely
many intermediate steps.

## 4. Descending the contact scales

Fix \(x\) in a compact interior set, and start with a small
uniform radius \(R_0\le1\) for (4) and (5). At a step of the
argument consider a consecutive block \(J\) strictly separated
from its outside neighbors throughout \(B_R(x)\), \(R\le R_0\).
Assume for some \(K\) that
\[
                     E_{u_j}(x,R)\le K R^2\qquad(j\in J).
\]
This holds initially for the full block with \(R=R_0\) and
uniform \(K\), even just using local boundedness.

For each adjacent pair within \(J\) take the distance from \(x\)
to its coincidence set, with distance to the empty set infinite.
Let \(r\) be the **largest** of these distances, zero for a
singleton. If \(r\ge R/16\), split the block at such a pair.
The subblocks are separated from the outside on \(B_{R/16}(x)\);
for \(R/16\le t\le R\) we already have
\(E_{u_j}(x,t)\le 16^2 K t^2\), so both subblocks can restart
with this bound.

Now suppose \(r<R/16\). There is a contact within distance
\(r\) for every adjacent pair, not necessarily at the same
point. The matrices \(B_j(\cdot)\) are
\(\alpha\beta\)-Hölder. By assumption 3 and telescoping over
these neighboring contacts, with \(B=B_{\min J}(x)\),
\[
                  |B_j(x)-B|\le C r^{\alpha\beta}\quad(j\in J).
                                                                    \tag{6}
\]
For a singleton this holds trivially. Replace every frozen
operator in (5) by \(L=-B:D^2\). Precisely,
\[
 \begin{split}
 a_j(x)L u_j&= f_j-G_j[u_j]+\operatorname{tr} C_j^*
                              +\operatorname{div} H_j,\\
 H_j(y)&=R_{j,x}(y)+a_j(x)(B_j(x)-B)(Du_j(y)-Du_j(x)).
 \end{split}                                                       \tag{7}
\]
For every \(r\le s\le R,\ s>0\), (4) and (6) give
\(\|H_j\|_{\infty,B_s}\le C s^{\delta}\). The subtraction
of the constant gradient here is important.

Form the mean \(v=\sum_{j\in J}a_j(x)u_j/\sum_{j\in J}a_j(x)\).
The weights are frozen constants. Sum (7) before dividing by
the sum of the weights. By the subsystem hypothesis, the
\(f_j\)'s cancel on \(B_R\). The remaining scalar source is a
bounded constant plus an \(O(s^{\alpha\beta})\) term on
\(B_s\), by Hölder continuity of \(G_j[u_j]\). The vector source
is \(O(s^\delta)\). Since \(E_v(x,R)\le K R^2\), Estimate II
with \(\varepsilon=\min(\alpha\beta,\delta-1)>0\) yields
\[
             E_v(x,t)\le C(K+1)t^2\quad (r\le t\le R,\ t>0).
                                                                    \tag{8}
\]

To compare the individual heights to that mean, take
\(r\le t\le R/16,\ t>0\). For an adjacent pair subtract the
two equations (7) after dividing each by its own \(a_j(x)\).
On \(B_{4t}(x)\) the nonnegative gap has bounded scalar source
and vector source \(O(t^\delta)\) for the **same** \(L\).
It vanishes at a point within distance \(t\) of \(x\).
Estimate I gives a bound \(Ct^2\) on \(B_t(x)\). Thus all
heights in the block are within \(Ct^2\) of \(v\) on that
ball. Using (8), and the original bound for larger radii, gives
\[
              E_{u_j}(x,t)\le C'(K+1)t^2
               \qquad(j\in J,\ r\le t\le R,\ t>0).              \tag{9}
\]

If \(r=0\) we have reached all smaller scales. Otherwise split
at a pair attaining \(r\); the two subblocks have strict exterior
separation throughout the **open** ball \(B_r(x)\) and can
restart at \(r\) by (9). In both splitting cases the number of
sheets decreases, and on every descent path there are at most
\(M-1\) splits. The bounds are therefore uniform in \(x\)
regardless of the sizes of the intermediate radii. The affine
criterion with exponent one finishes the proof.

## 5. Application to the complete-wetting layers

Take the local graphs of [T, Theorem 2] at an ordered contact
of a base volume minimizer, with all prescribed label volumes
positive. For base dimension one there is nothing to improve.
Otherwise take the volume coordinates of [T, §5], so
\(dm=dy\,dz\), and denote the increasing graph heights by
\(u_1,\ldots,u_M\). The lower and upper labels are
\(i_0,i_M\). Each graph has integrand
\[
   \mathcal F_j(y,z,p)=h_j(y,z) \mathcal A(y,z,p),\qquad
   \mathcal A(y,z,p)=\sqrt{(-p,1)^T G_B^{-1}(y,z)(-p,1)} .
\]
Coincident graphs still add their individual integrands by
[T, (1),(7)]. Use the global volume multipliers \(\pi_a\),
in the convention \(\delta P=\sum_a\pi_a\,\delta v_a\) for
smooth interior flows. They exist because volume derivatives
span the zero-sum subspace by [W, §2.1]: a vanishing first-order
volume derivative can be corrected by flows of time \(O(t^2)\),
hence its perimeter derivative vanishes by minimality. The
perimeter derivative therefore factors linearly through the
volume derivative.

Apply the theorem to
\[
 F_j=\partial_p\mathcal F_j,\qquad
 G_j=\partial_z\mathcal F_j-(\pi_{i_{j-1}}-\pi_{i_j}).
\]
These have the required regularity with \(\beta=1\) from the
\(C^2\) layer costs. The symmetric principal matrices are
\(h_j\mathcal A_{pp}\), positive definite by strict convexity
on bounded slope ranges (a nonzero variation \((-\dot p,0)\)
is not radial). At contact the heights and slopes agree, so
the normalized matrices agree, even with nonproportional costs.

The individual bound [T, (10)] tested with a vertical field
\(\varphi(y)\partial_z\) cut off to agree along the graph bounds
the absolute graph variation by \(C\int|\varphi|\,dy\), since
slopes are locally bounded. Subtracting the constant volume
term preserves this bound. This is assumption 1. For a block
\(\{k,\ldots,l\}\) separated on the support of a smooth compactly
supported test function, choose an ambient vertical field equal
to \(\varphi(y)\partial_z\) along the block and zero on all
other layers. A smooth cutoff exists by compact separation.
The resulting first-order volume transfer is
\(\int\varphi\,dy\) from \(i_l\) to \(i_{k-1}\), since the
intermediate thicknesses do not change. The multiplier identity
and telescoping of the pressure differences prove assumption 2.
Consequently [T, Theorem 2] in fact holds with **locally
\(C^{1,1}\)** ordered layers. No estimate for the singular
exceptional set beyond the statement of [T] is inferred.

## References and scope

* [WZ] Z. Wang and X. Zhou, [Improved \(C^{1,1}\) regularity for
  multiple membranes problem](https://arxiv.org/pdf/2308.00172v2#page=3),
  Theorem 1.2 and conditions (I)–(II).
* [CDS] L. Caffarelli, D. De Silva and O. Savin,
  [The two membranes problem for different operators](https://arxiv.org/abs/1601.02548).
* [T] [Complete wetting in thin products: ordered metric intervals,
  nested layers and exact volume repair](https://github.com/blakestone-x/math/blob/4e6b65097bfa88ac38faa50e629cc7bc047b358e/Square-Partitions/ordered-wetting-thin-products-3497/theorem.md). Only §5
  of the present note depends on this companion result.
* [W] [Thin factors for weighted clusters: variable tensions,
  warped metrics and a local no-wetting criterion](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md).

The proof of the PDE theorem is independent of the companion
cluster arguments. The December 17, 2026 literature comparison
included stationary multiple membranes, prescribed-mean-curvature
graphs and systems with different operators. No assertion of
historical priority, formal verification or external review is made.
