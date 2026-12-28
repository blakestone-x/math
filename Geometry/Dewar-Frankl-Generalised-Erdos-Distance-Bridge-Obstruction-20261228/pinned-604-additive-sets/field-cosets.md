# From a rational span of steps to a single translate of a quadratic field

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Affine grids](cross-grids.md) · [Translated squares](shift-incidences.md) · [Localization](localization.md) · [Checks](check_field_cosets.py) · [Output](field-cosets-results.txt)

## 1. A bound with arbitrary pins

Identify the real plane with $\mathbb C$. Let $K\subset\mathbb C$ be any imaginary quadratic field and $V=cK$ for some $c\ne0$. Take two sets of points $X,Y$, each of size at most $n$. The pins $X$ are arbitrary. Suppose the targets are partitioned into $m$ pieces
$$
            Y_i\subset a_i+A_i[N_i]^2,\qquad A_i\mathbb Q^2=V ,
              \qquad [N_i]=\{0,\ldots,N_i-1\}.
$$
Here $A_i$ are invertible real matrices with possibly very different step sizes and shapes. Put $B=\sum_i N_i^2$ and let $r$ be the number of distinct cosets $a_i+V$. A crossing arm means $(x,y)\in X\times Y$ with $y-x\notin V$.

**Claim.** For every $\sigma>0$ the number of equal-radius triples on crossing arms satisfies
$$
 \begin{aligned}
   &\#\{(x,y,z)\in X\times Y^2:y-x\notin V,\ |y-x|=|z-x|\}\\
   &\hspace{15mm}=O(n^2+nr^2)+
                     O_\sigma\left(|X| B^\sigma m\sum_i N_i\right).
                                                                    \tag{1}
 \end{aligned}
$$
The first two terms have absolute constants. There is no bound on the number of repetitions of any coset, on the heights of the rational changes of basis, or on the field discriminant. In particular, if
$$
                B\le n^{1+o(1)},\qquad m\le n^{1/3-\epsilon}               \tag{2}
$$
for fixed $\epsilon>0$, the right side is $O(n^2)$. Indeed $m\sum_i N_i\le m^{3/2}\sqrt B$. For any fixed $\delta>0$, every family of at least $\delta n^2$ crossing arms then gives $\gg_\delta n^2$ distinct pairs of pin and distance, by Cauchy–Schwarz.

For example, in the common lattice model of [Shift incidences §4](shift-incidences.md), the power loss from the maximum multiplicity of a shift **drops out completely** for crossing arms. One can also take different rational step matrices in every piece. As a consequence of (1), in the general affine-grid problem a subquadratic pin sum forces almost all points themselves into a single coset of a scaled imaginary quadratic field, as detailed in §4.

The two ingredients are a uniform bound on integer points on a conic from [Shift incidences §2](shift-incidences.md) and the rich-line count in [Localization §2](localization.md). The conic argument will be applied **after fixing the actual pin**. It gives an exceptional count per pair of target grids. The other comparisons are then counted on lines over $K$ through pairs of actual sites, with no projection of an entire grid to a single point.

## 2. Slicing at a fixed pin

After scaling by $1/c$ take $V=K$. Use the basis $1,\sqrt{-d}$ of $K$ with $d$ a positive squarefree integer. In these real coordinates the metric has matrix $G=\operatorname{diag}(1,d)$ and all step matrices are rational. Consider a fixed $x$ and two target pieces $i,j$ with $a_i-x\notin K$. Write the target displacements as
$$
          a+C v,\qquad b+E w,\qquad
          v\in[N_i]^2,\quad w\in[N_j]^2,
$$
where $C,E$ are invertible rational matrices, $a\notin\mathbb Q^2$ and $b$ is arbitrary. We show that, with at most $O_\sigma(N_i B^\sigma)$ exceptions among the equal lengths, the two displacements are related by some $U\in O(G,\mathbb Q)$, meaning a rational matrix with $U^T G U=G$.

Expand their squared length equality over a rational basis of the real coefficients including 1. The coefficient of 1 gives a rational quadratic equation with quadratic part
$$
                 v^T H v - w^T J w,\qquad H=C^TGC,\quad J=E^T GE.
$$
Since $C^T G a\notin\mathbb Q^2$, there is also a rational affine equation
$$
                     \alpha^T v-\beta^T w=c_0,\qquad \alpha\ne0.           \tag{3}
$$
If $\beta=0$, only $O(N_i)$ choices of $v$ remain. For each the rational quadratic equation on $w$ gives a point, an empty set, or a nonsingular conic with nondegenerate quadratic part. In the last case the conic estimate in Shift incidences §2 costs $O_\sigma(B^\sigma)$, uniformly in the coefficients.

Otherwise put $h=J^{-1}\beta$, $D=\beta^T h>0$, $g=(-\beta_2,\beta_1)^T$. Substitute
$$
                  w=h(\alpha^T v-c_0)/D+s g .
$$
Since $h^T Jg=0$, completing the square after substitution gives
$$
              (s+s_0)^2=F(v),\qquad
       F_2(v)=\frac{v^T H v-(\alpha^T v)^2/D}{g^T Jg},
$$
where $F_2$ is the homogeneous quadratic part and $s_0$ is rational. The numerator is nonzero by rank. Choose a direction $e$ among $(1,0),(0,1),(1,1)$ with $F_2(e)\ne0$, and complete it to a bounded unimodular basis $e,f$. Write $v=t e+u f$.

If the discriminant in $t$ of $F(te+uf)$ is not identically zero, there are at most two exceptional values of $u$. On every other slice the equation in $s,t$ gives a conic with nonsingular projective closure and nondegenerate quadratic part. For the integral count replace $s$ by an actual coordinate of $w$ having nonzero $s$ coefficient, keeping $t$. This affine change preserves both properties, and the two integer variables are bounded by $O(\sqrt B)$. The conic estimate gives $O_\sigma(B^\sigma)$ points on each of $O(N_i)$ slices. Each exceptional slice costs $O(N_i)$ by the two choices of $s$ for a given $t$.

If the discriminant vanishes identically, $F(te+uf)=F_2(e)(t+\lambda u+\mu)^2$ with $\lambda,\mu\in\mathbb Q$. A nonsquare multiplier costs $O(N_i)$ rational solutions within our integer box, since both sides must vanish. Otherwise one obtains two rational affine maps $w=P(v)$. The original real norm equation restricts each to $O(N_i)$ possible $v$ by the polynomial zero count unless it holds identically. In the identity case write
$$
                 b+E P(v)=U(a+C v)+b_0.
$$
The linear part gives $U\in\operatorname{GL}_2(\mathbb Q)$ by the quadratic coefficient identity $U^T G U=G$. The linear coefficient in the norm identity then forces $b_0=0$. This proves the statement, including its asymmetric dependence on $N_i$.

Summing the exceptions costs at most the last term of (1). No assumption on the arithmetic of $x$ entered except the crossing condition with the first target.

## 3. Counting the remaining comparisons without a multiplicity factor

At a fixed pin and positive radius partition the crossing targets into orbits of $O(G,\mathbb Q)$ on their displacements. Any other target in one of these orbits is also crossing, by invertibility over $\mathbb Q$. Each orbit splits into at most two under the determinant-one subgroup. The inequality $(a+b)^2\le2(a^2+b^2)$ therefore bounds the number of ordered comparisons within the full orbits by twice the number within the direct orbits, including diagonals.

Back in complex coordinates, an element of the direct subgroup is multiplication by an element $u\in K$ of modulus one. Indeed its value at 1 belongs to $K$. Thus each remaining direct comparison has all three points on the $K$-line
$$
                           \ell=x+(y-x)K .
$$
Two distinct points determine a unique such line. Since $y-x\notin K$, the intersection $(y-x)K\cap K$ is zero. It follows that $\ell$ has **at most one point of each coset $a_i+K$**, including when many pieces have that coset. In particular $|\ell\cap Y|\le r$.

Use the [complex point–line theorem of Tóth](https://arxiv.org/abs/math/0305283) as in Localization §2. There are
$$
                              O(n^2/t^3+n/t)                               \tag{4}
$$
$K$-lines with at least $t\ge2$ points of $X\cup Y$. For clarity, express the sites in a basis over $K$ of their finite-dimensional $K$-span. The coordinate columns embed in some $\mathbb C^d$. Noncollinear triples remain noncollinear by minors, and a generic complex-linear projection to $\mathbb C^2$ preserves these finitely many tests and distinctness. This gives (4), using pair counting at bounded $t$.

For a line with $t$ sites of $X\cup Y$, the total number of equal-radius triples within its sites is $O(t^{7/3})$ in the **original Euclidean plane**. Indeed the diagonal costs $O(t^2)$ and the other ordered target pairs give perpendicular bisectors of total weight at most $t^2$ and maximum weight $t$ by reflection. In a dyadic weight range $[h,2h)$ use the real Szemerédi–Trotter theorem on $t$ sites and at most $t^2/h$ lines. The weighted cost is $O(t^2 h^{1/3}+th+t^2)$. Summation gives the stated bound. The generic projection is used only in (4), never for the length test.

Sum first over lines of size at most $\sqrt n$, in dyadic ranges starting at two. Their cost is
$$
                 O\left(\sum_{t\ {\rm dyadic},\,t\le\sqrt n}
                                      (n^2/t^3)t^{7/3}\right)=O(n^2).
$$
Lines above $\sqrt n$ have total population $O(n)$. Indeed their number $s$ is $O(\sqrt n)$ by (4) and the same projected incidence theorem gives $O((ns)^{2/3}+n+s)=O(n)$ incidences. Each incidence with a pin on a contributing line costs at most $r^2$ ordered target pairs. This proves the first two terms of (1), even for pins outside all the target grids.

## 4. One coset must carry almost all the points

Now allow all the grids to have unrelated steps, and suppose $P$ is partitioned into pieces on them as in [Affine grids §1](cross-grids.md) under (2), with $|P|=n$. For each piece label its affine rational span by $a_i+V_i$ where $V_i=A_i\mathbb Q^2$. Call such a span quadratic when $V_i=cK$ for an imaginary quadratic field $K$ and $c\ne0$. We obtain
$$
 \boxed{\qquad
  \sum_{x\in P}D_x(P)=o(n^2)
       \quad\Longrightarrow\quad
       \max_{L\ {\rm quadratic}}
         \sum_{i:\,a_i+V_i=L}|P_i|=(1-o(1))n .
       \qquad}                                                            \tag{5}
$$
The field, scale and translate may vary with $n$.

Indeed by [Affine grids §7](cross-grids.md#7-which-common-rational-spans-can-remain), pieces with a single quadratic **step** span $V$ already carry $(1-o(1))n$ points. Let $Y$ be their union. Apply (1) with $X=Y$. If the coset populations are $b_C$, there are
$$
                   |Y|^2-\sum_C b_C^2\ge |Y|(|Y|-\max_C b_C)
$$
crossing arms, so the subquadratic hypothesis forces $|Y|-\max_C b_C=o(n)$. This proves (5). In particular the same conclusion is necessary for a failing sequence at the sharp scale in [Erdős 604](https://www.erdosproblems.com/604).

More quantitatively, consider just one quadratic step span. If some set of pins has at least $\delta n^2$ crossing arms in total, its selected pin sum is $\gg_\delta n^2$. If the maximum coset population of a set of $n$ sites in these grids is $o(n)$, the same argument on every fixed positive fraction of pins implies that all but an arbitrarily small fixed fraction of pins see a linear number of distances. The conclusion about fixed positive fractions of pins also holds with the targets restricted to any fixed positive fraction. In particular each fixed tree on $v$ vertices then gives $\gg n^{v-1}$ distinct labeled length records on injective drawings. One can form nested pools of available vertices starting with $P$, at each of $v$ steps removing at most $n/(2v)$ vertices that see too few distances into the current pool. The estimates above permit this with a sufficiently small fixed linear threshold. Place a root in the final pool and each child one pool earlier, using one available vertex per length. Occupied sites forbid only a bounded number of choices and distinct partial records remain distinct.

## 5. Remaining case and checks

Inside a single quadratic coset, (3) need not exist and the one-point intersection used in §3 fails. Rational changes of basis and translations there can have unbounded height. Can one first force a polynomial height bound relative to a common step basis on most grids? See [Shift heights](shift-heights.md) for a first effective bound. A direct substitution of vectors of bounded rational height for the field $K$ in §3 would need a replacement for the rich-line estimate. The coefficients of two different parameterizations need not stay within the same height bound after division. No unrestricted planar bound is claimed.

Run the [exact checks](check_field_cosets.py) and compare with [the saved output](field-cosets-results.txt). The checks test varying rational steps, repeated translates, both orientations, arbitrary pins and the line incidence reduction. They do not certify the cited theorems or asymptotic bounds.
