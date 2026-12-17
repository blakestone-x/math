# The slab lens for one small chamber on the cubic three-torus

## Statement

On \(T^3=\mathbb R^3/\mathbb Z^3\), prescribe three positive chamber
volumes \(a,b,v\) summing to one. Minimize the area \(P\) of the
interfaces, counted once, over all finite-perimeter partitions.
This is equivalent to minimizing half the sum of chamber perimeters.
Sets and partitions are identified up to null sets.

**Theorem.** For every \(\eta>0\) there exists \(v_0(\eta)>0\) such that
\[
        a,b\ \ge\ 1/\pi+\eta,\qquad 0<v<v_0(\eta)
\]
imply
\[
               \min P=2+3(5\pi/12)^{1/3}v^{2/3}.             \tag{1}
\]
Every minimizer is a slab lens: two parallel coordinate two-tori,
one carrying a single round symmetric lens. The two spherical faces
of the lens have radius \(r=(12v/(5\pi))^{1/3}\) and each has height
\(r/2\). The slab widths before insertion of the lens are \(a+v/2\)
and \(b+v/2\). Thus the result specifies the geometry, not only the
topological type. There is no connectedness assumption on competitors.

This is a precise open-range version of the slab-lens conjecture of
Carrión-Álvarez, Corneli, Walsh and Beheshti [A, Conjecture 3.4].
Their phrase “two moderate volumes” specifies no numerical endpoints.
Here the range is **every compact subinterval of the strict single-slab
regime** \(1/\pi<a<1-1/\pi\) as \(v\to0\), by the single-chamber
classification [O, Theorem 1.1]. Conversely, if
\(\min(a,b)\to a_0<1/\pi\) as \(v\to0\), the slab lens is eventually
not optimal: take a round solid tube about a shortest geodesic of
volume \(\min(a,b)\) and a disjoint ball of volume \(v\). These fit
for small \(v\) since the tube radius tends to
\(\sqrt{a_0/\pi}<1/\pi<1/2\). Their total area tends to
\(2\sqrt{\pi a_0}<2\). We do not address limits **equal** to \(1/\pi\),
where the single-chamber problem has a tube–slab tie, or give the
finite-\(v\) phase boundary.

The proof subtracts a sharp anisotropic perimeter for the small chamber.
The remaining energy must pay for two full slab interfaces. The delicate
point is that convergence in volume to a slab does not by itself give
a single entirely pure horizontal section. A scalar trace argument
recovers the full cost even for competitors with thin channels.

## 1. The lens and a small-volume Wulff inequality

Write points as \((x,t)\in T^2\times T^1\), with \(e\) the unit vector
in the last direction. Let
\[
 K=\overline B_1(e/2)\cap\overline B_1(-e/2)\subset\mathbb R^3,
 \qquad h(\nu)=\sup_{y\in K} y\cdot\nu,\qquad \sigma=3|K|^{1/3}.
\]
The two height-\(1/2\) caps give \(|K|=5\pi/12\). Inserting \(rK\)
centered on one slab interface with axis \(e\) replaces a disk of area
\(3\pi r^2/4\) by two caps of total area \(2\pi r^2\). Its volume
is \(v=r^3|K|\), taken equally from the two slabs. The stated widths
give the required volumes. The construction embeds for small \(v\)
uniformly in the stated range: the equator radius is \(\sqrt3 r/2<1/2\)
and the half-height \(r/2\) is less than either slab width. This proves
the upper bound in (1).

For a finite-perimeter set \(E\) define
\(P_K(E)=\int h(\nu_E)\,d|D\chi_E|\), using its outer unit normal.
We will use the following small-volume fact on \(T^3\):
\[
          P_K(E)\ge\sigma |E|^{2/3}
       \quad\text{with equality only for a translate of }rK,
       \qquad 0<|E|\text{ sufficiently small}.              \tag{2}
\]
Here the scale \(r\) is determined by \(|E|\). In Euclidean space this
is the Wulff inequality with equality [W, §1.1], applicable since
\(K\) is a convex body containing the origin in its interior.
We give the localization argument to ensure the **exact** constant
on the torus.

Write \(w=|E|\). Cutting into a translated grid of \(N^3\) equal cubes
and applying the Euclidean inequality to the pieces of volumes \(w_i\)
gives, for some translation,
\[
                   \sigma\sum_i w_i^{2/3}\le P_K(E)+12Nw .
                                                               \tag{3}
\]
Indeed the expected total area of the traces of \(E\) on the three
families of cutting planes is \(3Nw\) by Fubini. Take a regular choice
with trace sum at most \(6Nw\); each cut adds two faces of weight
\(h\le1\). For almost every translation the cuts have matching traces
on the two sides and charge no original perimeter. These are the
usual finite-perimeter cutting formulas [BV], also obtained by slicing
and extending each piece by zero. Taking \(N=1\) gives
\(P_K(E)\ge\sigma w^{2/3}-12w\) for any \(E\).

It suffices to consider \(P_K(E)\le\sigma w^{2/3}\).
Take \(N=8\). Since \(\sum_i w_i^{2/3}\ge w/(\max w_i)^{1/3}\),
(3) shows that one cube contains \(w-o(w)\) of the volume, uniformly
as \(w\to0\). It lies in a ball of radius \(1/8\) about its center.
For \(1/8<s<1/4\) let \(z(s)=|E\setminus B_s|\) for concentric balls.
Then \(z=o(w)\) uniformly, \(z\) is absolutely continuous, and
\(-z'\) is the area cut on \(\partial B_s\) almost everywhere. Cut
there, applying Euclidean Wulff inside and the \(N=1\) estimate outside:
\[
 \sigma w^{2/3}+2(-z')\ge
       \sigma(w-z)^{2/3}+\sigma z^{2/3}-12z .
\]
Now \(w^{2/3}-(w-z)^{2/3}\le z/w^{1/3}\), by
\((1-z/w)^{2/3}\ge1-z/w\). Consequently
\(-z'\ge(\sigma/4)z^{2/3}\) for all sufficiently small \(w\), almost
everywhere on the interval. If \(z\) remains positive, \(z^{1/3}\)
decreases at speed at least \(\sigma/12\), impossible over this fixed
width for small \(w\). Thus \(E\) lies up to null sets inside an
embedded Euclidean ball with room to spare. Euclidean Wulff and its
equality case prove (2).

## 2. A trace lemma

Let \(I=(p,q)\) be a fixed interval, \(f\) a nonnegative scalar
function of bounded variation on a neighborhood of its closure,
and \(\lambda\) a positive finite measure there. Choose endpoints
where \(f\) is continuous in its precise representative and
\(\lambda\) has no atoms. Suppose on \(I\)
\[
      0\le f\le M\ \text{a.e.},\qquad
      \lambda\ge |Df|,\qquad \lambda\ge c\sqrt f\,dt,\qquad
      4\sqrt M<c|I|,\quad c>0 .
\]
Then
\[
             \lambda(I)\ge f(p)+f(q),                       \tag{4}
\]
with strict inequality if \(\operatorname*{ess\,inf}_I f>0\).

If the essential infimum is zero, split total variation at points where
\(f\) tends to zero. Otherwise put \(m=\operatorname*{ess\,inf}_I f>0\)
and assume \(\lambda(I)\le f(p)+f(q)\). Smooth both measures and
functions with a nonnegative approximate identity of radius \(\epsilon\),
writing \(\lambda_\epsilon\) for the smoothed density and \(f_\epsilon\)
for the smoothed function. Work on
\(I_\epsilon=(p+\epsilon,q-\epsilon)\) so the bounds hold after
convolution there. For any interior Lebesgue point \(s\) of \(f\) and
small enough \(\epsilon\), split at \(s\), using
\(\lambda_\epsilon+f_\epsilon'\ge0\) on the left and
\(\lambda_\epsilon-f_\epsilon'\ge0\) on the right. Thus, writing
\(p_\epsilon,q_\epsilon\) for the new endpoints,
\[
\begin{aligned}
 \int_{I_\epsilon}\frac{\lambda_\epsilon}{\sqrt{f_\epsilon}}\,dt
 &\le \frac{\int_{I_\epsilon}\lambda_\epsilon\,dt+
     2f_\epsilon(s)-f_\epsilon(p_\epsilon)-f_\epsilon(q_\epsilon)}
            {\sqrt m}\\
 &\quad+2\big(\sqrt{f_\epsilon(p_\epsilon)}
          +\sqrt{f_\epsilon(q_\epsilon)}-2\sqrt{f_\epsilon(s)}\big).
\end{aligned}
\]
This just bounds the nonnegative terms divided by \(\sqrt{f_\epsilon}\)
using \(f_\epsilon\ge m\), and integrates
\(f_\epsilon'/\sqrt{f_\epsilon}\) exactly. The left side has lower
limit at least \(c|I|\) by Fatou, since
\(\lambda_\epsilon\ge c(\sqrt f)_\epsilon\).
Pass to the limit on the right, then take Lebesgue points \(s\) with
\(f(s)\to m\). The right side is at most
\(2\sqrt m+2(\sqrt{f(p)}+\sqrt{f(q)}-2\sqrt m)\le4\sqrt M\),
a contradiction. This proves (4).

## 3. The cost remaining after the Wulff term

Suppose the theorem fails for some \(\eta>0\). Choose a sequence
of volumes as in the theorem with \(v\downarrow0\), and for each a
minimizer not of the stated form (existence by BV compactness and
lower semicontinuity). Label the large chambers \(A,B\), the small
one \(E\). After passing to a subsequence the large volumes tend to
\(\alpha,1-\alpha\) in the strict slab regime. The upper bound gives
\(\limsup P\le2\). By compactness the large chambers converge in
\(L^1\) along a subsequence to a complementary pair with interface
area at most 2. By [O, Theorem 1.1] the limit is a pair of coordinate
slabs, of interface area exactly 2. Use coordinates with \(t\) normal
to their interfaces. In particular \(P\to2\).

The interface measures converge weakly to the two limiting planes
with unit multiplicity. Indeed any weak limit of half the sum of the
three indicator variation measures dominates the corresponding limit
partition measure by localized lower semicontinuity, and the masses
agree. In particular the interface area on any closed horizontal
cylinder strictly inside either limiting slab tends to zero.

We omit sequence indices below. Let \(\mu_{AB}\) be the area measure
on the interface of \(A,B\), and \(\mu_E=|D\chi_E|\) the area measure
on the other two interfaces. Use the signed function
\[
         \phi=(\chi_A-\chi_B)/2,\qquad
         u(t)=\int_{T^2}\phi(x,t)\,dx.
\]
Let \(\lambda\) be the projection onto \(T^1\) of the positive measure
\[
              \mu_{AB}+(1-h(\nu_E))\,\mu_E .
\]
Its total mass is \(P-P_K(E)\). For each unit \(\nu\),
\[
     h(\nu)\le 1-|\nu\cdot e|/2,\qquad h(\nu)\le\sqrt3/2.
\]
The first bound follows by containment in each ball defining \(K\);
the second follows from \(|y|^2+1/4\le1\) for \(y\in K\), by averaging
the two ball inequalities. At almost every interface point the jump
of \(\phi\) has magnitude 1 on \(AB\) and \(1/2\) on the interfaces of
\(E\), by the structure of finite-perimeter partitions [BV]. Hence
\[
 \lambda\ \ge\ (t)_\# |D_t\phi|\ \ge\ |Du|,\qquad
 \lambda\ \ge\ (2-\sqrt3)\,(t)_\# |D_x\phi| .                \tag{5}
\]
Here \((t)_\#\) denotes projection of measures; the middle inequality
uses \(Du=(t)_\#D_t\phi\) in distributions. The horizontal projection
in (5) dominates the integral of the horizontal slice variations,
by BV slicing.

Choose two fixed disjoint intervals \(I_A,I_B\) of positive length
strictly inside the limiting slabs, one per slab, with endpoints
avoiding all atoms and discontinuities in the countable sequence
for \(\lambda,u\). On them put respectively
\[
 f_A(t)=1/2-u(t)=|B_t|+|E_t|/2,\qquad
 f_B(t)=1/2+u(t)=|A_t|+|E_t|/2 ,
\]
where subscripts denote horizontal sections. Both functions tend
uniformly to zero in essential supremum on their respective intervals:
their integrals vanish in the limit by \(L^1\) convergence, and their
variations tend to zero there by (5) and vanishing interior perimeter.

We check the second lower bound needed for (4). On \(I_A\) write
\(f=f_A\). The section \(B_t\cup E_t\) has area between \(f(t)\)
and \(2f(t)\). Since
\(1/2-\phi=(\chi_B+\chi_{B\cup E})/2\), coarea on the slice gives
\[
   |D_x\phi(\cdot,t)|(T^2)\ge\tfrac12 P_{T^2}(B_t\cup E_t)
                                     \ge c_1\sqrt{f(t)}
\]
for almost every \(t\) and a fixed \(c_1>0\), for all large indices.
The last step only uses small-area isoperimetry on \(T^2\):
as in (3), cutting once in each coordinate gives
\(P_{T^2}(G)\ge2\sqrt{\pi|G|}-8|G|\). The other interval is identical
with labels interchanged. Thus (4) applies with
\(c=(2-\sqrt3)c_1\) to each interval for large indices.

On each of the two remaining arcs of the circle, use
\(\lambda\ge |Du|\). The absolute difference between its endpoint
values of \(u\) is 1 minus the sum of the two adjacent endpoint errors
\(f_A,f_B\), since these errors are small. Adding these two estimates
and (4) on the two interiors gives
\[
                    P-P_K(E)=\lambda(T^1)\ge2.              \tag{6}
\]
All four endpoint errors cancel. Moreover, equality requires the
essential infima of both errors on their respective intervals to be
zero. In that case the essential supremum and infimum of \(u\) are
\(1/2,-1/2\), respectively, so
\[
       2=\lambda(T^1)\ge |D_t\phi|(T^3)
                            \ge |Du|(T^1)\ge2.               \tag{7}
\]
The last inequality is the variation needed to traverse the range
and return on a circle.

## 4. Equality and the end of the proof

By (2), (6), and the upper bound, equality holds throughout for large
indices. In particular \(E\) is a translate of \(rK\) with axis \(e\).
Equality on the first comparison of (7) forces the normal to \(AB\)
to be parallel to \(e\) almost everywhere, since there its contribution
to the nonnegative difference is \(1-|\nu\cdot e|\).

Consequently outside \(E\) each horizontal slice is almost everywhere
of a single label for almost every \(t\). Indeed on the open complement
of the closed lens the horizontal distributional derivative of \(\phi\)
vanishes; slice there using a countable cover by open boxes. A horizontal
two-torus minus the closed disk cut out by the small lens is connected,
so the slice function is constant there. Let \(s(t)=|E_t|\), using its
continuous representative. It is zero outside a short interval,
strictly increasing then decreasing on that interval, with unique
maximum \(s_*=3\pi r^2/4<1/2\) at the equator. We have
\[
                  u(t)=\xi(t)(1-s(t))/2,\qquad \xi(t)\in\{1,-1\}.
\]
Since \(u\) has bounded variation and \(1-s\) is Lipschitz and
bounded away from zero, \(\xi\) is a two-valued BV function on the
circle, with finitely many jumps. It takes both signs by (7).
Each jump costs \(1-s(t)>1/2\) in \(|Du|\), so there are exactly
two jumps (the number is even). Write their positions as \(t_1,t_2\).
At least one has \(s(t_i)=0\): if both lay in the open interval of
positive \(s\), the sign between them would be confined to a closed
subinterval with \(s\) bounded below by a positive number, preventing
\(u\) from approaching one of its two extreme values.

The variation off the jumps is \(\tfrac12\int |s'|=s_*\). Therefore
\[
          2=|Du|(T^1)=s_*+2-s(t_1)-s(t_2).
\]
The other jump must be at the equator. These two jumps and the
single-label horizontal sections give exactly the claimed slab lens,
with the widths forced by the volumes. This contradicts the choice
of minimizers. The sequence argument proves existence of a uniform
\(v_0(\eta)\) for each fixed \(\eta>0\), not merely a threshold for
each fixed limiting volume.

## Sources and scope

* [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti,
  [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  definition of the slab lens on p. 81 and Conjecture 3.4 on p. 84;
  [preprint](https://arxiv.org/pdf/math/0208120).
* [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf),
  September 24, 2026, Theorem 1.1, p. 1. We invoke its single-volume
  classification, not a two-volume result.
* [W] R. Neumayer, [A strong form of the quantitative Wulff inequality](https://www.math.cmu.edu/~rneumaye/StrongFormWulff%20final.pdf),
  §1.1, classical Wulff inequality and equality for general surface
  tensions. No quantitative stability theorem is required.
* [BV] L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded
  Variation and Free Discontinuity Problems*, Oxford, 2000, Chapters
  3–4 (compactness, slicing, coarea, traces and the local structure of
  Caccioppoli partitions, in particular Theorem 4.17).

A literature screen on December 17, 2026 for slab lens, small chamber,
double bubble, Wulff, and cubic three-torus formulations located the
original conjecture and single-chamber inputs. This is not an assertion
of historical priority, external peer review or formal verification.
The theorem concerns the stated limiting window, not the whole cubic
double-bubble phase diagram.
