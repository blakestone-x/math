# The sharp planar no-carry constant with at most two occupied rows per residue

**Abstract.** We prove the sharp upper bound \(7/12\) for planar lattice tiles having at most two occupied parallel sections per projected residue. The sections may be disconnected, the row positions need not be consecutive, and the tile need not be convex or bounded. For discrete digits modulo \(b\mathbb Z^2\) the same condition gives a uniform upper bound of \(7/12+5/(4b^2)\). The key is a sharp rearranged profile inequality with two distinct extremal profiles.

## 1. Statements

Use the no-carry convention of [Diaconis–Shao–Soundararajan, §7][DSS] and [Shao, §2.3][Shao]. Membership of the sum is tested in the ambient space, **not** after reduction.

**Theorem A (continuous).** Let \(F\subset\mathbb R^2\) be a measurable fundamental domain, up to null sets, for a full-rank lattice \(L\). Suppose some real linear functional \(\pi\) with \(\pi(L)=\mathbb Z\) has the following property: for almost every \(t\in[0,1)\), at most two of the sections \(\pi=t+n\), \(n\in\mathbb Z\), meet \(F\) in positive length. Then
\[
 P(F):=|F|^{-2}\int_{F\times F}1_F(u+v)\,du\,dv\le 7/12.
\]
In particular, the hypothesis holds for projection contained up to null sets in any interval of length two.

**Theorem B (discrete).** Let \(b\ge2\) be integral and let \(X\subset\mathbb Z^2\) contain one representative of every class modulo \(b\mathbb Z^2\). Suppose some primitive integer linear functional \(\pi\) takes at most two distinct values on \(X\) in each residue class modulo \(b\). Then
\[
 C(X):=b^{-4}\#\{(u,v)\in X^2:u+v\in X\}
 \le\frac7{12}+\frac5{4b^2}.
\]
In particular, this covers arbitrary representatives in any strip of projected width strictly less than \(2b\).

The constant \(7/12\) is attained in Theorem A and asymptotically in Theorem B. The error coefficient is not claimed optimal. Neither statement imposes bounds on gaps between occupied rows, on the number of components in a row, or on the placement of points within a row. The unrestricted digit-system upper bound is not proved here.

## 2. Reduction to a common profile

Let \(I_a=[-a/2,a/2]\) for \(a\ge0\), and let
\[
 \psi(a,b,c)=\int_{I_a\times I_b}1_{I_c}(u+v)\,du\,dv .
\]
Here and in rearrangements, intervals of length zero may be treated as empty. For any nonincreasing \(f:[0,1]\to[0,1]\) with \(f(t)+f(1-t)=1\) almost everywhere, extend it evenly to \([-1,1]\), and set it to zero outside. Define the area-one set
\[
 D_f=\{(t,u): |t|\le1,\ u\in I_{f(t)}\}.
\]
We will prove in §§3–5 that \(P(D_f)\le7/12\).

**Continuous reduction.** Choose linear lattice coordinates with first coordinate \(\pi\), sending \(L\) to \(\mathbb Z^2\). This preserves \(P\), and now \(|F|=1\). Let \(a(t)\) be the vertical section length. Integrating the tiling identity over a vertical period shows \(\sum_n a(t+n)=1\) almost everywhere. By hypothesis the positive lengths at each projected residue are a pair \((r,1-r)\), allowing a zero if there is a single occupied row.

Apply the [one-dimensional Riesz–Sobolev inequality][Riesz] on vertical sections at \(t,s,t+s\). This cannot decrease the integral when each section is replaced by its centered interval. Apply the same inequality on horizontal sections of the new set. The horizontal sections are superlevel sets of \(a\) up to immaterial boundary choices, so centering them produces \(D_f\) where \(f\) is the even decreasing rearrangement of \(a\). Indeed, the positive support of \(a\) has length at most two, and its value distribution padded with zeros to measure two is symmetric under \(r\mapsto1-r\), by the complementary pairs. The decreasing quantiles on \([0,1]\) therefore obey \(f(t)=1-f(1-t)\) almost everywhere. All section arguments are up to null sets by Fubini; a possible exceptional horizontal section at height zero has no effect.

**Discrete reduction.** A unimodular change of coordinates makes \(\pi\) the first coordinate. We use the following elementary integer version. If \(A,B,C\subset\mathbb Z\) have respective sizes \(a,d,c\), then
\[
 \#\{(u,v)\in A\times B:u+v\in C\}\le\psi(a,d,c)+1/4. \tag{1}
\]
Assume \(a\ge d\). In the increasing \(a\)-by-\(d\) sum matrix, take the first row followed by the remaining entries of the last column, and repeat in the remaining rectangle. This partitions the matrix into increasing chains of lengths \(a+d-2i+1\), \(1\le i\le d\). Sum their lengths capped at \(c\). For \(c\le a-d\) or \(c\ge a+d\) this gives \(dc\) or \(ad\), respectively, exactly \(\psi\). In between, the sum is \(ad-\lfloor(a+d-c)^2/4\rfloor\), whereas clipping two corners of the interval rectangle gives \(\psi=ad-(a+d-c)^2/4\). This proves (1), including empty inputs.

Let \(a_i\) be the row sizes. They are at most \(b\), and grouped by residues they form \(b\) complementary pairs \((r,b-r)\), padding by zero as needed. By (1) on the at most \(4b^2\) ordered occupied row pairs, the discrete success count is at most
\[
 b^2+\sum_{i,j}\psi(a_i,a_j,a_{i+j}).
\]
The sum is the integral over \(u,v\) of the integer triple count for the three sets of indices
\[
 A_u=\{i:a_i>2|u|\},\qquad A_v,\qquad A_{u+v}.
\]
Applying (1) again costs at most \(b^2/4\) after integration, since only \(|u|,|v|\le b/2\) matter. The resulting integral of \(\psi(|A_u|,|A_v|,|A_{u+v}|)\) is the continuous success integral for the body with horizontal intervals of length \(|A_u|\) centered at zero. Equivalently, this is \(bD_f\): sort the \(2b\) padded row lengths divided by \(b\) in decreasing order on consecutive subintervals of length \(1/(2b)\) in \([0,1]\), giving \(f\). The complementary pairs give the required reflection identity. Division by \(b^4\) proves the asserted reduction.

## 3. An exact functional

Set \(g=1-f\) on \([0,1]\), so \(g\) is nondecreasing and \(g(1-t)=1-g(t)\) almost everywhere. Write
\[
 \Delta=\{(x,y):x,y\ge0,\ x+y\le1\},\qquad z=1-x-y,
\]
and integrate on \(\Delta\) using \(dx\,dy\), invariant under permutations of \(x,y,z\). At each point let \(w\) be the largest of \(x,y,z\) and \(u,v\) the remaining two; ties are negligible. With \(q_+=\max(q,0)\), define
\[
 \mathcal F(g)=\frac3{16}
 +\int_0^{1/2}\big((3+3t)g(t)-\tfrac92 g(t)^2\big)\,dt
 +\int_\Delta (g(w)-g(u)-g(v))_+^2. \tag{2}
\]
We claim \(P(D_f)=\mathcal F(g)\).

Indeed, the horizontal-coordinate integration splits into six equal sectors by the signs and permutations of \(x,y,-x-y\), using that \(\psi\) is symmetric in its three arguments by changes of variables. Thus
\[
 P(D_f)=6\int_\Delta\psi(1-A,1-B,C),\qquad
 A=g(x),\quad B=g(y),\quad C=g(z).
\]
Each pair among \(A,B,C\) sums to at most one by monotonicity and reflection. Interval clipping as in (1), allowing any of the three intervals to be longest, gives
\[
 \psi(1-A,1-B,C)
 = C-\tfrac12(A+B)C-\tfrac14 C^2-\tfrac14(A-B)^2
 +\tfrac14\big((B-A-C)_+^2+(A-B-C)_+^2\big).
\]
Average cyclically. Only the largest of \(A,B,C\) can exceed the sum of the others, giving precisely the last term of (2). The polynomial part integrates to
\[
 6\int_0^1(1-t)g(t)\,dt
 -3\int_\Delta g(x)g(y)
 -\tfrac92\int_0^1(1-t)g(t)^2\,dt .
\]
Reflecting the other half of the unit square via \((x,y)\mapsto(1-x,1-y)\), and using \(\int_0^1 g=1/2\), gives
\[
 \int_\Delta g(x)g(y)=\int_0^1(1-t)g(t)\,dt-1/8.
\]
Folding the one-variable integrals at \(1/2\) yields (2). We will also use
\[
 \mathcal F(g)=\frac7{12}
 -\frac92\int_0^{1/2}\left(g(t)-\frac{1+t}{3}\right)^2dt
 +\int_\Delta (g(w)-g(u)-g(v))_+^2. \tag{3}
\]

## 4. Tangent bounds with one mean constraint

Extend (2) as a functional to any bounded real profile obeying the reflection identity, retaining the **coordinate** order \(w,u,v\) even for a nonmonotone test profile. For a perturbation \(\delta\) with \(\delta(1-t)=-\delta(t)\), write
\[
 a=1/3,\qquad U(s)=\int_0^s\delta(t)\,dt\quad(0\le s\le a),
 \qquad m=U(a),\qquad \|\delta\|^2=\int_0^{1/2}\delta^2.
\]
The first variation at \(h\) is denoted \(D\mathcal F_h[\delta]\); it is obtained by differentiating (2), using \((q_+^2)'=2q_+\). Since \((q+r)_+^2\le q_+^2+2q_+r+r^2\),
\[
 \mathcal F(h+\delta)\le\mathcal F(h)+D\mathcal F_h[\delta]+Q(\delta),
\]
where
\[
 \begin{aligned}
 Q(\delta)
 &=-\tfrac92\|\delta\|^2+\int_\Delta(\delta(w)-\delta(u)-\delta(v))^2\\
 &=-\tfrac32\|\delta\|^2+12m^2
 +24\int_a^{1/2}\delta(t)U(1-2t)\,dt. \tag{4}
 \end{aligned}
\]
For the second line, the three diagonal terms integrate to \(3\|\delta\|^2\) by reflection. The integral of each unordered cross product without ordering restrictions is zero, by reflecting the other half-square and using \(\int_0^1\delta=0\). The remaining term is \(12\int_R\delta(x)\delta(y)\), where \(R=\{(x,y)\in\Delta:x,y\le z\}\). This is the square \([0,a]^2\) together with two wings, one given by \(a<y\le1/2,\ 0\le x\le1-2y\), proving (4).

Two consequences are
\[
 Q(\delta)\le28m^2,\qquad
 m=0\ \Longrightarrow\ Q(\delta)\le-\tfrac12\|\delta\|^2. \tag{5}
\]
Indeed, completing the square on \([a,1/2]\) in (4) gives
\[
 Q(\delta)\le12m^2-\tfrac32\int_0^a\delta^2+48\int_0^a U^2. \tag{6}
\]
Write \(U(s)=3ms+V(s)\). Since \(V(0)=V(a)=0\), Cauchy–Schwarz from the closer endpoint and integration on the two half intervals gives
\[
 \int_0^a V^2\le(a^2/8)\int_0^a(V')^2\le\tfrac1{72}\int_0^a\delta^2.
\]
Using \(U^2\le3(3ms)^2+\tfrac32 V^2\) in (6) gives the first bound in (5). For \(m=0\), first add \(\tfrac12\|\delta\|^2\) to (4) and complete the square again, obtaining at most \(-\int_0^a\delta^2+72\int_0^a U^2\le0\). This proves the second bound.

## 5. Covering all means

Write \(v_0=3\int_0^a g\), so \(0\le v_0\le1/2\).

**Small means: \(0\le v_0\le1/10\).** Use \(h(t)=\min(1,\max(0,3t-1))\). Here \(h(w)-h(u)-h(v)\ge0\), since the smallest coordinate is at most \(a\) and \(h\) vanishes there. Thus at \(h\) both value and first variation are unchanged by replacing the positive-part square by the full square. Expanding that version of (2), exactly as in (4) but using \(g(1-t)=1-g(t)\), gives
\[
 \frac9{16}+\int_0^{1/2}\big((9t-3)g(t)-\tfrac32g(t)^2\big)\,dt
 +12\int_R g(x)g(y).
\]
At \(h\) the last integral is zero, giving \(\mathcal F(h)=7/12\). The derivative density is zero on \((a,1/2)\); for \(t<a\) it equals
\[
 9t-3+24\int_a^{(1-t)/2}(3y-1)\,dy=-(1-3t)(2+3t).
\]
With \(\delta=g-h\), we have \(m=v_0/3\) and \(0\le U(s)\le3ms\) on \([0,a]\), since \(\delta=g\) there is nondecreasing. Thus (6) gives
\[
 \mathcal F(g)-7/12
 \le\tfrac{52}3 m^2-\int_0^a\big(6(a-t)g(t)+\tfrac32g(t)^2\big)\,dt.
\]
The integral is at least \(4m^{3/2}\): for any \(\lambda\ge0\) complete the square to bound it below by \(\lambda m-\int_0^\infty(\lambda-6s)_+^2\,ds/6=\lambda m-\lambda^3/108\), then take \(\lambda=6\sqrt m\). This gives strict inequality for \(0<m\le1/30\). At \(m=0\), (5) gives equality only for \(g=h\) almost everywhere.

**Linear tests.** For \(1/3\le k\le1\), set
\[
 h_k(t)=1/2+k(t-1/2),\qquad p=(3k-1)/(4k)\in[0,1/2].
\]
The expression inside the positive part on the sector \(w=z\) is \(2k(p-x-y)\); when it is positive \(z\) is automatically the largest coordinate. From (3),
\[
 \mathcal F(h_k)=7/12-k^2p^2(1/3-p^2),\qquad
 D\mathcal F_{h_k}[\delta]=12kp\int_0^{1/2} W_p(t)\delta(t)\,dt,
 \qquad W_p(t)=1/2-\max(t,p). \tag{7}
\]
Indeed the positive-part integral is \(3\int_0^p s(2k(p-s))^2\,ds=k^2p^4\). Its variation on the three sectors is
\[
 -12k\int_{x,y\ge0,\ x+y\le p}(p-x-y)
   \big(\delta(x)+\delta(y)+\delta(x+y)\big)\,dx\,dy
 =-12kp\int_0^p(p-t)\delta(t)\,dt.
\]
Combining with the first integral in (3) proves (7).

For \(1/10\le v_0\le1/6\), take \(k=1\), so \(p=1/2\), the derivative vanishes, and \(\mathcal F(h_1)=9/16\). Here \(|m|=|v_0-1/6|/3\le1/45\); hence (5) gives strict inequality since \(28/45^2<1/48\).

For \(1/6\le v_0\le7/18\), choose \(k\) so \(v_0=1/2-k/3\). Then \(\delta=g-h_k\) has \(m=0\). Subtract the average of \(W_p\) on \([0,a]\) there only, calling the resulting function \(W_p^*\). By (5), (7), and another completed square,
\[
 \mathcal F(g)-7/12\le-k^2p^2\left(1/3-p^2-72\int_0^{1/2}(W_p^*)^2\right).
\]
The parenthesis is strictly positive when \(p>0\). In detail:

* If \(0\le p\le a\), put \(d=a-p\). The integral is \(d^3/3-3d^4/4+1/648\), so the parenthesis is \(p^2(54p^2-48p+11)\).
* If \(a\le p\le1/2\), put \(r=1/2-p\). The integral is \(r^2(p-a)+r^3/3\), so the parenthesis is \(1/12+r(48r^2-13r+1)\).

Both quadratics have negative discriminant. When \(p=0\) the derivative vanishes, so (5) gives equality only for \(g(t)=(1+t)/3\) almost everywhere.

**Large means: \(v_0\ge7/18\).** Add \(v_0-7/18\) to \(h_{1/3}\) on \([0,a)\) and reflect the change with opposite sign on \((1-a,1]\), calling the result \(h\). In the extended functional (2) this cannot increase the expression inside the positive part: \(w\ge a\) and both smaller coordinates are at most \(1/2\). Thus that part and its derivative vanish. The remaining derivative density on \([0,1/2]\) is constant on \([0,a)\) and zero elsewhere, and \(g-h\) integrates to zero on \([0,a]\). By (3) and (5), \(\mathcal F(g)\le\mathcal F(h)\le7/12\), strictly if \(v_0>7/18\).

This proves both theorems. The only attaining **rearranged profiles** are \(g=\min(1,\max(0,3t-1))\) and \(g=(1+t)/3\) almost everywhere. This does not classify equality before rearrangement.

## 6. Sharpness

In the plane take the lattice generated by \((1,1/2),(0,1)\), and \(D_f\) for either of the two profiles above with \(f=1-g\). At each projected residue, up to endpoint conventions, the two contributing vertical intervals modulo one have centers a half period apart and complementary lengths. Hence these are lattice tiles, with \(P=7/12\).

For example with the first profile, undo the shear by \((t,u)\mapsto(t,u-t/2)\) to get a polygonal tile for \(\mathbb Z^2\). Choose one representative per class of \(b\mathbb Z^2\) in its closed \(b\)-dilate, omitting the extraneous zero-length sections outside the closure of the interior. Such representatives exist by tiling, and interior points are forced. The first coordinate lies in \([-2b/3,2b/3]\), so Theorem B applies. The normalized count converges to \(7/12\): the success constraints on the two points and their sum cut out a fixed bounded polytope in four dimensions, and boundary grid cells, including all possible tie choices, number \(O(b^3)\) by projecting each supporting hyperplane along a coordinate with nonzero coefficient.

**Scope and references.** The original proposed product constant in [DSS] is smaller than \(7/12\); the result here concerns the sharp upper bound in a restricted class. [Shao, Corollary 2.4][Shao] gives a disk-based bound for unrestricted representatives. No priority claim is made. Sources checked December 17, 2026.

[DSS]: https://arxiv.org/pdf/1309.0434v1#page=13
[Shao]: https://arxiv.org/pdf/1308.2247#page=6
[Riesz]: https://arxiv.org/pdf/1309.5856#page=1
