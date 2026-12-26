# Why the constant-queue branch is special to three queues near the first critical update period

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `1d851315c4df30e365d7bad99298f1be8d1f4d13fcd41a0f064ae5811005cd44`. Local balanced swapped branches only, not arbitrary nonsymmetric solutions or global restabilization. The joint geometry audit above also independently checks this companion.


Analytical companion to the exact second-critical Floquet and supercritical symmetry-breaking theorem for Doldo–Pender arXiv:2104.13350, DOI 10.1142/S0218127422300063. Their §4, PDF index 35, explicitly asks for insight into the observed three-queue specificity as well as computation of the second critical value. This companion gives an all-dimension local structural explanation, and the exact parameter boundary for initial three-queue branch stability. It does not classify arbitrary nonsymmetric periodic orbits or claim global instability for every higher-dimensional stationary branch at all delays. Independent internal mathematical audits passed; priority provisional.

## 1. The balanced swapped branch with stationary coordinates

Let N=2m+s, integers m,s≥1, R=λθ/μ>N. Write a=exp(−μΔ), K=R(1−a). The exact sampled map is F_i(x)=a x_i+K p_i(x), p_i=e^(−x_i)/Σ_j e^(−x_j). Every periodic state has coordinate sum R. Consider a balanced symmetry branch consisting of m entries of value u−d, m entries u+d, and s stationary entries all equal to w, with d>0. The map swaps the two size-m groups and leaves stationary entries unchanged. Indeed any collection of coordinates individually fixed throughout such a cycle must have equal values: their fixed-point equations w_i=R e^(−w_i)/Z imply w_i e^(w_i)=R/Z, strictly increasing for nonnegative w_i. This observation does not force arbitrary other oscillatory coordinates into just two groups; that is the balanced two-level branch under study.

Let z=s w/R be total stationary probability mass, P=1−z, t=tanh d, D=d/t. Sum constraint gives u=R P/(2m). The stationary softmax equation is
    log[z/P]+log[(2m/s)cosh d] = R(s−Nz)/(2ms).
For every d≥0 it has exactly one z∈(0,s/N], by strict monotonicity in z. Differentiate:
    z' = − zP t/[1+(RN/(2ms)) zP].
The swap condition is
    b(d)=2m D/P=R(1−a)/(1+a),
    μΔ(d)=log[(R+b)/(R−b)].
The exact two-level orbit is strictly positive as in the three-queue case. At d=0, z0=s/N, b0=N, and
    z=z0− ms d²/[N(N+R)]+O(d⁴),
    b=N[1+(1/3−s/(2(N+R)))d²+O(d⁴)].
Because R>N and s<N, the coefficient of d² is >1/12. Thus a nontrivial branch exists uniquely locally beyond the first critical period μΔ₁=log[(R+N)/(R−N)] and tends to the symmetric state as d↓0. No global uniqueness for arbitrary s is needed here.

## 2. Exact reduced Floquet and stationary splitting tests

Let M be F followed by the permutation swapping the two equal-sized active groups. Then M²=F², and M fixes the branch state. The two-dimensional subspace of vectors constant on each of the three groups and with sum zero is invariant under DM. Choose orthonormal basis: first difference between the active groups, with entries ±1/sqrt(2m), zero on stationary group; second has entries sqrt[s/(2mN)] on both active groups and −sqrt[2m/(sN)] on the stationary group. The softmax covariance entries, by direct expectation of these two coordinate functions under p, are
    C11=P(1−P t²)/(2m),
    C22=(N/s) zP/(2m),
    C12=sqrt(N/s) zP t/(2m).
Swapping groups negates only the first basis vector. Thus on this plane
    DM = [A H; −H B],
    A=−a+(1+a)D(1−P t²),
    B=a−(1+a)(N/s) zD,
    H=(1+a)sqrt(N/s) zD t.
Define c=2m/(RP) and
    E=(1+c−t²)(1−(N/s)zD)+ z t².
Exactly as in the three-queue case,
    det(I+DM)=(1+a)² D E.
(The cross H² cancels the z²D² t² term arising from expanding the product.) On any real matrix, a negative det(I+DM) on this plane implies a real eigenvalue <-1: its characteristic polynomial is negative at −1 and tends to +∞ as its argument tends to −∞. Hence the actual F² is unstable.

At small d, c(0)=N/R and
    (N/s) zD=1+[1/3−m/(N+R)]d²+O(d⁴).
Then
    E=[(m−s)(N−2R)/(3RN)] d²+O(d⁴).
In particular if s=1 and m≥2, N≥5 and R>N, the coefficient is strictly negative. The one-stationary-coordinate balanced swapped branch is unstable immediately beyond the first threshold in every odd dimension N≥5. This statement is uniform as a local asymptotic for each fixed parameter choice; not a global claim.

If s≥2, there is also an independent stationary group internal perturbation with sum zero supported on those s coordinates. These form an (s−1)-dimensional eigenspace of DM, with eigenvalue
    a−K z/s = a−(1+a)b z/s.
Indeed p·v=0 on this space and permutation fixes it. Since
    b z/s = D [(z/P)/(z0/P0)]
           = 1+[1/3−N/(2(N+R))]d²+O(d⁴)
           = 1+(2R−N)d²/[6(N+R)]+O(d⁴),
this eigenvalue is strictly below −1 for all sufficiently small d>0. Thus every such branch with s≥2 stationary coordinates is unstable as well, irrespective of m. (No need to analyze internal active-group splitting once a certified unstable mode exists.)

It follows: among these balanced swapped two-level cycles with at least one stationary coordinate, the only possible dimension for hyperbolic attraction directly beyond the first threshold is N=3,m=s=1. Arbitrary nonsymmetric orbit classes, including different oscillation amplitudes among active queues, are not classified. Nor does this exclude possible restabilization farther from first critical; numerical tests indeed suggest some higher-dimensional branches can have E>0 at much larger R and intermediate d.

## 3. Exact initial-stability load threshold for three queues

Now m=s=1, N=3, R>3. The parent theorem established global monotonic branch parameter and exact two Jury tests E>0, J=1−det DM>0; the third determinant is always positive. As d→0, J→2>0. The coefficient of d² in E vanishes identically for every R. Let v=tanh²d and k=R+3. Then z(v) solves
    z_v=−z(1−z)/[2(1−v)(1+3Rz(1−z)/2)]
and D(v)=atanh(sqrt(v))/sqrt(v). Analyticity at v=0 follows from the analytic implicit softmax equation. Its expansion is
    z=1/3+z1 v+z2 v²+z3 v³+O(v⁴),
    z1=−1/(3k),
    z2=−1/(6k)+1/(4k³),
    z3=−1/(9k)+1/(4k³)+1/(6k⁴)+(R/12−1/8)/k⁵.
For verification, write g=z(1−z), F(g)=g/(1+3Rg/2) so z_v=−F(g)/(2(1−v)). At zero g0=2/9, F0=2/(3k), F′0=9/k², F″0=−81R/k³, g1=z1/3, g2=z2/3−z1². Matching v^0,v^1,v² terms gives the displayed coefficients directly.

Put L=1+c−v, U=1−3zD, so E=LU+zv. With D=1+v/3+v²/5+v³/7+O(v⁴), U0=0, and
    U1=−1/3+1/k,
    U2=−1/5+5/(6k)−3/(4k³),
    U3=−1/7+7/(10k)−1/k³−1/(2k⁴)+(3/8−R/4)/k⁵,
    L0=k/R,
    L1=−1−3/(2Rk),
    L2=−3/(4Rk)+3/(4Rk²)+9/(8Rk³).
The coefficient of v vanishes (L0 U1+1/3=0). The v² coefficient L0 U2+L1 U1+z1 simplifies exactly to
    e2(R) = [8R³−18R²−54R+81]/[60R(R+3)²].
The polynomial p(R)=8R³−18R²−54R+81 has derivative 24R²−36R−54>0 for R>3, p(3)=−27<0 and p(4)=89>0. Define R0 its unique root in (3,4), approximately 3.3619596895. Therefore the branch is locally hyperbolic attracting for all sufficiently small d>0 if R>R0, and unstable if 3<R<R0.

The boundary R=R0 is also unstable. Indeed exact integer evaluations 100³ p(336/100)=−188352, 100³ p(337/100)=777824 show R0∈(3.36,3.37). By simple rational interval substitution in the explicit coefficient formulas above, uniformly on this interval,
    L0∈[1.887,1.896], L1∈[−1.071,−1.069], L2∈[−0.02833,−0.02811],
    U1∈[−0.17636,−0.17609], U2∈[−0.07210,−0.07187],
    U3∈[−0.03721,−0.03701], z2∈[−0.02524,−0.02519].
All endpoints are terminating rationals, obtained by outward rounding natural interval arithmetic using k∈[6.36,6.37]; in particular no fitted derivative value. Thus
    e3=L0 U3+L1 U2+L2 U1+z2
       ≤ −1.887·0.03701+1.071·0.07210+0.02833·0.17636−0.02519
       < −0.012.
At R=R0, e2=0, so E=e3 v³+O(v⁴)<0 for small v>0. Combining all cases, the balanced three-queue branch is locally hyperbolic attracting directly after the first critical update interval if and only if R>R0. For R=10 the parent certified unique later transition and stable symmetry-breaking emergence. R>R0 here is a local assertion; arbitrary-R later critical values can be computed using parent scalar Jury criterion, but no claim of a unique later transition for all R.

## 4. Scope

This gives a precise all-dimensional symmetry-branch explanation of the source observation: N=3 is exceptional because the leading quadratic transverse instability cancels when the active pair consists of one queue each and there is exactly one stationary queue, and a calculable quartic sign determines attraction. Higher-dimensional balanced branches have a transverse instability already at quadratic order, from the group-level mode or a stationary internal splitting mode. This is not a theorem of global uniqueness of all attracting cycles. The parent result addresses the source’s numerical second threshold at specified load R=10; this companion strengthens the local source question, not a separate conjecture count. 
