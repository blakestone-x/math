# The cube uniquely minimizes the fundamental clamped biharmonic eigenvalue with any nonnegative tension, among all rectangular boxes in every dimension

Independently internally audited theorem, 28 December 2026. Exact dimension-free pair-geometric-mean comparison. Pure spectral mathematical theorem, no physical plate, device, material, engineering or experimental claim.

## 1. Source and priority

D. Buoso and P. Freitas, *Extremal eigenvalues of the Dirichlet biharmonic operator on rectangles*, Proc. AMS 148 (2020), DOI 10.1090/PROC/14792, arXiv:1908.06483v1, https://arxiv.org/html/1908.06483v1. Their §3 formulates the numerical conjecture that square minimizes principal clamped eigenvalue among fixed-area rectangles. D. Krejčiřík, V. Lotoreichik and R. Sannipoli, *The square is the optimal Dirac rectangle*, arXiv:2612.22194v1 (14 Dec 2026), https://arxiv.org/html/2612.22194v1 §1 explicitly identifies the clamped biharmonic square question as still open, distinct from their own Dirac resolution. The earlier December manuscript *The square uniquely minimizes the fundamental clamped-plate eigenvalue among rectangles: elementary quantitative form proof*, exact10122B, already independently audited and published within this program, proves the planar zero-tension result; the original planar conjecture is not counted anew. The separate planar mixed-tension manuscript by the energy lane, exact8379B, *Buoso–Freitas–Leylekian ClampedPlate AllNonnegativeTensions AllRectangles*, is credited for the all-tension planar result. The present stronger theorem handles all rectangular boxes, any finite dimension, and arbitrary nonnegative tension, with additional uniform pairwise comparison and controlled transverse couplings; it is not merely applying the lower-dimensional proof to independent slices. No shape result on non-box domains, and no Rayleigh ball conjecture claim.

Direct conventional searches for clamped biharmonic rectangular boxes/cube all-dimensional minimization returned the planar original and global ball rather than any all-box theorem; current recent Dirac source confirms even planar problem was stated open on December14. The live project has the planar zero-tension result, credited, and separate planar mixed-tension result. Indexed current literature and registry searches in the predecessor likewise found no equivalent all-dimensional box comparison. Priority remains provisional and this exact all-dimensional claim needs a separate cold review; no first priority claimed for elementary beam estimates, form polarization or coordinate-swap symmetry.

## 2. The theorem

For n≥2, side lengths l_i>0 and fixed tension τ≥0, define

Ω_l = ∏_{i=1}^n (0,l_i),  V=∏_i l_i,
Λ_τ(l)=inf_{0≠u∈H0²(Ω_l)} (∫|Δu|²+τ∫|∇u|²)/∫|u|².

Let κ=V^{1/n}. Then

Λ_τ(l) ≥ Λ_τ(κ,…,κ) + 400(Σ_i l_i^{−4}−n V^{−4/n})
          + (3τ/20)(Σ_i l_i^{−2}−n V^{−2/n})
          + (29/10)(Σ_{i<j} l_i^{−2}l_j^{−2}−binom(n,2)V^{−4/n}).             (T)

In particular the cube is the unique minimizer up to congruence at any fixed positive volume for every τ≥0, and at any fixed positive surface area. The simpler first positive stability term alone suffices for uniqueness. Numerical constants 400,3/20,29/10 are deliberately conservative, independent of n, τ and aspect ratio. The correction terms are each nonnegative by AM–GM (for pair product terms the geometric mean is V^{−4/n}). No assertion optimal constants, ground simplicity in all n, or higher-eigenvalue optimization.

The core pairwise theorem is as follows. On the unit cube Q=(0,1)^n use inverse squared side weights a_i=l_i^{−2}>0, and write Λ(a;τ) for the transformed lowest Rayleigh eigenvalue. If a' is a obtained by replacing any pair a_1,a_2 by their geometric mean w=√(a_1a_2), leaving others unchanged, then

Λ(a;τ)−Λ(a';τ) ≥ 400(a_1−a_2)²
 + (3τ/20)(a_1+a_2−2w)
 + (29/10)(a_1+a_2−2w)Σ_{j≥3} a_j.                     (P)

All other side weights may be arbitrarily large or small, and every τ≥0. This is geometric averaging of a pair, not an unsupported assertion of monotonicity under every partial averaging.

## 3. Coordinates and beam constants

On Q write A_i[u]=||∂_i²u||², C_ij[u]=||∂_i∂_j u||², G_i[u]=||∂_i u||², and use the same symbols for their sesquilinear polarizations. The transformed form is

q_{a,τ}[u]=Σ_i a_i² A_i[u]+2Σ_{i<j}a_i a_j C_ij[u]+τΣ_i a_i G_i[u].

This follows by integration by parts on compact smooth functions and H0² density, and unitary affine scaling preserves H0². All estimates below apply to complex functions as well; no positivity assumption about an eigenfunction.

The first two unit-interval clamped beam eigenvalues α,α₂ satisfy

492<α≤504,    α₂>2490,    π²>9.85,    π⁴>97.          (1)

For α and α₂, the positive wave numbers solve cos k cosh k=1 by the standard elementary fourth-order ODE determinant after imposing both endpoint values and derivatives. On (0,π/2) the product strictly decreases from one since tan k>tanh k, and on [π/2,3π/2] it is nonpositive. On (3π/2,2π) it strictly increases from zero to cosh(2π)>1 (the derivative sinh k cos k−cosh k sin k is positive there), giving exactly one positive root in that interval. On [2π,9π/4], cos k≥√2/2>1/2 and cosh k>2, so no additional root. Thus α>(3π/2)^4>492 and α₂>(9π/4)^4>2490, using elementary π>3.14. At every positive root the clamped eigenmatrix is rank one (one entry is cosh k−cos k>0), so eigenvalues simple, and zero impossible by the affine nullspace. The polynomial trial f(x)=x²(1−x)² has squared L² norm 1/630, squared second-derivative norm 4/5 and squared first-derivative norm 2/105, giving A[f]/||f||²=504 and G[f]/||f||²=12. This proves α≤504. All quoted constants follow by elementary rational comparisons.

By slice inequalities valid first for C_c^∞ then by density, A_i≥α I, C_ij≥π⁴ I, G_i≥π² I. The product normalized f(x_1)f(x_2) has pair biharmonic Rayleigh 2·504+2·12²=1296. Define γ=2α+2π⁴>1178, d_*=1296−γ<118, and note α₂−α>1986. These fixed pair constants are independent of transverse geometry.

## 4. Normalize arbitrary pair and isolate the transverse spectral contribution

Divide the whole form by w², putting the pair weights e^t,e^{−t} (interchange signs if needed), transverse weights b_j=a_j/w for j≥3, and normalized tension v=τ/w≥0. For clarity, in this normalized argument t real, v fixed, and b_j fixed arbitrary positive. Let R denote the rest-coordinate quadratic form

R[u]=Σ_{j≥3} b_j² A_j[u]+2Σ_{3≤j<k} b_j b_k C_jk[u]+vΣ_{j≥3} b_j G_j[u],

and T[u]=Σ_{j≥3} b_j G_j[u]. (Here T[u] denotes this gradient form, not the theorem label; no time variable.) If n=2 both forms are zero. Put μ=lowest eigenvalue in the remaining n−2 coordinates of the weighted form R+48T, and μ=0 when n=2. By the slice inequality in remaining coordinates, R+48T≥μ||u||² on full Q. We only need infimum μ, not a regularity statement for its minimizer. Product trial f(x_1)f(x_2) times a normalized transverse minimizing sequence gives for the baseline equal pair q_0

λ_0:=inf q_0/||u||² ≤1296+24v+μ.                    (2)

Indeed the pair pure and mixed terms contribute 1296, pair tension contributes 24v, and the interactions with other coordinates give 2(12+12)T=48T exactly. The transverse trial product lies in H0² by compact-smooth approximation; hence this is a legitimate tensor trial even though the full operator is not separable.

Define three pair defects, all nonnegative:

X1=A_1+A_2−2α||u||²,
X2=Σ_{j≥3} b_j(C_1j+C_2j)−2π² T,
X3=G_1+G_2−2π²||u||².

For X2, each C_ij≥π² G_j by the first-order Poincaré inequality in the pair coordinate i on ∂_j u; this is valid through H0² approximation. Define constants D_T=48−4π²∈(0,8.6), D_v=24−2π²∈(0,4.3). Positivity of these constants follows from π²<12. Replacing 2C_12 by 2π⁴||u||² gives the baseline lower bound

q_0−λ_0 I ≥ X1+2X2+vX3−118||u||²−D_T T−D_v v||u||².          (3)

This follows by writing q_0≥γ||u||²+(R+48T)+X1+2X2−D_T T+2π² v||u||²+vX3 and using (2). The whole transverse eigenvalue μ cancels exactly; no upper gradient bound for a transverse eigenfunction is required.

## 5. Swap-odd sector: three independent weighted gaps

Let J be coordinate swap x_1↔x_2. For u write u=u_++u_- with Ju_±=±u_±. All symmetric pair and transverse forms above have zero cross on these sectors. The three pair antisymmetric forms have zero diagonal on either sector.

On the swap-odd sector v_− (we use u_- below; not to be confused with normalized tension v), orthogonality in the pair coordinates to the symmetric first beam tensor gives

X1[u_-]≥(α₂−α)||u_-||²≥1986||u_-||².                (4)

Proof using commuting slice projections P_1,P_2 onto the normalized first clamped beam in each coordinate: A_i−αI≥(α₂−α)(I−P_i), and (I−P_1)+(I−P_2)≥I−P_1P_2. The range P_1P_2 is pair-symmetric (arbitrary transverse function), so vanishes on the odd sector.

For first-order gradients, on I² the swap-odd Dirichlet sine expansion forbids the first mode (1,1) (indeed all equal-index modes); every remaining index has sum of squared frequencies at least 1²+2²=5. Thus for each transverse point, the pair gradient energy of an odd H0¹ pair function is at least 5π² times its squared norm. Apply to u_- and to ∂_j u_- for j≥3; the latter remains swap-odd and has zero pair boundary trace by compact-smooth approximation. It follows

X3[u_-]≥3π²||u_-||²,       X2[u_-]≥3π² T[u_-].       (5)

Combining (3)–(5) yields the following uniform odd-sector estimate:

(q_0−λ_0 I)[u_-] ≥ θ1 X1[u_-]+2θ2 X2[u_-]+θ2 v X3[u_-],
θ1=47/50=.94, θ2=17/20=.85.                           (6)

Check all fractions: (1−θ1)·1986=119.16>118; 2(1−θ2)·3π²=.9π²>8.6; (1−θ2)·3π²=.45π²>4.3. This controls the two independent couplings to transverse gradient and normalized external tension uniformly.

On the even sector, the Rayleigh definition and (3) both apply, giving

(q_0−λ_0 I)[u_+] ≥ max(0, X1[u_+]+2X2[u_+]+v X3[u_+]−118||u_+||²−D_T T[u_+]−D_v v||u_+||²).       (7)

## 6. Pair anisotropy and cross terms

Set x=cosh(2t)−1≥0, y=cosh(t)−1≥0, s_2=sinh(2t), s_1=sinh t. Then x=4y+2y² and s_2²=x(x+2), s_1²=y(y+2).

The pair anisotropy in the weighted biharmonic term acts on A_1,A_2 with cosh 2t, sinh 2t, while the cross-coordinate interactions and tension act with cosh t,sinh t. Their symmetric baseline shifts are thus

2α x||u||² + x X1[u] + 4π² y T[u]+2y X2[u] + 2π² v y||u||²+v y X3[u].

For each defect the corresponding antisymmetric form is the difference of its two nonnegative coordinate contributions. For X1 these are A_i−αI; for X2 they are Σ_{j≥3} b_j(C_ij−π² G_j); for X3 they are G_i−π²I. Separate positive-form Cauchy–Schwarz and the ordinary two-term Cauchy–Schwarz therefore bound the absolute value of each opposite-sector polarized difference by

√(X_k[u_+] X_k[u_-]), k=1,2,3.

This bound requires no commutation between different derivatives as operators. Since the normalized odd couplings enter q_t−q_0 with coefficients s_2,2s_1,v s_1 respectively, the entire antisymmetric cross contribution is bounded below by

−2|s_2|√(P1 M1) −4|s_1|√(P2 M2) −2v|s_1|√(P3 M3),

where Pk=X_k[u_+], Mk=X_k[u_-]. Swapping t sign interchanges the coordinate roles, so the absolute sign choices suffice.

Combining this with (6), (7) and symmetric shifts gives a lower bound for q_t−λ_0. For each defect complete square in √Mk. For the first pure pair the relevant expression
 x P1+(x+θ1)M1−2|s_2|√(P1 M1)
is at least −D1(x)P1, with D1(x)=x(2−θ1)/(x+θ1). For the second defect the expression after dividing by factor2 is
 y P2+(y+θ2)M2−2|s_1|√(P2 M2),
at least −D2(y)P2, with D2(y)=y(2−θ2)/(y+θ2). The third expression after dividing by v when v>0 is identical with P3,M3. If v=0 that term is absent; no division is needed. Thus the total negative defect is bounded below by −D(P1+2P2+vP3) with D=max(D1(x),D2(y)).

### Small to moderate pair asymmetry: 0≤x≤1

Here D1≤(2−θ1)/(1+θ1)<1 and y≤sqrt(3/2)−1<1, so D2<1 and D≤1. Moreover

D≤(53/47)x,     D≤(212/47)y.                          (8)

Indeed first D1/x≤(2−θ1)/θ1=53/47. Also D2/y≤(2−θ2)/θ2=23/17 and y≤x/4, giving the first estimate for D2. For D1/y, when y>0,

D1/y=(2−θ1)(4+2y)/(θ1+4y+2y²) ≤4(2−θ1)/θ1=212/47,

since θ1(4+2y)≤4(θ1+4y+2y²). This second estimate is stronger than D2/y≤23/17. Zero y is trivial.

For Z=P1+2P2+vP3≥0 and K=118||u_+||²+D_T T[u_+]+D_v v||u_+||²≥0, the elementary inequality max(0,Z−K)−D Z≥−DK follows in cases Z≤K or Z≥K, using D≤1. Apply this to (7) and the completed squares. Since ||u_+||²≤||u||² and T[u_+]≤T[u], the resulting lower bound is

q_t[u]−λ_0||u||²
≥ (2α x−118D)||u||²
  +(4π²y−D_T D) T[u]+v(2π²y−D_v D)||u||².

All three coefficients have explicit positive margins. By (1),(8),

2α−118·53/47 > 984−118·53/47 > 800,
4π²−8.6·212/47 >39.4−8.6·212/47 >0.6,
2π²−4.3·212/47 >19.7−4.3·212/47 >0.3.

For example the last two right margins equal 0.60638… and 0.30425…, exact rational comparisons. Thus

q_t−λ_0 I ≥ 800 x I + .6 y T + .3 v y I.           (9)

### Large pair asymmetry: x≥1

Use direct slice estimates instead of cross completion. The full form obeys

q_t[u] ≥ (2α cosh2t+2π⁴)||u||²+R[u]+4π² cosh t T[u]+2π² v cosh t||u||².

Subtract (2), use R+48T≥μI, and obtain

q_t−λ_0 I ≥ (2αx−118)I + (4π² y−D_T)T + v(2π² y−D_v)I.

Now x≥1 implies y≥sqrt(1.5)−1>.224 (since 1.224²<1.5). Then 2αx−118≥866x≥800x; also (4π²−.6)y>38.8×.224>8.6>D_T and (2π²−.3)y>19.4×.224>4.3>D_v. Thus (9) holds for all x≥1 as well. We conclude (9) for every real t and any transverse weights/tension.

## 7. Restore original weights; telescope to cube stability

Use T[u]≥π²(Σ_{j≥3} b_j)||u||², so (9) and 0.6π²>5.91≥5.8 give

normalized Λ(t)−λ_0 ≥800x +5.8 y Σ_{j≥3}b_j + .3 v y.

Multiplying by w² restores the original form and eigenvalue. Since a_1=w e^t,a_2=w e^{-t},

w²x=(a_1−a_2)²/2,     wy=(a_1+a_2−2w)/2,
w b_j=a_j,     w v=τ.

This yields exactly (P).

The change in Σa_i² under this pair replacement is (a_1−a_2)², change in Σa_i is a_1+a_2−2w, and change in Σ_{i<j}a_i a_j is (a_1+a_2−2w)Σ_{j≥3}a_j, since the pair product itself is invariant. Hence (P) is a telescoping estimate on those three symmetric quantities.

Starting at any positive finite weight vector, repeatedly select its largest and smallest log weights and replace them by their arithmetic mean (equivalent to replacing the corresponding weights by the geometric mean). Their sum is constant, and the sum of squared deviations of the logs from their mean decreases by half the squared max-minus-min log difference at each step. Being bounded below, it forces the max-minus-min difference to tend to zero, hence the entire weight vector converges to the constant a_*=(∏a_i)^{1/n}=V^{−2/n}. All iterates remain in the compact positive interval between initial extreme weights. The Rayleigh eigenvalue is continuous there: every positive pure, mixed and nonnegative tension coefficient in q_{a,τ} varies continuously, and for a→a' their form ratios converge uniformly on nonzero test vectors by bounding from above and below termwise (zero tension terms stay zero). Taking infimum gives the same continuity. Thus telescoping (P) and passing to the limit gives (T).

The first deficit Σ a_i²−n a_*² is strictly positive unless all weights coincide, proving uniqueness at fixed volume.

At fixed surface area S=2VΣ_i l_i^{−1}, AM–GM gives S≥2nV^{(n−1)/n}, with equality exactly at the cube. Thus maximal volume for this S occurs at the cube. At fixed τ≥0, the lowest eigenvalue of cubes strictly decreases with side length: the unit-cube Rayleigh form scaled to side c is c^{−4}q_biharmonic+τ c^{−2}q_gradient, and for c'<c larger side the energy of every normalized function strictly decreases by at least a positive constant times its nonzero biharmonic Rayleigh lower bound, giving strict infimum decrease. Apply the volume theorem at the actual box volume and then compare cubes by their side length; nonsquare/cube boxes have strictly lower volume and strictly higher eigenvalue. This establishes unique fixed-surface-area minimization as well (in n=2, fixed perimeter).

## 8. Scope

The proof adds a uniform rest-coordinate spectral baseline, which is different from simply applying planar eigenvalue inequalities pointwise in other variables. The unused transverse ground term cancels, and the swap antisymmetry confines the potentially unbounded rest-gradient mismatch to a positive defect that the antisymmetric Dirichlet gap controls. This makes the comparison independent of dimension and of the other side lengths, and is why geometric averaging can be repeated globally. The result concerns rectangular boxes only, constant nonnegative tension, clamped boundary, fundamental eigenvalue. Higher biharmonic eigenvalues, variable spatial tension, nonrectangular domains, general operators, and physical performance are not asserted. No numerical simulation or formal proof compilation is claimed.
