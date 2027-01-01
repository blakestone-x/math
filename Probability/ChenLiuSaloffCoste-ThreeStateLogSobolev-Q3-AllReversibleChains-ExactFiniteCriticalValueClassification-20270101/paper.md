# The three-state logarithmic Sobolev equality problem: a finite critical-value classification for every reversible chain

Chen, Liu and Saloff-Coste's Question Q3 (2008, printed p. 242 [1]) asks which ergodic three-state chains have ordinary logarithmic Sobolev constant equal to half the spectral gap, in their reversible setup. Their explicit solutions concern selected families. The reflection-symmetric and uniform-stationary classifications of [2] give sharp constants for much larger structured classes. We now give a classification for **every** positive-stationary irreducible reversible three-state chain, in the form of a finite set of critical-value equations, rather than an explicit closed formula in the three stationary probabilities. The equations require at most seven support tests for each of at most three candidate first-eigenspace lines; the sets of critical values, not necessarily the sets of critical points, are finite. In particular the criterion involves no optimization over general three-state test functions. We also exhibit a rational example with equality that has no nontrivial permutation symmetry.

The finiteness input comes from standard o-minimality of the real exponential field, cited below; we do not assert effective transcendental root isolation, a Turing decision algorithm for arbitrary real coefficients, or a closed-form stationary-law phase diagram. These distinctions are part of the statement.

## 1. Complete finite characterization

Use the convention of [1]. For a reversible generator \(-L\), rates \(q_{ij}\) and positive probability law \(\pi\), let
\[
 {\cal E}(f)=\langle f,Lf\rangle_\pi,\qquad
 \operatorname{Ent}(f^2)=\pi(f^2\log f^2)-\pi(f^2)\log\pi(f^2).
\]
Let \(\alpha=\inf {\cal E}(f)/\operatorname{Ent}(f^2)\) over nonzero entropy, and \(\lambda>0\) be the smallest nonzero eigenvalue of \(L\). Logs are natural. The same applies to \(L=I-K\) for reversible irreducible stochastic kernels. By the usual real absolute-value energy contraction it suffices to use nonnegative real test functions.

Let \(1,u,v\) be any orthonormal real eigenbasis in \(L^2(\pi)\) with \(u,v\) centered, and nonzero eigenvalues \(\lambda\le\mu\). Define \(T=\mu/\lambda\). Write
\[
 C=\pi(u^2v),\qquad M_4=\pi(u^4),\qquad
 T_{\mathrm{loc}}=1+\frac{3C^2}{M_4+3}. \tag{1}
\]
The notation \(T_{\mathrm{loc}}\) denotes the sharp limit of a particular quotient near a constant vector, proved below, not an assumed necessary-and-sufficient local condition.

For each nonempty support \(J\subseteq\{1,2,3\}\), define a set \(\mathcal V_J=\mathcal V_J(\pi,u,v)\) of real numbers \(t\) by the following finite system: seek real coordinates \(f_i>0\) for \(i\in J\) and \(f_i=0\) otherwise, with
\[
 \begin{gathered}
 \sum_i\pi_i f_i^2=1,\qquad
 a=\sum_i\pi_i u_i f_i,\quad b=\sum_i\pi_i v_i f_i\ne0,\\
 a u_i+t b v_i=f_i\log f_i\qquad (i\in J).
 \tag{2}
 \end{gathered}
\]
Every \(t\) for which these equations and strict inequalities have a solution belongs to \(\mathcal V_J\). The \(a,b\) are linear functions of the coordinates, not additional unknown choices. Crucially (2) imposes **no** Markov-generator assumption on its candidate \(t\). Its seven support choices include both edges and vertices of the positive sphere. Put \(\mathcal V=\bigcup_{J\ne\emptyset}\mathcal V_J\).

**Theorem 1.** For every positive-stationary irreducible reversible three-state chain:

1. If \(\mu=\lambda\), or if \(\mu>\lambda\) but \(\pi(u^3)\ne0\), then \(\alpha<\lambda/2\).
2. Otherwise \(\mu>\lambda\) and \(\pi(u^3)=0\). Every \(\mathcal V_J\) of (2) is finite (possibly empty). Define
\[
             T_*=\max\big(\{T_{\mathrm{loc}}\}\cup\mathcal V\big).
                         \tag{3}
\]
It is finite and \(T_*>1\). The complete equality criterion is
\[
             \boxed{\quad \alpha=\lambda/2
                        \quad\Longleftrightarrow\quad T\ge T_*.\quad}
                         \tag{4}
\]
There is strict inequality otherwise.

**Theorem 2 (parameterization for every fixed stationary law).** For any given positive \(\pi\), solve the scalar projective cubic \(\pi(u^3)=0\) on the mean-zero plane, and normalize \(u\) to have unit \(L^2(\pi)\) norm. There are at most three possible lines. For each line, choose either unit vector \(v\) perpendicular to \(1,u\) and compute (1)–(3). The complete set of equality generators with this \(\pi\) is obtained by choosing
\[
 T_* \le T\le T_{\max}:=
 \min_{i<j:\ v_i v_j>0}\left(1+\frac1{v_i v_j}\right),
 \tag{5}
\]
where an empty minimum means \(+\infty\), and any common timescale \(\lambda>0\). The off-diagonal rates are
\[
            q_{ij}=\lambda\pi_j[1-(T-1)v_iv_j]\quad(i\ne j).
                         \tag{6}
\]
An interval with \(T_* >T_{\max}\) contributes nothing. This supplies all reversible equality generators, including the nonsymmetric ones when present. The answer is independent of both sign choices in \(u,v\).

In addition to finiteness for each fixed \(\pi,u,v\), the size of \(\mathcal V\) has a universal finite upper bound across all such triples, by definable uniform finiteness. We do not compute that upper bound. Equations (2) define a finite set of numbers, even if some stationary-point equations have infinitely many solutions with the same number. Evaluating the candidate equations exactly is a transcendental problem; this theorem is a finite exact characterization, not a claim that all logarithmic comparisons in it are algorithmically decidable in the standard rational-input bit model.

There is an optional further scalar reduction for interior support in §5. Concrete sufficient bounds and a rational nonsymmetric equality example are given in §6.

## 2. The perturbative obstruction and the quotient to be evaluated

Divide \(L\) by \(\lambda\), so the gap is one. The operators \(L_t=P_u+tP_v\) for real \(t\), with \(P_u,P_v\) the two rank-one orthogonal projections in \(L^2(\pi)\), are auxiliary symmetric operators. They are not necessarily valid Markov generators. On \(f=m\,1+a u+b v\), define the auxiliary quadratic form \(a^2+t b^2\).

The usual first-mode test and cubic obstruction [1, Theorem 1.1] imply \(\alpha\le1/2\), strictly if some first eigenfunction has nonzero third moment. If the positive eigenvalue is repeated, the whole centered plane is first eigenspace, and there is indeed such a function: take the centered indicator of any of the three atoms with mass \(p\ne1/2\); its third moment is \(p(1-p)(1-2p)\ne0\). At least one atom qualifies since the three positive masses sum to one. This proves item 1 of Theorem 1, and also shows that the projective cubic is not identically zero.

We now restrict to a unit centered \(u\) with \(\pi(u^3)=0\), and any orthonormal complement \(v\).

### 2.1. The entire line \(b=0\) is harmless

We need more than a local cubic condition to control the boundary of a quotient with \(b^2\) in its denominator. The scalar inequality
\[
 (1+x)^2\log(1+x)^2
       \le 2x+3x^2+\tfrac23 x^3,\qquad x\ge-1
 \tag{7}
\]
follows by Taylor's theorem about zero, because the fourth derivative of the left side is \(-4/(1+x)^2<0\) for \(x>-1\), and by taking the continuous limit at \(-1\). Its use here is a standard cubic entropy majorant mechanism; no higher-order truncated polynomial approximation is assumed to have an unspecified sign.

For a nonzero nonnegative vector \(f=m\,1+a u\) on \(b=0\), one has \(m=\pi(f)>0\). Scale to mean one, and set \(A=a/m\). Then \(f/m=1+A u\ge0\). Taking expectations in (7) and using \(\pi(u)=0,\pi(u^2)=1,\pi(u^3)=0\) gives
\[
 \operatorname{Ent}((1+A u)^2)
    \le 3A^2-(1+A^2)\log(1+A^2)<2A^2
                           \quad(A\ne0). \tag{8}
\]
Here \((1+s)\log(1+s)>s\) for \(s>0\). Thus for every nonconstant nonnegative vector on this line \(\operatorname{Ent}(f^2)/2<a^2\). Constant vectors have equality zero. This proves a global assertion even for a first eigenfunction not invariant under sign reflection. It is also why no missing nonconstant \(b=0\) boundary value needs to be added in (3).

### 2.2. The sharp missing constant-limit value

On the nonnegative unit sphere at \(b\ne0\), consider
\[
 R(f)=\frac{\operatorname{Ent}(f^2)/2-a^2}{b^2}.
 \tag{9}
\]
This is unchanged by positive scalar multiplication of \(f\). Hence along sequences approaching the constant vector we scale to mean one and use \(g=a u+b v\) with \(a,b\to0\). The usual expansion ([1, Lemma 4.4], also [2, Eq. (10)]) is
\[
 \operatorname{Ent}((1+g)^2)
 =2\pi(g^2)+\tfrac23\pi(g^3)-\tfrac16\pi(g^4)
                     -\tfrac12\pi(g^2)^2+O(\|g\|_\infty^5).
\]
We claim uniformly as \((a,b)\to(0,0)\),
\[
 \frac{\operatorname{Ent}((1+g)^2)}2-a^2
    =b^2+C a^2 b-c a^4+o(a^4+b^2),\qquad
                    c=\frac{M_4+3}{12}>0. \tag{10}
\]
Indeed \(\pi(u^3)=0\) eliminates the \(a^3\) term; the other cubic terms besides \(Ca^2b\) are of form constant times \(ab^2\) or \(b^3\), both \(o(b^2)\). The quartic terms besides \(-c a^4\) involve \(a^3b,a^2b^2,ab^3,b^4\), all \(o(a^4+b^2)\); for example \( |a^3b|\le |a|(a^4+b^2)/2\). The fifth-order error has this property too because \(\|g\|_\infty^5\le C_0(|a|^5+|b|^5)\) for the fixed finite eigenbasis.

For \(b\ne0\), if \(|a^2/b|\) is unbounded along a subsequence tending to zero, the quotient of (10) by \(b^2\) tends to negative infinity along a subsequence with \(|a^2/b|\to\infty\), because the negative quadratic term \(-c(a^2/b)^2\) dominates all others, including its relative little-oh term. Along any subsequence where \(a^2/b\) is bounded, (10) gives
\[
 R(1+g)=1+C(a^2/b)-c(a^2/b)^2+o(1)
            \le 1+\frac{C^2}{4c}+o(1)=T_{\mathrm{loc}}+o(1).
\]
Thus the upper limit at the constant vector is at most \(T_{\mathrm{loc}}\). It is exactly this number: when \(C\ne0\), choose \(b=2c a^2/C\), \(a\to0\) nonzero, for which \(1+g>0\) eventually and \(a^2/b=C/(2c)\); when \(C=0\), keep \(a=0\) and let \(b\to0\) nonzero. These paths give the claimed limit. This establishes both necessity of the optimized fourth-order local bound and its role in the exact global finite characterization.

## 3. Reduction to critical values and proof of their finiteness

On the nonnegative normalized sphere \(\mathcal S=\{f\ge0:\ \pi(f^2)=1\}\), with \(b\ne0\), put \(U=\sup R(f)\). For an actual Markov generator of gap one the energy is \(a^2+T b^2\), so by (8) the full inequality \(\operatorname{Ent}(f^2)\le2{\cal E}(f)\) holds if and only if \(T\ge U\).

First \(U<\infty\). Any sequence has a convergent subsequence in the compact set \(\mathcal S\). If the limit has \(b\ne0\), the quotient is continuous there (also on faces, with the usual \(0\log0\) convention) and has finite limit. If the limit has \(b=0\) and is nonconstant, (8) gives strictly negative limit of the numerator and hence limit negative infinity. If the limit is constant, (10) bounds the upper limit by the finite \(T_{\mathrm{loc}}\). These possibilities rule out a sequence tending to positive infinity. We also have \(U\ge T_{\mathrm{loc}}\) by the explicit paths above.

If \(U>T_{\mathrm{loc}}\), the same compactness argument for a maximizing sequence proves the supremum is attained at some \(f\in\mathcal S\) with \(b\ne0\). Its support \(J\) is nonempty. On the relative interior of this face the quotient is a \(C^\infty\) function (at positive coordinates all logarithms are smooth); all derivatives in the tangent space of the normalized sphere in that face vanish. Homogeneity of degree zero implies the radial derivative is zero as well, so all partial derivatives in the positive support coordinates vanish. More explicitly, any vector in the coordinate subspace of the support is a sum of a direction tangent to the weighted unit sphere and a radial direction, so there are no missing derivative conditions. Differentiating (9) at unit norm gives
\[
 \partial_i R(f)
   =\frac{2\pi_i}{b^2}
        \big(f_i\log f_i-a u_i-R(f)b v_i\big)
                                       \qquad (i\in J). \tag{11}
\]
The formula includes derivatives of the entropy normalization term: at unit norm its gradient is \(4\pi_i f_i\log f_i\). Thus \(f\) solves precisely (2) with \(t=R(f)=U\). This reasoning remains valid at a vertex: the radial direction alone spans its one-dimensional coordinate subspace, so (11) holds there too. It never uses positivity of auxiliary off-diagonal rates at \(t=U\). This is why all seven support faces are included, rather than assuming an interior Euler witness even outside the feasible Markov region.

Conversely if \(f,t\) solve (2), multiply the equations by \(\pi_i f_i\) and sum. The omitted coordinates are zero, so
\[
                 a^2+t b^2=\sum_i\pi_i f_i^2\log f_i
                                      =\operatorname{Ent}(f^2)/2.
\]
Consequently \(t=R(f)\le U\), and (11) shows that these candidate solutions are exactly the critical points of the quotient restricted to their support faces (including the radial condition). We conclude already that
\[
            U=\max\big(\{T_{\mathrm{loc}}\}\cup\mathcal V\big):
\]
if \(U=T_{\mathrm{loc}}\) all candidates are bounded above by it, and otherwise \(U\) is itself a candidate. What remains is to prove that this is a maximum of finitely many numbers rather than of an infinite critical-value set.

### 3.1. Critical values are finite, even in degenerate cases

We use Wilkie's theorem that the ordered real field with the exponential function is o-minimal [3]. The standard \(C^1\) cell decomposition theorem then says any set definable with real parameters in this structure is a finite union of connected \(C^1\) cells (or one can use definable piecewise smooth path connectivity). Both ingredients are explicitly stated in Wilkie's own exposition [4, pp. 137–138]. The logarithm on positive reals is definable as the inverse of the exponential. All functions in (2), and the restrictions of (9) to positive-coordinate faces, are therefore definable with the coefficients \(\pi,u,v\) as parameters.

Fix \(J\), and look at the set of positive-coordinate vectors \(f\) satisfying unit norm, \(b\ne0\) and the critical equation (11) with \(R(f)\) substituted. This is a definable set contained in the relative open coordinate cone of the support. Decompose it into finitely many connected \(C^1\) cells. Along each cell the gradient of \(R\) in its coordinate subspace is zero by (11). The restriction of \(R\) has derivative zero everywhere on the cell, so is constant there; for a connected \(C^1\) manifold this follows by differentiating along piecewise \(C^1\) paths, and zero-dimensional cells are trivial. Hence there are only finitely many values of \(R\) on the entire critical set. By the equivalence just proved these are precisely \(\mathcal V_J\). This proves the required finiteness, even if the critical-point set contains curves.

Also, the family of critical-value sets across the finitely many \(J\) and parameters \(\pi,u,v\) is definable: its graph is given by the projection of explicit equations (2). A definable family with finite fibers has a uniform finite bound on fiber cardinalities by cylindrical cell decomposition. Thus there is a universal finite bound, with no claim of its numerical size or effective computation. This invocation of o-minimality is a qualitative exact finiteness theorem, not an appeal to a nonexistent general exact real-exponential sign algorithm.

We can optionally see the finite-format nature more concretely: (2) is a finite semi-Pfaffian formula in \(|J|+1\le4\) variables on the product of positive half-lines and the real \(t\) line. The logarithms have a common triangular Pfaffian chain of functions \(1/f_i,\log f_i\), since their derivatives are \(-1/f_i^2\), \(1/f_i\), and zero in other coordinate directions. Polynomial degrees and the number of equations are bounded absolutely (after expanding the linear \(a,b\)), and \(b\ne0\) can be expressed by \(b^2>0\). Standard semi-Pfaffian Betti bounds [5, Theorem 3.4] would therefore give another uniform finite bound for this fixed format. We use only the simpler qualitative argument above and do not state a numeric complexity bound.

It remains to show \(U>1\). At the artificial value \(t=1\), the operator is in fact the genuine reset generator \(I-P_1\) for the given stationary law: its off-diagonal rates are \(\pi_j>0\). It has repeated eigenvalue one, so the standard cubic obstruction at the start of §2 gives a nonnegative vector with \(\operatorname{Ent}(f^2)/2>{\cal E}_{1}(f)=a^2+b^2\). Such a vector cannot have \(b=0\) by (8). Therefore \(R(f)>1\) and \(U>1\). This completes (3)–(4), proving Theorem 1.

We note that when the threshold \(U\) itself lies in the feasible Markov interval, any nonconstant attained maximizer necessarily has full support: the auxiliary deficit is then a genuine graph Dirichlet expression minus entropy, nonnegative on the positive cone at threshold. If a zero entry had a positive-rate positive-valued neighbor, increasing that entry would make the deficit strictly negative to first order, exactly the argument of [2, §2]. Connectedness forces such a zero if any exist. This is a useful additional property; the proof of the criterion deliberately did not rely on it for infeasible auxiliary threshold values.

## 4. Parameterizing the equality generators

For fixed positive probabilities \(\pi_i\), the zero-mean plane is two-dimensional. Its homogeneous cubic \(P(w)=\pi(w^3)\) is not identically zero by the centered-indicator argument in §2. Its real projective zero set consists of at most three lines: write \(w=s e+t f\) for any basis of the plane, and use the ordinary cubic in \(t/s\), including the possible root at infinity. Thus there are only finitely many candidate first-eigenspace lines, obtained by solving a single homogeneous cubic. Normalize any such \(u\) and its centered complement \(v\).

For every \(i,j\), completeness of the weighted orthonormal eigenbasis \(1,u,v\) gives
\[
             1+u_i u_j+v_i v_j=\frac{\delta_{ij}}{\pi_i}.
 \tag{12}
\]
To verify the identity, the square matrix with columns \((\sqrt{\pi_i})_i\), \((\sqrt{\pi_i}u_i)_i\), \((\sqrt{\pi_i}v_i)_i\) is real orthogonal, so its row inner products are \(\delta_{ij}\). The off-diagonal entries of the auxiliary \(L_T\) are \(\pi_j(u_i u_j+T v_i v_j)=\pi_j[-1+(T-1)v_i v_j]\). Thus the positive-rate condition for \(-\lambda L_T\) is exactly (5)–(6). The row sums are zero since \(L_T1=0\), and the rates are reversible since multiplication by \(\pi_i\) makes them symmetric. If \(T\ge1\), nonnegativity of all these rates suffices for irreducibility: the symmetric operator has unique kernel spanned by \(1\), so the weighted undirected graph cannot have two components. Its positive eigenvalues are exactly \(\lambda,\lambda T\).

A chain satisfying equality has simple first line by Theorem 1 and has one of the projective cubic roots as its first line. Its normalized operator and rates must be exactly those above for \(T=\mu/\lambda\); Theorem 1 says \(T\ge T_*\), and nonnegative rates say \(T\le T_{\max}\). Conversely every construction in (5)–(6) has the required graph and eigenvalues, with \(T_*>1\) ensuring simplicity, and satisfies equality by (4). This proves Theorem 2.

Changing sign of \(u\), or of \(v\), changes respectively the sign of \(a\), or of \(b\), but not any product in the equations, \(R(f)\), \(T_{\mathrm{loc}}\), or the rates. Thus the classification genuinely depends on a projective first line, not its orientation.

## 5. Optional one-variable reduction of the interior equations

For practitioners wishing to evaluate (2), the full-support system can be reduced one step further. This does not underlie the finiteness proof but explains how to remove a scaling variable by a uniquely specified positive scalar root.

Let \(w\) run over the \(L^2(\pi)\)-unit circle of centered vectors. Write any positive nonconstant normalized vector as
\[
 f=m(1+z w),\qquad 0<z<z_{\max}:=-1/\min_i w_i,\qquad
 m=(1+z^2)^{-1/2}.
\]
The positivity restriction uses \(\min_i w_i<0\), which follows from centering and unit norm. If \(f\) solves the full support system then projecting onto the constant line gives \(\pi(f\log f)=0\). In these variables this is exactly
\[
 J_w(z):=\pi\big((1+z w)\log(1+z w)\big)
                         -\tfrac12\log(1+z^2)=0. \tag{13}
\]
For each \(w\) there is at most one root in that open interval. Moreover there is no root if \(\pi(w^3)\le0\).

To prove this, \(J_w(0)=J_w'(0)=0\) and direct differentiation gives
\[
 J_w''(z)=\pi\left(\frac{w^2}{1+z w}\right)
                           -\frac{1-z^2}{(1+z^2)^2}. \tag{14}
\]
On \(0<z<\min(1,z_{\max})\), both terms being compared are strictly positive. The first is log-convex because each term \(w_i^2/(1+zw_i)\), when nonzero, is log-convex on this interval, and a positive weighted sum preserves log-convexity. The second has strictly concave logarithm: the second derivative of \(\log(1-z^2)-2\log(1+z^2)\) is
\(-2(1+z^2)/(1-z^2)^2-4(1-z^2)/(1+z^2)^2<0\).
Thus the log of their ratio is strictly convex. Its value at zero is zero, and its derivative there is \(-\pi(w^3)\). It tends to positive infinity at the upper end, either because the second term tends to zero at \(z=1\), or because the first diverges at a positive-mass minimizing negative coordinate at \(z=z_{\max}\) (or both). If \(\pi(w^3)\le0\), the ratio is strictly above one on this interval. If \(\pi(w^3)>0\), it is strictly below one initially and then crosses one exactly once. For \(z\ge1\) in the allowed domain, the first term in (14) is positive and the second nonpositive. Thus in the first case \(J_w''>0\) throughout, and in the second \(J_w''\) changes sign just once from negative to positive. Integrating twice with the zero initial data proves the assertions about roots of (13): in the second case \(J_w'\) is initially negative then eventually strictly increasing, so \(J_w\) is initially strictly negative and can cross zero at most once during its increasing phase. A root need not exist.

With \(z\) the unique possible root of (13), write \(c_u=\langle u,w\rangle,\ c_v=\langle v,w\rangle\); we require \(c_v\ne0\) as in (2). The remaining \(u\) and \(v\) projections of the full-support equations reduce to
\[
 \begin{split}
 \pi\big(u(1+zw)\log(1+zw)\big)
       &=z c_u\big(1+\tfrac12\log(1+z^2)\big),\\
 t&=\frac{\pi\big(v(1+zw)\log(1+zw)\big)}{z c_v}
                                  -\tfrac12\log(1+z^2).
 \end{split} \tag{15}
\]
This follows by writing \(\log f=\log m+\log(1+zw)\), taking the projections in (2), and dividing by \(m\). Conversely (13) and these two projections imply the full vector equations since \(1,u,v\) form a basis. Thus the interior portion of the finite critical-value set can be obtained by a scalar directional parameter \(w\) on a circle, one uniquely specified scalar root \(z\) if any, and equation (15) for the direction. Edge candidates and vertices are simply retained by (2); no equality at a zero coordinate is omitted in the finite characterization. We do not claim unique directions or an explicit count of distinct roots of (15).

## 6. A simple sufficient bound and a nonsymmetric rational equality example

The finite tests are exact, but one can sometimes certify equality without solving any transcendental critical equations beyond the stationary cubic. We give a conservative explicit bound that produces a genuinely nonsymmetric example.

Let \(M=1/\min_i\pi_i\), and in addition to \(C=\pi(u^2v)\) define \(D=\pi(uv^2)\) and \(E=\pi(v^3)\). For \(u\) with \(\pi(u^3)=0\), the threshold above satisfies
\[
 T_* \le 1+M C^2+\sqrt{M-1}\left(|D|+\frac{|E|}3\right).
 \tag{16}
\]
Indeed take \(f\ge0\) of mean one as \(1+a u+b v\) (scaling does not change (9)). Let \(s=a^2+b^2\). Every entry \(f_i\le1/\pi_i\le M\), so \(1+s=\pi(f^2)\le M\pi(f)=M\). By (7),
\[
 \frac{\operatorname{Ent}(f^2)}2-a^2
 \le b^2+Ca^2b+Dab^2+Eb^3/3
                   -\tfrac12\big((1+s)\log(1+s)-s\big).
\]
The bracket is at least \(s^2/(2M)\): its first derivative vanishes at zero and its second derivative \(1/(1+s)\ge1/M\) on the specified range. Thus the last term is at most \(-a^4/(4M)\). Completing the square,
\(Ca^2b-a^4/(4M)\le M C^2 b^2\).
Divide by \(b^2\ne0\) and use \(|a|,|b|\le\sqrt{M-1}\) to obtain (16).

Here is an exact rational example of rates admitted by the criterion. It has three distinct stationary masses. Set
\[
 \pi=\left(\frac{1004003}{3007503},
            \frac{500500}{1501497},
            \frac{1996000}{5996997}\right),\qquad
 w=(-1,1/500,1001/1000),\qquad u=\frac{w}{\sqrt{1001/1500}} .
\]
The probabilities sum to one, and direct rational calculation gives
\(\pi(w)=\pi(w^3)=0,\ \pi(w^2)=1001/1500\). They are exactly the solution of the three linear constraints \(\sum\pi_i=1,\ \pi(w)=0,\ \pi(w^3)=0\), with \(w\) fixed. Choose \(v\) a centered normalized orthogonal complement. The quantities \(v_iv_j=\delta_{ij}/\pi_i-1-u_i u_j\) are rational by (12). In particular \(v_1v_3=1/2\) and the other two products of distinct coordinates are negative. Thus \(T_{\max}=3\). Direct rational moment identities give
\[
  M<301/100,\qquad
  C^2=\pi(u^4)-1<1/2,\qquad
  D^2=\frac{27}{2002000}< (1/250)^2,\qquad
  E^2=\frac{143136994063}{286284284000}< (71/100)^2 .
\]
For example \(v\) can be formed by normalizing the raw vector
\((w_3-w_2,w_1-w_3,w_2-w_1)_i/\pi_i\); it is orthogonal to \(1,w\). Squares of its moment expressions are rational, so the signs of its normalization are immaterial. The identity \(C^2=\pi(u^4)-1\) follows from expanding \(u^2\) in \(1,u,v\), since \(\pi(u^3)=0\).

Since \(\sqrt{M-1}<71/50\), the right side of (16) is at most
\[
  1+\frac{301}{200}+\frac{71}{50}
             \left(\frac1{250}+\frac{71}{300}\right)<29/10.
\]
Consequently the rates (6) at \(\lambda=1,\ T=29/10\) are strictly positive, rational, and have exactly \(\alpha=1/2\) by Theorem 1. Because all three stationary probabilities are distinct and stationary laws are unique on connected chains, no nonidentity permutation can be a symmetry of these rates. This makes the extension beyond reflection-symmetric chains concrete, without relying on numerical optimization or a conjectural sufficiency of the local bound alone.

## 7. Scope and attribution

The result is a finite critical-value characterization of all equality chains in the reversible three-state setup of [1, Question Q3]. It reduces the fully general input-function inequality to a cubic direction filter, one explicit local number, and the finite candidate-value sets in (2). It gives all stationary-law and rate parameterizations through (5)–(6), rather than only testing a supplied chain. The critical equations themselves are the classical entropy Euler equations already used in [1]; we do not claim to invent that method. The new steps are the exact exclusion of the singular \(b=0\) boundary away from constants, the sharp limiting local number, the all-support reduction with artificial-generator safety, the definability argument for finite critical values, and the rate parameterization. The exact reflection-symmetric and uniform-stationary formulas of [2] remain stronger explicit evaluations of this criterion on those subfamilies. No all-state non-equality LSI value or effective real-exponential root decision is asserted.

The original 2008 paper and current targeted three-state equality literature were checked for the precise scope, including their explicit path families, two-state formula, and cubic obstruction. Initial broad registry and own-title checks found no exact general finite critical-value threshold and generator parameterization. Three independent cold mathematical reviews reconstructed the complete proof with no identified gap. The live registry gate covered 14,045 WRS and 5,280 AIRR records, and the exact current-source/own-title searches found no matching general classification. The rational nonsymmetric witness was checked by the exact integer/rational diagnostic `ThreeStateLogSobolev-NonReflectionRationalEqualityWitness-ExactDiagnostic-20270101.py` (cubic, normalization, all moment bounds, positivity, detailed balance, and strict T interval passed).

## References

[1] G.-Y. Chen, W.-W. Liu, L. Saloff-Coste, *The logarithmic Sobolev constant of some finite Markov chains*, Ann. Fac. Sci. Toulouse 17 (2008), 239–290, [actual PDF](https://www.numdam.org/item/10.5802/afst.1183.pdf), Question Q3 printed p. 242, Theorem 1.1, §2 Euler equations, Lemma 4.4, Theorems 4.1–4.3. Direct classical antecedents.

[2] *When is the ordinary logarithmic Sobolev constant half the gap? Complete three-state reflection-symmetric classification and the uniform triangle*, companion, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/f7b097c67d11ed85925be9b459673276e98b6523/Probability/ChenLiuSaloffCoste-ThreeStateLogSobolev-ExactReflectionSymmetricGapEqualityClassification-UniformTriangle-AllRates-20270101/paper.pdf). Sharp explicit structured evaluations and standard minimizer arguments.

[3] A. J. Wilkie, *Model completeness results for expansions of the ordered field of real numbers by restricted Pfaffian functions and the exponential function*, J. Amer. Math. Soc. 9 (1996), 1051–1094. The real exponential field is o-minimal.

[4] A. J. Wilkie, *O-minimal structures* (survey), Séminaire Bourbaki, Astérisque 326, Exp. 985, pp. 131–142 (2009), [author exposition PDF](https://smf.emath.fr/system/files/2017-08/smf_ast_326_131-142.pdf), especially pp. 137–138 on \(C^p\) cell decomposition and definable finite-family properties.

[5] A. Gabrielov, N. Vorobjov, *Complexity of computations with Pfaffian and Noetherian functions*, [survey PDF](https://www.math.purdue.edu/~gabriea/GV02.pdf), Theorem 3.4. An alternative qualitative uniform-format bound; not used to assert effective comparison of roots.

