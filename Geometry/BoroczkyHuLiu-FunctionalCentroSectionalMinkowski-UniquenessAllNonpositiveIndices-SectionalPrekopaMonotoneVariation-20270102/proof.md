# Uniqueness for the functional centro-sectional Minkowski problem at every nonpositive index

January 2, 2027. A companion to Károly J. Böröczky, Jinrong Hu and Jiaqian Liu, *Centro-sectional measures for log-concave functions*, arXiv:2609.18553v1 (16 September 2026). Their Theorem 1.3 characterizes existence for the even functional centro-sectional Minkowski problem, for every real index. Here we establish uniqueness for every negative index and exact uniqueness up to scalar amplitude at the logarithmic index. There is no smoothness, compact-support or strictly positive density assumption. A sectional Prékopa–Leindler inequality gives the relevant concavity of a log-normalized functional. The proof extends their compact-test first variation to arbitrary integrable log-concave test functions by monotone approximation; this is essential to handling noncompact supports. Their exact measures and compact-test variation theorem are used with attribution. We also treat nonsymmetric functions with a unique maximum at the origin, and arbitrary functions attaining a global maximum at the origin when \(m=1\).

## 1. Statement and notation

Let \(n\ge2,\ 1\le m<n\), and equip \(G(n,m)\) with Haar probability measure. A function \(f=e^{-\varphi}:\mathbb R^n\to[0,\infty)\) is taken to be upper semicontinuous, log-concave, with positive finite integral and with the origin in the interior of \(D_f=\{f>0\}\). The potential \(\varphi\) is a proper lower semicontinuous convex function, allowed the value \(+\infty\). Let
\[
 S_f(E)=\int_E f(x)\,d\mathcal H^m(x),\qquad E\in G(n,m).
\]
Every such section integral is strictly positive, finite, and continuous as a function of \(E\). These facts follow also from Böröczky–Hu–Liu Lemma 4.3; an integrable full-dimensional log-concave function has an exponential upper envelope, and is positive and continuous on the interior of its domain. In particular \(S_f\) is bounded above and below by positive constants. Write
\[
 \Psi_q(f)=\int_{G(n,m)} S_f(E)^q\,dE \quad(q\ne0),\qquad
 \Psi_0(f)=\int_{G(n,m)}\log S_f(E)\,dE.
 \tag{1}
\]
This is precisely the source's \(\widetilde\Psi_{m,q}\).

Use the two functional centro-sectional measures from their Definition 1.2, denoted here by
\[
 \mu_q(f)=\widetilde A^e_{m,q}(f,\cdot),\qquad
 \nu_q(f)=\widetilde A^s_{m,q}(f,\cdot).
\]
In these formulas the Euclidean measure is the pushforward under the almost everywhere defined gradient of \(\varphi\), with density \(|x|^{m-n}f(x)\widetilde{\mathcal R}_m^*(S_f^{q-1})(x/|x|)\) on the domain. The spherical measure is the corresponding weighted boundary measure under the outer normal. We always use the source's precise Radon normalization (thus no extra constant is introduced).

**Theorem A (complete nonpositive-index even uniqueness).** For every real \(q\le0\), suppose \(f,g\) are as above and are even, and
\[
 \mu_q(f)=\mu_q(g),\qquad \nu_q(f)=\nu_q(g).
 \tag{2}
\]
If \(q<0\), then \(f=g\). If \(q=0\), then \(g=c f\) for a positive constant \(c\); conversely every such constant multiple has the same two measures at \(q=0\). The same conclusions hold if both functions, not necessarily even, have their unique global maximum at the origin. When \(m=1\), it suffices that both attain their global maximum at the origin, without uniqueness of the maximum.

Consequently, in the even functional Minkowski existence theorem of Böröczky–Hu–Liu, at every negative real index the solution is unique, and at index zero the solution is unique after any fixed amplitude normalization, for example \(f(0)=1\). We do not assert uniqueness for positive indices or for general nonsymmetric functions with a nontrivial maximum plateau when \(m\ge2\).

**Theorem B (functional concavity and unrestricted first variation).** Write \(U=\varphi^*\) for the Legendre transform of the potential and define
\[
 \mathcal G_q(U)=
 \begin{cases}
  \dfrac1q\log\Psi_q(e^{-U^*}),&q<0,\\[1mm]
  \Psi_0(e^{-U^*}),&q=0 .
 \end{cases}                                                \tag{3}
\]
For \(U,V\) associated with any two log-concave functions in this class, \(\mathcal G_q((1-t)U+tV)\) is concave for \(t\in[0,1]\). If both functions are even or have unique global maximum at the origin (or if \(m=1\) and both attain their global maximum at the origin), equality in the endpoint concavity comparison at any \(0<t<1\) holds if and only if the two functions are proportional.

If \(f=e^{-U^*}\) has a global maximum at the origin (not necessarily unique), and \(g=e^{-V^*}\) belongs to the above class, with no support restriction, then for \(q\le0\) the right directional derivative of \(\mathcal G_q\) along the positive addition of \(V\) exists in the extended real sense and equals
\[
 D^+\mathcal G_q(U;V)=
 \int_{\mathbb R^n}V\,d\widehat\mu_q(f)
       +\int_{S^{n-1}}h_{D_g}\,d\widehat\nu_q(f),              \tag{4}
\]
where the normalized measures for \(q<0\) are
\(\widehat\mu_q(f)=\mu_q(f)/\Psi_q(f)\),
\(\widehat\nu_q(f)=\nu_q(f)/\Psi_q(f)\);
for \(q=0\) they are simply the original two measures. The integrals are well-defined as values in \((-\infty,+\infty]\), because the first integrand is bounded below and the second nonnegative. The self-derivative \(D^+\mathcal G_q(U;U)\) is always finite and equals the two-sided derivative along varying the positive scalar coefficient of \(U\) at 1.

We prove the concavity and variation-extension assertions before their uniqueness consequence.

## 2. Sectional Prékopa–Leindler and the outer logarithmic comparison

For \(f=e^{-\varphi}, g=e^{-\psi}\), with \(U=\varphi^*, V=\psi^*\), the function associated to \(U_t=(1-t)U+tV,\ 0<t<1\), is the weighted supremal convolution
\[
 f_t(z)=e^{-U_t^*(z)}
 =\sup_{z=(1-t)x+ty}f(x)^{1-t}g(y)^t .                       \tag{5}
\]
This is the source's addition convention, following Equation (2). It follows from Legendre conjugation of the infimal convolution; in the present class the supremum is attained when positive, by exponential decay, and the function is upper semicontinuous. For clarity, positive finite combinations of the potentials \(U,V\) are proper lower semicontinuous convex functions: both are finite on a neighborhood of zero because \(f,g\) have exponential upper envelopes, and both are bounded below by their values tested at \(x=0\) in their defining supremum. Their conjugates accordingly have a linear lower growth bound, and (5) shows positivity in an origin neighborhood. The same facts hold for any nonnegative combination with at least one strictly positive coefficient, not just coefficients adding to 1.

For a fixed \(m\)-plane \(E\), restricting the supremum in (5) to \(x,y\in E\) gives the \(m\)-dimensional weighted supremal convolution of the restrictions, bounded by \(f_t|_E\). The ordinary \(m\)-dimensional Prékopa–Leindler inequality gives
\[
 S_{f_t}(E)\ge S_f(E)^{1-t}S_g(E)^t.                         \tag{6}
\]
If \(q<0\), raise (6) to \(q\), which reverses its direction. Integrating and using Hölder on probability Grassmannian gives
\[
 \Psi_q(f_t)\le
 \int S_f^{q(1-t)}S_g^{qt}\le
       \Psi_q(f)^{1-t}\Psi_q(g)^t .
\]
Taking the logarithm and dividing by \(q<0\) reverses the direction again. If \(q=0\), directly take logarithms in (6) and integrate. These arguments prove
\[
 \mathcal G_q(U_t)\ge(1-t)\mathcal G_q(U)+t\mathcal G_q(V),
 \qquad q\le0.                                               \tag{7}
\]
The argument applies to every pair in the class, hence the functional is concave along the entire nonnegative-coefficient families described above.

Now suppose equality holds for any \(0<t<1\) in (7). At negative \(q\), equality must hold in the first integral comparison (as well as in Hölder). The nonnegative pointwise difference there is continuous in the plane. Consequently (6) is an equality for every plane, since any nonempty open set in the Grassmannian has positive probability measure. At \(q=0\), the continuous nonnegative logarithmic difference in (6) likewise integrates to zero and so vanishes on every plane.

On each \(E\), the actual Prékopa–Leindler equality theorem (Dubuc) implies that \(f|_E,g|_E\) are translates of proportional copies of the same log-concave function, up to a set of \(m\)-dimensional measure zero. Indeed take the upper function \(f_t|_E\) itself in the equality theorem; it satisfies the required Prékopa–Leindler pointwise comparison for all \(x,y\in E\) by (5), and the integrals are equal by (6). In particular \(f|_E\) and \(g|_E\) themselves are translates of proportional copies of each other.

We record why the almost everywhere equality identifies the upper semicontinuous representatives at all points. Two nonzero integrable upper semicontinuous log-concave functions on \(E\) with full-dimensional positive domains and equal almost everywhere agree on the common interior by continuity and positivity there. Their positivity domain interiors coincide, since each supports a positive continuous density throughout its interior and the closures of those interiors are exactly the closed supports of the associated absolutely continuous measures. At a boundary point \(x\) of the closure of a domain, take an interior point \(y\). The value of the function at \(x\) equals the limit along the open segment from \(y\) to \(x\): upper semicontinuity gives the upper bound for this limit; log-concavity gives the reverse liminf when the boundary value is positive, and if it is zero the upper bound already forces zero. Outside the support closure the value is zero. Thus equality on the interiors determines the functions everywhere, including all boundary points. This applies also after a translation, and upgrades the sectional Dubuc equalities to the actual representatives.

If \(f,g\) are even, the translates in \(E\) must be trivial. Otherwise the same positive-integral function on \(E\) would have two distinct centers of symmetry, and composition of the reflections would give invariance under a nonzero translation. This contradicts finite positive integral: choose a small positive-mass ball contained in the domain interior whose translates by integer multiples of the translation vector are pairwise disjoint. If both functions instead have a unique global maximum at zero, their restrictions to \(E\) also have unique maximum there. A translation between proportional copies then necessarily fixes zero. Hence in either of the two classes in Theorem A, for every plane
\[
 g(x)=c_E f(x)\quad(x\in E).
\]
Since \(f(0),g(0)>0\) these constants all equal \(g(0)/f(0)\). Every vector belongs to an \(m\)-plane, so \(g=cf\) everywhere. Conversely if \(g=cf\), then its potential is \(\varphi-\log c\), and \(V=U+\log c\). Thus \(U_t=U+t\log c\), so \(f_t=c^t f\); the functional in (3) is affine along this constant-shift family by (1). This proves the exact equality statement in Theorem B for the two classes just considered. The line-section extension to arbitrary origin maxima is proved in §6.

## 3. Extending the first variation from compact tests

Write \(f=e^{-U^*}\), with a global maximum at the origin. For a compactly supported log-concave test \(g=e^{-V^*}\) with \(g(0)>0\), the source Theorem 1.1, Equations (3)–(4), states the one-sided first variation of \(\Psi_q\) along \(f\oplus t\cdot g\), i.e. the function of potential \((U+tV)^*\). For \(q\ne0\) it is \(q\int V\,d\mu_q(f)+q\int h_{D_g}\,d\nu_q(f)\); for \(q=0\) it is the same sum without factor \(q\). Applying the chain rule to (3) gives (4) for these compact tests. The test may even have lower-dimensional support according to the explicit sentence following their Equation (4).

A useful normalization follows immediately by choosing a test supported only at 0, taking \(g(0)=e\) and \(g(x)=0\) for \(x\ne0\). Its Legendre transform \(V\) is identically 1, and \(h_{D_g}=0\). The supremal convolution is \(e^t f\), for which (1) gives
\(\mathcal G_q(U+tV)=\mathcal G_q(U)+t\)
including \(q=0\). Thus
\[
 \mu_q(f)(\mathbb R^n)=\Psi_q(f)\ (q<0),\qquad
 \mu_0(f)(\mathbb R^n)=1 .                                   \tag{8}
\]
In particular the normalized Euclidean measure in (4) always has mass 1.

Let \(g=e^{-\psi}\) now be an arbitrary integrable log-concave test in our class. For \(R>0\), set \(g_R=g\,\mathbf 1_{RB^n}\); the indicator uses a closed ball, so the test is upper semicontinuous log-concave with compact support and is positive in an origin neighborhood. Its potential is \(\psi_R=\psi+\mathbf 1_{RB^n}^{\infty}\), where the superscript denotes the convex indicator (0 inside and \(+\infty\) outside), and put \(V_R=\psi_R^*\). Then
\[
 V_R(y)=\sup_{|x|\le R}(x\cdot y-\psi(x))\ \uparrow\
              \sup_x(x\cdot y-\psi(x))=V(y),
 \tag{9}
\]
pointwise in the extended sense, as \(R\to\infty\), and each \(V_R\ge-\psi(0)\).
Moreover \(h_{D_{g_R}}\uparrow h_{D_g}\), with all these support values nonnegative because all domains contain the origin. As a result the right-hand side of (4) for \(g_R\) tends to the asserted right-hand side for \(g\), by monotone convergence (after adding the constant \(\psi(0)\) to each \(V_R\)). The normalization measures in (4) are fixed for all truncations. The lower bounds and finiteness of these measures ensure that there is no undefined difference of two infinite quantities.

It remains to justify passage of the derivative itself; pointwise convergence at fixed \(t\) would not suffice without the concavity. The supremal convolution formula gives, for every \(t>0\),
\[
 f\oplus t\cdot g_R(z)=\sup_{x+ty=z}f(x)g_R(y)^t
       \uparrow f\oplus t\cdot g(z) .                         \tag{10}
\]
Indeed every finite \(y\) is eventually included, and the suprema over increasing sets commute with their union. These suprema agree with their Legendre representations and are upper semicontinuous (as in (5), or directly by exponential envelopes). All their section integrals converge monotonically by monotone convergence. For any fixed \(R_0>0\) they are bounded uniformly below by the positive section minima of the first truncation with radius \(R_0\), and above by the maximal section integral of the limiting function. Therefore the same monotone convergence passes through (3) for each \(t>0\):
\[
 \mathcal G_q(U+tV_R)\ \uparrow\ \mathcal G_q(U+tV).
 \tag{11}
\]
At \(q<0\), the section power moments decrease, so the negative logarithmic normalization makes the displayed function increase; bounded convergence or continuity from above justifies the moment limit. At \(q=0\) both the inner section logs and their average increase with fixed finite upper and lower bounds.

By (7), applied on the positive ray of dual potentials, \(t\mapsto\mathcal G_q(U+tV_R)\) is concave on \([0,\infty)\); so is the limiting function with \(V\). For any of these rays, the right derivative at zero is the supremum over \(t>0\) of the secant slope from zero. Thus (11) yields
\[
\begin{split}
 D^+\mathcal G_q(U;V)
 &=\sup_{t>0}\frac{\mathcal G_q(U+tV)-\mathcal G_q(U)}t\\
 &=\sup_{t>0}\sup_{R\ge R_0}
       \frac{\mathcal G_q(U+tV_R)-\mathcal G_q(U)}t\\
 &=\sup_{R\ge R_0} D^+\mathcal G_q(U;V_R).
\end{split}
 \tag{12}
\]
Interchanging the two suprema is exact, not a differentiation-under-the-limit assumption. The initial compact-test formulas and (9) therefore prove (4) for arbitrary integrable log-concave \(g\) in the class, even if the final value is \(+\infty\).

## 4. Finiteness of the self-directional derivative

For any \(a>0\), the function associated to \(aU\) is
\[
 f_a(x)=f(x/a)^a,\qquad
 S_{f_a}(E)=a^m\int_E f(x)^a\,d\mathcal H^m(x).
 \tag{13}
\]
We verify a two-sided finite derivative at \(a=1\), not merely a formal variation. A nonzero integrable log-concave \(f\) in our class has a global exponential bound \(f(x)\le C e^{-c|x|}\) with \(C,c>0\). For example choose a compact positive-volume superlevel set at a level below the positive interior maximum; integrability and log-concavity make this level set bounded, and convexity of \(-\log f\) then gives a lower linear growth bound along every ray outside a fixed sufficiently large ball. Enlarging \(C\) accounts for the inner ball where \(f\) is bounded above. The standard exponential bound is also part of the source preliminaries.

For \(a\in[3/4,5/4]\), the quantity \(|f(x)^a\log f(x)|\) is bounded by a fixed integrable exponential envelope (with the value 0 when \(f=0\)). More explicitly for \(0<f\le1\), \(f^a|\log f|\le C' f^{a/2}\le C'f^{3/8}\), while for \(1\le f\le C\) it is uniformly bounded and that set lies in a bounded ball by the exponential bound. The envelopes integrate uniformly over all \(m\)-planes. On an origin ball \(f\) is bounded below by a positive constant, and hence so are all sectional integrals of \(f^a\) in this compact \(a\)-range. Dominated differentiation in (13), followed by dominated differentiation of (1) and (3) with these upper and lower bounds, gives a finite two-sided derivative
\[
 A_f=\frac{d}{da}\Big|_{a=1}\mathcal G_q(aU)
 \in\mathbb R.                                               \tag{14}
\]
This is the asserted value of \(D^+\mathcal G_q(U;U)\), since its ray is \((1+t)U\). In particular (4) gives a finite value
\[
 A_f=\int U\,d\widehat\mu_q(f)+
              \int h_{D_f}\,d\widehat\nu_q(f).
 \tag{15}
\]
Both separate integrals are finite: the first is bounded below, and the second is nonnegative, so if either were \(+\infty\) their sum could not be the finite value in (14). The same statements apply to \(g\) whenever it has a global maximum at zero.

## 5. From normalized variations to uniqueness

Let \(f,g\) be in either of the classes of Theorem A and have equal measure pairs (2). Then by (8) the normalizations of both measures in (4) coincide for \(f,g\) if \(q<0\), and trivially also if \(q=0\). Denote this common pair by \((\widehat\mu,\widehat\nu)\). Define the two finite numbers
\[
 A=\int U\,d\widehat\mu+\int h_{D_f}\,d\widehat\nu,\qquad
 B=\int V\,d\widehat\mu+\int h_{D_g}\,d\widehat\nu .
\]
Their finiteness follows separately from (15) for \(f\) and \(g\). Formula (4), now for unrestricted test supports, gives all four positive directional variations:
\[
 D^+\mathcal G_q(U;U)=D^+\mathcal G_q(V;U)=A,\qquad
 D^+\mathcal G_q(U;V)=D^+\mathcal G_q(V;V)=B.
 \tag{16}
\]
We next justify the derivative of the segment in these dual potentials, since the direction \(V-U\) is a difference of two test potentials and is not itself a nonnegative-coefficient test.

Consider \(H(a,b)=\mathcal G_q(aU+bV)\) for \(a,b\ge0,\ a+b>0\). This is a finite concave function on that convex domain, by (7) and the support-integrability properties explained in §2. At \((1,0)\), define its one-sided directional slopes \(D(d)=\lim_{t\downarrow0}(H((1,0)+td)-H(1,0))/t\) for feasible directions \(d\). Concavity gives existence (possibly infinite) and superadditivity of \(D\) on this feasible cone: for example
\[
 H((1,0)+t(d_1+d_2))
 \ge \tfrac12 H((1,0)+2td_1)+\tfrac12 H((1,0)+2td_2)
\]
for sufficiently small positive \(t\), and divide by \(t\) and pass to the limit. We use this only with all the known directional slopes finite, or with one unknown slope in a comparison that bounds it between two finite numbers.

Directions \((1,0)\) and \((-1,0)\) have slopes \(A,-A\), respectively, by the bilateral finite scalar derivative (14); direction \((0,1)\) has slope \(B\) by (16). For the unknown feasible direction \(d=(-1,1)\), superadditivity gives \(D(d)\ge -A+B\). Applying it to \(d+(1,0)=(0,1)\) gives \(B\ge D(d)+A\). Thus
\[
 D(-1,1)=B-A .                                               \tag{17}
\]
At \((0,1)\), the analogous argument with the two axes reversed gives the derivative toward \((1,0)\) equal to \(A-B\).

Let \(G(t)=\mathcal G_q((1-t)U+tV)\), \(0\le t\le1\). It is concave by (7), with right derivative at 0 equal to \(B-A\) by (17), and left derivative at 1 equal to \(B-A\) by the corresponding reversed directional calculation (the direction toward \((1,0)\) reverses the parameter). A finite concave function on an interval has nonincreasing slopes, so equal endpoint derivative values imply the function is affine on the interval. Concretely the secant slope of any subinterval lies between these two endpoint derivative bounds. The equality classification in §2 (or its line-section extension in §6) then proves \(g=cf\) with \(c>0\).

For \(q<0\), (8) and the equal original Euclidean masses give \(\Psi_q(g)=\Psi_q(f)\). As \(\Psi_q(cf)=c^q\Psi_q(f)\), we must have \(c^q=1\) and hence \(c=1\). At \(q=0\), multiplication of a function by \(c\) leaves the gradient of its potential and its domain unchanged, and multiplies \(f S_f^{q-1}\) in each of the source's two defining measures by \(c^q=1\). Thus the amplitude is genuinely undetectable by the two measures at \(q=0\). These conclusions prove Theorem A.


## 6. Removing the symmetry/unique-maximum assumption for line sections

For \(m=1\) the equality and uniqueness statements above extend to all functions with a global maximum at zero, even if the maximizing set is a nontrivial plateau. We verify this separately; no such assertion for arbitrary plateaus when \(m\ge2\) is made.

Suppose \(f,g\) satisfy this maximum hypothesis, and equality in (7) holds at a parameter \(0<t<1\). As already shown, equality in (6) then holds for every central line \(E\). The exact sectional Dubuc equality and upper semicontinuous representative argument in §2 imply that the two one-dimensional restrictions are translates of proportional copies of each other. The amplitude ratio of these copies is their supremum ratio \(g(0)/f(0)>0\), since the origin is a global maximum of both. This ratio is therefore independent of the line. Multiplying \(g\) by its reciprocal, we may assume that the global maxima are equal; this changes \(\mathcal G_q\) by an added constant and does not change equality in (7). Write \(M_0>0\) for the common maximum. For each line \(E\), there is some translation vector \(w_E\in E\) such that
\[
 g|_E(x)=f|_E(x-w_E).
\]
The equality theorem applied also to \(f_t|_E\) shows, or directly the sectional supremal convolution of these translates shows, that
\[
 f_t|_E(x)=f|_E(x-tw_E).                                     \tag{18}
\]
Indeed the sectional convolution is at most this translated function by log-concavity of \(f|_E\), and is at least this function by taking the two arguments equal after the translation. It is bounded above by \(f_t|_E\) by (5). The sectional Prékopa–Leindler equality gives equal integrals of the two positive functions; hence they agree almost everywhere, and the upper semicontinuous representative argument gives equality everywhere.

For each \(0<s<M_0\), define the closed superlevel sets
\[
 K_s=\{f\ge s\},\quad L_s=\{g\ge s\},\quad Z_s=\{f_t\ge s\}.
\]
All three are convex compact sets containing an origin ball. Compactness follows from exponential decay; the origin is interior because the functions are positive continuous near zero and their value there is \(M_0>s\). In the case of \(f_t\), the value at zero is \(M_0\) by (5) evaluated at \(x=y=0\) and the global upper bound \(M_0\), and positivity near zero follows from (5). By (18), on every central line the three intervals satisfy
\[
 L_s\cap E=(K_s\cap E)+w_E,\qquad
 Z_s\cap E=(K_s\cap E)+tw_E
          =(1-t)(K_s\cap E)+t(L_s\cap E).
\]
Since the intervals contain zero in their relative interiors, this means for every unit direction \(u\)
\[
 \rho_{Z_s}(u)=(1-t)\rho_{K_s}(u)+t\rho_{L_s}(u).
 \tag{19}
\]
On the other hand, the definition (5) gives
\((1-t)K_s+tL_s\subset Z_s\), and the Minkowski sum of two radial intervals is contained in this Minkowski sum. Hence
\[
 \rho_{Z_s}(u)\ge\rho_{(1-t)K_s+tL_s}(u)
       \ge(1-t)\rho_{K_s}(u)+t\rho_{L_s}(u).
\]
Comparison with (19) gives equality everywhere. At any \(u\), choose a supporting normal \(v\) of the Minkowski sum at its radial point in direction \(u\). The scalar product \(u\cdot v\) is strictly positive, because the body contains an origin ball. Then
\[
 (1-t)h_{K_s}(v)+t h_{L_s}(v)
 =\big[(1-t)\rho_{K_s}(u)+t\rho_{L_s}(u)\big](u\cdot v).
\]
Each support term is at least its corresponding radial competitor, and both coefficients are positive. Thus \(v\) is a common supporting normal at the two radial points. Exactly as in the line-section equality argument for the Firey inequalities, this gives
\[
 \nabla_S\log\rho_{K_s}(u)=-\frac{P_{u^\perp}v}{u\cdot v}
                          =\nabla_S\log\rho_{L_s}(u)
\]
at almost every differentiability direction of both Lipschitz radial functions. Their positive logarithmic ratio is consequently constant on the connected sphere. Thus \(K_s,L_s\) are positive origin dilates. But their line intervals are translates and hence have the same positive length on every line. The dilation factor must be 1.

We have shown \(K_s=L_s\) for every \(0<s<M_0\), which implies \(f=g\) pointwise after the amplitude normalization: each function value is the supremum of the levels \(s\in(0,M_0)\) whose superlevel set contains the point, with value zero if no level contains it. Restoring amplitudes proves proportionality for arbitrary origin-max functions when \(m=1\). The uniqueness proof in §5 only required the origin-maximum hypothesis for both measures and equality case of (7), so the same proof gives (2) \(\Longrightarrow f=g\) for \(q<0\), and \(g=cf\) for \(q=0\), also without symmetry or unique-max assumptions at \(m=1\).

## Sources and boundaries

* K. J. Böröczky, J. Hu and J. Liu, [*Centro-sectional measures for log-concave functions*](https://arxiv.org/html/2609.18553v1), arXiv:2609.18553v1, 16 September 2026. We use their exact Section 1 functional/Radon definitions, Definition 1.2, Theorem 1.1 Equations (3)–(4) for compact tests (their permitted test support may be lower dimensional), and Lemma 4.3 for continuous positive section integrals. Their Theorem 1.3 gives the full even existence classification for all real indices and is not a new assertion here. Their original derivative hypothesis that the base function has a global maximum at the origin is respected throughout every use of that derivative.
* Prékopa–Leindler inequality and Dubuc's equality characterization; S. Dubuc, *Critères de convexité et inégalités intégrales*, Annales de l'Institut Fourier 27 (1977), 135–165. An explicit general-dimensional statement of the equality result appears also as Theorem 1.3 in K. J. Böröczky and A. De, [*Stability of the Prékopa–Leindler inequality for log-concave functions*](https://www.sciencedirect.com/science/article/pii/S0001870821002498), Advances in Mathematics (2021). We use only the classical equality result for positive-integral functions, not a new Prékopa–Leindler theorem.
* Standard Legendre duality, concavity of secant slopes, and exponential tail bounds of integrable log-concave functions are the other classical tools.

The concavity mechanism in §2 is specific to the nonpositive range: the reversed section power followed by Hölder has the needed direction only at negative indices (the geometric log limit at zero). No analogous positive-index uniqueness claim follows. The unrestricted first variation (4) is stated only in this concavity range and under the original base maximum hypothesis, and can in general be infinite. The finite variation and comparison actually needed for our uniqueness proof are independently justified in §§4–5. For \(m\ge2\), we do not assert that uniqueness holds for every pair of nonsymmetric functions with a multiple-point maximum plateau.

Current-source and internal verification: the original Böröczky–Hu–Liu arXiv:2609.18553v1 Theorems 1.1 and 1.3 (including the exact base maximum and compact-test hypotheses) and the general-dimensional Dubuc equality theorem were directly checked. Canonical broad alias screening passed. Current focused direct searches and live WRS/AIRR at 08:12 UTC on January 2, 2027 (14,045 and 5,366 records respectively) found no exact functional centro-sectional uniqueness theorem at all nonpositive indices in this scope. Four independent mathematical cold reconstructions (director and three reviewers) verified the 22,603-byte core, specifically the sectionwise concavity/equality, compact-to-unrestricted variation and finite self-derivative, and exact measure uniqueness. All four independently verified the separate 4,623-byte line-section plateau extension as well. The merged proof adds only those checked steps and scope/verification clarifications. These are internal mathematical checks, not external peer review or a machine-checked proof.
