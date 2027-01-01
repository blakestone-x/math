# Rigidity and sharp finite-period deficits for the eleven-dimensional Golay Lee packing

Blake Stone — January 1, 2027

## Abstract

The recent theorem of L. Eriksson identifies dimensions 3 and 11 as the only dimensions \(n\ge3\) admitting the diameter-anticode center density \(1/(4n^2+2)\) for distance-six Lee codes. Its saturation argument in the eleven-dimensional case extracts a ternary periodic limit; it expressly does not classify every original center set. We prove that every optimal periodic or stationary eleven-dimensional packing is a Golay lattice translate, up to signed coordinate permutations. More strongly, near-maximal density implies quantitative local Golay-phase rigidity, and an eleven-dimensional rectangular torus of side lengths \(q_i\ge6\) admits density \(1/486\) precisely if all \(q_i\) are multiples of six. Otherwise, with \(Q=\min\{q_i:6\nmid q_i\}\), the relative density deficit is of sharp order \(1/Q\).

We specialize Eriksson's local mean-certificate proof to dimension eleven, independently check its finite integer inequality, and transfer its exact local saturation to a robust estimate by a finite rational pattern polytope. This last step converts a finite local proof of a mean-zero event into a linear quantitative bound in the density defect. Together with the dimension-three Fourier-cap classification, the result classifies periodic and stationary equality in every nontrivial dimension of the distance-six bound. We do not claim rigidity of every deterministic infinite code with sparse zero-density defects or arbitrary-transversal diameter-perfect codes.

## 1. Setup and statements

Use \(n=11\), the Lee norm \(\|x\|_1=\sum_{i=1}^{11}|x_i|\), and the even subgroup
\[
D=\{x\in\mathbb Z^{11}:\textstyle\sum_i x_i\equiv0\pmod2\}.
\]
Put \(k=2n=22,\ N=2n^2+1=243\), and let \(U=\{\pm e_i:1\le i\le n\}\). Write
\[
B=\{x:\|x\|_1\le2\},\qquad
T=B\cap D=\{0,\ \pm2e_i,\ \pm e_i\pm e_j\ (i<j)\},\quad |T|=N.
\tag{1}
\]
A distance-six code \(C\subseteq\mathbb Z^{11}\) is a set whose distinct elements have Lee distance at least 6. The double sphere \(B\cup(B+v)\), for \(v\in U\), has \(2N=486\) points: it is also a translate of \(T\cup(T+v)\), in fact the two sets agree at these choices of centers. To see the latter equality, each point of odd parity in \(B\) has norm1 and belongs to \(v+T\); each point of even parity in \(v+B\) has displacement of odd norm1 from \(v\) and belongs to \(T\), with all remaining points in the indicated parity fibers. Thus both sets are disjoint-union parity copies of \(T\). The double sphere has diameter 5, so disjointness of its codeword translates gives the classical bound on center density \(\rho\le1/486\) for a stationary or periodic code.

Let \(G_{11}\subseteq\mathbb F_3^{11}\) denote the linear ternary Golay code \([11,6,5]_3\). A **Golay phase** will mean any translate of the index-486 subgroup
\[
L_G=\{x\in D:x\bmod3\in G\},\quad G=\sigma(G_{11}),
\tag{2}
\]
where \(\sigma\) is any signed permutation of the eleven coordinates. There are finitely many such phases; each is \(6\mathbb Z^{11}\)-periodic, and all have center density \(1/486\). They are known extremal constructions, not new codes.

**Theorem 1 (periodic and stationary equality).** Every periodic distance-six code in \(\mathbb Z^{11}\) of density \(1/486\) is a Golay phase. Every translation-invariant random distance-six code of intensity \(1/486\) is almost surely a Golay phase; its law is a mixture of the uniform-on-translation-orbit laws of these finitely many phases.

**Theorem 2 (robust local Golay classification).** Let \(C\) be translation-invariant in law and satisfy the distance-six condition, with intensity \(\rho\). Write \(\epsilon=1-486\rho\ge0\). There is an absolute explicitly specified finite constant \(K\) (depending only on dimension eleven) such that for every integer \(r\ge0\), the probability that the restriction of \(C\) to the ball \(\{x:\|x\|_1\le r\}\) does not agree with any Golay phase is at most
\[
\min\{1,(22+K)|B_{10r+200}^{(11)}|\epsilon\},
\tag{3}
\]
where \(B_R^{(11)}=\{x\in\mathbb Z^{11}:\|x\|_1\le R\}\). The same is true for the fraction of sites of a periodic code's period quotient, taking its intensity to be its density.

**Theorem 3 (sharp finite-period order).** For side lengths \(q_i\ge6\), \(1\le i\le11\), let \(\rho_*\) be the largest code density in the rectangular torus of these periods, equivalently of a distance-six code in the grid with these periods. If \(6\mid q_i\) for all \(i\), then \(\rho_*=1/486\). Otherwise let \(I=\{i:6\nmid q_i\}\), \(Q=\min_{i\in I}q_i\). For a fixed constant \(c_*>0\),
\[
\frac{c_*}{Q}\le1-486\rho_*
\le 5\sum_{i\in I}\frac1{q_i}\le \frac{55}{Q}.
\tag{4}
\]
In particular for a cubic side \(q\) not divisible by six the gap in the maximum number of centers from \(q^{11}/486\) is of order \(q^{10}\). These conclusions concern the integer Lee model.

The source for sharp global density and possible dimensions is L. Eriksson, *The distance-six Lee bound for arbitrary codes*, [AIRR ARR-2026-71EB296EM69APT52 v1](https://airr.science/papers/ARR-2026-71EB296EM69APT52/ARR-2026-71EB296EM69APT52-v1.pdf), Theorem 1, Sections 2–7. Section 5.3 extracts a periodic limit from a tiling and Section 6 expressly says that it does not assert periodicity of every original center set. We use and credit its local moment ideas; the quantitative finite-pattern transfer, period-phase reconstruction, and equality/finite-torus consequences are the new scope. We independently reproduce its saturation for the fixed dimension \(n=11\), with a short finite integer check rather than invoking its general polynomial certificate.

## 2. A local saturation estimate from a finite rational polytope

For any distance-six code \(C\), its enlarged center set
\(\widetilde C=C\cup(C+e_1)\) has disjoint \(T\)-translates. Indeed the two translates belonging to a single original codeword lie in different parity classes. For different original codewords the center distance after these shifts is at least 5, exceeding the diameter 4 of \(T\). Let \(c=1_{\widetilde C}\) on the full grid. If the law of \(C\) is stationary, so is the law of \(c\), of intensity \(2\rho\) (the two shifted center sets are disjoint by the distance condition). At each site the \(T\)-coverage is at most one and the probability of no coverage is \(\epsilon=1-2N\rho\).

For functions on \(\mathbb Z^{11}\) write
\[
X_a u(x)=\sum_{v\in U}u(x+av),\qquad X=X_1,\qquad
T_a u(x)=\sum_{v\in T}u(x+av).
\tag{5}
\]
Our goal is a robust version of Eriksson's local saturation \(X_3c\in\{0,k\}\).

**Lemma 4 (local-period precursor).** For a translation-invariant law of zero-one functions \(c\) whose \(T\)-translates form a packing of uncovered probability \(\epsilon\),
\[
\mathbb P\{X_3c(0)\notin\{0,k\}\}\le K\epsilon .
\tag{6}
\]
One possible constant is \(K=2^{J2^J}\), where \(J=|B_{100}^{(11)}|\). Its magnitude is unimportant; it is finite and entirely explicit.

We give the details, because transfer of a global exact saturation proof to a quantitative local bound requires a finite-local argument.

### 2.1 Finite local consequences of exact coverage

Write \(W=B_{100}^{(11)}\). Consider a zero-one pattern \(c:W\to\{0,1\}\) with disjoint \(T\) translates indexed by its centers. Assume that it covers every point of \(B_{98}^{(11)}\) exactly once. Thus \(T_1c=1\) there; all sums refer only to support inside \(W\).

The dilation principle of Eriksson, Section 3, is local. If \(T_a c=1\) on \(B_L^{(11)}\), and a prime \(p\) does not divide \(N\), the characteristic-\(p\) multinomial identity gives \(T_{pa}c\equiv T_a^p c=N^{p-1}\not\equiv0\pmod p\) on \(B_{L-2a(p-1)}^{(11)}\): in evaluating \(T_a^p c\), every shift of \(T_a c\) is at distance at most \(2a(p-1)\). Consequently \(T_{pa}c\ge1\) there. Moreover \(T_a(T_{pa}c-1)=T_{pa}(T_a c)-N=0\) on \(B_{L-2pa}^{(11)}\), where each shifted term is already nonnegative. Since \(0\in T\), this forces \(T_{pa}c=1\) throughout the latter ball. Starting at \(L=98,a=1\), with steps \(p=2,2,2\), gives \(T_2c=T_4c=T_8c=1\) on at least \(B_{70}^{(11)}\); with \(p=5\) it gives \(T_5c=1\) on \(B_{88}^{(11)}\). Both primes are coprime to \(N=243\).

In particular no two local centers near the origin can have difference \(aw\) for \(0\ne w\in T-T\), for \(a=1,2,4,5,8\). Every even-sum \(w\) of Lee norm at most four is in \(T-T\), by splitting a signed coordinate path into even-length pieces of length at most two. If such a forbidden pair occurs within \(B_{20}^{(11)}\), their tile-overlap site is within \(B_{36}^{(11)}\), well inside the dilated tiling ball. This suffices for all the local calculations below.

Use the same fields as Eriksson, Section 3:
\[
b=Xc,\quad B_2=X_2c,\quad D_4=X_4c,\quad g=X_3c,\quad j=X_5c,\quad
f=XB_2,\quad h=XD_4.
\tag{7}
\]
(The subscript on \(B_2\) distinguishes this function from the ball \(B\) in (1).)
The fields \(b,B_2,D_4,j,X_8c\) are indicators: two represented centers at signed unit step \(a\) have forbidden difference in \(a(T-T)\). In particular \(cB_2=0\), and \(f,h\le k\).

The following pointwise formulas hold in the interior of the patch:
\[
\begin{gathered}
X_a^2c=2+(k-2)c-X_{2a}c,\qquad a=1,2,4,\\
b=1\ \Longrightarrow\ f=1,\quad g=0,\qquad
g\le f,\quad g+j\le h,\quad 2f\le k+g,\\
f+g\equiv2k+(k-2)b\pmod3.
\end{gathered}
\tag{8}
\]
The first identity counts ordered pairs of signed unit steps, with multiplicity \(k\) at zero, 1 at doubles and 2 at the mixed marks of \(T_a\). The second line is local geometry: when \(b=1\), its unit center is the only center representable as a sum of a double and a unit step from the site, because a different such center would have even distance at most four from it. A unit has exactly one such representation; hence \(f=1,g=0\). Otherwise all expressions counted by \(f\) are norm-three vectors of types \(3\) or \(21\), with unique expressions, including the \(g\) axial triples. Distinct such centers have disjoint signed-coordinate supports (sharing a signed direction would make their distance at most four), implying \(g+2(f-g)\le k\). The terms \(g,j\) appear in \(h\) through \(4v-v\) and \(4v+v\), respectively, giving \(g+j\le h\). For the final line use \(X^3c=2k+(k-2)b-f\) from the first line and Frobenius \(X^3c\equiv X_3c\pmod3\). These are the source's local constraints (2),(3),(5) specialized here.

Everything in (7),(8) and the neighbor counts used next involves sites within distance at most 8 of the relevant evaluation point. The mean manipulations below translate observables by signed steps of size at most 4 and use products of these fields; all are contained in \(B_{20}^{(11)}\) when evaluated near the origin. The ample radius 100 therefore contains these computations, their required center exclusion neighborhoods, and the dilated identities just justified.

### 2.2 Mean saturation in the finite pattern setting

Take any probability distribution of such locally complete patterns which is translation-consistent on its finite window: the marginal law of any finite set of sites equals that of any translate contained in the window. Write \(M=N\mathbb E\) for its normalized local mean. It obeys \(M(1)=N,\ M(c)=1\) by \(T_1c(0)=1\), and commuting/symmetric local translations in (5) can be moved between factors inside the mean whenever their supports fit. This is the same mean algebra as Eriksson's proof, but only these finitely many local equalities are needed.

In particular,
\[
M(f)=M(h)=k^2,\qquad M(b)=M(g)=M(j)=M(B_2)=M(D_4)=k,
\tag{9}
\]
and if \(\Gamma=M(B_2 X_8 c)\le k\), then
\[
M(h^2)=3k^2-4k+\Gamma.
\tag{10}
\]
To verify (10), commute \(M(h^2)=M((X^2c)(X_4^2c))\); the first identity in (8) and \(cB_2=0\) yield \(2k^2+(k-2)M(cX_4^2c)-2k+\Gamma\). Here \(M(cX_4^2c)=M(D_4^2)=k\) because \(D_4\) is an indicator.

The rest of this subsection reproduces the fixed-\(k\) version of Eriksson's Section 5. Since \(k=22\equiv1\bmod3\), off \(b=1\) the integer \(f+g\equiv2\bmod3\) with \(0\le g\le f\); thus \(f=1\) forces \(g=1\), \(f=2\) forces \(g=0\), and \(f=0\) is impossible. Call the first sites \(P\) (so \(b=0\)) and call a site high when \(f\ge3\). On high sites put \(r=f-2,\ q=r+g,\ I=1\); elsewhere \(I=0\). Then \(q\) is a positive multiple of three on high sites. The function \(f+g-2\) equals \(-1\) on \(b=1\), zero on the other nonhigh sites, and \(q\) on high sites. Therefore (9) gives
\[
M(Iq)=2k-2 .
\tag{11}
\]
As usual \(Iq\) is declared zero on all nonhigh sites.

We recall the local neighbor count (Eriksson's Lemma 4), giving details to establish that no global assumption is used. Define the nonnegative local function
\[
W(y)=(Xg(y))^2-X(g^2)(y),
\]
which counts ordered pairs from distinct neighbors. Commutation yields
\[
M(W)=M((X^2c)X_3^2c)-kM(g^2)
=2k^2-2M(g^2)-M(B_2X_3^2c)\le2k^2-2M(g^2).
\tag{12}
\]
Call \(y\) ordinary if \(c(y)=B_2(y)=0\). It has exactly two neighbors with \(b=1\) by \(Xb=X^2c\). Also \(Xf(y)=X^2B_2(y)=2k-2+D_4(y)\) by (8) at \(a=1,2\). Let \(d_4=D_4(y)\in\{0,1\}\), and sum over its high neighbors \(i\) with values \(r_i,q_i,g_i\). The number of \(P\)-neighbors is \(\sum_i r_i-d_4\), by summing \(f-2\) over the neighbors, and \(Xg=\sum_i q_i-d_4\). It follows by expansion that
\[
W(y)=\sum_i r_i(r_i-1+2g_i)
+2\sum_{i<j}q_iq_j-2d_4(\textstyle\sum_i q_i-1).
\tag{13}
\]
If two or more high neighbors occur, their \(q_i\ge3\) give \(\sum_{i<j}q_iq_j\ge\sum_i q_i-1\) (start with two, then add one at a time). Hence relative to the first sum in (13), a loss occurs only when \(d_4=1\) and a unique high neighbor \(i\) occurs, and its size is \(2(q_i-1)\). With no high neighbors the required lower bound is just \(W\ge0\).

For a high site \(x\), let \(\ell(x)\) count ordinary neighbors with \(D_4=1\) and \(x\) as unique high neighbor. A high \(x\) has \(b(x)=0\) and exactly \(f(x)\) neighbors with \(B_2=1\), so there are \(k-f\) ordinary neighbors; also \(h(x)\) counts all neighbors with \(D_4=1\). Thus \(0\le\ell\le\min(k-f,h)\). If \(f(x)=3\), a neighbor counted by \(\ell\) has no \(P\)-neighbors since its count \(\sum r_i-d_4\) is \(1-1=0\). There is a center \(y+4v\) at each counted \(y\), forcing \(g(y+v)\ge1\); its neighbor \(y+v\) can be neither \(b=1\), nor \(f=2\), nor \(P\). It must be \(x\), so \(x+3v\) is a center. Distinct \(y\)'s give distinct such \(v\), hence \(\ell(x)\le g(x)\) in this case.

Mean counting (13) from the high endpoint, using translation consistency and the exactly \(k-f\) ordinary neighbors of high \(x\), together with (12), gives
\[
M(IV)\le 2k^2,\qquad
V=2g^2+(k-f)r(r-1+2g)-2(q-1)\ell .
\tag{14}
\]
The term \(2M((1-I)g^2)\ge0\) can be dropped in this estimate. This is the source's inequality (14), and its derivation only uses neighbor fields and finite translations of the displayed functions.

It remains to verify the integer inequality (Eriksson's Lemma 5) for \(k=22\), which is much simpler than its general case. At any high site the admissible integers satisfy
\[
3\le f\le k,\quad 0\le g\le f,\quad 2f\le k+g,\quad 3\mid f+g-2,\quad
g\le h\le k,\quad 0\le\ell\le\min(k-f,h),
\]
with the extra upper bound \(\ell\le g\) when \(f=3\). In this finite range the quantity
\[
\Delta=(k-1)[10V+2(h-1)(h-2)]
-[10k^2+(k-1)(k-2)]q
\tag{15}
\]
is nonnegative, and equality occurs only at \(f=g=h=k,\ \ell=0\). The attached exact integer checker loops over these bounds: it visits 7549 states, finds the single zero \((22,22,22,0)\), and the least positive \(\Delta\) is 180. This is a direct finite verification for dimension eleven, not a new proof of the source's all-\(k\) Lemma 5.

By (9),(10),
\[
M((h-1)(h-2))=k^2-4k+2+\Gamma\le(k-1)(k-2).
\]
This product is nonnegative on integers, so the same upper bound holds with \(I\) inserted. Combining (11), (14), and (15), we obtain exactly the source's saturation calculation
\[
0\le M(I\Delta)\le
(k-1)[20k^2+2(k-1)(k-2)]
-[10k^2+(k-1)(k-2)](2k-2)=0 .
\]
Every high site then has \(f=g=k\) almost surely with respect to the pattern distribution. Its \(q=2k-2\) and (11) imply \(M(I)=1\). From \(M(g)=k\), and \(g\ge0\), we conclude \(g=0\) almost surely outside high sites. Thus
\[
\mathbb P\{X_3c(0)\notin\{0,k\}\}=0
\tag{16}
\]
for every translation-consistent law of the locally complete patterns on \(W\). Notice that this finite-window conclusion did not use extraction of a global translation limit.

### 2.3 Rational pattern-polytope transfer

Now allow locally incomplete \(T\)-packings. Let \(\mathcal P\) be the polytope of probability distributions over all zero-one patterns on \(W=B_{100}^{(11)}\) with pairwise disjoint \(T\) translates of all their centers in \(W\), subject to the following finite linear conditions: any two translated copies of a finite subset contained in \(W\) have identical marginal pattern laws under the corresponding coordinate identification. Concretely, equate the probabilities of each specified zero-one pattern on a subset and its translate, for all pairs both contained in \(W\). These are linear equations with coefficients in \(\{-1,0,1\}\). All stationary \(T\)-packing laws restrict to elements of \(\mathcal P\); extendability of all elements is not assumed or needed.

The two local indicators
\[
d(c)=1-T_1c(0),\qquad e(c)=1_{\{X_3c(0)\notin\{0,k\}\}}
\]
are nonnegative and defined on every allowed pattern (the first is zero or one by disjointness). If \(\mathbb E d=0\) on a distribution in \(\mathcal P\), then \(d=0\) almost surely at every site of \(B_{98}^{(11)}\) by the marginal constraints, and hence simultaneously there, by finiteness. Thus the local-complete hypotheses of Sections 2.1–2.2 hold on its support. Equation (16) proves \(\mathbb E e=0\).

It follows from finite-dimensional polyhedral linearity that a finite uniform \(K\) exists with \(\mathbb E e\le K\mathbb E d\) on the whole polytope: every vertex with \(\mathbb E d=0\) has \(\mathbb E e=0\); on vertices with positive \(\mathbb E d\) bound the ratio by its finite maximum, and take convex combinations. For the explicit crude constant in Lemma 4, the number \(m\) of pattern variables is at most \(2^J\), \(J=|W|\). Every vertex is a rational vector obtained by full-rank active equations, including zero-coordinate constraints and normalization, with integer matrix entries of absolute value at most one and integer right side. By Cramer's rule and Hadamard's determinant bound, all coordinates have a common denominator at most \(m^{m/2}\). Any positive \(\mathbb E d\), an integer-coefficient linear functional, is consequently at least \(m^{-m/2}\). Since \(\mathbb E e\le1\), one may take \(K=2^{J2^J}\), greater than \(m^{m/2}\) for every \(m\le2^J\). If the polytope has no vertex with positive defect the bound is trivial.

Finally every stationary packing furnishes such a distribution, with \(\mathbb E d=\epsilon\). This proves Lemma 4. This finite-local transfer step is not an assumption of existence of any new global perfect tiling; its purpose is precisely to avoid having to extend arbitrary local distributions. The large constant is deliberately nonoptimal.

## 3. Local Golay reconstruction

We now give the deterministic geometric reconstruction that turns (6) into the quantitative rigidity (3). Fix an integer \(r\ge0\), \(R=10r+200\). Suppose for a distance-six code \(C\), all \(k=22\) families of translated double Lee spheres \(C+(B\cup(B+v)),v\in U\), cover every site of \(B_R^{(11)}(x)\), and the indicator \(c\) of \(C\cup(C+e_1)\) satisfies \(X_3c\in\{0,k\}\) at every site of that same ball. We will show \(C\) agrees with a Golay phase on \(B_r^{(11)}(x)\).

First there is a center \(c_0\) at distance at most 3 from \(x\), by double-sphere coverage of \(x\). A site is covered if in a radius-two ball \(C+B\), otherwise it is a hole. Within the prescribed large ball, every hole has all signed unit neighbors covered, because all oriented double spheres cover it. Adjacent covered sites have the same center (a different center would be at distance at most 5). A covered neighbor of a hole has center at distance 3 from that hole; thus its center parity is opposite the hole parity. Label covered sites by their center parity and holes by the opposite of their own parity. Along any adjacent edge in the prescribed ball the labels agree. Consequently, by paths via \(x\), all centers in \(B_{R-1}^{(11)}(x)\) have the parity of \(c_0\). All sites of that parity in \(B_{R-4}^{(11)}(x)\) are covered: if one were a hole, a covered neighbor would give a center within distance3 of it and hence in \(B_{R-1}^{(11)}(x)\) but of opposite parity. This is the finite local version of the parity reduction; Eriksson's Section 2 supplied the simultaneous-coverage antecedent.

Translate by \(c_0\), so the relevant centers are in \(D\). In \(B_{R-7}^{(11)}(0)\), the even sites have a unique center via the even tile \(T\), and the even part of the expanded indicator \(c=1_{C\cup(C+e_1)}\) equals the even part of \(1_C\): an added odd-to-even center would require an original center of the wrong parity within the common-parity neighborhood. Write \(F\) for the indicator of original centers on \(D\) in these translated coordinates. We have \(F*1_T=1\) on the even sites of \(B_{R-7}^{(11)}(0)\).

The \(X_3c\) saturation gives local periods as in Eriksson Section 5.3. If \(z\) is an expanded center and \(v\in U\), then \(X_3c(z-3v)\ge1\). Provided this site lies in the prescribed ball, saturation makes it \(k\), so every \(z+3(w-v)\), \(w\in U\), is an expanded center. In particular for two sites in \(D\cap B_{R-8}^{(11)}(0)\) differing by \(3(w-v)\), if either is a center then so is the other (use both orientations of the difference). The needed \(X_3c\) sites are within distance \(R-8+3+3<R\) of the original \(x\), so this is legitimate. On the indicated even sites expanded and original indicators coincide.

Choose an integer basis of \(D\):
\[
b_i=e_i-e_{11}\ (1\le i\le10),\qquad b_{11}=2e_{11}.
\]
Each is a difference of signed unit vectors. The preceding paragraph makes \(3b_i\) and \(-3b_i\) valid local periods when the endpoints lie in \(B_{R-8}^{(11)}(0)\). If \(y=\sum z_i b_i\in D\), then \(z_i=y_i\) for \(i\le10\), \(z_{11}=\sum_i y_i/2\), so \(\sum|z_i|\le(3/2)\|y\|_1\). Repeatedly reduce each coordinate \(z_i\) to the interval \([-1,1]\) by subtracting or adding 3, always decreasing its absolute value. The intermediate physical norms are at most \(2\sum|z_i|\le3\|y\|_1\). Thus the local period relations identify \(F(y)\) with the value at its canonical representative modulo \(3D\) for \(3\|y\|_1\le R-8\). The representative cube in these basis coordinates has all physical norms at most 22. Subtracting a \(T\)-mark raises norm by at most 2; the reductions of these points therefore stay within norm72, which is less than \(R-8\). This gives, from \(F*1_T=1\) on the representatives, an exact finite tiling on \(D/3D\).

Reduction of coordinates modulo three identifies \(D/3D\) with \(\mathbb F_3^{11}\): lift a residue vector and adjust its parity by adding \(3e_1\); the kernel on \(D\) is exactly \(3D\). The 243 marks of \(T\) reduce bijectively to the ternary Hamming ball of radius two, since \(\pm2e_i\) give the 22 weight-one words and \(\pm e_i\pm e_j\) the 220 weight-two words. Hence the finite translation complement has ternary minimum distance at least five and size \(3^{11}/243=3^6\); it is a perfect ternary \((11,3^6,5)\) code.

By the classical uniqueness theorem of P. Delsarte and J. M. Goethals, *Unrestricted codes with the Golay parameters are unique*, Discrete Math. 12 (1975), 211–224, Section 4, [DOI 10.1016/0012-365X(75)90047-3](https://doi.org/10.1016/0012-365X(75)90047-3), any such code, after translating a codeword to zero, is linear and equivalent by a monomial transformation to the ternary Golay code. Over \(\mathbb F_3\) monomial transformations are signed coordinate permutations. Thus the quotient complement is an affine Golay code, and its lift to the even subgroup is exactly of the form (2) with a possible residue translation. For original sites in \(B_r^{(11)}(x)\), translated norm is at most \(r+3\), so their reductions above are valid since \(3(r+3)<R-8\). Odd-parity sites in the block are not original centers. This proves agreement on the whole block with a Golay phase.

For stationary \(C\), each of the 22 double-sphere families has uncovered probability \(\epsilon=1-486\rho\) at any site, by disjointness and stationarity. By Lemma 4 for the expanded indicator, each site fails \(X_3c\in\{0,k\}\) with probability at most \(K\epsilon\). A union bound over the \(B_R^{(11)}(0)\) sites makes the probability of failure of either hypothesis in the reconstruction at most \((22+K)|B_R^{(11)}|\epsilon\). This proves (3), and applying it to the uniform random translate of a periodic code proves the periodic formulation.

If \(\epsilon=0\), for each integer \(r\) the reconstructed phase exists almost surely. Intersect over countably many radii. Since there are finitely many available Golay phases, one of them agrees with the actual code on an unbounded subsequence of these balls, hence everywhere. Consequently a stationary maximum-density code is almost surely a Golay phase, and a periodic one is exactly such a phase by taking its uniform random translation. Translation-invariant laws on this finite set are uniform on each translation orbit, mixed among the orbits, proving Theorem 1. The argument uses the exact Golay uniqueness theorem rather than assuming linearity of the original code or even of its finite quotient.

## 4. Finite-period consequence

Each Golay phase has period \(6\mathbb Z^{11}\), and translation by an axis vector \(q_i e_i\) preserves it exactly when \(6\mid q_i\). Indeed the parity coset requires \(q_i\) even, and if \(q_i\not\equiv0\bmod3\) its ternary residue is a nonzero weight-one vector which cannot be a period of a Golay affine code of minimum distance 5. Conversely an axis vector divisible by six preserves both conditions defining the phase. Therefore Theorem 1 gives equality in the rectangular torus exactly in the compatible case; attainability by (2) also follows directly.

For the sharp-order mismatch gap, set \(r_0=34\), \(R_0=10r_0+200=540\). A local radius-34 pattern agreeing with some phase determines that phase uniquely: all phases are 6-periodic and any radius-33 ball contains a complete system of residues mod \(6\mathbb Z^{11}\) (choose each coordinate representative in \([-2,3]\), giving total norm at most 33). Adjacent agreeing sites have the same phase, because their radius-34 balls overlap in a radius-33 ball. If every site on a coordinate cycle of length \(q_i\) in a periodically repeated code were such a good site, phase propagation along the lifted path would make the phases at \(x\) and \(x+q_i e_i\) identical. Periodicity of the code and uniqueness of the matching phase also make the latter phase the translate by \(q_i e_i\) of the former, impossible if \(i\in I\). Thus each such torus cycle includes a bad site, the fraction of which is at least \(1/q_i\). For a shortest bad axis this gives fraction at least \(1/Q\). The local estimate (3) yields the lower bound in (4) with
\[
c_*=\big((22+K)|B_{540}^{(11)}|\big)^{-1}.
\]
There is no claim of optimizing this absolute constant; the order is the point.

For the upper bound in (4), fix any known Golay lattice and in a fundamental integer box restrict the allowed coordinates to \(\{0,\ldots,q_i-6\}\) if \(i\in I\), and to all \(q_i\) coordinate values otherwise. Select sites of an affine translate of that fixed lattice in the restricted box and extend by the rectangular periods. Averaging over the 486 translations modulo that index-486 lattice gives a phase with at least
\(\prod_{i\in I}(q_i-5)\prod_{i\notin I}q_i/486\) sites. The periodic lift is distance-six: a nonzero period shift along a restricted axis contributes a coordinate distance of at least \(q_i-(q_i-6)=6\); if no such shift occurs then all period shifts are actual periods of the Golay lattice, so every nonzero difference has distance at least six. This proves
\(\rho_*\ge(1/486)\prod_{i\in I}(1-5/q_i)\), and \(1-\prod_i(1-a_i)\le\sum_i a_i\) gives exactly the upper bound in (4). This proves Theorem 3 and the claimed sharp-order cubic count gap.

## 5. Combined scope with dimension three

Eriksson's Theorem 1 rules out equality in the distance-six anticode bound in all \(n\ge3\) other than 3 and 11. The companion [Minkowski–Lee dimension-three rigidity and Fourier-cap theorem](https://github.com/blakestone-x/math/blob/c8d027d61bd3d6cf496557bd28a581b1626c4ef1/Discrete-Geometry/MinkowskiLee-HorakKim-DistanceSixDiscretePacking-ExactNonlinearLatticeRigidity-FourierCapStability-20270101/paper.md) establishes that all exact periodic or stationary equality codes in dimension three are affine Minkowski lattice codes, with quantitative phase stability and the corresponding sharp finite-period deficit (compatible coordinate periods divisible by 38). The present result supplies the remaining dimension eleven, which has Golay affine lattice codes and compatible periods divisible by 6. The finite-torus conclusions in these two dimensions are quantitative extensions of the recent general existence/density theorem, not an alternative claim to first prove that density theorem.

No assertion is made that every original deterministic infinite packing of maximum upper Banach density must itself be an exact lattice: deleting one codeword is a simple reason that such a statement cannot hold. The present argument also does not upgrade every deterministic exact tiling in dimension eleven to global \(3D\) periodicity without the stationarity/periodicity hypotheses; the source itself distinguishes the mean argument from such an everywhere statement. We do not claim the classification for arbitrary-transversal infinite DPL definitions.

## 6. References

* L. Eriksson, *The distance-six Lee bound for arbitrary codes*, [AIRR ARR-2026-71EB296EM69APT52 v1](https://airr.science/papers/ARR-2026-71EB296EM69APT52/ARR-2026-71EB296EM69APT52-v1.pdf), Sections 2–3, Lemmas 4–5 and Section 5.3, Sections 6–7. This is the antecedent for the general dimension restriction, dilation, local saturation algebra, the ternary quotient extraction, and known attainment.
* T. Zhang and G. Ge, *On linear diameter perfect Lee codes with distance 6*, J. Combin. Theory Ser. A (2023), DOI [10.1016/j.jcta.2023.105816](https://doi.org/10.1016/j.jcta.2023.105816), [arXiv:2212.12212](https://arxiv.org/abs/2212.12212). The existence in dimension 11 via the ternary Golay code and the linear dimension restriction are expressly credited.
* P. Delsarte and J. M. Goethals, *Unrestricted codes with the Golay parameters are unique*, Discrete Math. 12 (1975), 211–224, Section 4, DOI [10.1016/0012-365X(75)90047-3](https://doi.org/10.1016/0012-365X(75)90047-3). The uniqueness and linearity up to translation of perfect ternary codes of these parameters are used as their theorem, not claimed anew.

The fixed-\(k\) finite check in Section 2.2 is supplied as integer-only code. The finite rational-polytope bound is a quantitative robustness argument for the specific finite-local proof and does not assume the existence or structure of any new global exact tiling.

## 7. Scope and audit record

The theorem was independently reconstructed by three mathematical readers, including a replay of the finite integer saturation inequality. The three readers checked the finite-window translation marginals, local dilation and neighbor counting, rational vertex denominator estimate, ternary quotient and phase agreement, and the sharp rectangular period comparison. The source's actual Sections 2–7 were compared directly: its general density and dimension classifications, simultaneous parity reduction, local moment identities, and extraction of a periodic ternary limit are expressly antecedents. The new scope is classification of all stationary and periodic equality configurations, robust quantitative local saturation and phase comparison, and sharp finite-period mismatch order. Direct current-source, repository and open preprint-register checks did not disclose an exact matching result in this scope. No claim is made about arbitrary original deterministic infinite equality tilings without the stated stationarity or periodicity.
