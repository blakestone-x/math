# The only rectangular 3-orthoscheme scissors-congruent to a cube is the equal-step orthoscheme

Blake Stone — January 1, 2027

## Abstract

Liu Hui's third-century analysis of the volume of a rectangular 3-orthoscheme motivates a modern scissors-congruence question: besides the equal-step orthoscheme, which such tetrahedra have vanishing Dehn invariant? We prove that **there are no others**, for arbitrary positive real step lengths. The argument separates the rational length span into ranks one, two, and three. In rank one a complete prime-valuation analysis excludes all possible integer triples: a shared odd prime forces a large common divisor, while the analogous shared power of 2 leaves only one small case that is excluded exactly. A complementary algebraic-unit argument proves rigidity whenever any one acute dihedral angle is rational. The last case, rank two with all angles irrational, reduces to a Laurent polynomial with unit leading and trailing coefficients, and a new analytic obstruction to a nonreal simultaneous solution of the resulting trigonometric identity and its first derivative. This forces all algebraic conjugates of an associated angle exponential onto the unit circle. Kronecker's theorem and the known rational-angle classification finish the proof. Thus both modern questions about Liu Hui's orthoscheme in the historical collection *Forgotten open questions*, including the unrestricted real-length question and the integer-edge slice, have exact answers.

## 1. Problem and statements

For \(a,b,c>0\), consider the tetrahedron with vertices
\[
(0,0,0),\ (a,0,0),\ (a,b,0),\ (a,b,c),\qquad
d=\sqrt{a^2+b^2+c^2}.
\tag{1}
\]
Its three nonright dihedral angles are acute and are
\[
\alpha=\arctan(c/b),\quad
\gamma=\arctan(a/b),\quad
\delta=\arctan(bd/(ac))=\arccos(\sin\alpha\sin\gamma).
\tag{2}
\]
They lie at the edges of respective lengths \(a,c,d\). Denote by \([\theta]\) the class of an angle in the rational vector space \(\mathbb R/\pi\mathbb Q\). Its Dehn invariant is
\[
D(T)=a\otimes[\alpha]+c\otimes[\gamma]+d\otimes[\delta]
\in\mathbb R\otimes_{\mathbb Q}(\mathbb R/\pi\mathbb Q).
\tag{3}
\]
The other three edges have right dihedral angles and give no contribution. By the classical Dehn–Sydler theorem, \(D(T)=0\) is precisely the condition that \(T\) is scissors-congruent to a cube of the same volume.

The recent collection *Forgotten open questions* by F. Alderliefste (December 2026), [Hexagon 2612.07480, printed pp. 5–6, Question 2](https://hexagonmath.org/pdf/2612.07480v1#page=6), formulates two modern questions following Liu Hui's account of the bienao (3-orthoscheme). Its Question 2.1 asks whether, up to scaling, the equal-step orthoscheme is the only one scissors-congruent to a cube. Question 2.2 asks whether there exist positive integers \(a,c,d\), with \(a^2+c^2<d^2\) and \(b=\sqrt{d^2-a^2-c^2}\), for which
\[
a\alpha+c\gamma+d\delta\in\pi\mathbb Q.
\tag{4}
\]
The source reports an exact finite search without solutions, describes the cancellation obstruction when an odd prime divides two of the integers, and leaves the question open. It also discusses the known rational-angle case and particular angle slices, and suggests separately testing a rational outer step ratio with a rational diagonal angle. The modern finite scissors-congruence question is not claimed to be a literal question asked by Liu Hui.

**Theorem A (one rational acute angle).** For arbitrary positive real \(a,b,c\), if \(D(T)=0\) and at least one of \(\alpha,\gamma,\delta\) belongs to \(\pi\mathbb Q\), then \(a=b=c\).

**Theorem B (entire rationally commensurable outer-length slice).** For arbitrary positive real \(a,b,c\) as in (1), if \(a,c,d\) are rationally commensurable, then \(D(T)\ne0\). In particular, there are no positive integers \(a,c,d\) as in Question 2.2 satisfying (4), including those for which \(b\) is irrational.

Theorem B answers the full literal integer-edge question negatively, with no finite cutoff or coprimality restrictions. Theorem A covers any rational acute angle, not merely \(\pi/4,\pi/3,\pi/6\). These two preliminary theorems are used to prove the full result:

**Theorem C (complete classification).** For all positive real \(a,b,c\), the orthoscheme (1) is scissors-congruent to a cube of equal volume if and only if \(a=b=c\). Equivalently \(D(T)=0\) if and only if \(a=b=c\). The proof of the remaining two-dimensional rational length-span case is in Section 7.

We begin with two basic facts used repeatedly.

## 2. Multiplicative angles and elementary valuations

Set
\[
x=e^{2i\alpha},\qquad y=e^{2i\gamma},\qquad z=e^{2i\delta}.
\tag{5}
\]
The trigonometric identity in (2) gives
\[
2+z+z^{-1}=\frac{(2-x-x^{-1})(2-y-y^{-1})}{4}.
\tag{6}
\]
When positive integers \(a,c,d\) satisfy (4), the multiplicative relation is
\[
x^a y^c z^d\text{ is a root of unity}.
\tag{7}
\]
We will also use two-factor versions of (7), when one angle is known rational.

We use additive nonarchimedean valuations on number fields, normalized at each place over a rational prime \(p\) by \(v(p)=1\). Roots of unity have valuation zero. We can work inside an algebraic closure of \(\mathbb Q_p\); in split cases the two embeddings of a quadratic field into \(\mathbb Q_p\) allow the appropriate choice of square-root sign. If \(v(w)\ne0\), then
\[
v(2-w-w^{-1})=v(2+w+w^{-1})=-|v(w)|
\tag{8}
\]
because the term of negative valuation is unique, including at \(p=2\). Thus whenever both \(v(x)\) and \(v(y)\) are nonzero, (6) forces
\[
|v(z)|=|v(x)|+|v(y)|+v(4).
\tag{9}
\]
If all coefficients in (7) are positive with \(d>\max(a,c)\), applying the valuation to (7) gives \(d|v(z)|\le a|v(x)|+c|v(y)|\), contradicting (9). Consequently:

**Observation 1.** Under (7) with \(d>\max(a,c)>0\), no finite place can have both \(v(x)\ne0\) and \(v(y)\ne0\). If exactly one of \(v(x),v(y)\) is nonzero, then \(|v(z)|\) cannot equal its magnitude, by the same dominance inequality. If one of \(v(x),v(y)\) is nonzero and the other two valuations are zero, that is impossible as well.

We will also use the standard valuation of a cyclotomic root \(\xi\ne1\):
\[
v(1-\xi)=
\begin{cases}
1/(p^{k-1}(p-1)), &\xi\text{ of order }p^k,\ k\ge1,\\
0,&\text{otherwise}
\end{cases}
\tag{10}
\]
for any valuation above \(p\). To recall why, a root of unity of order prime to \(p\) retains its order under reduction: the polynomial of such roots is separable modulo \(p\), and a root of unity of order prime to \(p\) congruent to 1 must equal 1 (alternatively expand \((1+t)^m\) with \(p\nmid m\)). Every root of \(p\)-power order reduces to 1 in the residue field. This yields the zero case if the order has a nontrivial prime-to-\(p\) part. If \(\xi\) has order \(p^k\), all its primitive conjugates \(\xi^j\) with \(p\nmid j\) have the same valuation of \(1-\xi^j\), since \((1-\xi^j)/(1-\xi)=1+\cdots+\xi^{j-1}\) reduces to \(j\ne0\). Their product is \(\Phi_{p^k}(1)=p\), proving (10).

## 3. Rational angle rigidity (Theorem A)

We first show that if one of the three acute angles is rational and (3) vanishes, then all three are rational. The last step from rational angles to equal lengths is an existing classification, recalled at the end of this section.

### 3.1 The diagonal angle \(\delta\) is rational

Assume \([\delta]=0\). If either \([\alpha]\) or \([\gamma]\) is zero, then the other is zero by (3) and positivity of its length coefficient. Otherwise (3) reduces to
\[
a\otimes[\alpha]+c\otimes[\gamma]=0.
\]
If \(a,c\) were rationally linearly independent, applying rational linear functionals on the first tensor factor would force each angle class to be zero. Thus \(a/c\in\mathbb Q_{>0}\). Choose positive integers \(m,n\) with \(m/n=a/c\); then \(x^m y^n\) is a root of unity. Put \(r=a/c\). By (2), \(\tan\gamma=r\tan\alpha\), hence
\[
y=\frac{(1+r)x+1-r}{(1-r)x+1+r}.
\tag{11}
\]
In particular \(x,y\) are algebraic: substituting (11) into \(x^m y^n=\zeta\) for a root of unity \(\zeta\), and clearing denominators, gives a nonzero polynomial over a cyclotomic number field. The rational function is not constant, since it vanishes at \(x=0\) (the denominator there is nonzero). The case \(r=1\) is included.

At every complex embedding, (11) is the same real-coefficient Möbius map, with \(r>0\). Writing it as \((x+t)/(1+tx)\), \(t=(1-r)/(1+r)\in(-1,1)\), shows it carries the open unit disk to itself, the unit circle to itself, and the exterior to itself. Algebraic conjugates are finite and satisfy (11): no denominator vanishes, because the denominator for the original algebraic value is nonzero and embeddings are injective. The identity
\[
|1+tx|^2-|x+t|^2=(1-t^2)(1-|x|^2)
\]
proves the assertion directly. Since \(x^m y^n=\zeta\) at each embedding, their two moduli cannot both be \(<1\) or both be \(>1\). Consequently \(|x|=|y|=1\) at every complex embedding.

At any finite place \(m v(x)+n v(y)=0\). If either valuation is nonzero, both are nonzero, so (6) and (8) give a negative valuation on its right side. But \(z\) is a root of unity and its left side is an algebraic integer. This is a contradiction. Hence both \(x,y\) are algebraic units. By Kronecker's classical theorem, an algebraic integer with all conjugates on the unit circle is a root of unity. It follows that \(\alpha,\gamma\in\pi\mathbb Q\), as desired.

### 3.2 The edge angle \(\alpha\) is rational

The case of rational \(\gamma\) is symmetric. Assume \([\alpha]=0\). As before, if either remaining angle class is zero then both are zero. Otherwise the two-term tensor equation forces
\[
r=\frac cd\in\mathbb Q,\qquad 0<r<1,\qquad m[\gamma]+n[\delta]=0
\tag{12}
\]
where \(m/n=r\) and \(m,n\) are positive integers. In particular
\[
y^m z^n=\zeta
\tag{13}
\]
for a root of unity. Put \(s=\sin\alpha\in(0,1)\), so \(x=e^{2i\alpha}\) is a root of unity different from \(1,-1\), and
\[
s^2=\frac{2-x-x^{-1}}4.
\tag{14}
\]
The geometric identities (1)–(2) give
\[
r=\frac{\sin\alpha\cos\gamma}{\sin\delta},\qquad
\sin^2\gamma=\frac{s^2-r^2}{s^2(1-r^2)},\qquad
\cos^2\delta=\frac{s^2-r^2}{1-r^2}.
\tag{15}
\]
For the first formula, \(\sin\alpha=c/\sqrt{b^2+c^2}\), \(\cos\gamma=b/\sqrt{a^2+b^2}\), and \(\sin\delta=bd/(\sqrt{b^2+c^2}\sqrt{a^2+b^2})\). Using \(\cos\delta=s\sin\gamma\) yields the two squared formulas. Thus \(y,z\) are algebraic, because their sums with their inverses are specified by (15).

**Lemma 2 (all archimedean conjugates have modulus one).** Every complex conjugate of \(s^2\) is at least \(r^2\). Both \(y,z\) have modulus one at every complex embedding.

**Proof.** Since \(x\) is a root of unity different from \(1,-1\), each conjugate \(S\) of \(s^2=(2-x-x^{-1})/4\) lies strictly between zero and one. Every embedding of its field extends to a common number field containing \(x,y,z,\zeta\); therefore (13)–(15) are available at each such conjugate.

Suppose \(S<r^2\). Then (15) makes the conjugate of \(\sin^2\gamma\) negative, and that of \(\cos^2\delta\) negative as well. Write \(s_0=\sqrt S\). The quadratic equation for the conjugate \(y'\) gives \(y'+(y')^{-1}>2\); its roots are positive real reciprocals. Likewise \(z'+(z')^{-1}<-2\), whose roots are negative real reciprocals. Therefore there are \(u,v>0\) with
\[
|\log|y'||=2u,\quad |\log|z'||=2v,\qquad
\sinh^2 u=-\frac{S-r^2}{S(1-r^2)},\quad
\sinh^2 v=-\frac{S-r^2}{1-r^2}.
\]
The last two identities imply \(v=f(u):=\operatorname{arsinh}(s_0\sinh u)\). Also the first squared equality in (15), reconstructed at this conjugate, gives
\[
r=\frac{s_0\cosh u}{\cosh v}=f'(u).
\]
Indeed \(r^2=S(1+\sinh^2u)/(1+\sinh^2v)\), and both sides are positive. For \(0<s_0<1\),
\[
f''(u)=\frac{s_0(1-s_0^2)\sinh u}{(1+s_0^2\sinh^2u)^{3/2}}>0
\quad (u>0).
\]
Since \(f(0)=0\), strict convexity implies \(v/u=f(u)/u<f'(u)=r\). On the other hand (13) implies \(m|\log|y'||=n|\log|z'||\), i.e. \(v/u=m/n=r\), a contradiction.

Hence \(S\ge r^2\) for every embedding. The two fractions in (15) then lie in \([0,1]\), making each of the sums \(y'+(y')^{-1}\), \(z'+(z')^{-1}\) real in \([-2,2]\). The roots have modulus one. \(\square\)

We next treat all finite valuations, including the only candidate exceptional place.

**Lemma 3 (finite-place rigidity).** Under (12)–(15), \(y,z\) have zero valuation at every finite place.

**Proof.** Suppose one is nonzero. Equation (13) implies both are nonzero, with
\[
|v(z)|=r|v(y)|.
\tag{16}
\]
Use the identity \(\cos^2\delta=s^2\sin^2\gamma\). Since the two trigonometric squares have valuations respectively \(-|v(z)|-v(4)\) and \(-|v(y)|-v(4)\) by (8), we obtain
\[
v(s^2)=(1-r)|v(y)|>0.
\tag{17}
\]
By (14), \(s^2=-(1-x)^2/(4x)\). Formula (10) shows that (17) is impossible above 2: there \(v(1-x)\le1\). Over an odd prime \(p\), it requires \(x\) to have exact order \(p^k\), \(k\ge1\), and gives
\[
v(s^2)=\frac{2}{p^{k-1}(p-1)}=\frac1H,\qquad
H=p^{k-1}(p-1)/2\in\mathbb Z_{>0}.
\tag{18}
\]
Write \(m_0=v(1-r^2)\). We first check \(v(r)=0\). If \(v(r)<0\), numerator and denominator of the last fraction in (15) both have valuation \(2v(r)<0\). Thus \(\cos^2\delta\) has valuation zero, contrary to the assumed \(v(z)\ne0\) and (8). If \(v(r)>0\), it is an integer at the normalized place since \(r\in\mathbb Q\). Then \(2v(r)\ge2>1/H\), so the numerator of that fraction has valuation \(1/H>0\) and its denominator zero valuation, again contrary to \(v(z)\ne0\). This proves \(v(r)=0\).

Now \(v(s^2-r^2)=0\), and (15) gives
\[
v(\cos^2\delta)=-m_0,\qquad
v(\sin^2\gamma)=-m_0-1/H.
\]
Since our place is odd and both \(y,z\) are nonunits there, (8) and (16) imply
\[
m_0>0,\qquad m_0=r(m_0+1/H),\qquad
r=\frac{m_0H}{m_0H+1}.
\tag{19}
\]
Here \(m_0\) is a positive integer, since \(1-r^2\in\mathbb Q\). Both numerator and denominator in (19) are \(p\)-units, being consecutive and having equal valuation (as \(v(r)=0\)). Thus
\[
m_0=v_p(2m_0H+1),
\tag{20}
\]
by writing \(1-r^2=(2m_0H+1)/(m_0H+1)^2\).

If \(k\ge2\), then \(p\mid H\), contradicting (20). Hence \(k=1\), \(2H=p-1\), and
\[
p^{m_0}\le m_0(p-1)+1.
\]
For \(m_0\ge2\), the binomial expansion of \((1+(p-1))^{m_0}\) makes this inequality strict in the opposite direction. Consequently \(m_0=1\) and \(r=(p-1)/(p+1)\).

Since \(x\) is a primitive \(p\)-th root of unity, one complex embedding sends it to \(e^{2\pi i/p}\), yielding \(S=\sin^2(\pi/p)\). Lemma 2 requires \(r\le\sin(\pi/p)\). If \(p\ge5\), we have \(r\ge2/3>\pi/5\ge\sin(\pi/p)\), a contradiction. The last candidate is \(p=3\), for which \(r=1/2\) and \(\alpha=\pi/3\) (since \(\alpha\) is acute and \(x\) primitive of order 3). In (15) we then find
\[
\sin^2\gamma=8/9,\quad \cos\gamma=1/3,\qquad
\cos^2\delta=2/3,\quad \cos(2\delta)=1/3 .
\]
The ranges \(0<\gamma<\pi/2\), \(0<2\delta<\pi\) imply \(\gamma=2\delta\). Equation (13) with \(m/n=1/2\) gives \(\gamma+2\delta\in\pi\mathbb Q\), so \(\delta\in\pi\mathbb Q\). But \(2\cos(2\delta)=2/3\) cannot be the sum of a root of unity and its inverse, which is an algebraic integer (a rational algebraic integer is an integer). This final contradiction excludes the putative finite place. \(\square\)

By Lemmas 2–3, \(y,z\) are algebraic units all of whose complex conjugates lie on the unit circle. Kronecker's theorem makes them roots of unity. Thus \(\gamma,\delta\in\pi\mathbb Q\).

### 3.3 From rational angles to equal lengths

The rational-angle classification of K. S. Kedlaya, A. Kolpakov, B. Poonen, and M. Rubinstein, *Space vectors forming rational angles*, [arXiv:2011.14232v1, Theorem 1.8 and Table 3](https://arxiv.org/pdf/2011.14232#page=3), applies directly. They list tetrahedral six-tuples in opposite-edge pairs. An orthoscheme as in (1) has exactly three right dihedral angles, two of which are along opposite edges (the diagonals of the two adjacent right-triangle faces). In their first one-parameter family this forces parameter \(\pi/4\), giving the three acute angles \(\pi/4,\pi/4,\pi/3\). The second family has at most two right angles. In Table 3 the only sporadic entries with at least three right angles are \(T_0,T_1\); their three right angles occupy positions 2,4,6, with no opposite pair. Thus these are not orthoschemes. The first-family entry consequently gives the only rational-angle orthoscheme. Its long diagonal angle is \(\pi/3\) (the opposite edge of the third right angle) and the two outer-step angles are \(\pi/4\). By (2), \(a=b=c\). This known classification is expressly credited; the new part above is the reduction from one rational acute angle and zero Dehn invariant to rationality of all the angles. This proves Theorem A.

## 4. Integral slice: exact odd-prime obstruction

Suppose toward a contradiction that positive integers \(a,c,d\) satisfy \(d^2>a^2+c^2\) and (4). Divide the three integers by their common gcd and divide \(b\) by the same factor. Angles are unchanged; (4) is invariant under this rational scaling. We thus assume
\[
\gcd(a,c,d)=1,\qquad B=d^2-a^2-c^2>0,\qquad u^2=-B.
\tag{21}
\]
Take \(u=i\sqrt B\) at the original complex embedding. In the imaginary quadratic field \(\mathbb Q(u)\), the multiplicative angles are exactly
\[
x=\frac{u-c}{u+c},\qquad
y=\frac{u-a}{u+a},\qquad
z=\frac{ac+du}{ac-du}.
\tag{22}
\]
This follows from (2) and the tangent half-angle formula in (5); in particular the denominator signs in (22) are fixed. At any other embedding their algebraic values satisfy (6) and (7). Set
\[
N_c=d^2-a^2=b^2+c^2,\qquad
N_a=d^2-c^2=b^2+a^2.
\tag{23}
\]
Useful exact norm identities are
\[
(u-c)(-u-c)=N_c,\quad
(u-a)(-u-a)=N_a,\quad
(ac+du)(ac-du)=N_cN_a.
\tag{24}
\]
Equivalently \((u-c)(u+c)=-N_c\) and \((u-a)(u+a)=-N_a\). All products and valuations below use these identities.

**Lemma 4 (odd prime outside a shared divisor).** If \(p\) is an odd prime with \(p\nmid a,d\), then
\[
v_p(d^2-a^2)\le 2v_p(c).
\tag{25}
\]
Symmetrically if \(p\nmid c,d\), then \(v_p(d^2-c^2)\le2v_p(a)\).

**Proof.** Suppose \(n=v_p(N_c)>2w=2v_p(c)\). Then
\[
(u/c)^2=1-N_c/c^2\in 1+p\mathbb Z_p.
\]
Hensel's lemma supplies a square root \(u/c\equiv1\pmod p\) in \(\mathbb Q_p\); choose this embedding of \(\mathbb Q(u)\). Since \(p\ne2\), \(v_p(u+c)=w\), \(v_p(u-c)=n-w\), by their product in (24). Hence \(v_p(x)=n-2w>0\). Observation 1 forces \(v_p(y)=0\).

We have \(v_p(N_a)=0\): if \(w>0\), then \(p\mid c\), \(p\nmid d\) ensures this. If \(w=0\), both \(u\) and \(a\) are units and \(p\) is odd. Should \(p\mid N_a\), the two factors \(u-a,u+a\) have different valuations, since their difference \(2a\) is a unit, and one would have positive valuation; then \(v_p(y)\ne0\), a contradiction.

Both \(ac\) and \(du\) have valuation \(w\). Thus the two factors \(ac+du,ac-du\) have valuations at least \(w\), and at least one has valuation precisely \(w\) because their sum \(2ac\) has that valuation. By (24) their product has valuation \(n\). Consequently \(|v_p(z)|=n-2w=|v_p(x)|\), impossible by Observation 1. This proves (25). \(\square\)

For example if \(\gcd(c,d)=1\), every odd prime divisor of \(N_a\) divides neither \(c\) nor \(d\); Lemma 4 then says that the odd part of \(N_a\) divides \(a^2\). More generally the same conclusion holds if \(\gcd(c,d)\) is a power of 2 (including 1). We will use this exact divisibility, and the analogous statement for \(N_c\).

**Lemma 5 (odd prime shared with the long diagonal).** Let \(g=\gcd(a,d)\), \(A=a/g\), \(D=d/g\), so \(\gcd(A,D)=1\) and \(D>A\). If an odd prime \(p\mid g\), then with \(h=D-A\), \(m=v_p(g)\), we have
\[
p\mid h,\qquad 2Am=h v_p(h),\qquad g>D.
\tag{26}
\]
The corresponding statement holds after interchanging \(a,c\).

**Proof.** Since \(\gcd(a,c,d)=1\), \(p\nmid c\). We have \(u^2=c^2-N_c\) with \(p\mid N_c\); take the embedding \(u\equiv c\pmod p\) by Hensel. Put \(n=v_p(N_c)>0\). Then \(v_p(u+c)=0,\ v_p(u-c)=n\), so \(v_p(x)=n>0\). Since \(a\) is divisible by \(p\) while \(u\) is a unit, \(v_p(y)=0\).

If \(v_p(a)\ne v_p(d)\), the factors \(ac+du,ac-du\) have the same valuation \(\min(v_p(a),v_p(d))\), so \(v_p(z)=0\), contradicting (7). Thus \(v_p(a)=v_p(d)=m>0\), and \(A,D\) are both \(p\)-units. Write \(v_0=v_p(D^2-A^2)\), so \(n=2m+v_0\). After removing the common factor \(g\), the two factors in \(z\) become \(Ac\pm D u\). Their valuations equal those of \(A\pm D\): in fact \(Ac\pm Du=c(A\pm D)\pm D(u-c)\), where \(v_p(u-c)=n>v_0\) and \(v_p(A\pm D)\le v_0\). Since \(p\) is odd, at most one of \(A+D,A-D\) is divisible by \(p\). For a nonzero valuation of \(z\) opposite in sign to \(v_p(x)>0\), it must be \(A-D\) that is divisible by \(p\). Thus \(h=D-A\) has \(v_p(h)=v_0>0\) and \(v_p(z)=-v_0\). Applying (7) yields
\[
a(2m+v_0)=d v_0,\qquad 2Am=h v_0.
\]
This proves the first two assertions.

Since \(\gcd(A,h)=1\), the equation \(2Am=h v_0\) implies \(A\mid v_0\). Hence \(m\ge h/2\) and \(A\le v_0\le\log_p h\). As \(h\ge p\ge3\),
\[
D=A+h\le h+\log_3 h\le \tfrac43h
<3^{h/2}\le p^{h/2}\le p^m\le g .
\tag{27}
\]
For clarity, \(\log_3 h\le h/3\) for \(h\ge3\) follows by comparing the derivatives above equality at \(3\). The strict inequality \(4h/3<3^{h/2}\) holds at \(h=3\) and the ratio \(3^{h/2}/h\) is increasing for \(h\ge3\). This establishes \(g>D\). \(\square\)

**Corollary 6.** At most one of \(g_1=\gcd(a,d)\), \(g_2=\gcd(c,d)\) has an odd prime divisor.

**Proof.** We have \(\gcd(g_1,g_2)=1\) by (21). Write \(d=g_1D_1=g_2D_2\); then \(g_1\mid D_2\), \(g_2\mid D_1\). If both common divisors had an odd prime divisor, Lemma 5 would give \(g_1>D_1\ge g_2>D_2\ge g_1\), impossible. \(\square\)

By symmetry we may therefore assume henceforth that \(g_2=\gcd(c,d)\) is a power of 2. In particular Lemma 4 yields
\[
\operatorname{oddpart}(N_a)\mid a^2.
\tag{28}
\]
The remaining work is an exhaustive 2-adic analysis with this divisibility.

## 5. Integral slice: opposite parity and odd diagonal

The standard square criterion for an odd integer or unit \(t\in\mathbb Z_2^\times\) says that it is a square in \(\mathbb Q_2\) if \(t\equiv1\pmod8\). For recall, any odd square has this congruence; conversely successive lifting modulo \(2^k\), adjusting an odd candidate root by \(2^{k-1}\) to fix the next binary digit of its square for \(k\ge3\), yields a root in \(\mathbb Z_2\). Equivalently, the usual 2-adic version of Hensel's lemma applied at root candidate 1 gives the same criterion. For any such square root, one may choose its sign congruent to 1 modulo 4. Whenever we use a split place of the imaginary quadratic field, it is obtained by such a root of \(u^2\), and (22) is evaluated there.

If \(c,d\) have opposite parity, their common divisor \(g_2\), a power of 2, is 1. The number \(N_a=d^2-c^2\) is odd, so (28) would make \(N_a\mid a^2\), contrary to \(N_a=a^2+B>a^2\). Thus \(c,d\) have the same parity.

Suppose first \(c,d\) both odd, so \(g_2=1\). If \(a\) were odd as well, then \(u^2=a^2+c^2-d^2\equiv1\pmod8\). At a split 2-adic embedding \(u,a,c\) are odd. Of each pair \(u-c,u+c\) and \(u-a,u+a\), one factor has valuation 1 and the other at least 2, because the two sums/differences differ by twice an odd unit and their residues modulo 4 are 0 and 2 in some order. Consequently \(v_2(x)\ne0\) and \(v_2(y)\ne0\), violating Observation 1. Hence \(a\) is even. Put \(m=v_2(a)\ge1,\ n=v_2(N_a)\ge3\).

**Lemma 7.** In this case \(n\le2m+2\).

**Proof.** If \(n>2m+2\), use
\[
(u/a)^2=1-N_a/a^2\equiv1\pmod8.
\]
Choose the 2-adic root \(u/a\equiv1\pmod4\). Then \(v_2(u/a+1)=1\) and the product of \(u/a-1\) and \(u/a+1\) has valuation \(n-2m\). It follows that
\[
v_2(y)=n-2m-2>0.
\]
Here \(v_2(u)=m\ge1\) and \(c\) odd make \(v_2(x)=0\).

The two factors in \(z\), after dividing by \(2^m\), are \(a'c\pm d u'\) with \(a',c,d,u'\) odd, where \(a'=a/2^m,\ u'=u/2^m\). One has valuation 1 and the other at least 2, and their product has valuation \(n-2m\) by (24) since \(N_c=d^2-a^2\) is odd. Thus \(|v_2(z)|=n-2m-2=|v_2(y)|\), impossible by Observation 1. \(\square\)

Now (28) says \(\operatorname{oddpart}(N_a)\) divides the odd part of \(a^2\). Thus
\[
\frac{N_a}{a^2}=\frac{2^{n-2m}}{k_0},\quad k_0\in\mathbb Z_{>0}\text{ odd},\qquad
1<\frac{N_a}{a^2},\quad n-2m\le2 .
\]
The only possibilities are \(2,4,4/3\). In (23), \(N_a=a^2+b^2\), so these give respectively \(b^2/a^2=1,3,1/3\) and \(\gamma=\pi/4,\pi/6,\pi/3\). Since (4) is equivalent to (3) for integer length coefficients, Theorem A would force equal lengths \(a=b=c\). But \(d=\sqrt3\,a\) would not be rationally commensurable with \(a\), contradiction. This handles odd \(c,d\) completely.

## 6. The even-diagonal case: the shared power of 2

It remains that \(d,c\) are both even. Then \(a\) is odd by primitivity. Write
\[
g_2=2^m,\qquad m=\min(v_2(c),v_2(d))\ge1,\qquad
N_a=d^2-c^2,\quad n=v_2(N_a).
\tag{29}
\]

### 6.1 Unequal binary valuations of \(c,d\)

If \(v_2(c)\ne v_2(d)\), then \(n=2m\). For \(m\ge2\), \(u^2=a^2-N_a\equiv1\pmod8\). Choose the split embedding \(u/a\equiv1\pmod4\); as in Lemma 7,
\[
v_2(y)=n-2=2m-2>0.
\]
Since \(u\) is odd and \(c\) even, \(v_2(x)=0\). The two terms \(ac\) and \(du\) have unequal valuations \(v_2(c)\) and \(v_2(d)\); both factors \(ac\pm du\) have the same minimum valuation, giving \(v_2(z)=0\). This contradicts (7). Thus the only unequal case remaining is \(m=1,n=2\).

In that remaining case, (28) and oddness of \(a\) give \(N_a/a^2=4/k_0>1\) for a positive odd integer \(k_0\). Its only possibilities are \(4,4/3\), yielding the rational angle \(\gamma=\pi/6,\pi/3\). These are excluded as above by Theorem A. This handles unequal valuations completely, without assuming the 2-adic place splits in the \(m=1\) case.

### 6.2 Equal binary valuations of \(c,d\)

Now \(v_2(c)=v_2(d)=m\). Put \(C=c/2^m,\ D=d/2^m\), coprime odd positive integers with \(D>C\), and \(h=D-C\). Exactly one of \(v_2(D-C)\), \(v_2(D+C)\) is 1, and the other \(k\ge2\). Hence
\[
n=2m+v_2(D^2-C^2)=2m+k+1\ge5.
\tag{30}
\]
Again choose the split embedding \(u/a\equiv1\pmod4\), since \(u^2=a^2-N_a\equiv1\pmod8\). The valuation \(v_2(u-a)=n-1\), and
\[
v_2(y)=n-2=2m+k-1>0,\qquad v_2(x)=0.
\tag{31}
\]
For \(z\), remove the common factor \(2^m\) from \(ac\pm du\); the resulting factors are \(a C\pm D u\). We have
\[
a C\pm D u=a(C\pm D)\pm D(u-a).
\]
The second term has valuation \(n-1>k\), whereas the first has valuation \(v_2(C\pm D)\in\{1,k\}\). Consequently
\[
v_2(z)=v_2(C+D)-v_2(C-D).
\]
To cancel the positive valuation of \(y\) in (7), it must be \(C-D\) whose valuation is \(k\), so \(k=v_2(h)\ge2\) and \(v_2(z)=1-k\). Substitution of (31) into (7) yields
\[
C(2m+k-1)=D(k-1),
\qquad 2Cm=h(k-1).
\tag{32}
\]
Since \(\gcd(C,h)=1\), we conclude \(C\mid k-1\), \(C\le k-1\le\log_2 h-1\), and \(m\ge h/2\). Moreover \(4\mid h\).

If \(h\ge8\), then
\[
D=C+h\le h+\log_2 h-1<2^{h/2}\le2^m=g_2.
\tag{33}
\]
The strict inequality holds at \(8\), and the derivative of \(2^{h/2}\) is larger than that of \(h+\log_2 h-1\) for all \(h\ge8\): already at \(8\) its derivative is \(8\log2>5\), while the latter derivative is \(1+1/(h\log2)<2\), and the former increases. Thus (33) holds on the entire stated range.

Let \(g_1=\gcd(a,d)\); this is odd since \(a\) is odd. It cannot equal 1: otherwise \(N_c=d^2-a^2\) is odd and Lemma 4 would give \(N_c\mid c^2\), contrary to \(N_c=B+c^2>c^2\). Thus \(g_1\) has an odd prime divisor and Lemma 5 gives \(g_1>D_1=d/g_1\). By coprimality \(\gcd(g_1,g_2)=1\), \(g_2\mid D_1\) and \(g_1\mid D=d/g_2\). Now
\[
g_1>D_1\ge g_2>D\ge g_1
\]
contradicts (33). Hence no \(h\ge8\) is possible.

The only other positive multiple of 4 is \(h=4\). Then \(k=2,\ C\mid k-1=1\) imply \(C=1\), \(D=5\), and (32) gives \(m=2\), so
\[
(c,d)=(4,20).
\tag{34}
\]
As above \(g_1=\gcd(a,20)>1\) is odd, hence \(g_1=5\). Since \(a<20\), \(A=a/5\) is either 1 or 3 (positive and odd). Thus \(D_1=d/g_1=4\) and \(h_1=D_1-A\) is 3 or 1. But Lemma 5 applied to the odd prime \(p=5\mid g_1\) requires \(5\mid h_1\), contradiction. This exhausts the last case.

Combining Sections 4–6, no primitive integer triple can satisfy (4), and the initial gcd normalization removes primitivity. Finally, if positive real \(a,c,d\) are rationally commensurable, a positive common scaling makes them integers, leaves the angles unchanged, and preserves vanishing of (3) because multiplication by a nonzero real number in the first factor is an invertible \(\mathbb Q\)-linear map. For integer coefficients the tensor expression equals \(1\otimes[a\alpha+c\gamma+d\delta]\), which is zero exactly when (4) holds (apply any rational linear functional on \(\mathbb R\) taking value 1 at 1). Thus Theorem B holds in its full stated scope.

## 7. The rank-two length case: an off-circle multiple-root obstruction

The rank-one argument above handles commensurable \(a,c,d\), and Theorem A handles any rational nonright acute angle regardless of the rational length span. We now give an independent analytic lemma to exclude the last possible case: a two-dimensional rational span of \(a,c,d\) with all three angles irrational. The proof of the lemma is entirely elementary.

### 7.1 Analytic lemma

**Lemma 8 (no nonreal critical trigonometric solution).** Let \(p,q\) be nonzero real numbers with \(|p|+|q|>1\). There do not exist complex numbers \(A,C,D\) with \(\operatorname{Im}D\ne0\), and
\[
\operatorname{Im}A=-p\operatorname{Im}D,\qquad 
\operatorname{Im}C=-q\operatorname{Im}D,
\tag{35}
\]
such that simultaneously
\[
\cos D=\sin A\sin C,\qquad
\sin D=p\cos A\sin C+q\sin A\cos C .
\tag{36}
\]

**Proof.** If necessary, conjugate all three complex angles (the coefficients \(p,q\) are real) so that \(v=\operatorname{Im}D>0\). We can also reduce to \(p,q>0\): put \(\varepsilon_1=\operatorname{sgn}p,\ \varepsilon_2=\operatorname{sgn}q\), replace \(A,C\) by \(\varepsilon_1 A,\varepsilon_2 C\) and \(p,q\) by \(|p|,|q|\). Replace \(D\) by \(D+\pi\) if \(\varepsilon_1\varepsilon_2=-1\), and keep it otherwise. Both its sine and cosine are multiplied by \(\varepsilon_1\varepsilon_2\). The product on the right of the first identity in (36), and the whole right side of the second, change by exactly the same factor; (35) is preserved as well. Thus this is a valid reduction. Interchange \(A,p\) with \(C,q\), if necessary, so that \(p\ge q>0\). Define
\[
s=p+q>1,\qquad t=p-q\ge0,\qquad t<s.
\tag{37}
\]
Write \(A=a_0-ipv\), \(C=c_0-iqv\), \(D=d_0+iv\), with \(a_0,c_0,d_0\) real, and put \(U=a_0-c_0,\ V=a_0+c_0\). The first equality in (36) is equivalent to
\[
2\cos(d_0+iv)=\cos(U-itv)-\cos(V-isv).
\tag{38}
\]
The second equality in (36) states precisely that the two sides of (38) also have equal derivatives with respect to \(v\), evaluated at this value of \(v\) with the real phases \(a_0,c_0,d_0\) held fixed. Indeed \(d\cos D/dv=-i\sin D\) and \(d(\sin A\sin C)/dv=-i(p\cos A\sin C+q\sin A\cos C)\).

Introduce real coefficients
\[
a_1=\cos U,\quad b_1=-\cos V,\quad
a_2=-\sin U,\quad b_2=\sin V .
\]
Then
\[
a_1^2+a_2^2=b_1^2+b_2^2=1.
\tag{39}
\]
For \(v>0,\ \lambda\ge0\), define two functions and their \(v\)-derivatives:
\[
F_1(\lambda)=\frac{\cosh(\lambda v)}{\cosh v},\quad
F_2(\lambda)=\frac{\sinh(\lambda v)}{\sinh v},\qquad
G_j(\lambda)=\partial_v F_j(\lambda),\quad j=1,2.
\tag{40}
\]
The parameter \(v\) is fixed after taking the derivative; primes or \(\lambda\)-derivatives below mean differentiation with this \(v\) fixed. Taking real and imaginary parts of (38), dividing by \(\cosh v\) and by \(\sinh v\) respectively, and doing the same using the equality of derivatives, gives the four scalar equations
\[
\begin{aligned}
2\cos d_0&=a_1F_1(t)+b_1F_1(s),&0&=a_1G_1(t)+b_1G_1(s),\\
2\sin d_0&=a_2F_2(t)+b_2F_2(s),&0&=a_2G_2(t)+b_2G_2(s).
\end{aligned}
\tag{41}
\]
For example the imaginary part of the left in (38) is \(-2\sin d_0\sinh v\), while that of the right is \(\sin U\sinh(tv)-\sin V\sinh(sv)\), giving exactly the signs of \(a_2,b_2\).

We derive the needed monotonicities explicitly. For \(\lambda>0\),
\[
\begin{aligned}
G_1(\lambda)&=F_1(\lambda)(\lambda\tanh(\lambda v)-\tanh v),\\
G_2(\lambda)&=F_2(\lambda)(\lambda\coth(\lambda v)-\coth v).
\end{aligned}
\tag{42}
\]
The functions \(\lambda\tanh(\lambda v)\) and \(\lambda\coth(\lambda v)\) are strictly increasing for \(\lambda>0\); the first is immediate and the second follows since \(\sinh z\cosh z>z\) for \(z>0\), on differentiating \(z\coth z\). Also \(F_j(1)=1\), \(G_j(1)=0\), and each \(F_j\) is strictly increasing for \(\lambda>0\). Thus \(G_j(\lambda)>0\) for \(\lambda>1\), strictly increasing on \([1,\infty)\), and \(G_j(\lambda)<0\) for \(0<\lambda<1\). At \(\lambda=0\), \(F_1(0)=1/\cosh v<1,\ G_1(0)<0\), while \(F_2(0)=G_2(0)=0\).

If \(t\ge1\), then \(0\le G_j(t)<G_j(s)\) for \(j=1,2\). The zero equations in (41) give \(|b_j|\le |a_j|\), with strict inequality whenever \(a_j\ne0\). At least one \(a_j\ne0\) by (39), making \(\sum b_j^2<\sum a_j^2\), contrary to (39). This treats also \(t=1\).

It remains to consider \(0\le t<1<s\). We shall show a strict secant inequality
\[
\frac{G_j(t)}{F_j(t)-1}< \frac{G_j(s)}{F_j(s)-1},
\tag{43}
\]
for \(j=1\) throughout this range, and \(j=2\) for \(t>0\). To see it, first compute for \(\lambda>0\), using the mixed derivative in (40),
\[
\begin{aligned}
\frac{\partial_\lambda G_1(\lambda)}{\partial_\lambda F_1(\lambda)}
&=\frac1v+\lambda\coth(\lambda v)-\tanh v,\\
\frac{\partial_\lambda G_2(\lambda)}{\partial_\lambda F_2(\lambda)}
&=\frac1v+\lambda\tanh(\lambda v)-\coth v.
\end{aligned}
\tag{44}
\]
Indeed \(\partial_\lambda F_1=v\sinh(\lambda v)/\cosh v\), \(\partial_\lambda F_2=v\cosh(\lambda v)/\sinh v\), and logarithmic differentiation with respect to \(v\) gives (44). Both ratios in (44) are strictly increasing functions of \(\lambda>0\) by the same elementary hyperbolic inequalities. Since \(G_j(1)=0,\ F_j(1)=1\), the quotient on the left of (43) is the \(\partial_\lambda F_j\)-weighted mean of the ratio (44) over the interval \([t,1]\); the right quotient is the weighted mean over \([1,s]\). The weights are positive in the interiors of both intervals, even for \(t=0\) in the first function (the single endpoint has zero weight and the ratio in (44) has finite one-sided limit there). The strictly increasing ratio on these intervals proves (43).

For a given \(j\) in this case let \(R_j=-G_j(t)/G_j(s)>0\). Rearranging (43) gives
\[
F_j(t)+R_j F_j(s)<1+R_j .
\tag{45}
\]
Indeed both \(F_j(t)-1\) and \(G_j(t)\) are negative, and both \(F_j(s)-1\) and \(G_j(s)\) are positive. The zero equations in (41) state \(b_j=R_j a_j\); thus
\[
|a_jF_j(t)+b_jF_j(s)|< |a_j|+|b_j|
\tag{46}
\]
whenever \(a_j\ne0\), and both sides are zero if \(a_j=0\). In the remaining sine endpoint \(t=0,\ j=2\), the functions \(F_2(0),G_2(0)\) are zero and \(G_2(s)>0\). Hence \(b_2=0\) and the left of (46) is zero; we still have the weak inequality, strict whenever \(a_2\ne0\).

Combining (41), (46), and (39), at least one coordinate inequality is strict. All quantities compared are nonnegative, so squaring and summing yields
\[
4=(2\cos d_0)^2+(2\sin d_0)^2
<(|a_1|+|b_1|)^2+(|a_2|+|b_2|)^2
\le (\sqrt{a_1^2+a_2^2}+\sqrt{b_1^2+b_2^2})^2=4.
\]
The final inequality is the Euclidean triangle inequality, giving the contradiction. The proof covers every \(t\ge0\) and all signs of \(p,q\). \(\square\)

The strict inequality (45) is the key: it compares separately the two hyperbolic growth rates in a critical three-cosine identity. It rules out a nonreal repeated solution in exactly the frequency range \(s>1\). There is no appeal to a numerical root search or to a general assertion about multiple roots of lacunary polynomials.

### 7.2 Algebraic unit and length-span reduction

We now prove Theorem C. Assume \(D(T)=0\). If \(a,c,d\) have rational span of dimension three, applying rational linear functionals to the first factor in (3) forces \([\alpha]=[\gamma]=[\delta]=0\); the rational-angle classification in Section 3.3 gives equal steps. Dimension one was excluded by Theorem B. Thus the only remaining case is dimension two. If any acute angle is rational we already have the answer by Theorem A, so suppose all three angle classes are nonzero.

If \(a,c\) are rationally proportional, then \(d\) is independent of their span, and the vanishing (3) forces \([\delta]=0\), contradiction. Hence \(a,c\) are rationally independent and there are unique rationals \(p,q\) such that
\[
d=p a+q c,\qquad
[\alpha]+p[\delta]=0,\qquad
[\gamma]+q[\delta]=0.
\tag{47}
\]
Both \(p,q\ne0\), since a zero coefficient would make one of the two outer angle classes zero. From \(d>\max(a,c)>0\) it follows that
\[
|p|+|q|>1:
\]
otherwise \(p a+q c\le |p|a+|q|c\le\max(a,c)\). These are exactly the hypotheses on \(p,q\) in Lemma 8.

Choose a positive integer \(L\) such that \(P=pL,\ Q=qL\) are nonzero integers. Define
\[
\theta=e^{i\delta/L},\qquad
e^{i\alpha}=\eta\,\theta^{-P},\qquad
e^{i\gamma}=\xi\,\theta^{-Q},
\tag{48}
\]
where \(\eta,\xi\) are roots of unity by (47). The identity
\[
2\cos\delta=\cos(\alpha-\gamma)-\cos(\alpha+\gamma)
\tag{49}
\]
gives a Laurent polynomial equation for \(\theta\). More explicitly, writing \(X=\theta\), it is
\[
2(X^L+X^{-L})
=\eta\xi^{-1}X^{-P+Q}+\eta^{-1}\xi X^{P-Q}
-\eta\xi X^{-P-Q}-\eta^{-1}\xi^{-1}X^{P+Q}.
\tag{50}
\]
Its unique highest and lowest exponents are \(M=|P|+|Q|\) and \(-M\), since \(P,Q\ne0\) and \(M>L\). Thus multiplying by \(X^M\) and bringing all terms to one side gives a polynomial with coefficients in the cyclotomic integers, nonzero leading and constant coefficients both roots of unity up to sign. Dividing by its leading coefficient makes the polynomial monic with algebraic integer coefficients; reversing the polynomial and dividing by the original constant coefficient likewise makes a monic polynomial satisfied by \(X^{-1}\). By transitivity of integrality, \(\theta,\theta^{-1}\) are algebraic integers. In particular \(\theta\) is an algebraic unit. This uses no assumption that the exponents of smaller magnitude are distinct.

Furthermore the second identity
\[
\sin\delta=p\cos\alpha\sin\gamma+q\sin\alpha\cos\gamma
\tag{51}
\]
holds at the original real angles. In fact the same geometry as in (15) gives
\[
\frac ad=\frac{\cos\alpha\sin\gamma}{\sin\delta},
\qquad \frac cd=\frac{\sin\alpha\cos\gamma}{\sin\delta}.
\]
Equation (51) follows by combining these identities with \(d=p a+q c\). Both (49), equivalently \(\cos\delta=\sin\alpha\sin\gamma\), and (51) are identities of the exponentials in (48) with rational Laurent coefficients after the denominators \(2\) and \(2i\) are cleared. For the product of two sines the factor \(i^2=-1\); in (51) each term contains exactly one sine, so a single \(i\) is cleared throughout. Consequently these identities persist under every complex embedding of a number field containing \(\theta,\eta,\xi\); no choice of image of \(i\) changes either identity.

Suppose some complex conjugate \(\theta'\) has \(|\theta'|\ne1\), with the corresponding images \(\eta',\xi'\) of the root phases. Choose a complex logarithmic angle \(\tau\) for which \(e^{i\tau}=\theta'\). Let \(A_0,C_0\) be real arguments of \(\eta',\xi'\), which are on the unit circle. Define
\[
\widetilde D=L\tau,\qquad
\widetilde A=A_0-P\tau,\qquad
\widetilde C=C_0-Q\tau .
\tag{52}
\]
Then their exponentials are precisely the conjugate exponentials in (48). Hence they satisfy both identities in (36), by (49) and (51). Also
\(\operatorname{Im}\widetilde D\ne0\),
\(\operatorname{Im}\widetilde A=-p\operatorname{Im}\widetilde D\), and
\(\operatorname{Im}\widetilde C=-q\operatorname{Im}\widetilde D\).
Lemma 8 gives a contradiction. Therefore every complex conjugate of \(\theta\) has absolute value one (an embedding of \(\mathbb Q(\theta)\) extends to the field containing \(\eta,\xi\)). Since \(\theta\) is an algebraic unit, Kronecker's theorem makes it a root of unity. Equation (48) then shows that all three angles are rational multiples of \(\pi\), contrary to the assumed all-irrational case.

This exhausts all rational length-span ranks: every zero-Dehn orthoscheme has rational angles and hence equal steps. Conversely, \(a=b=c\) gives \((\alpha,\gamma,\delta)=(\pi/4,\pi/4,\pi/3)\), so (3) vanishes. Dehn–Sydler gives the equivalence with scissors congruence to a cube of equal volume. Theorem C is proved.

## 8. Conclusions and precise scope

The historical collection's entire integer-edge Question 2.2 is answered negatively, including arbitrary common prime factors and the possibility that \(b\) is irrational. Its unrestricted Question 2.1 is also answered: up to overall scaling, the equal-step orthoscheme is the only positive real rectangular 3-orthoscheme with vanishing Dehn invariant, equivalently the only one that can be dissected into a cube of its own volume.

The proof combines three complementary mechanisms. In rank one, the prime-cancellation analysis shows that a shared gcd is too large to coexist with another such divisor, leaving rational-angle cases and one elementary binary exception. For a rational nonright acute angle, algebraic integrality and unit-circle conjugate control force all angles rational; the finite-place exceptional root order is also exhausted. For the remaining rank two, the derivative identity dictated by the single rational length relation and the analytic Lemma 8 prevent every non-unit-modulus algebraic conjugate of the Laurent root. This step does not depend on either a classification of all irrational tetrahedra or a general repeated-root theorem for sparse polynomials.

This is a result about the positive real rectangular **3-orthoscheme** in (1), not a classification of all zero-Dehn tetrahedra, arbitrary higher-dimensional orthoschemes, or tilings. It uses the classical Dehn–Sydler theorem and the known rational-angle classification as stated; those earlier results and the known special-angle cases are credited. The two precise questions are the modern historical collection's formulation, motivated by Liu Hui's original bienao analysis.

## 9. Sources and attribution

* Liu Hui, commentary (263 CE) to *The Nine Chapters on the Mathematical Art*, Chapter 5 problems 15–16. The collection cited below provides the historical primary excerpts and identifies the bienao.
* F. Alderliefste, *Forgotten open questions*, Hexagon 2612.07480 (December 2026), [Question 2, printed pp. 5–6](https://hexagonmath.org/pdf/2612.07480v1#page=6). The unrestricted question and integer-edge question are exactly Questions 2.1 and 2.2, respectively. The collection reports a finite search and mentions the shared-prime cancellation obstacle; the present proof is not a finite-search claim.
* M. Dehn, *Über den Rauminhalt* (1901), Math. Ann. 55, 465–478; J.-P. Sydler, *Conditions nécessaires et suffisantes pour l'équivalence des polyèdres de l'espace euclidien à trois dimensions* (1965), Comment. Math. Helv. 40, 43–80. The classical volume and Dehn-invariant classification is used.
* K. S. Kedlaya, A. Kolpakov, B. Poonen and M. Rubinstein, *Space vectors forming rational angles*, [arXiv:2011.14232v1, Theorem 1.8 and Table 3](https://arxiv.org/pdf/2011.14232#page=3). Their rational-angle classification directly supplies Section 3.3.
* G. Duval, *Some symmetric pyramids with trivial Dehn invariant*, [arXiv:2207.01486v2](https://arxiv.org/abs/2207.01486), Theorem 1. The source collection uses this earlier theorem for the special angle slices \(\alpha=\pi/4,\pi/3,\pi/6\). We do not claim these special cases as new.
* A. A. Chentouf and Y. Sun, *Dehn invariant zero tetrahedra*, [arXiv:2312.01282](https://arxiv.org/abs/2312.01282). Their use of prime-ideal valuations for angle relations and their study of the general zero-Dehn problem are important antecedents. The present argument handles the specific integer cancellation mechanism, rational-acute-angle boundary, and the last rank-two case through Lemma 8.
* The elementary cyclotomic valuation formula (10) and Kronecker's theorem on algebraic integers with unit-circle conjugates are classical.

## 10. Audit and source scope

Independent mathematical reconstructions checked the rational-angle unit argument, every odd-prime and binary case in the integer-edge problem, the real-variable hyperbolic secant inequality in Lemma 8 (including both endpoint cases), and the rank-two Laurent algebraic-unit and conjugate reduction. Direct inspection of Kedlaya–Kolpakov–Poonen–Rubinstein's Theorem 1.8 and Table 3 confirms the rational-angle entry used in Section 3.3. Current-literature, repository, and public research-registry checks located the known special-angle and rational-angle results, but no exact preceding classification of arbitrary positive real 3-orthoschemes with zero Dehn invariant. The modern problem formulation is explicitly distinguished from Liu Hui's original account; this is not an exhaustive priority claim.
