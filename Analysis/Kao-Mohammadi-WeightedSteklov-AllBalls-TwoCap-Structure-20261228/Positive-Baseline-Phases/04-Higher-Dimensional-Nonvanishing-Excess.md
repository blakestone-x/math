# All higher ball dimensions: exact one-pole/two-pole phase at a resolvent-defined excess mass
Internally audited proof. This is distinct from [the planar phase](03-Planar-Nonvanishing-Excess.md), which gives a flat leading split profile at M=2π. In dimensions n+1≥3 the critical phase is NOT flat: the only maximizing limiting splits are one pole or two equal opposite poles. This theorem gives the full higher-dimensional limiting optimizer selection and exact threshold, not merely an operator model or a restricted conjecture.

## 1. Statement and priority
Source Kao–Mohammadi, Extremal Eigenvalues of Weighted Steklov Problems, arXiv:2509.22398v2 https://arxiv.org/html/2509.22398v2, Applied Mathematics & Optimization 93 (2026), article83 DOI10.1007/s00245-026-10438-8; positive lower/upper density bounds and mass, §4. Prior Sun arXiv:2612.11040v2 https://arxiv.org/html/2612.11040v2 proves planar zero-baseline equal antipodal arcs; no contradiction or new claim for that named problem. Denis S. Grebenkov DOI10.1137/24M1689697 and Grebenkov–Ward DOI10.1017/S0956792525100284 prior small-patch mixed Steklov–Neumann Green-operator asymptotics credited. Classical Riesz rearrangement inequality, compact positive-kernel Perron simplicity, rank-one Schur complement and the Stieltjes representation below are established standard tools; distinct here is their combination into an exact higher-dimensional global split phase for positive baseline and nonvanishing excess. Parent geometry13582B classifies global minimizing densities as at most two antipodal caps, and parent10758B establishes uniform small-cap inverse DtN Riesz operator asymptotics. Those are dependencies only as specified below; the actual split phase is new. Parent5762B covers vanishing excess finite-contrast regimes, and energy8311B resolves planar nonvanishing excess. Targeted earlier searches in these papers found no matching higher-dimensional nonvanishing phase; Current exact-source, repository and indexed registry searches found no matching higher-dimensional phase; external priority remains provisional. No physical hardware claim.

Let B⊂R^(n+1) unit ball with n≥2 boundary dimension, omega=area(S^n), κ_n=volume(unit n-ball). Admissible densities 1≤rho≤1+b, total mass omega+bA, A→0. Cap union E has antipodal component areas tA and (1−t)A, t∈[0,1], empty allowed. Set rho_E=1+b1_E, M=lim bA∈(0,∞], η=M/(omega+M) (η=1 if M=∞), a=1/n, q=2^(-a). Define T as the Riesz potential integral operator on L² of Euclidean unit n-ball with ordinary Lebesgue measure, kernel |x−y|^(1−n). Let R=T/||T||, a positive compact self-adjoint norm-one operator. Let e be its normalized constant vector, v=R^(1/2)e, and define
    l(η)=||R−η v⊗v||,     c_n=2||T||/[omega(n−1) κ_n^a].
This positive rank-one-depressed operator is defined for 0≤η≤1. Let
    Q=⟨v,(R−q I)^−1 v⟩.
We prove Q>1 and hence the threshold
    η_c=1/Q∈(0,1),     M_c=omega/(Q−1)∈(0,∞).
The inverse above exists because λ2(R)<q<1, established below. Then
    sup_(0≤t≤1) λ_1(rho_E)^(-1) /[b c_n A^a]  → max{l(η),q}.       (1)
Every limiting maximizing split is:
- M<M_c: t=0 or 1 only (asymptotically one pole);
- M>M_c, including M=∞: t=1/2 only (asymptotically equal opposite caps);
- M=M_c: t=0,1,1/2 only, with a strict leading gap at every other split (unlike the planar flat phase).
All these are exact maximizers of the limiting profile. The statement about maximizing splits means any accumulation point of exact optimizing splits belongs to the specified set; not that all three branches must occur for sequences of exact finite-A optimizers at criticality. If the parent structural theorem is used, (1) and these cluster statements also hold for unrestricted global minimizers over all admissible measurable densities. Single-cap versus equal-cap comparison is strict in either noncritical regime for all sufficiently small A along the path. No exact finite-A split or critical subleading selection claim. For arbitrary fixed positive baseline α, replace M by excess mass divided by α.

## 2. Uniform spectral profile for every split
On the sphere, J inverse ordinary DtN on mean-zero L², extended zero on constants. Let S=P_E J^(1/2) on energy coordinates, T_E=SS*=P_E J P_E. Exact weighted variance after subtracting weighted mean gives reciprocal eigenvalue
    ||J+b S* Q_E S||,    Q_E=I−η_A e_E⊗e_E,
where e_E=1_E/√A, η_A=bA/(omega+bA). Thus its difference from b||Q_E^(1/2) T_E Q_E^(1/2)|| lies between 0 and1 because J positive compact of norm1. As bA→M>0, b A^a→∞, so additive1 negligible uniformly (also for M=∞). The same proof works whenever bA^a→∞ and η_A has a limit, including η=0.

The parent10758B directly proves for a single cap of area s↓0 that under unitary exponential-coordinate pullback to unit Euclidean ball,
    T_C/[c_n s^a] → R
in operator norm. For clarity the exact local kernel J(x,y)~2|x−y|^(1−n)/[omega(n−1)], the chart Jacobians and relative chord convergence give uniform norm convergence by Schur's bound on near-diagonal integral O(ε). The same result and normalization remain valid for the area coordinate s. Under these pullbacks, the normalized cap constant converges in L² to e because cap Jacobian divided by its mean tends uniformly to1. As s≤A, the error supremum over 0<s≤A tends to zero. Off-diagonal cross blocks of antipodal caps have Hilbert–Schmidt norm O(√(s(A−s)))≤O(A)=o(A^a), by the bounded Green kernel there. Therefore on the fixed direct sum L²(ball)⊕L²(ball), uniformly over t∈[0,1],
    T_E/[c_n A^a] = D_t+o_norm(1),
    D_t=diag(t^a R,(1−t)^a R).
At an empty cap insert an abstract dummy zero block; it changes no nonzero spectrum. Unit constants e_E after pullback differ by o(1) uniformly from w_t=(√t e,√(1−t)e). Thus Q_E→M_t=I−η w_t⊗w_t in norm uniformly; square roots converge uniformly as well, e.g. approximate sqrt on [0,1] by a polynomial and expand product differences, since positive contractions. Even at η=1 there is no inversion of Q_E. The exact normalized limiting profile is
    L_η(t)=||M_t^(1/2) D_t M_t^(1/2)||
          =||D_t−η u_t⊗u_t||,  u_t=D_t^(1/2)w_t
          =(t^((1+a)/2)v, (1−t)^((1+a)/2)v).
Here last norm equality uses XX* and X*X, not matrix equality. Profile convergence is uniform on the whole split interval, also uniform over η_A in [0,1] when expressed using η_A rather than η. The limiting operator positive compact. Profile symmetric and continuous; at t=1 it is l(η); at t=1/2 it is exactly q, since D=q diag(R,R), and its antisymmetric top eigenvector (φ,−φ) is orthogonal to u, where φ is unit positive top eigenfunction of R.

## 3. Spectral gap below q for the Riesz operator
R is compact by truncate kernel near diagonal (bounded kernel on bounded domain gives Hilbert–Schmidt; removed part Schur norm O(ε)). Positivity as a quadratic form follows from the parent operator-norm limit of positive compressions; equivalently the standard positive Fourier multiplier of Riesz potential. Its strictly positive kernel gives a nonnegative unit top eigenfunction φ and simplicity: replacing a sign-changing real maximizing eigenfunction by its absolute value strictly increases its energy, violating the norm maximum; a nonnegative eigenfunction is strictly positive a.e. by kernel integral, and any independent top eigenfunction can be orthogonalized to φ and must change sign. In particular ⟨v,φ⟩=⟨e,φ⟩>0.

If a real eigenfunction f for any other positive eigenvalue z is orthogonal to φ it changes sign on sets of positive measure. Write f=f_+−f_− and let their support volume fractions be p and r in unit ball, with p+r≤1. Multiplying eigen-equation by f_+ gives
    z||f_+||²=⟨f_+,R f_+⟩−⟨f_+,R f_−⟩ < p^a ||f_+||².
The strict cross term comes from strictly positive kernel. The upper self-energy bound is exact Riesz rearrangement: extend by zero, symmetric decreasing rearrangement contracts support to a ball of volume fraction p, preserves L² norm and increases the self-interaction of the nonnegative function with radial decreasing kernel |x−y|^(1−n). The norm on that smaller ball is exactly p^a||T|| by spatial scaling. Similarly z<r^a. Hence z<min(p,r)^a≤2^-a=q. Compactness implies the second eigenvalue λ2(R)<q (define zero if no second positive eigenvalue). This verifies the strict gap used in all resolvents and inertia steps.

## 4. Rank-one scalar criterion
Fix η∈(0,1] and let L=max{q,l(η)}. Then q≤L<1, because l(η)<1: a unit maximizer at1 would have to be φ by simplicity and the rank-one subtraction would be strictly positive. At any t≥1/2 let s=1−t. If t^a<L, the profile is at most t^a<L by positive rank-one subtraction. If t^a=L and t>1/2, D_t has unique top eigenvector (φ,0) at L, all other eigenvalues below; it is not orthogonal to u, hence the profile is strictly below L for η>0 by compactness and the same equality argument. If t^a=L at t=1/2, then L=q and equal split attains q exactly.

It remains to consider t^a>L, which forces t>1/2. D_t−LI then has exactly one positive eigenvalue, t^a−L, and all other spectrum strictly negative and bounded away from zero (because λ2(R)<q≤L, and s^a<L). Define
    Q_L(t)=⟨u_t,(D_t−LI)^−1u_t⟩.
The profile L_η(t)≤L iff η Q_L(t)≥1. Indeed in the one-positive-direction decomposition write D_t−LI=diag(c,−B), c>0, B bounded positive invertible, and u=(u0,u_-). The negative block of D_t−LI−η uu* is −(B+η u_-u_-*) strictly negative. Its Schur complement on the positive one-dimensional line equals
    c−η |u0|²/[1+η⟨u_-,B^-1u_-⟩],
by the rank-one inverse identity. It is nonpositive iff
    η[|u0|²/c−⟨u_-,B^-1u_-⟩]≥1,
exactly stated. Strict inequality yields strictly negative bounded operator (Schur factorization by bounded invertible triangular block transformations), hence strict profile L_η(t)<L. This applies at t=1 as well, with dummy block eigenvalue0 and zero vector there.

Use spectral resolution Rφ_j=z_jφ_j, including kernel basis if needed, z_1=1 and 0≤z_j<q for j>1; e weights w_j=|⟨e,φ_j⟩|², sum1 and w_1>0. Then
    Q_L(t)=sum_j w_j [t z_j t^a/(z_j t^a−L)+s z_j s^a/(z_j s^a−L)].      (2)
Series absolutely convergent because denominators separated for each fixed t, L. At t=1, profile l(η)≤L by definition, so η Q_L(1)≥1 from the criterion.

## 5. Exact scalar monotonic comparison from the Stieltjes representation
We show Q_L(t)>Q_L(1) whenever 1/2<t<1 and t^a>L. For every subleading z<q≤L, the contribution in brackets of (2) is
    −sum_(k≥1)(z/L)^k [t^(1+ka)+s^(1+ka)] ≥ −sum_(k≥1)(z/L)^k,
since t+s=1 and 1+ka>1. This is exactly that eigenvalue's endpoint contribution; for z=0 it is zero.

For z=1 put t0=L^(1/a)≥1/2, x=t/t0>1, y=s/t0∈(0,1), so x+y=C=1/t0≤2. Its bracket is
    1+t0[x/(x^a−1)+y/(y^a−1)].
We compare with x=C,y=0. The required real identity, for 0<a<1 and positive z≠1, is
    1/(z^a−1)=1/[a(z−1)] + ∫_0^∞ μ_a(dr)/(z+r),          (3)
    μ_a(dr)=[sin(πa) r^a/(π(1−2r^a cos(πa)+r^(2a)))]dr.
To verify rather than assume (3), use principal branch on the complex plane cut along negative real axis. The difference F(z)=1/(z^a−1)−1/[a(z−1)] is holomorphic on that plane (simple pole at1 canceled; there are no other zeros of z^a−1 in principal branch), bounded near zero, O(|z|^-a) at infinity. Cauchy's formula on keyhole contour around negative axis therefore yields F(z)=−(1/π)∫_0∞ Im F(−r+i0)/(r+z)dr. Direct imaginary part equals minus the displayed positive density times π. Circle arcs disappear (near zero bounded and away from z; infinity decays); integral converges since density O(r^a) near0, O(r^-a) near∞. This proves (3), extends at z=1 after subtracting pole, and the product below extends continuously at z=0.

Multiplying (3) by z gives
    z/(z^a−1)= (1/a) z/(z−1)+ H(z),
    H(z)=∫_0∞ [z/(z+r)] μ_a(dr).
H is finite on [0,C] including H(0)=0, continuous by domination, strictly concave there: for each r>0 integrand z/(z+r) strictly concave and μ positive. Since x+y=C and x,y>0, strict concavity implies H(x)+H(y)>H(C)+H(0) (write both as convex combinations of endpoints and add).

For the pole terms,
    x/(x−1)+y/(y−1)=2+(C−2)/[(x−1)(y−1)].
The last ratio is nonnegative since C≤2 and denominator negative. With fixed C and x>1>y=C−x, the magnitude (x−1)(1−y) increases with x, hence the ratio decreases or stays zero, so the pole sum is at least its value at x=C,y=0. (C>1 because L<1.) The strictly concave H comparison makes the whole top bracket strictly greater than endpoint. Since w_1>0 and all other brackets are at least their endpoint values, (2) proves Q_L(t)>Q_L(1).

Then η Q_L(t)>η Q_L(1)≥1; Section 4 gives strict profile L_η(t)<L for every nonendpoint, nonequal split in this last case. All remaining t already handled. Thus for every 0<η≤1 exactly
    max_t L_η(t)=max(q,l(η)),
with maximizers only as determined by whether q or l is larger or equal. η=0 is immediate from D_t alone; endpoints unique then as l(0)=1.

## 6. Nondegenerate finite threshold, including large-excess symmetric phase
Need prove l(1)<q, not assume a property of mean-zero Riesz norm. Since ||R−v v*|| equals ||(I−ee*)R(I−ee*)|| by XX*/X*X, l(1) is maximal Riesz quadratic quotient over f⊥e. If it is zero the desired strict inequality immediate. Otherwise compactness gives a unit real maximizer f with mean zero, hence both sign parts nonzero. Let t be positive support volume fraction and s=1−t; negative support fits volume fraction s (including unused area if f vanishes on a set). Rearrange f_+ and f_− separately to concentric smaller Euclidean balls of volume fractions t and s, padding by zero on any unused portion. Then pull both to the fixed unit ball by isometric dilation, with negative sign retained for second component, yielding pair g=(g1,g2) of total L² norm1. In explicit ordinary measure coordinates g1(z)=√t f_+^*(t^a z), g2(z)=−√s f_-^*(s^a z). Normalized integrals obey √t⟨e,g1⟩+√s⟨e,g2⟩=⟨e,f⟩=0, so M_t g=g for η=1. Scaling and Riesz rearrangement give
    ⟨g,M_t D_t M_t g⟩=⟨g,D_t g⟩
       ≥⟨f_+,R f_+⟩+⟨f_−,R f_−⟩
       >⟨f,R f⟩=l(1).
The last strict gap is twice the positive cross term that is absent after sign separation. Since M_t is orthogonal projection for η=1, its compressed norm is exactly L_1(t). Section 5 proved max_t L_1(t)=max(q,l(1)); the strict inequality therefore forces l(1)<q. No appeal to the unknown exact value of the second eigenfunction or a zero-baseline optimizer theorem.

Now at t=1 and target L=q, the same one-positive-direction Schur criterion gives l(η)≤q iff η Q≥1, where Q=Q_q(1)=⟨v,(R−qI)^−1 v⟩. Strict version gives l(η)<q iff η Q>1; necessity of strict follows because zero Schur complement yields zero eigenvector of D−qI−η vv*, hence top eigenvalue q. Since l(1)<q, Q>1. It is finite real by λ2(R)<q. Thus η_c=1/Q in (0,1), and M_c as claimed. For η<η_c, l(η)>q; at equality l=q; above l<q. Together with unique maximizing split classification from Section 5, this proves all leading phases. At critical, unlike the planar a=1 case, strictness of H forces only endpoint pair and center, not flat curve.

## 7. Transfer to exact optimizing densities and scope
Uniform profile convergence from Section 2 and compact split interval imply any exact or asymptotically optimizing sequence of splits has accumulation points in limiting argmax. Parent13582B structural theorem puts every global minimizing density in the cap-union family, so same holds globally. This does not assert finite-A global minimizers exactly single or equal, nor subleading phase selection at critical. The threshold is an exact scalar resolvent of a fixed dimension Riesz operator; a closed elementary numerical constant is not needed. This gives full all-dimensional symmetry selection at nonvanishing mass, spanning M→∞ and the small positive mass side, and is different from the previously solved vanishing-mass and circle programs. Two independent cold mathematical reviews passed the spectral comparison, Stieltjes identity, Schur and sign-separation argument. External review remains pending.