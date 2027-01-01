# Exact classification of analytic subtractors in the Marletta dense-pole problem

## Abstract

Suppose meromorphic functions \(m_j\) have strictly positive imaginary part in the upper half-plane and strictly negative imaginary part in the lower half-plane, and their real poles become dense in count in every subinterval of a real interval \(I\). We classify precisely the fixed functions \(g\), holomorphic near \(I\), for which every such sequence necessarily has diverging numbers of zeros of \(m_j-g\) in every complex neighborhood of every nondegenerate subinterval. The only exceptions are non-real boundary germs of globally defined strict Herglotz functions, or their conjugate-reflected germs. In particular, a locally positive imaginary part is insufficient for an exception: global Herglotz extendibility is necessary. The necessity proof uses a zero-free smaller disk selected from any bounded-zero subsequence, reflection, a positive Poisson difference kernel and controlled winding of a unimodular quotient across real poles. The converse uses finite rational-inner Schur truncations with an interpolation point outside the designated neighborhood; these converge to the prescribed Herglotz extension while avoiding all equality points in the neighborhood and retaining diverging pole counts. This is a classification of the universal zero-divergence property, not a first negative answer to Marletta's original question: an explicit free-Jacobi counterexample was already given by He [2]. We do not classify the separate pole-zero discrepancy question.

## 1. Setting and theorem

Let \(\mathbb H=\{z:\operatorname{Im}z>0\}\). A strict Herglotz function is analytic on \(\mathbb H\) with positive imaginary part there. Call \(m\) a meromorphic Nevanlinna function if it is meromorphic on \(\mathbb C\) and
\[
\operatorname{Im}m(z)>0\quad(z\in\mathbb H),\qquad
\operatorname{Im}m(z)<0\quad(z\in-\mathbb H).
\]
These are the hypotheses of the Marletta problem [1]. We work with a connected open real interval \(I\), possibly unbounded; endpoints of a nondegenerate interval do not affect any conclusion about subintervals in its interior. Let \(g\) be holomorphic on an open neighborhood \(O\) of \(I\).

For a nondegenerate compact interval \(J\subset I\) and an open neighborhood \(U\subset O\) of \(J\), denote the number of distinct zeros of \(m-g\) in \(U\) by \(Z_U(m-g)\), allowing infinity. The result also holds with zeros counted with multiplicity. Pole counts below count distinct poles; they are in fact simple. Say that \(g\) has the universal divergence property if for every sequence of meromorphic Nevanlinna functions satisfying
\[
\lim_{j\to\infty}\#\{p\in K:p\text{ is a pole of }m_j\}=\infty
\tag{1}
\]
for every nondegenerate compact \(K\subset I\), and every \(J,U\) as above, one has
\[
\lim_{j\to\infty} Z_U(m_j-g)=\infty.
\tag{2}
\]
Using arbitrary nondegenerate subintervals instead of compact ones makes no difference.

Shrink \(O\) to a symmetric open tubular neighborhood \(O_0\) of \(I\) of the form \(\bigcup_{x\in I}D(x,r_x)\), with each disk contained in \(O\cap\overline O\) (here \(\overline O\) denotes reflection across the real axis). Its upper and lower half-plane intersections are connected: any overlapping disks centered on the real line have overlapping upper half-disks, and the real centers fill the interval, which is connected. Write
\[
g^\#(z)=\overline{g(\overline z)}.
\]
A germ of \(g\) extends globally to a strict Herglotz function if there is analytic \(h:\mathbb H\to\mathbb H\) equal to \(g\) on \(O_0\cap\mathbb H\). This is independent of the choice of the smaller tubular neighborhood, by holomorphic uniqueness. Equivalently, it suffices that \(h=g\) on any nonempty relatively open upper half-disk centered on \(I\), contained in the tube: analytic continuation on the connected tube enforces all other equalities.

**Theorem 1 (universal subtractor classification).** The following conditions are equivalent.

1. The universal divergence property (2) fails.
2. \(\operatorname{Im}g|_I\) is not identically zero, and at least one of the germs \(g,g^\#\) extends globally to a strict Herglotz function.

More precisely, if (2) fails for a particular sequence and neighborhood, some subsequence of the upper half-plane restrictions of \(m_j\) converges locally uniformly to the corresponding global extension. Conversely, if condition 2 holds, then every subinterval on which the boundary imaginary part is strictly of the corresponding sign has a smaller complex neighborhood on which one can arrange *no zeros at all*, by a sequence of rational meromorphic Nevanlinna functions satisfying (1).

In particular, real-valued subtractors, and subtractors whose boundary imaginary part changes sign on \(I\), always satisfy (2). Non-real analytic subtractors with strictly one-signed imaginary part on \(I\) may or may not satisfy (2); the last alternative is decided exactly by global Herglotz extendibility.

The theorem classifies universal behavior over sequences, not the exact zero distribution of any one arbitrary sequence. It does not assert a pole-zero discrepancy bound.

## 2. Elementary meromorphic and reflection facts

A meromorphic Nevanlinna function cannot have a pole in either open half-plane: in every punctured disk around a pole its imaginary part would take both signs, as follows from its leading Laurent term. At every real non-pole point its value is real by continuity and the opposite upper/lower sign conditions. The meromorphic functions \(m^\#\) and \(m\) agree on a real open interval and hence agree everywhere. Every pole is simple with negative real residue. Indeed, the real reflection gives a real leading Laurent coefficient, and the upper semicircle sign condition excludes every order \(\geq2\); for order one it forces the coefficient to be negative. Thus at a pole \(p\)
\[
m(z)=-a_p/(z-p)+O(1),\qquad a_p>0.
\tag{3}
\]
Consequently between consecutive real poles, \(m\) tends to \(-\infty\) at the left endpoint approached from the right, and to \(+\infty\) at the right endpoint approached from the left. If \(g\) is real on \(I\), continuity and the intermediate value theorem give a zero of \(m-g\) between each pair of consecutive poles in \(J\). From (1), (2) follows immediately. This also handles real constant subtractors.

Assume henceforth that \(\operatorname{Im}g|_I\) is not identically zero. It is real analytic on the connected interval, so its zeros are isolated in \(I\).

## 3. A bounded-zero subsequence forces global extension

Suppose that (2) fails. Pass to a subsequence with at most \(N<\infty\) distinct zeros of \(m_j-g\) in \(U\). Choose a point strictly inside \(J\) where the imaginary part of \(g\) is nonzero, and a closed disk centered there, contained in \(U\cap O_0\), with real diameter strictly inside \(J\) and throughout which the imaginary part is of one strict sign. In the negative-sign case reflect \(U\) and replace \(g\) by \(g^\#\): by \(m^\#=m\), reflected zeros have the same counts. Thus it suffices to consider a disk on which \(\operatorname{Im}g\geq c>0\).

There are at most \(N\) distinct zeros in this closed disk for each \(j\). By taking a further subsequence, first make their number constant, then enumerate them and make each enumerated point converge in the closed disk. (If no zeros occur, this step is vacuous.) Choose a smaller closed disk centered on the real diameter, avoiding all of their finitely many limit locations, and with closure inside the original disk. For every sufficiently large \(j\), this smaller disk, say \(D\), contains no zeros. This argument works regardless of multiplicities. We use a slightly smaller concentric open disk whenever necessary to leave a positive margin.

By the Cayley transform
\[
M_j(z)=\frac{m_j(z)-i}{m_j(z)+i}
\tag{4}
\]
and Montel's theorem, pass to another subsequence converging locally uniformly in \(\mathbb H\) to an analytic function \(M\), with \(|M|\leq1\). If \(M\equiv1\), then \(m_j\to\infty\) locally in the spherical sense (and \(|m_j|\to\infty\) uniformly on compact subsets). Otherwise \(M\) never takes the value 1 and
\[
h=i(1+M)/(1-M)
\]
is the ordinary locally uniform limit of \(m_j\), either a real constant (when \(M\) is a unimodular constant) or a strict Herglotz function. A non-unimodular constant gives a strict Herglotz function as well.

If \(h=g\) on \(D\cap\mathbb H\), then \(\operatorname{Im}h>0\) there, so \(h\) is strict globally and is the required extension. We will show that every other case contradicts (1).

Define
\[
F_j(z)=\frac{m_j(z)-g(z)}{m_j(z)-g^\#(z)}.
\tag{5}
\]
Throughout the disk, \(\operatorname{Im}g\geq c>0\) and \(\operatorname{Im}g^\#\leq-c\). The denominator of (5) has no zeros in the upper half-disk, and the numerator has no zeros there by construction. On the real diameter, both numerator and denominator are nonzero outside real poles; at each pole their ratio extends holomorphically with value 1. On the lower half-disk use the identity
\[
F_j(\overline z)=1/\overline{F_j(z)}
\tag{6}
\]
to see that the upper holomorphic zero-free ratio extends as a holomorphic zero-free function throughout \(D\). This identity follows directly from conjugating \(m_j,g,g^\#\); in particular it is also valid at removable real poles. On the upper half-disk
\[
|F_j(z)|\leq 1+\frac{|g^\#(z)-g(z)|}{|m_j(z)-g^\#(z)|}
\leq 1+\frac{\sup_D |g^\#-g|}{c}=:C_0.
\tag{7}
\]
The supremum can be taken over the closed smaller disk, so it is finite.

If \(M\equiv1\), then \(F_j\to1\) uniformly on compact upper subsets. In the finite-limit case, \(F_j\to(h-g)/(h-g^\#)\) locally uniformly there because \(\operatorname{Im}h\geq0\). By assumption this limit is not identically zero. Thus, on any fixed sufficiently small vertical segment directly above the center of the disk, there is a point \(z_*\) where the limit is nonzero. At this point \(\log|F_j(z_*)|\) has a uniform lower bound.

We next prove that the arguments on the real diameter have uniformly controlled derivatives. This step is independent of high multiplicities of zeros or poles elsewhere.

### Lemma 2 (half-disk phase control)

Let \(F_j\) be holomorphic and zero-free on a disk \(D(x_0,R)\) centered at a real \(x_0\), satisfying (6), (7) on its upper half, and suppose that for some \(z_*=x_0+it\), \(0<t<R\), the values \(\log|F_j(z_*)|\) are uniformly bounded below. Then on a smaller closed real subinterval containing \(x_0\) there is a uniform bound on the derivative of a continuous phase lift of \(F_j\).

**Proof.** Translate \(x_0\) to zero. Set \(u_j=\log|F_j|\). This is harmonic on the disk, odd under reflection about the real line, and bounded above on the upper half by \(C=\log C_0\). Choose a radius \(r\in(t,R)\). On the full circle of radius \(r\), the Poisson formula, paired with odd reflection, gives
\[
u_j(it)=\frac1{2\pi}\int_0^\pi
u_j(re^{i\theta})\,K_t(\theta)\,d\theta,
\quad
K_t(\theta)=
\frac{4rt(r^2-t^2)\sin\theta}
{(r^2+t^2)^2-4r^2t^2\sin^2\theta}.
\tag{8}
\]
The kernel is positive on \((0,\pi)\) and bounded above and below by positive constants times \(\sin\theta\). Since \(u_j\leq C\) there, apply (8) to \(C-u_j\) as an integral expression: its weighted integral is bounded uniformly by the fixed integral of \(C K_t\) minus \(2\pi u_j(it)\). Hence
\[
\sup_j\int_0^\pi |u_j(re^{i\theta})|\sin\theta\,d\theta<\infty.
\tag{9}
\]
For a real \(x\) with \(|x|\leq r/2\), differentiate the paired Poisson expression for \(u_j(x+iy)\) at \(y=0\). The derivative of the paired kernel equals
\[
\frac{4r(r^2-x^2)\sin\theta}{|re^{i\theta}-x|^4},
\tag{10}
\]
whose absolute value is bounded there by a constant times \(\sin\theta\), uniformly in \(x\). Differentiation is justified for each \(j\) by the smooth interior kernel and continuous boundary values. Equation (9) then bounds \(\partial_y u_j(x)\) uniformly. Since the disk is simply connected and \(F_j\) nowhere zero, it has a holomorphic logarithm there. The derivative of its imaginary part along the real line equals \(-\partial_y u_j\) by the Cauchy-Riemann equations. That imaginary part is the continuous phase lift. This proves the lemma. \(\square\)

Apply the lemma to (5). Every pole \(p\) of \(m_j\) in the resulting smaller real interval has the expansion
\[
F_j(z)=1+\frac{2i\operatorname{Im} g(p)}{a_p}(z-p)+O((z-p)^2),
\tag{11}
\]
as follows from (3) and \(F_j=1+(g^\#-g)/(m_j-g^\#)\). Thus at each such pole the phase lift crosses an integral multiple of \(2\pi\) with strictly positive derivative. Conversely, \(F_j(x)=1\) at a real \(x\) in this interval can only occur at a pole: for finite \(m_j(x)\), it would imply \(g(x)=g^\#(x)\), contrary to the strict sign condition.

Fix an even smaller nondegenerate closed real interval strictly interior to that of Lemma 2. Consecutive pole locations in this interval correspond to strictly increasing integral phase levels, necessarily separated by \(2\pi\). To see this, between consecutive locations no integral level can occur, and both endpoint crossings are upward. The continuous lift just to the right of the first location lies in the open interval between that level and the next; just to the left of the second it lies in the interval between the previous level and its own. These must coincide. The uniform derivative bound therefore bounds the total number of poles uniformly (including the possible endpoints). This contradicts (1).

We have proved the necessity in Theorem 1 and the asserted subsequential strengthening. The conclusion agrees with \(g\) or \(g^\#\) on the whole appropriate upper tube by holomorphic uniqueness. It follows from continuity that the corresponding boundary imaginary part is nonnegative on \(I\). In particular the theorem cannot produce a global extension for a sign-changing subtractor.

## 4. Rational counterexamples for every exceptional germ

Assume first that \(g\) is the germ of a global strict Herglotz extension \(h\) and that \(\operatorname{Im}g|_I\) is not identically zero. By continuity \(\operatorname{Im}g(x)\geq0\) on \(I\); real analyticity implies its zero set is discrete. Choose a nondegenerate compact subinterval \(J\) in the strict positivity region and a sufficiently small bounded symmetric open neighborhood \(U\subset O_0\) of \(J\) with \(\operatorname{Im}g>0\) throughout. Choose a point \(\eta\in\mathbb H\setminus\overline U\). The map
\[
w=w(z)=\frac{z-\eta}{z-\overline\eta}
\]
sends \(\mathbb H\) biholomorphically onto the unit disk, taking \(\eta\) to 0. Define the Schur function
\[
G(w(z))=\frac{h(z)-i}{h(z)+i}.
\tag{12}
\]
It is strictly inside the unit disk at all interior points. It is not a finite rational-inner function: on the real interval \(J\) its analytic continuation has modulus strictly less than 1, which a finite rational-inner function cannot have on a boundary arc.

We recall the elementary Schur iteration (a classical algorithm, not a new approximation theorem; see [3]):
\[
G_0=G,\qquad
\alpha_k=G_k(0),\qquad
G_{k+1}(w)=\frac{G_k(w)-\alpha_k}{w(1-\overline{\alpha_k}G_k(w))}.
\tag{13}
\]
By the disk automorphism and Schwarz lemma the quotient extends holomorphically at 0 and has modulus at most 1 in the disk. At every stage it actually has modulus strictly less than 1 in the disk, including the possibility that it is a constant of modulus less than 1. Indeed any stage with modulus 1 somewhere is a constant unimodular function by the maximum principle, and backward reconstruction would make \(G\) rational inner, contrary to the boundary arc. Thus all \(|\alpha_k|<1\).

For \(n\geq1\) truncate by setting \(\widetilde G^{(n)}_n=1\) and successively defining for \(k=n-1,\ldots,0\)
\[
\widetilde G^{(n)}_k(w)
=\frac{\alpha_k+w\widetilde G^{(n)}_{k+1}(w)}
{1+\overline{\alpha_k}w\widetilde G^{(n)}_{k+1}(w)}.
\tag{14}
\]
This is a finite rational-inner truncation: each recursion preserves rationality, maps strictly inside the disk at interior points and maps the unit circle to itself. Denominators on the circle are nonzero since \(|\alpha_k|<1\); inductively the truncations are holomorphic on a neighborhood of the closed disk. Denote \(\widetilde G^{(n)}_0=B_n\).

Two additional properties are essential. First \(B_n(w)=G(w)\) at an interior point \(w\neq0\) is impossible: each inverse recursion (14) is injective in the tail value at a fixed nonzero \(w\), so equality would propagate through \(n\) levels to \(1=G_n(w)\), impossible by strictness. Second \(B_n-G\) vanishes to order at least \(n\) at zero. At each backward recursion, subtraction of the two expressions multiplies the previous difference by \(w(1-|\alpha_k|^2)\) divided by the two nonvanishing denominator factors, adding one order of vanishing. Since \(|B_n-G|\leq2\) on the disk, the iterated Schwarz lemma gives
\[
|B_n(w)-G(w)|\leq2|w|^n.
\tag{15}
\]
This proves locally uniform convergence as well as exact exclusion of all interior equality points other than 0.

Set
\[
m_n(z)=i\frac{1+B_n(w(z))}{1-B_n(w(z))}.
\tag{16}
\]
This is a rational function, finite and strict Herglotz on \(\mathbb H\). On the real line wherever finite it is real because \(|B_n(w)|=1\) for \(|w|=1\). Rational reflection yields \(m_n^\#=m_n\), hence the lower sign is strictly negative and all finite poles are real. By (15), \(m_n\to h\) locally uniformly on \(\mathbb H\). If \(m_n(z)=g(z)\) in \(U\cap\mathbb H\), then \(h(z)=g(z)\) there and (12),(16) would imply \(B_n(w(z))=G(w(z))\), hence \(z=\eta\notin U\). On the real part of \(U\) the equality is impossible because \(g\) has positive imaginary part and \(m_n\) is real when finite; on the lower part it is impossible by the opposite signs. Thus
\[
Z_U(m_n-g)=0\quad\text{for every }n\geq1.
\tag{17}
\]

It remains to justify the dense-pole-count hypothesis. Local uniform convergence of strict Herglotz functions to a non-real analytic germ near an interval would intuitively require the approximating real poles to accumulate there, but we require the full *count divergence* on each interval, not just accumulation somewhere.

### Lemma 3 (non-real limit forces divergent pole counts)

Let \(m_n\) be rational meromorphic Nevanlinna functions converging locally uniformly in \(\mathbb H\) to a strict Herglotz \(h\), with \(h=g\) on the upper tube as above, and suppose \(\operatorname{Im}g|_I\) is not identically zero. Then (1) holds.

**Proof.** Each \(m_n\) has the rational partial fraction representation
\[
m_n(z)=a_n+b_n z+
\sum_{p}c_{n,p}\left(\frac1{p-z}-\frac p{1+p^2}\right),
\quad a_n\in\mathbb R,\quad b_n\geq0,\quad c_{n,p}>0.
\tag{18}
\]
All sums are finite. This follows from rational partial fractions and the simple negative residues of (3); the polynomial part has real coefficients and degree at most one by the upper sign for large \(z\) along different rays, with nonnegative linear coefficient. At \(z=i\), (18) yields
\[
|\!a_n\!|\leq C,\qquad b_n+\sum_p\frac{c_{n,p}}{1+p^2}\leq C,
\tag{19}
\]
since \(m_n(i)\) is bounded. The centered summand is \(c_{n,p}(1+pz)/((p-z)(1+p^2))\).

Suppose (1) fails for a compact interval \(K\subset I\). Along a subsequence, at most \(N\) poles occur in \(K\). Select finitely many limit locations of these poles as before, and choose a real interior point of \(K\) away from these limits and where \(\operatorname{Im}g>0\). Because the real zeros of \(\operatorname{Im}g\) are isolated, such a point exists. A sufficiently small closed disk centered there is at a uniformly positive distance from every pole for all sufficiently large \(n\) in the subsequence, including the poles outside \(K\). On that disk the ratios \((1+pz)/(p-z)\) are bounded uniformly over real \(p\): for bounded \(p\) use the positive distance and for large \(|p|\) divide numerator and denominator by \(p\). Equations (18),(19) thus give uniform holomorphic bounds on the disk. Montel yields a further subsequential holomorphic limit in its interior, with real values on the real diameter by reflection. On the upper half-disk this limit equals \(h=g\), so holomorphic uniqueness forces agreement everywhere in the disk and hence real values of \(g\) along the diameter. This contradicts \(\operatorname{Im}g>0\). The lemma follows. \(\square\)

Combining (17) with Lemma 3 proves the converse. If \(g^\#\), rather than \(g\), extends globally, use the positive-sign construction with \(g^\#\) and a symmetric \(U\), then reflect the equalities. Because \(m_n^\#=m_n\), the same sequence excludes zeros of \(m_n-g\). This completes Theorem 1.

## 5. Consequences, examples and scope

The theorem gives a global analytic obstruction not visible from the sign of the subtractor on \(I\) alone.

* If \(g\equiv i\), its strict Herglotz extension is constant \(i\). Equations (13),(14) give \(G=0\), \(B_n(w)=w^n\) and the rational examples (16). All solutions of \(m_n(z)=i\) occur at the chosen interpolation point \(\eta\), with order \(n\), while the real poles are the inverse images of the \(n\)-th roots of unity, omitting a possible point at infinity. Their count diverges on every nondegenerate real interval. This concrete instance exhibits why counts of distinct zeros cannot automatically be replaced by multiplicity bounds in the necessity argument.
* If \(g(z)=i+z^2\) on \(I=\mathbb R\), then \(\operatorname{Im}g=1\) on \(I\) but \(g\) is not a strict Herglotz function on \(\mathbb H\): for \(z=x+iy\), the imaginary part is \(1+2xy\), negative for sufficiently negative \(x\) at fixed positive \(y\). Any purported extension agrees with the entire polynomial by identity on \(\mathbb H\). Its reflected germ has boundary imaginary part \(-1\), excluding a positive extension. Thus this strictly positive-imaginary subtractor nevertheless has universal divergence.
* He [2] used the free finite Jacobi Weyl functions and the fixed-point subtractor \(g(z)=(-z+i\sqrt{4-z^2})/2\) near an interior portion of the free Jacobi band. This germ is the boundary branch of the global free half-line Herglotz Weyl function. Theorem 1 places that previously established negative example in the complete exceptional class. It is not the first counterexample to the AIM question.

No extension criterion on arbitrary disconnected neighborhoods is required: the classification concerns the germ along the connected real interval. Extraneous components of a chosen complex neighborhood do not change necessity, and the counterexamples only require a small neighborhood of a real subinterval. An extension on \(g\)'s entire original \(O\) is not assumed; only equality on the upper tube germ is needed.

The argument does not assert quantitative uniform rates of zero divergence for the nonexceptional subtractors. Nor does it bound the difference between counts of zeros and poles, the other question in [1]. Both unrestricted original negative statements were already treated by He [2].

## References

[1] M. Marletta, *Zeros and poles of Nevanlinna functions*, problem sheet from the 2015 AIM workshop on open problems in spectral theory, https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-22/2015-22_AIM_Marletta.pdf (p. 1, questions (i) and (ii)).

[2] Z. He, *Dense Nevanlinna poles without nearby zeros after subtraction*, WRS-P001932, v1, explicit free-Jacobi counterexample to Marletta's dense-pole questions, https://worldresearchstate.com/research/papers/WRS-P001932/v/1/paper.pdf . The negative answer to the original questions, including the zero-free neighborhood, is credited to this prior. The present result is the exact universal-subtractor classification.

[3] J. W. Helton and M. Putinar, *Positive polynomials in scalar and matrix variables, the spectral theorem and optimization*, Schur algorithm discussion, https://aimath.org/WWN/freeanalysis/putinar.pdf . The classical Schur recursion is reproduced directly in (13)–(15); no novelty is claimed for the recursion or ordinary rational-inner approximation.

## Scope and review

Current direct primary and title searches identify Marletta's original problem and the explicit He counterexample, together with classical Schur and Herglotz theory, rather than the universal analytic-subtractor classification. Independent mathematical cold reviews reconstructed the full necessity and converse (including bounded distinct zeros, Poisson phase control, rational-inner equality exclusion and dense-pole proof). The final scoped prior check of the 14,045 WRS and 5,289 AIRR records, the current literature, and the normalized repository tree at the 000dfd51 snapshot found no exact classification antecedent beyond the original negative example explicitly credited in [2]. These checks establish the stated scope, not an unsupported claim of first negative answer to Marletta.

