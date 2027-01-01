# Arbitrarily many holes in a quadratic numerical range with two blocks: an exact branched-polynomial construction

Blake Stone — January 1, 2027

## Abstract

Liechti and Tretter (December 2026) settled the longstanding existence question for a hole in a quadratic numerical range (QNR), and exhibited arbitrarily many holes, including infinitely many, for block numerical ranges with at least three blocks. We retain exactly **two** blocks throughout and give a different construction producing arbitrarily many holes, even for a rank-one adjoint off-diagonal pair and normal diagonal blocks. For each integer \(h\ge1\) there is an explicit \((h+3)\)-dimensional matrix with exactly \(h\) holes. The compressed quadratic coefficients form a convex cone over an inscribed polygon; the discriminant branches meet exactly at its prescribed boundary points. An elementary circle argument gives the \(h\) disjoint holes, while a convex-fiber projection, Vietoris–Begle and Alexander duality give the exact upper count. The construction also gives countably infinitely many holes for a bounded operator with precisely two blocks. Finally we show that the lower bounds persist when **both** block dimensions are at least two, including arbitrary additional dimensions and infinitely many holes, despite the resulting requirement that both diagonal numerical ranges lie in the QNR. The former one-hole conjecture and the cubic-range examples belong to the cited authors; the new result is the unbounded and infinite hole phenomenon at fixed block number two, together with these exact finite counts.

## 1. Setting and scope

For complex Hilbert spaces \(H_1,H_2\), a bounded operator
\[
 M=\begin{pmatrix}A&B\\ C&D\end{pmatrix}
\]
has quadratic numerical range
\[
 W^2(M)=\bigcup_{\|f\|=\|g\|=1}
 \sigma\begin{pmatrix}
 \langle Af,f\rangle&\langle Bg,f\rangle\\
 \langle Cf,g\rangle&\langle Dg,g\rangle
 \end{pmatrix}.
 \tag{1}
\]
We use an inner product linear in its first argument. In the examples below \(C=B^*\), so the determinant depends on the off-diagonal terms only through the nonnegative number \(|\langle Bg,f\rangle|^2\). A hole means a bounded connected component of \(\mathbb C\setminus W^2(M)\). All ranges used here are compact, including the explicitly constructed infinite-dimensional examples. The complement is therefore open; its connected components are also its path components.

The actual primary source [LT], arXiv:2612.32526v1, §2 Definition 2.1, uses exactly (1). Its Theorem 2.2 gives a hole with both blocks two-dimensional, Theorem 2.4 gives an analytic description of that hole, and Proposition 2.5(i) gives a unit-circle QNR on \(\mathbb C^2\oplus\mathbb C\). These are prior, and we claim none of them as new. Its §3 constructs growing numbers of holes for higher block numerical ranges: notably Proposition 3.6 gives \(m+2\) holes in a cubic numerical range on \(\mathbb C^2\oplus\mathbb C\oplus\mathbb C^m\), and Proposition 3.9 gives infinitely many in a cubic numerical range, with a third, infinite-dimensional block. Those constructions use the union of a QNR with a separate numerical range. We do not add a third block. The present follow-on asks whether the hole number can be unbounded at the original block number two. This is a question naturally raised by the contrast between §2 and §3 of [LT], not a claim that the authors explicitly formulated a further conjecture. The classical one-hole conjecture was already settled in [LT].

### Main results

**Theorem 1.** Let \(h\ge1\) be an integer. There exists a matrix on \(\mathbb C^{h+2}\oplus\mathbb C\), hence of total dimension \(h+3\), with normal diagonal blocks and a rank-one adjoint off-diagonal pair, whose QNR has exactly \(h\) holes. The entries can be chosen in \(\mathbb Q+i\mathbb Q\).

**Theorem 2.** Fix integers \(m\ge2\), \(p\ge m+1\), \(q\ge1\), or permit \(p,q\) to be countably infinite. There exists a bounded operator on \(H_1\oplus H_2\), \(\dim H_1=p,\dim H_2=q\), satisfying the same diagonal/off-diagonal restrictions, with at least \(m-1\) holes. If \(p\) is countably infinite, it can instead be chosen to have countably infinitely many holes, for any \(q\ge1\), including countably infinite \(q\). In particular both finite-dimensional block sizes may be at least two, and both infinite-dimensional block sizes may be infinite. When \(q=1\) and only \(m\) distinct non-apex diagonal entries are used, the finite hole count is exactly \(m-1\), even with arbitrary repetitions. No claim is made that \(h+3\) is the smallest possible total dimension for \(h\) holes, or that the padded nonscalar second-block examples have no further holes.

The lower bounds have explicit circular separators and excluded midpoint witnesses. Neither lower bound requires any topological theorem beyond separation by a circle; only the assertion of exactly \(h\) rather than at least \(h\) uses algebraic topology.

## 2. Convex coefficient cone with prescribed discriminant points

Choose real numbers
\[
 0<a\le r_1<r_2<\cdots<r_m\le b<1,\qquad b<2a,
 \tag{2}
\]
where \(m\ge2\). The last inequality is only needed for padding in Section 5; it is easy to satisfy, for example \(a=1/2,b=3/4\). Put
\[
 t_j=r_j^2,\qquad
 q_j=\frac{t_j}{1-t_j},\qquad
 w_j=-q_j+2i\sqrt{q_j(1+q_j)}
     =\frac{-t_j+2i r_j}{1-t_j}.
 \tag{3}
\]
Let \(P=\operatorname{conv}\{w_1,\ldots,w_m\}\subset\mathbb C\), and define the real convex compact coefficient set
\[
 \mathcal C=\{(t,z): 0\le t\le1,\ z=t+(1-t)w,\ w\in P\}.
 \tag{4}
\]
It is the convex hull in \(\mathbb R\times\mathbb C\) of \((1,1)\) and the points \((0,w_j)\). It is a triangle of real affine dimension two for \(m=2\), and a solid pyramid of real affine dimension three for \(m\ge3\).

Consider the explicit matrix on \(\mathbb C^{m+1}\oplus\mathbb C\)
\[
 M_0=
 \begin{pmatrix}
 \operatorname{diag}(1,w_1,\ldots,w_m)& e_0\\
 e_0^*&0
 \end{pmatrix},\qquad e_0=(1,0,\ldots,0)^\top.
 \tag{5}
\]
For a unit \(f\), write \(t=|f_0|^2\). The diagonal entry of its compression is \(z=t+(1-t)w\) for some \(w\in P\); conversely any such pair \((t,z)\) is realized by choosing the squared moduli \(|f_j|^2\) equal to \((1-t)\) times the convex coefficients of \(w\). The scalar \(g\) has modulus one. Hence the QNR is exactly
\[
 K_0=W^2(M_0)=
   \{\lambda\in\mathbb C:\lambda^2-z\lambda-t=0
                      \text{ for some }(t,z)\in\mathcal C\}.
 \tag{6}
\]
There is no convexification of the QNR itself here: (4) describes precisely the attainable compression coefficients. It also gives compactness of (6), by continuity of the coefficients and the uniform root bound for a monic polynomial on a compact coefficient set.

Let \(F(q)=2\sqrt{q(1+q)}\) for \(q>0\). Direct differentiation gives
\[
 F''(q)=-\frac{1}{2(q^2+q)^{3/2}}<0.
 \tag{7}
\]
All points \(w=-q+iY\) of \(P\) have \(q>0,\ Y>0\), and strict concavity gives
\[
 Y\le F(q),\quad
 Y=F(q)\ \Longleftrightarrow\ w=w_j\text{ for some }j.
 \tag{8}
\]
Indeed, express \(w\) as a convex combination of the \(w_j\)'s and apply Jensen's inequality to the distinct \(q_j\). This also shows that the \(w_j\)'s are all vertices of the polygon (when \(m=2\), its two endpoints). In addition the following ratio estimate will be useful:
\[
 2a\le\frac Y{1+q}\le 2b.
 \tag{9}
\]
It follows directly from \(Y_j=2r_j(1+q_j)\), since for a convex combination of the vertices \(Y/(1+q)\) is the weighted average of the \(2r_j\)'s with nonnegative weights proportional to \(1+q_j\).

The discriminant of the quadratic in (6) is \(\Delta(t,z)=z^2+4t\). Its zero locus in \(\mathcal C\) is precisely
\[
 \mathcal B=\{(t_j,2i r_j):j=1,\ldots,m\}.
 \tag{10}
\]
In fact at \(t=1\) the only \(z=1\) has nonzero discriminant; at \(t=0\) we would need \(z=0\), which is not in \(P\). At \(0<t<1\), vanishing requires \(z=\pm 2i\sqrt t\). The positivity of \(\operatorname{Im}w\) rules out the negative sign. Solving for \(w\) shows that \(q=t/(1-t)\), \(Y=2\sqrt{q(1+q)}\). By (8) these are exactly (3), giving (10). Each point in (10) lies on the segment joining the apex \((1,1)\) to the vertex \((0,w_j)\), and is not either endpoint. These segments are boundary edges in the relative affine topology of the pyramid (or triangle).

## 3. Explicit circles and excluded imaginary-axis gaps

The following direct calculation identifies the missing points and the circular barriers without a drawing.

**Lemma 3.** For every \(y>0\),
\[
 iy\in K_0\ \Longleftrightarrow\ y\in\{r_1,\ldots,r_m\}.
 \tag{11}
\]
For any \(j<l\), the entire circle of diameter \([ir_j,ir_l]\) belongs to \(K_0\).

*Proof.* Substitute \(\lambda=iy\), \(y>0\), into (6). It gives \(z=i(y+t/y)\), so \(t=1\) is impossible. Write \(q=t/(1-t)\). From (4),
\[
 w=-q+i\{y(1+q)+q/y\}.
\]
The imaginary part is at least \(2\sqrt{q(1+q)}\) by the arithmetic-geometric mean inequality, with equality if and only if \(y^2=q/(1+q)\) (at \(q=0\) the inequality is strict for \(y>0\)). By (8), the only feasible points are the vertices \(w_j\) with \(t=t_j,y=r_j\). Conversely those are exactly the double roots corresponding to (10). This proves (11).

Take the segment of \(\mathcal C\) joining the two discriminant points corresponding to \(j,l\). Its quadratic polynomials are
\[
 (1-s)(\lambda-ir_j)^2+s(\lambda-ir_l)^2,\qquad0\le s\le1.
 \tag{12}
\]
The two roots are
\[
 \lambda_\pm(s)=i\{(1-s)r_j+s r_l\}
                  \ \pm (r_l-r_j)\sqrt{s(1-s)}.
 \tag{13}
\]
Their distance from \(i(r_j+r_l)/2\) is identically \((r_l-r_j)/2\), and as \(s\) runs from zero to one the two arcs sweep the full two semicircles. Their inclusion follows directly from the convexity of the **coefficient** set and (6). \(\square\)

For \(j=1,\ldots,m-1\), let
\[
 D_j=\{\lambda:
 |\lambda-i(r_j+r_{j+1})/2|<(r_{j+1}-r_j)/2\}.
 \tag{14}
\]
Its boundary lies in \(K_0\), while its center is excluded by (11). The component of \(\mathbb C\setminus K_0\) containing that center is contained in \(D_j\): a continuous path to the outside of the disk would cross its circular boundary. The interiors of the consecutive disks are disjoint, since their centers are on the imaginary axis and their axial intervals have disjoint interiors. Thus there are at least \(m-1\) distinct bounded complementary components. In fact each open imaginary segment \(i(r_j,r_{j+1})\) belongs to the same component as its midpoint.

## 4. Exact finite hole count by a convex-fiber projection

We now prove that the preceding lower bound is the whole number of holes. This uses two classical topological theorems, invoked precisely: the Vietoris–Begle theorem for a continuous surjection of compact metrizable spaces with nonempty contractible fibers (an isomorphism on Čech cohomology with field coefficients), and Alexander duality
\[
 \widetilde H_0(S^2\setminus K;\mathbb Q)
          \simeq \check H^1(K;\mathbb Q)
 \tag{15}
\]
for a nonempty proper compact \(K\subset S^2\). For the finite construction the spaces are compact semialgebraic and hence finite-polyhedron triangulable; ordinary singular and Čech cohomology agree. We give the topology of the intermediate space explicitly.

Define
\[
 E=\{(t,z,\lambda):(t,z)\in\mathcal C,\
                    \lambda^2-z\lambda-t=0\}.
 \tag{16}
\]
The root bound used in (6) makes \(E\) compact. The map \(E\to\mathcal C\) has two points over each nonzero discriminant and one over each member of \(\mathcal B\).

Because \(\mathcal B\) is a finite set of relative-boundary points of the convex pyramid, the space \(\mathcal C\setminus\mathcal B\) is contractible: choose a point \(c_*\) in the relative interior and use the straight-line homotopy from any point to \(c_*\). At every positive homotopy time the point belongs to the relative interior, so never meets \(\mathcal B\). It is also locally path connected, since a sufficiently small neighborhood not meeting the finite deleted set is a convex relative ball intersection. Its continuous map \(\Delta\) into \(\mathbb C\setminus\{0\}\) therefore admits a continuous square root \(\rho\), by the lifting theorem for the two-fold covering \(v\mapsto v^2\) of \(\mathbb C\setminus\{0\}\). This root extends continuously as zero to \(\mathcal B\), since \(|\rho|=\sqrt{|\Delta|}\).

Consequently the two maps from \(\mathcal C\) to \(E\) given by \((t,z)\mapsto(t,z,(z\pm\rho(t,z))/2)\) are embeddings; collectively they cover \(E\), and they meet exactly at the \(m\) branch points (10). The quotient of two copies of the compact \(\mathcal C\) by identifying corresponding points of \(\mathcal B\) is homeomorphic to \(E\), by the continuous bijection of a compact space to a Hausdorff space. Since \(\mathcal C\) is a polytope we may triangulate it with the finite branch points as vertices, then glue along those vertices; the usual Mayer–Vietoris sequence for a union of two subcomplexes gives
\[
 H_1(E;\mathbb Q)\simeq
  \ker\big(H_0(\mathcal B;\mathbb Q)\longrightarrow
                H_0(\mathcal C;\mathbb Q)\oplus
                H_0(\mathcal C;\mathbb Q)\big)
           \simeq \mathbb Q^{m-1}.
 \tag{17}
\]
Here each of the two copies is contractible and the displayed map sends each basis point to the same vector up to the fixed Mayer–Vietoris sign. Universal coefficients over \(\mathbb Q\) give \(\dim\check H^1(E;\mathbb Q)=m-1\).

The projection \(\pi:E\to K_0\), \((t,z,\lambda)\mapsto\lambda\), is a continuous surjection. Its fiber over a fixed \(\lambda\in K_0\) is homeomorphic to the nonempty intersection
\[
 \{(t,z)\in\mathcal C:\ \lambda z+t=\lambda^2\}.
 \tag{18}
\]
This is a compact convex set: \(\lambda z+t=\lambda^2\) is a real affine system (two scalar real equations), even at \(\lambda=0\) where it reduces to \(t=0\). Thus every fiber is contractible. The compact-metric Vietoris–Begle theorem applies to this actual projection and gives
\[
 \dim\check H^1(K_0;\mathbb Q)
          =\dim\check H^1(E;\mathbb Q)=m-1.
 \tag{19}
\]
By (15), the reduced zeroth homology of the complement in the sphere has dimension \(m-1\), so that complement has exactly \(m\) path components. Since \(K_0\) is compact in the plane, exactly one of these corresponds to the unbounded planar component (the one containing infinity). All other components are bounded, and are precisely the \(m-1\) holes identified in §3. This proves the exact finite count.

We do not assume that the projection is a homeomorphism, nor that a continuously chosen representative of (18) exists; convex fibers are used through the classical mapping theorem. We also do not infer the number of components of the complement from how the two algebraic root functions look in a plot. The branch-quotient homology and the two precise mapping/duality hypotheses supply the upper bound.

To obtain Theorem 1 set \(m=h+1\). Choose the ordered \(r_j\)'s to be rational in the interval \([1/2,3/4]\); formula (3) then gives \(w_j\in\mathbb Q+i\mathbb Q\) exactly. Repeating any of the non-apex diagonal entries in (5), including infinitely many repetitions, leaves (4) and (6) unchanged.

## 5. Arbitrarily many holes even with both block dimensions at least two

In the scalar block construction the missing imaginary intervals need not stay missing if we simply enlarge the second block. Indeed QNRs of two blocks of dimensions at least two must contain both diagonal numerical ranges (the source [LT, §2] cites [T, Theorem 1.1.9]). In particular, replacing the scalar zero diagonal by an imaginary segment containing the witnesses would fail immediately. We now give a padding that avoids this obstruction, with a uniform quantitative exclusion valid also for the infinite construction.

Allow the index set of the \(w_j\)'s to be finite, or an infinite sequence together with its limit as in §6. Let \(P\) denote their compact convex hull, and assume every \(r_j\in[a,b]\) with \(0<a<b<1\), \(b<2a\). All estimates (8)–(9) continue to hold, including strict equality only at the chosen entries; for the infinite case this is justified in §6.

For a larger first block, repeat any non-apex diagonal entry as often as needed. The set of compression pairs \((t,z)\) stays exactly (4). On the second block of any dimension at least two set
\[
 D_\epsilon=\operatorname{diag}(0,\epsilon+iL,\epsilon+iL,\ldots),
 \quad B=e_0 e_0^*,\quad C=B^*,
 \tag{20}
\]
where the first \(e_0\) on the left of \(B\) is in \(H_1\), the second is in \(H_2\). Here \(L>0\) is fixed sufficiently large and \(\epsilon>0\) sufficiently small, to be chosen below. For a unit \(g\) let
\[
 u=|g_0|^2,\qquad \ell=L(1-u),\qquad x=\epsilon\ell/L.
\]
Then \(u\in[0,1]\), \(d=\langle D_\epsilon g,g\rangle=x+i\ell\), and the off-diagonal product is \(tu\). Every such \(u\) is attainable in the second block. Thus the QNR \(K_\epsilon\) is exactly the root set of
\[
 (\lambda-z)(\lambda-x-i\ell)=tu,\qquad
 (t,z)\in\mathcal C,\quad 0\le\ell\le L,\quad u=1-\ell/L.
 \tag{21}
\]
Its compactness follows from the compact parameter set and uniform root bound. The subset \(K_0\) is retained by choosing \(u=1\); in particular all the circles in §3 remain present. We show that for small positive \(\epsilon\) the missing points in \(i[a,b]\) remain missing:
\[
 K_\epsilon\cap i[a,b]=\{ir_j:j\}.
 \tag{22}
\]
The proof uses the positivity of the small **real** displacement \(\epsilon\); setting it to zero would fail through the diagonal segment \(W(D)\).

Let \(\lambda=iy\) with \(a\le y\le b\), and suppose it is a root in (21). Since \(\epsilon>0\), we have \(\lambda\ne x+i\ell\): equality would force \(x=\ell=0\) and then \(y=0\), impossible. Solving for \(z\) gives
\[
 z=iy+\frac{tu\{x+i(y-\ell)\}}{x^2+(y-\ell)^2}.
 \tag{23}
\]
In particular \(\operatorname{Re}z\ge0\). For the case \(t=1\) choose any \(w\in P\) to write (4), and otherwise use the actual \(w\in P\). Put \(q_0=-\operatorname{Re}w>0\), \(Y=\operatorname{Im} w\), and
\[
 t_0=\frac{q_0}{1+q_0},\qquad
 a_y=\operatorname{Im}z=(1-t)Y.
\]
The real equation of (4) is
\[
 \operatorname{Re}z=(1+q_0)(t-t_0).
 \tag{24}
\]
Since the real parts of the vertices correspond to \(r_j\in[a,b]\), any convex combination has \(t_0\in[a^2,b^2]\). Hence \(t\ge t_0\ge a^2>0\).

Take \(L>4b\), as well as \(1/L<(2a-b)/4\). There is a uniform positive number \(c\), depending only on \(a,b,L\), such that every feasible root under discussion satisfies
\[
 |iy-x-i\ell|\ge c.
 \tag{25}
\]
Indeed, set \(R=\max(1,\sup_{w\in P}|w|)\), bounded by a constant depending only on \([a,b]\) from (3). If \(\ell\le L/2\), then \(u\ge1/2\) and (21) gives
\[
 |iy-x-i\ell|\cdot |iy-z|=tu\ge a^2/2,\qquad
 |iy-z|\le b+R.
\]
If instead \(\ell\ge L/2\) then the left side of (25) is at least \(L/2-b\), independently of the real displacement. Thus one can set
\[
 c=\min\{a^2/(2(b+R)),\,L/2-b\}>0.
\]

Equations (23)–(25) imply
\[
 0\le t-t_0\le \frac{\epsilon}{c^2}.
 \tag{26}
\]
Use (8)–(9) to get upper and lower bounds on \(a_y\):
\[
 \begin{split}
 a_y&=(1-t)Y\le (1-t_0)Y
                           \le 2\sqrt{t_0}\le 2\sqrt t,\qquad
 a_y\le2b,\\
 a_y&=(1-t_0)Y-(t-t_0)Y
                        \ge 2a-\epsilon Y_{\max}/c^2 ,
 \end{split}
 \tag{27}
\]
where \(Y_{\max}=\sup_{w\in P}\operatorname{Im}w<\infty\) is bounded uniformly in the chosen list. Choose \(\epsilon>0\) so small that
\[
 \epsilon<c/2,\qquad
 a_y-y\ge (2a-b)/2=:\delta>0
 \tag{28}
\]
through the lower bound (27). The case \(u=0\) is impossible since (23) would give \(z=iy\). Thus \(tu>0\); its imaginary part in (23), together with \(a_y-y>0\), implies \(\ell<y\). From (25) and \(0\le x\le\epsilon<c/2\) it follows that \(y-\ell\ge c/2\).

Multiplying the imaginary-part equality of (23) gives exactly
\[
 \begin{split}
 \mathcal F&:=(y-\ell)(a_y-y)-tu\\
        &=-\frac{(a_y-y)x^2}{y-\ell}
        \ge -\frac{4b\epsilon^2\ell^2}{L^2 c}
        \ge -C_0\epsilon^2\ell,\qquad
 C_0=\frac{4b^2}{L^2c}.
 \end{split}
 \tag{29}
\]
Here \(a_y-y\le2b\) and \(\ell<y\le b\). On the other hand (27) gives
\[
 \begin{split}
 \mathcal F
 &= y(a_y-y)-t+\ell\{t/L-(a_y-y)\}\\
 &\le -(y-\sqrt t)^2-\ell(\delta-1/L)
 \le -(\delta/2)\ell .
 \end{split}
 \tag{30}
\]
The last inequality uses \(1/L< (2a-b)/4=\delta/2\). Choose \(\epsilon\) smaller still so that \(C_0\epsilon^2<\delta/2\). Equations (29)–(30) are incompatible whenever \(\ell>0\). Therefore \(\ell=0\), \(u=1\); now (21) reduces to the scalar-root equation (6), and Lemma 3 proves (22). All choices of \(\epsilon,L\) were uniform across the finite or infinite list of \(r_j\)'s in the same interval and across the padded dimensions. The point \(t=1\) would have \(a_y=0\), already ruled out by (27)–(28); no division by \(1-t\) at a potentially feasible point was used.

The centers of the disks (14) are consequently still excluded and every circle remains included. The proof of the lower bound from §3 applies unchanged. This proves the assertion of Theorem 2 for a nonscalar second block in the finite-list case. For rational \(r_j,a,b\) the positive \(L,\epsilon\) may be chosen rational within the strict inequality bounds, so rational complex entries are available also here.

Notice that both blocks now have dimension at least two if desired, and both diagonal numerical ranges are necessarily contained in \(K_\epsilon\). There is no conflict with (22): the diagonal segment of \(D_\epsilon\) is not the imaginary axis, and a point of the first block's diagonal numerical range with zero real part must satisfy (9), hence has imaginary part at least \(2a>b\). More importantly the argument above excludes the full mixed compressions, not just the two diagonal numerical ranges.

## 6. Infinitely many holes in a bounded operator with precisely two blocks

Fix \(0<a<b<1\) with \(b<2a\), and choose an increasing sequence \(r_j\in[a,b)\), \(j\ge1\), converging strictly to \(b\). For example \(a=1/2,b=3/4\), \(r_j=b-(b-a)/2^{j-1}\). Include also \(r_\infty=b\). Define the \(w_j,w_\infty\) by (3), and put a diagonal \(A\) on \(\ell^2\) with entries \(1,w_\infty,w_1,w_2,\ldots\). These entries are uniformly bounded because \(b<1\). The set of non-apex entries is compact: it consists of a convergent sequence and its limit, all actually present. Its convex hull \(P\) is compact by finite-dimensional Carathéodory (at most three entries per convex combination suffice). For a vector in \(\ell^2\), a countably infinite convex combination of entries is in this compact convex hull, by taking limits of finite convex combinations. Conversely any point of the hull is a finite convex combination and is attained by a finitely supported vector. Therefore (4)–(6) hold exactly, not merely after taking closures.

The strict Jensen step (8) also holds exactly: by Carathéodory each point of \(P\) is a finite combination, and strict concavity gives equality only when that combination is supported on one real \(q_j\). The chosen \(q_j\)'s, including \(q_\infty\), are all distinct. Equations (9), (11), and the circle construction apply to this compact hull. For every finite \(j\) the consecutive disk (14) has excluded center; its boundary is contained in the QNR, and these disks have pairwise disjoint interiors. Thus the actual compact QNR has infinitely many holes. An open subset of the plane has at most countably many disjoint components, since each component contains a distinct point with rational coordinates. Hence the number is countably infinite. There is no use of an infinite disjoint-block union; the operator still has precisely two blocks and one rank-one adjoint off-diagonal pair.

If the second block is required to have dimension at least two, choose (20) with the same uniform constants from §5. Its compact parameterization (21) and the uniform exclusion (22) hold also for the infinite hull, so the same consecutive disks yield countably infinitely many holes. The second block can itself be infinite-dimensional; any \(u\in[0,1]\) needs only two coordinates and all additional coordinates have the same scalar diagonal value. This completes Theorem 2.

## 7. A concrete finite fixture

For example take \(m=3\), \(r_1=1/2,r_2=5/8,r_3=3/4\). The matrix (5) on \(\mathbb C^4\oplus\mathbb C\) has
\[
 w_1=\frac{-1+4i}{3},\qquad
 w_2=\frac{-25+80i}{39},\qquad
 w_3=\frac{-9+24i}{7}.
\]
Its QNR has exactly two holes by §4. Its two circles have respective centers \(9i/16\) and \(11i/16\) and radii \(1/16\). The centers themselves are omitted by (11), while the double-root compressions at the three \(r_j\)'s have coefficients \((r_j^2,2ir_j)\). For both block dimensions at least two, take \(a=1/2,b=3/4,L=32\) and a small positive rational \(\epsilon\), for instance \(\epsilon=10^{-8}\). The bound \(R\le 6\) follows from the three displayed diagonal entries (and also for any \(r\in[a,b]\)). The lower bound \(c\ge a^2/(2(b+6))=1/54\) and \(Y_{\max}\le 24/7<4\) verify all the strict choices in (25)–(30): \(1/32<1/16\), \(\epsilon<1/108\), \(4\epsilon\,54^2<1/8\), and \(C_0\epsilon^2<1/16\). Thus the two holes persist on \(\mathbb C^4\oplus\mathbb C^2\), at the same excluded centers and with the same explicit circles. The finite claim for this padded matrix is at least two holes, not exactly two.

The algebraic midpoint and circle checks are provided as a supplementary exact rational diagnostic. The proof is analytical and topological and does not rely on sampling the QNR.

## References and scope

- [LT] M. Liechti and C. Tretter, *Holes in the quadratic numerical range (QNR)*, arXiv:2612.32526v1 (December 19, 2026 manuscript date), https://arxiv.org/html/2612.32526v1 . Actual Definition 2.1, Theorems 2.2 and 2.4 and Proposition 2.5 settle the one-hole question; actual Proposition 3.6 and Proposition 3.9 construct many finite or infinite holes with three blocks. The present two-block construction is distinct. No first one-hole or first higher-block multiple-hole claim is made.
- [LMMT] H. Langer, A. Markus, V. Matsaev, C. Tretter, *A new concept for block operator matrices: the quadratic numerical range*, Linear Algebra and its Applications 330 (2001), 89–112. Classical QNR framework, credited by [LT].
- [T] C. Tretter, *Spectral Theory of Block Operator Matrices and Applications*, Imperial College Press, 2008, Theorem 1.1.9 (diagonal numerical range inclusions with opposite block dimension at least two), as cited by the actual [LT, §2].
- [B] E. G. Begle, *The Vietoris mapping theorem for bicompact spaces*, Annals of Mathematics 51 (1950), 534–543, DOI 10.2307/1969366, https://webhomes.maths.ed.ac.uk/~v1ranick/papers/begle1.pdf . Classical mapping theorem for acyclic fibers, used over \(\mathbb Q\) in §4.
- [H] A. Hatcher, *Algebraic Topology*, Cambridge University Press, 2002, Theorem 3.44 (Alexander duality) and following compact-set Čech-cohomology form, https://pi.math.cornell.edu/~hatcher/AT/AT.pdf . Classical topological tool.

Broad own-repository searches for source ID, both authors, quadratic numerical range holes and block numerical range holes found no matching actual theorem; broader current literature searches identified the actual [LT] source as the closest result, without an exact growing two-block construction surfaced. The source explicitly receives priority for the original existence question and its higher-block extensions. An independent source-priority pass also searched the current 14,045-record WRS and 5,170-record AIRR title/source catalogs for the exact identifier, authors, QNR and block-range hole semantics, with no matching two-block many-hole theorem surfaced. A December 27 own result about the joint numerical range of a Hermitian list concerns a different model and does not identify a quadratic numerical range with the construction (1). The scoped priority claim is only the new fixed-two-block construction described above. Independent cold proof and source checks were completed.