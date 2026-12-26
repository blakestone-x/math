# Critical onset and large-layer asymptotics of the Erdős–Rényi layers giant

**Status: independent internal mathematical audits passed for this asymptotic companion to the threshold and exact giant-fraction theorems; priority provisional.** The target remains Hermon's ALEA 15 (2018), 121–149, Question 5.4, p.147, arXiv:1611.01693. This is not a new named open-problem count or a finite-n critical-window statement.

## 1. Fixed-k linear onset at criticality

Use F_j(x)=e^(-x)∑_{r=0}^j x^r/r! for j≥0, F_j=0 for j<0. Fix k≥3. Let C=c_k be the first positive zero of v for the linear ODE
\[
 \binom{u'}{v'}=
 \begin{pmatrix}F_{k-2}&F_{k-1}\\-F_{k-3}&-F_{k-2}\end{pmatrix}
 \binom{u}{v},\quad (u(0),v(0))=(0,1).
\]
The threshold theorem gives 1<C<∞, u(x)>0 for x∈(0,C], v(x)>0 for x∈[0,C), v(C)=0 and v'(C)=−F_{k-3}(C)u(C)<0.

Define on [0,C]
\[
 \begin{aligned}
 Q_0(x)&=F_{k-3}(x)u(x)^2+2F_{k-2}(x)u(x)v(x)+F_{k-1}(x)v(x)^2,\\
 Q_1(x)&=F_{k-4}(x)u(x)^2+2F_{k-3}(x)u(x)v(x)+F_{k-2}(x)v(x)^2,\\
 I_k&=\frac12\int_0^C [u(x)Q_1(x)+v(x)Q_0(x)]\,dx .
 \end{aligned}
\]
Then I_k>0. The exact limiting fraction ρ_k(c) from the giant-fraction theorem has the following expansion:
\[
 \boxed{\quad
 \rho_k(c)=D_k(c-C)+O_k((c-C)^2)\quad(c\downarrow C,\ c>C),
 \qquad D_k=\frac{F_{k-3}(C)u(C)^3}{C I_k}>0 .
 \quad}                                                    \tag{1}
\]
Together with its exact value zero for c≤C, this is a continuous phase transition with strictly positive one-sided linear onset. For k=3 ordinary fourth-order Runge–Kutta integration gives the illustrative values C≈1.5299147, u(C)≈1.4279709 and D_3≈0.9942134; these are not certified digits and are not needed for the proof. The earlier threshold paper certifies the separate bracket 1.528<C<1.532.

### 1.1. Analytic nonlinear boundary problem

The exact giant-fraction theorem characterizes the tree survival from each attempted type (a,x) by the greatest fixed point r_{a,c}(x)∈[0,1], a∈{0,1}, x∈[0,c]:
\[
 r_{a,c}(x)=F_{k-1-a}(x)-e^{-A(x)-B(x)}
                 F_{k-1-a}(x-A(x)),
 \quad
 A(x)=\int_0^x r_{0,c}(y)dy,\ B(x)=\int_x^c r_{1,c}(y)dy.
\]
In particular ρ_k(c)=A(c)/c, A(0)=0 and B(c)=0. The integral functions A,B are continuous; the displayed equation then makes r continuous as well. Consequently A,B solve the ordinary differential equations
\[
 \begin{aligned}
 A'&=F_{k-1}(x)-e^{-A-B}F_{k-1}(x-A),\\
 B'&=-F_{k-2}(x)+e^{-A-B}F_{k-2}(x-A).
 \end{aligned}                                             \tag{2}
\]
Here A(0)=0, B(0)=t(c):=∫_0^c r_{1,c}(y)dy and B(c)=0. For c>C, t(c)>0. One justification is the earlier conservative-bin supercritical construction: all attempted types have a uniform strictly positive survival probability in a conservative model below the actual retained process, since its weighted pending-attempt exploration has bounded increments and uniformly positive conditional drift. Thus r_{1,c}(x)>0 in all possible types, which suffices for the integral. Alternatively t=0 would give A=B=0 by uniqueness in (2), contradicting ρ_k(c)>0.

First show t(c)→0 as c↓C. Couple all c in some bounded range using common independent rate-one Poisson processes of child ages on [0,c_0] at every vertex of a universal finitely branching marked tree, where c_0>C is fixed. For a subtree starting at specified age x≤c and flag a, restricting child marks to [0,c] yields the correct reproduction law. Whenever a vertex is present at both cutoffs c'≤c with its age x≤c', its number of younger children is exactly the same in both, since every newly added age is >c'≥x. The external parent flag is unchanged, and the parent within a coupled descendant path is the same. Hence extending c only adds possible paths, without deleting retained vertices reachable before; survival indicators are nondecreasing with c. This coupling applies to each fixed starting type, including artificial endpoint types if desired.

It follows that for x∈[0,C] the functions r_{a,c}(x) decrease to a pointwise limit \bar r_a(x) as c↓C. Their bounds by 1 give dominated convergence on [0,C]. In the integral from x to c, the extra interval (C,c] contributes at most c−C. Taking the limit in the fixed-point equation proves that \bar r solves the critical fixed-point equation on [0,C]. Its greatest nonnegative solution is the survival probability, identically zero by the critical extinction argument in the threshold proof, valid for every starting type. Thus \bar r=0. The bound on the added interval now gives t(c)→0. No uniform-in-n finite-graph limit is being interchanged here; the argument is entirely on the exact marked-tree fixed point.

For the ODE (2), denote the solution with A(0)=0 and B(0)=t by A(x,t), B(x,t). Extend F_j for j≥0 by the same exponential-polynomial formula to real arguments (and F_j≡0 for j<0) to discuss smooth parameter dependence near the zero solution. The physical evaluations always have x−A≥0, but the analytic continuation simplifies the local differential-equation argument. The vector field is smooth (indeed real analytic) in x,A,B, and the solution at t=0 is identically zero. Standard local continuous/smooth dependence of ordinary differential equations, along the zero solution on a compact interval [0,C+δ], implies that solutions for sufficiently small |t| exist on this entire interval and have Taylor expansions with remainders uniform on it. This can also be obtained directly by the integral equation and Gronwall estimates for the first three parameter derivatives on a small bounded neighbourhood of the zero solution. Write
\[
 A(x,t)=t u(x)+t^2 U(x)+O(t^3),\qquad
 B(x,t)=t v(x)+t^2 V(x)+O(t^3).                 \tag{3}
\]
Here U,V are the second Taylor coefficients, i.e. half the second derivatives in t at zero.

Use the identity F_q+F_q'=F_{q-1} for every integer q, including q=0 and negative indices. For the function
G_q(A,B;x)=F_q(x)-e^{-A-B}F_q(x-A),
its linearization at A=B=0 is F_{q-1}(x)A+F_q(x)B; its quadratic term is
\[
 -\tfrac12[F_{q-2}(x)A^2+2F_{q-1}(x)AB+F_q(x)B^2].
\]
Substituting into (2) shows that the first Taylor coefficients are exactly u,v of the linear critical problem and that the second coefficients solve
\[
 \binom{U'}{V'}=
 \begin{pmatrix}F_{k-2}&F_{k-1}\\-F_{k-3}&-F_{k-2}\end{pmatrix}
 \binom{U}{V}+\frac12\binom{-Q_0}{Q_1},
 \qquad U(0)=V(0)=0.                           \tag{4}
\]
The stated Q_0,Q_1 are evaluated using u,v. All functions are defined on the compact extended interval for smoothness; their positivity is only needed up to C.

Let W=uV−vU. The homogeneous terms in W' cancel because the coefficient matrix in the linear system has zero trace, as can also be checked by direct expansion of u'V+uV'−v'U−vU'. Hence
\[
 W'=\tfrac12(uQ_1+vQ_0),\qquad W(0)=0.
\]
All F_j are nonnegative for x≥0. For x∈(0,C) both u,v are positive and, for example, the v·F_{k-1}v² term is strictly positive. Thus I_k=W(C)>0. Since v(C)=0 and u(C)>0,
\[
 V(C)=I_k/u(C)>0.                               \tag{5}
\]

Define H(c,t)=B(c,t)/t for t≠0, with H(c,0)=v(c). This is smooth near (C,0), by writing it as ∫_0^1 ∂_t B(c,st)ds. We have
\[
 H(C,0)=0,\quad \partial_c H(C,0)=v'(C)<0,\quad
 \partial_t H(C,0)=V(C)>0 .
\]
The implicit-function theorem gives the unique nearby root t=t_*(c) with t_*(C)=0,
\[
 t_*(c)= -v'(C)(c-C)/V(C)+O((c-C)^2).
\]
For c>C close to C the actual survival solution satisfies t(c)>0 and t(c)→0, and its boundary condition B(c,t(c))=0 implies H(c,t(c))=0. By local uniqueness it is precisely t_*(c); no assertion about other nonlocal nonlinear fixed points is required. Using (3),
\[
 \rho_k(c)=A(c,t(c))/c
 = \frac{u(C)}{C}\frac{-v'(C)}{V(C)}(c-C)+O((c-C)^2).
\]
Now use v'(C)=−F_{k-3}(C)u(C) and (5) to obtain (1).

## 2. Large number of layers: factorial approach to one

The sharp critical values satisfy the following asymptotic as k→∞:
\[
 \boxed{\quad c_k-1\sim \frac{e^{-1}}{(k-1)!}. \quad}       \tag{6}
\]
This is an asymptotic statement about the fixed-layer threshold constants themselves, not a finite-n result for k growing with n.

To prove it, put C=c_k, and express the critical harmonic pair from the threshold proof on normalized age s=x/C∈[0,1]. The positive unfiltered operator is
\[
 (P f)_a(s)=\int_0^s f_0(y)dy+\int_s^1 f_1(y)dy,\qquad a=0,1,
\]
and define the positive linear functional
\[
 \mu(f)=\int_0^1[(1-s)f_0(s)+s f_1(s)]ds .
\]
By Fubini P²f is the constant pair μ(f), and μ(P f)=μ(f); also μ(1)=1. The actual scaled critical mean operator is C(P−E), where the positive deficit operator E replaces each factor 1 in the two integrals for a type (a,s) with the corresponding lost probability Q_{k-2-a}(Cs) or Q_{k-1-a}(Cs), writing Q_j=1−F_j in this section (not to be confused with the quadratic forcing functions of §1). In particular
\[
 0\le E\le qP,\qquad q=1-F_{k-3}(C)
\]
on positive pairs, since F_j decreases as x grows and increases as j grows.

The threshold theorem already shows C→1 as k→∞. We will need the stronger estimate k(C−1)→0 before deriving the leading term; it follows easily by a test with the constant pair. Put q_2=1−F_{k-3}(2). Then q_2→0 faster than any negative power of k by the Poisson factorial tail. For all sufficiently large k set c=1+2q_2<2. The actual mean operator on that age interval applied to 1 is bounded below by c(1−q_2)>1, since every retention factor in its two integrals is at least 1−q_2. This is a strict positive supereigenfunction, hence by comparison against the exact critical or subcritical pair in the threshold proof c>c_k. Consequently
\[
 0<C-1<2q_2,\qquad k(C-1)\to0,\qquad C^k\to1.
\]

Normalize the positive critical harmonic pair f by μ(f)=1, so f=C(P−E)f. From the positive-operator comparisons C(1−q)P≤C(P−E)≤CP and iteration twice,
\[
 C^2(1-q)^2\le f_a(s)\le C^2 \quad\text{uniformly in }a,s.
\]
Here P² f=1 by the normalization. As C→1 and q≤q_2→0, this gives f→1 uniformly. Integrating the critical equation against μ and using μ(Pf)=1 gives the exact identity
\[
 C-1=C\,\mu(E f).
\]
Since E is positive and f→1 uniformly, \mu(E f)∼\mu(E1); the latter is strictly positive for finite k,C>0. Expanding its two rows explicitly,
\[
 \mu(E1)=\int_0^1
 \bigl[s^2 Q_{k-3}(Cs)
 +2s(1-s)Q_{k-2}(Cs)+(1-s)^2 Q_{k-1}(Cs)\bigr]\,ds. \tag{7}
\]
The flag-0 weight is 1−s and younger-neighbour interval length s; the flag-1 weight is s, which gives the s² coefficient on the largest deficit Q_{k-3}.

Set N=k−2. For r≥N and 0≤x≤2, the Poisson tail satisfies uniformly
\[
 \PP(\Poi(x)\ge r)=e^{-x}x^r/r!\,(1+O(1/r)),
\]
with the value zero at x=0 interpreted on both sides. Indeed the remaining series divided by the first term is between 1 and ∑_{j≥0}(2/(r+1))^j. Thus the first summand of (7) contributes
\[
 (1+O(1/N))\frac{C^N}{N!}\int_0^1 e^{-Cs}s^{N+2}ds
 \ \sim\ \frac{e^{-1}}{N!(N+3)}.
\]
For the equivalence, C^N→1, and the probability density (N+3)s^{N+2} concentrates on s=1; e^{-Cs} converges uniformly to e^{-s}. The second summand's contribution is
\[
 O\left(\frac{C^{N+1}}{(N+1)!}
        \int_0^1 s^{N+2}(1-s)ds\right)
 =O\left(\frac{C^{N+1}}{(N+1)!(N+3)(N+4)}\right),
\]
smaller by O(N^{-2}) than the first. The third is
\[
 O\left(\frac{C^{N+2}}{(N+2)!}
        \int_0^1 s^{N+2}(1-s)^2 ds\right)
 =O\left(\frac{C^{N+2}}{(N+2)!(N+3)(N+4)(N+5)}\right),
\]
smaller by O(N^{-4}). These beta integrals are exact up to the displayed bounded constants. Hence (7)∼e^{-1}/[N!(N+3)]∼e^{-1}/(k−1)!, and (6) follows using C→1 in the integrated harmonic identity.

## 3. Scope and source credit

The original source is J. Hermon, *Infinite and Giant Components in the Layers Percolation Model*, ALEA 15 (2018), 121–149, DOI 10.30757/ALEA.v15-06, Question 5.4, p.147; arXiv:1611.01693. The fixed-c threshold and exact giant-fraction manuscripts use the source model and were separately internally audited. The present asymptotic statements are consequences of that program's new candidate characterization, not claims that Hermon explicitly conjectured these two additional constants. The smooth ODE, Poisson identities and positive-operator comparisons are classical tools; the specific coefficients and asymptotics are the candidate contribution.

The original source, author's publication list, exact IDs, numbered question and conventional ER layers/critical giant threshold searches were already checked for the underlying theorem. Focused onset-slope / large-layer derivative / factorial critical threshold queries provide no identified matching theorem as of December 26, 2026 (specialist archive coverage not exhaustive). Two independent mathematical audits passed; specialist priority completeness remains unresolved. No formal Lean verification, external peer review, exact high-precision coefficient certificate, finite-n critical-window scaling, CLT, or joint growing-k/n limit is claimed.

