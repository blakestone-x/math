# The sharp planar no-carry probability for arbitrary measurable lattice tiles

**Abstract.** If \(F\) is any measurable fundamental domain of a full-rank planar lattice, two independent uniform points of \(F\) sum back into \(F\) with probability at most \(7/12\). A centered affine-regular hexagon attains the bound. We prove the stronger statement for representatives of the four half-periods of the two-torus. A large Fourier coefficient selects a direction; rearrangement along its possibly disconnected fibers produces a one-variable inequality with an explicit allowance for wraparound. No diameter, convexity, symmetry, connectedness or section-count assumption is made.

## 1. The two theorems

Write \(\mathbb T=\mathbb R/\mathbb Z\) with Haar probability measure, and put \(K=\{0,1/2\}^2\subset\mathbb T^2\). For a set \(A\) of finite positive measure in its ambient group define
\[
 P(A)=\frac{1}{|A|^2}\int_{A\times A}1_A(u+v)\,du\,dv.
\]

**Theorem 1.** If the four translates by \(K\) of a measurable \(S\subset\mathbb T^2\) partition the torus up to null sets, then \(P(S)\le7/12\).

**Theorem 2.** If \(F\subset\mathbb R^2\) is a measurable fundamental domain up to null sets of any full-rank lattice, then \(P(F)\le7/12\). Both bounds are attained.

Indeed, apply a linear map taking the lattice to \(\mathbb Z^2\), so \(|F|=1\). Then \(S=(F/2)\bmod\mathbb Z^2\) has measure \(1/4\): the reduction is injective almost everywhere since nontrivial translates of \(F\) by \(2\mathbb Z^2\) have null intersection with \(F\). More generally the four half-period translates of \(S\) partition the torus by the fundamental-domain property of \(F\). These assertions also hold for unbounded \(F\), by cutting into countably many unit boxes before reduction. The image of a uniform point of \(F\) under halving and reduction is uniform on \(S\), and every successful real sum gives a successful torus sum, up to null sets. Hence \(P(F)\le P(S)\). Attainment is checked in §6.

The motivation is the discrete carries problem of [Diaconis–Shao–Soundararajan, §7][DSS] and [Shao, §2.3][Shao]. A passage from arbitrary **discrete** representatives to a sharp asymptotic upper bound is not assumed here.

## 2. A forced Fourier direction

Write \(p=1_S\). For each of the three nontrivial characters \(\chi\) of \(K\) define the sign function
\[
 a_\chi(x)=\sum_{h\in K}\chi(h)p(x+h).
\]
Exactly one summand is active almost everywhere. The four functions \(1,a_\chi\) sum to \(4p\), and their Fourier supports lie in distinct parity classes of \(\mathbb Z^2\), since translating \(a_\chi\) by \(h\in K\) multiplies it by \(\chi(h)\).

For a real bounded function \(a\), let
\[
 T(a)=\iint a(x)a(y)a(x+y)\,dx\,dy
 =\sum_{k\in\mathbb Z^2}|\widehat a(k)|^2\operatorname{Re}\widehat a(k),
 \qquad \widehat a(k)=\int a(x)e^{-2\pi i k\cdot x}\,dx .
\]
The identity follows by convolution and Parseval, and the sum is absolutely convergent. Disjoint Fourier supports and \(|S|=1/4\) give
\[
 P(S)=16T(p)=\frac{1+\sum_{\chi\ne1}T(a_\chi)}4.
\]
Suppose \(P(S)\ge7/12\). Some \(a=a_\chi\) then satisfies \(T(a)\ge4/9\).

We claim that \(r=\max_k|\widehat a(k)|>53/100\). First, any two nonzero frequencies \(k,l\) with \(k\ne\pm l\) satisfy
\[
 |\widehat a(k)|+|\widehat a(l)|\le\frac8{3\pi}<\frac{17}{20}. \tag{1}
\]
Choose phases so the left side is an integral of \(a\) times a sum of two cosines. Bound by the integral of the absolute sum, which by the sum-to-product identity and the Haar-preserving substitution \(x\mapsto2x\) is
\[
 2\int_{\mathbb T^2}
 |\cos(2\pi(k+l)\cdot x+\alpha)\cos(2\pi(k-l)\cdot x+\beta)|\,dx .
\]
If the two frequency vectors are independent, this is \(8/\pi^2\). Otherwise the average reduces to a one-circle average with distinct nonzero absolute integer frequencies. Divide those frequencies by their gcd and adjust phases, obtaining coprime \(m,n\ge1\), \(m\ne n\). To bound the average before the factor two, use the absolutely convergent Fourier series
\[
 |\sin t|=\frac2\pi-\frac4\pi\sum_{j\ge1}\frac{\cos(2jt)}{4j^2-1},
\]
whose coefficients follow by integration on \([0,\pi]\). Replacing cosines by phase-shifted sines, the average is at most
\[
 \frac4{\pi^2}+\frac8{\pi^2}
 \sum_{j\ge1}\frac1{(4m^2j^2-1)(4n^2j^2-1)}.
\]
Only matching harmonics contribute. This bound is largest for \(\{m,n\}=\{1,2\}\); for those frequencies it is the average of \(|\sin t\sin2t|\), namely \(4/(3\pi)\). This proves (1).

Parseval gives \(\sum|\widehat a|^2=1\), so the maximum exists and \(r\ge T(a)\ge4/9\). The maximizing pair \(\pm k\) contributes mass \(2r^2\); every other coefficient has modulus at most \(c-r\), \(c=17/20\), by (1) and the zero mean. Hence
\[
 T(a)\le2r^3+(1-2r^2)(c-r).
\]
On \([c/2,53/100]\) the cubic is convex, with second derivative \(24r-4c>0\). At the endpoints its values are \(17/40\) and \(437978/1000000\), both less than \(4/9\). This proves the claim. We have \(r=4|\widehat p(k)|\), and \(k\) has at least one odd component.

## 3. Rearrangement on the fibers

Use unimodular torus coordinates in which \(k\cdot x=nx_1\), where the gcd \(n\) of the components of \(k\) is odd. The half-period subgroup is preserved. For \(t\in\mathbb T\), represented in \([0,1)\), let \(S_{t,j}\subset\mathbb T\) be the vertical section of \(S\) at \(x_1=(t+j)/n\), \(j\in\mathbb Z/n\mathbb Z\), and set
\[
 A(t)=\frac1n\sum_j |S_{t,j}|.
\]
Each section has length at most \(1/2\) almost everywhere since it is disjoint up to null sets from its vertical half-period translate. Moreover
\[
 A(t)+A(t+1/2)=1/2 \tag{2}
\]
almost everywhere: the horizontal half-period permutes the \(n\) sheets over \(t\) onto those over \(t+1/2\) because \(n\) is odd, and all four translates tile.

For \(a,b,c\ge0\) let \(\psi(a,b,c)\) be the (unnormalized) success integral for three centered real intervals of lengths \(a,b,c\), the last being the target. We show
\[
 T(p)\le \int_{\mathbb T^2}\psi(A(t),A(s),A(t+s))\,dt\,ds. \tag{3}
\]

For fixed \(t,s\), the sheet indices \(i,j\) add to \(i+j+\lfloor t+s\rfloor\) modulo \(n\). By the [circle Riesz–Sobolev inequality][CI], each vertical integral is bounded by that for centered arcs of the corresponding three lengths. Since all three lengths are at most \(1/2\), these integrals agree with the real-interval ones: the two centered inputs add within \([-1/2,1/2]\).

To average these bounds over \(i,j\), form sets \(B,C,D\) in \(G=(\mathbb Z/n\mathbb Z)\times\mathbb R\) from those centered real intervals on their respective sheets, shifting the target indexing by \(\lfloor t+s\rfloor\). With uniform probability on the finite factor and Lebesgue measure on the real factor their measures are \(A(t),A(s),A(t+s)\), and the averaged bound is \(\int_D1_B*1_C\).

Here [Satomi, Theorem 1.2][Sat] applies. The group is locally compact and unimodular; every open subgroup contains \(\{0\}\times\mathbb R\), hence has infinite measure. The inputs have finite measure, both convolutions are bounded and integrable, and the convex tests \((v-\lambda)_+\), \(\lambda\ge0\), vanish at zero. Writing \(I_b\) for a centered real interval of length \(b\), we obtain
\[
 \int_D1_B*1_C
 \le\lambda|D|+\int_G(1_B*1_C-\lambda)_+
 \le\lambda|D|+\int_{\mathbb R}(1_{I_{|B|}}*1_{I_{|C|}}-\lambda)_+ .
\]
Choose \(\lambda\) equal to the value of the even decreasing interval convolution at \(|D|/2\); the final quantity is \(\psi(|B|,|C|,|D|)\), also when a plateau or zero value occurs. This proves (3). The averaging step avoids any primitivity assumption on \(k\).

Finally, the right-hand side of (3) is the success integral on \(\mathbb T\times\mathbb R\) for vertical centered intervals of lengths \(A(t)\). Apply the circle Riesz–Sobolev inequality on horizontal sections, which are superlevel sets of \(A\) up to immaterial boundaries. This replaces \(A\) by its symmetric decreasing rearrangement \(A^*\) on the circle. Scale both coordinates by two to obtain an area-one body on \((\mathbb R/2\mathbb Z)\times\mathbb R\), with centered vertical sections of length
\[
 f(t)=2A^*(t/2),\qquad -1\le t\le1,
\]
using ordinary length on the period-two circle. The triple integral scales by sixteen, so the resulting success probability bounds \(P(S)\) from above.

By (2) the value distribution of \(A\) is symmetric under \(v\mapsto1/2-v\). Thus its decreasing quantiles give
\[
 0\le f\le1,\quad f(-t)=f(t),\quad f(t)+f(1-t)=1\quad(0\le t\le1)
\]
almost everywhere, with \(f\) nonincreasing on \([0,1]\). Put \(g=1-f\) there. A phase shift followed by centering superlevel sets against cosine gives
\[
 \begin{aligned}
 r&=4\left|\int_{\mathbb T} A(t)e^{-2\pi i t}\,dt\right|
 \le4\int_{\mathbb T} A^*(t)\cos(2\pi t)\,dt\\
 &=2\int_0^1 f(t)\cos(\pi t)\,dt
 =\frac2\pi-4\int_0^{1/2}g(t)\cos(\pi t)\,dt. \tag{4}
 \end{aligned}
\]

## 4. The wraparound term

Write \(\Delta=\{x,y\ge0:x+y\le1\}\), \(z=1-x-y\) and integrate on \(\Delta\) using \(dx\,dy\). At a point of this triangle let \(w\) be the largest of \(x,y,z\), and \(u,v\) the others. Put \(A=g(x), B=g(y), C=g(z)\) temporarily. The success probability of the rearranged body on the period-two cylinder is
\[
 J=6\int_\Delta\psi(1-A,1-B,C)+2\int_\Delta\psi(A,B,C). \tag{5}
\]
Indeed for horizontal coordinates with no wrap, the signs and permutations of the two inputs and the negative of their sum give six equal sectors, using evenness and symmetry of \(\psi\). The two wrap triangles have both inputs of the same sign with absolute values summing past one. Taking their absolute values to be \(1-x,1-y\), the output has absolute value \(x+y\), giving exactly the second term. In particular we do not discard horizontal carries.

For interval lengths \(a,b,c\), rectangle clipping gives
\[
 4\psi(a,b,c)=2(ab+bc+ca)-a^2-b^2-c^2+
 \sum_{\rm cyc}(a-b-c)_+^2 .
\]
Indeed under the triangle inequalities the rectangle of area \(ab\) loses two corners of total area \((a+b-c)^2/4\); if one length dominates, the product of the other two remains. The three arguments are symmetric by a linear change of variables.

Each pair of \(A,B,C\) sums to at most one by monotonicity and reflection. Thus in \(4\psi(1-A,1-B,C)\) the correction terms are \((A-B-C)_+^2+(B-A-C)_+^2\); in \(4\psi(A,B,C)\) all three cyclic terms occur. Averaging cyclically in (5) cancels the mixed polynomial terms, yielding
\[
 J=6\int_0^{1/2}g(t)(1-g(t))\,dt
 +\frac32\int_\Delta\big(g(w)-g(u)-g(v)\big)_+^2. \tag{6}
\]
For the first term we used \(\int_\Delta g(x)(1-g(x))=\int_0^{1/2}g(t)(1-g(t))\,dt\).

Replace the positive-part square by the full square, and put \(R=\{(x,y)\in\Delta:x,y\le z\}\). The integral of that full square is
\[
 3\int_0^1(1-t)g(t)^2\,dt-6\int_\Delta g(x)g(y)
 +12\int_R g(x)g(y).
\]
The last term accounts for the positive cross product of the two smaller coordinates. Reflecting the complementary half-square and using \(\int_0^1g=1/2\) gives
\(\int_\Delta g(x)g(y)=\int_0^1(1-t)g(t)\,dt-1/8\).
Folding at \(1/2\) in (6) now gives
\[
 J\le\frac9{16}+
 \int_0^{1/2}\big((9t-3)g(t)-\tfrac32g(t)^2\big)\,dt
 +18\int_R g(x)g(y). \tag{7}
\]

## 5. The sharp profile estimate

For \(0\le t\le1\) put
\[
 u(t)=g(t/3),\qquad U(t)=\int_0^t u(s)\,ds,\qquad v=U(1),
 \qquad D(t)=g((1-t/3)/2)-(1-t)/2 .
\]
We first show \(v<1/10\). For every level of \(g\) whose superlevel set on \([0,1/2]\) starts at \(s\le1/3\), its contribution in the layer-cake formula for \(2\int_0^{1/2}g(t)\cos(\pi t)\,dt\) is
\[
 \frac2\pi(1-\sin(\pi s))
 \ge\frac1\pi+\frac{\sqrt3}6-\sqrt3 s
 \ge\frac{1-3s}{\sqrt3},
\]
by the tangent to sine at \(\pi/6\) and \(1/\pi>\sqrt3/6\). The numerator \(1-3s\) is precisely this level's contribution to \(v\); higher starting points contribute zero to \(v\). By (4),
\[
 v\le\frac{\sqrt3}{2}(2/\pi-r)<1/10,
\]
using \(r>53/100\), \(\pi>3.14\), and \(\sqrt3<7/4\).

The region \(R\) consists of the square \([0,1/3]^2\) and two wings, one described by \(1/3\le y\le1/2,\ 0\le x\le1-2y\). Thus its term in (7) is \(2v^2+2\int_0^1 g((1-t/3)/2)U(t)\,dt\). The polynomial integral in (7) on \([0,1/3]\) is \(-\int_0^1 U-\tfrac12\int_0^1 u^2\) by integration by parts. On \([1/3,1/2]\) it is \(1/48-\tfrac14\int_0^1D^2\) by completing the square. Together these yield, with integrals over \([0,1]\),
\[
 \begin{aligned}
 J-7/12
 &\le 2v^2-\int tU-\tfrac12\int u^2-\tfrac14\int D^2+2\int UD\\
 &\le 2v^2-(1-4v)\int tU-\tfrac12\int u^2 .
 \end{aligned}
\]
Indeed \(-D^2/4+2UD\le4U^2\), and \(0\le U(t)\le vt\) since \(u\) is nondecreasing.

If \(v=0\) the bound follows. Otherwise \(h=u/v\) has integral one, and
\[
 \frac{(1-4v)\int tU+\tfrac12\int u^2}{v^2}
 \ge 3\int(1-t^2)h+\tfrac12\int h^2
 =\frac{21}{10}+\frac12\int(h-3t^2)^2>2,
\]
since \(\int tU=\tfrac12\int(1-t^2)u\). This proves \(P(S)\le J\le7/12\), as claimed.

## 6. Attainment and scope

For \(F\) take the centered body with vertical sections of length
\(f_0(t)=\min(1,(2-3|t|)_+)\) for \(|t|\le2/3\), and empty sections otherwise. The translates by \((1,1/2),(0,1)\) and their integer combinations tile the plane: in each first-coordinate residue the at most two contributing rows have complementary lengths and centers a half-period apart modulo one. This is a centered affine-regular hexagon of area one.

In the horizontal sum integral for this body, wraparound on a period-two cylinder contributes zero since all three supported absolute coordinates are at most \(2/3\) and a wrap requires their sum to be two. Thus its planar value is (5). For \(g_0=1-f_0\) on \([0,1]\) the smallest of \(x,y,z\) lies in the zero region of \(g_0\), so (7) is an equality. Both \(v\) and \(D\) in §5 vanish. Hence \(P(F)=7/12\), and its normalized half-period image attains Theorem 1 as well.

The proof gives a necessary rearranged profile at equality, not a full classification of all equality cases before rearrangement. The conclusion concerns measurable tiles, not arbitrary finite digit systems. Sources checked December 17, 2026; no claim of priority.

[CI]: https://arxiv.org/pdf/1808.08368#page=1
[Sat]: https://arxiv.org/pdf/2204.00742#page=1
[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[Shao]: https://arxiv.org/pdf/1308.2247#page=6
