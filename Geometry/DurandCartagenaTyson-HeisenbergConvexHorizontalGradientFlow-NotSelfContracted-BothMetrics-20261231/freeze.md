# Horizontal gradients of convex potentials in the Heisenberg group need not self-contract in either standard metric

## Source and claim

Durand Cartagena–Tyson, *Metric spaces with small rough angles and the rectifiability of rough self-contracting curves*, arXiv:2504.03362, https://arxiv.org/pdf/2504.03362, §5 Question 5.3 p.39, and journal version DOI10.1112/jlms.70691, ask whether integral curves of the horizontal gradient flow of an H-convex function in a domain of H^1 are necessarily self-contracted in either the Korányi metric or the Carnot–Carathéodory (CC) metric. We give negative answers to BOTH metric clauses. The witnesses are descent flows of globally Euclidean-convex functions on R³, hence horizontally convex (indeed they can be perturbed into globally strictly convex and coercive examples). The CC witness is analytic with no computational input; the Korányi witness uses an exact integer-interval Taylor certificate for a single polynomial ODE, with an independently auditable analytic local existence, truncation and global error bound. We use standard metric formulas, not a new CC-distance result.

## 1. Conventions and self-contraction

Use the standard H^1=C×R normalization

    (z,t)*(w,s)=(z+w,t+s+2 Im(z conjugate(w))), 
    (z,t)^(-1)=(-z,-t).

Writing z=x+iy, a left-invariant orthonormal horizontal frame for the CC metric is

    X=∂_x+2y ∂_t,    Y=∂_y−2x ∂_t.

The Korányi metric is d_H(p,q)=||p^(-1)*q||_H with ||(z,t)||_H^4=|z|^4+t², exactly the convention in Kim–Platis, *Equilateral dimension of the Heisenberg group*, Geom. Dedicata 217 (2023), arXiv:2111.14476, §2.1 Eq.(2.1), cited in the question's surrounding source. Hajłasz–Zimmerman, *Geodesics in the Heisenberg group*, Anal. Geom. Metric Spaces 3 (2015),325–337, DOI10.1515/agms-2015-0020, arXiv:1412.1797, use the same horizontal frame and CC normalization. Other common group-law conventions are equivalent by linear vertical-coordinate rescaling.

For a differentiable potential F the descending horizontal gradient flow is

    γ'(u)=−(XF)(γ(u)) X−(YF)(γ(u)) Y.

Hence its horizontal planar components satisfy x'=−XF, y'=−YF and t'=2(y x'−x y'). Horizontal straight segments are ordinary affine straight segments in these three coordinates (by the group law); thus ordinary Euclidean convexity implies horizontal convexity on all H^1. A curve is self-contracted iff d(γ(u₂),γ(u₃))≤d(γ(u₁),γ(u₃)) whenever u₁≤u₂≤u₃. We will violate this exact definition.

## 2. Analytic CC counterexample: horizontally affine F=t

Choose initial γ(0)=(R,0,0) with R>0. For F=t, XF=2y, YF=−2x. Thus x'=−2y, y'=2x, t'=−4R². With angle parameter θ=2u, increasing with time, the flow is exactly

    γ(θ)=(R cosθ,R sinθ,−2R² θ).

An increasing reparametrization preserves self-contraction or its failure. By left invariance and rotational symmetry, the relative displacement over an angle difference β>0 has horizontal norm and absolute vertical height

    ρ(β)=2R|sin(β/2)|,
    h(β)=2R²(β−sinβ).

Indeed γ(θ)^(-1)*γ(θ+β) has horizontal difference R e^(iθ)(e^(iβ)−1) and vertical coordinate −2R²β + 2R² sinβ. The distance therefore depends only on the angle difference.

At β=2π the relative point is on the vertical axis with height h₀=4πR². By Hajłasz–Zimmerman explicit vertical geodesic formula, d_cc(0,(0,h₀))=√(π h₀)=2πR. We show strictly smaller distance for β=2π+ε with sufficiently small ε>0. Their off-axis formulas (2.18),(2.19),(3.1) express the distance at horizontal norm ρ>0 and positive absolute height h as

    h/ρ²= H(s)=(2πs−sin(2πs))/(1−cos(2πs)),   0<s<1,
    d_cc=ρ π s / sin(πs).

Here H is increasing onto (0,∞). At ρ→0 and h→h₀>0, s→1. Put δ=1−s↓0. Direct Taylor expansion gives

    H(1−δ)=1/(π δ²) · (1+O(δ²)),
    sin(πs)=sin(πδ)=πδ(1+O(δ²)).

(The numerator of H is 2π+O(δ³) and denominator 2π²δ²+O(δ⁴).) Consequently δ=ρ/√(πh)·(1+O(ρ²)), with uniform error for h near h₀, and

    d_cc = ρ/δ − ρ + O(ρδ)
          = √(πh) − ρ + O(ρ²).

For β=2π+ε, ρ=R ε+O(ε³), h=h₀+O(ε³), hence

    d_cc(γ(0),γ(2π+ε)) = 2πR − R ε + O(ε²) < 2πR.

But d_cc(γ(ε),γ(2π+ε))=2πR. The ordered angles 0,ε,2π+ε therefore violate self-contraction. This is a global H-convex witness, with no numerical approximation of a curve. The same F=t does not give a Korányi counterexample: its fourth-power Korányi distance over angle β is 16R⁴sin⁴(β/2)+4R⁴(β−sinβ)², derivative 16R⁴ β sin²(β/2)≥0.

## 3. Korányi counterexample: globally convex F=y+(t+1)²/2

Let F(x,y,t)=y+(t+1)²/2, a convex polynomial on all R³. Starting at (x,y,t)=(1,0,2), put T=t+1. The descent equations are the polynomial ODE

    x'=−2yT,
    y'=−1+2xT,
    T'=2x−4(x²+y²)T,                         (1)
    (x,y,T)(0)=(1,0,3).

The exact certificate of §4 proves existence on [0,3] and the following rational endpoint bounds at time u=3:

    X₃ ∈ (49/100,51/100), 
    Y₃ ∈ (−180/100,−178/100), 
    T₃ ∈ (7/100,8/100).                       (2)

Capital X₃,Y₃ denote endpoint coordinates, not the frame. Let Q=γ(3). The fourth-power distance from the varying earlier point γ(u) to Q is

    D(u)=((X₃−x(u))²+(Y₃−y(u))²)² + h(u)²,
    h(u)=T₃−T(u)−2(y(u) X₃−x(u) Y₃).

From (1), (x',y',T')(0)=(0,5,−10), so h(0)=T₃−3+2Y₃ and h'(0)=−10(X₃−1). Therefore

    D'(0)=−20[ ((X₃−1)²+Y₃²) Y₃ 
                  +(T₃−3+2Y₃)(X₃−1) ].                         (3)

Using exactly (2), the expression in brackets is bounded above by

    −((49/100)²+(178/100)²)(178/100)
        +(3−7/100+360/100)(51/100) < −2.

Indeed Y₃ is negative and |X₃−1|≥49/100; the second term is positive and bounded by the product of its maximum absolute factors. Thus D'(0)>40, a strict lower bound. Since D is differentiable at zero, there exists some ε∈(0,3) with D(ε)>D(0). Taking fourth roots (monotone), d_H(γ(ε),γ(3))>d_H(γ(0),γ(3)), the required violation. No particular numerical ε is needed. The proof rests on rigorous endpoint enclosure (2) rather than floating-point integration.

## 4. Exact endpoint certificate and its error proof

The accompanying cert.py is a self-contained Python standard-library integer/rational calculation; cert.txt is its exact receipt. SHA256 cert.py 59e462fd34114f5909ca3ed30bf9147719ade84aa48994eaa9d6041ed6466927; cert.txt 323b4d9e5ff4160517d2ed2497c75c4addb453d6ef1d151b5ff4dab1a4a10974.

Parameters: step h=1/2048, 6144 steps, Taylor order N=38, integer interval scale S=2^128. Each center is an exact rational triple with denominator S. Write c_i for these deterministic centers (c_0=(1,0,3)). We spell out the error bounds for the exact computed centers; in particular no black-box rigorous integrator or floating-point numerical assertion is assumed.

### 4.1 Local analytic existence and Cauchy remainder

Every center entering a step is certified to satisfy |x|,|y|≤2, |T|≤4. On the closed complex coordinate ball of radius 1 about such a center, |x|,|y|≤3, |T|≤5. The polynomial vector field F_v in (1) then has coordinate sup norm ≤366 (first two coordinates ≤31, last ≤2·3+4(3²+3²)·5=366). Its complex Jacobian has row-sum norm at most 314: first two rows ≤2·5+2·3=16, last row ≤2+8(3+3)·5+4(3²+3²)=314.

On the complex time disc |τ|≤R with R=1/512, Picard iteration g↦c_i+∫_0^τ F_v(g(s))ds (straight integration path) on holomorphic functions continuous up to the closed disc and staying within radius1 of the center is a self-map because R·366<1, and a contraction with constant R·314<1. Standard Banach contraction therefore gives the locally holomorphic ODE solution from this center, uniformly within radius1. The displacement Taylor coefficients satisfy ||a_n||∞≤R^(−n) for n≥1 by the Cauchy coefficient estimate (using smaller discs and passing to R). At real time 0≤τ≤h=R/4, its local displacement is bounded by Σ_(n≥1)(1/4)^n=1/3 in coordinate sup norm. The coordinatewise truncation error at h after degree N is at most (4/3) 4^(−N−1).

### 4.2 Exact Taylor coefficient enclosures and rounding

Use coefficients in normalized time v=τ/h, so X(v)=Σ X_n v^n etc for the exact local solution starting at c_i. If R2_n=[v^n](X(v)²+Y(v)²), the polynomial ODE gives recurrences for n≥0:

    R2_n=Σ_(j=0)^n (X_j X_(n−j)+Y_j Y_(n−j)),
    X_(n+1)= −2h/(n+1) Σ_(j=0)^n Y_j T_(n−j),
    Y_(n+1)= h/(n+1)(−1_(n=0)+2 Σ_(j=0)^n X_j T_(n−j)),
    T_(n+1)= h/(n+1)(2X_n−4 Σ_(j=0)^n R2_j T_(n−j)).

The code stores each interval as integer lower and upper endpoints divided by S. For convolution it computes for each pair the minimum and maximum of the four endpoint products in integer units S², sums these bounds, then divides by S with outward floor/ceiling to return to units S; hence a rigorous enclosing interval. Addition and signed rational scaling likewise round outward. Consequently induction on n encloses every true coefficient. Summing interval coefficients through N evaluates the truncated polynomial at v=1. The next center c_(i+1) is the integer midpoint of each coordinate interval, with verified distance from both endpoints at most 2^28/S=2^-100. Combining rounding and Cauchy truncation, the exact one-step trajectory from c_i differs from c_(i+1) by coordinate sup norm at most (4/3)4^(-39)+2^-100<2^-76, and hence Euclidean norm <2^-75. All arithmetic checks use exact integer fractions.

### 4.3 Global error: one-sided Lipschitz and bootstrap

The full real Jacobian in (1) is

    [[0, −2T, −2y],
     [2T, 0, 2x],
     [2−8xT, −8yT, −4(x²+y²)]].

Its symmetric part has diagonal entries 0,0,−4(x²+y²), off-diagonal (1,2)=0 and off-diagonal entries (1,3)=a=1−4xT−y, (2,3)=b=x−4yT. By 2|u_i u_j|≤u_i²+u_j² its largest eigenvalue is at most |a|+|b|. Let R_box=3/8. On the real coordinate box of radius R_box about center c_i=(x_i,y_i,T_i), the upper bound

    |1−4x_i T_i−y_i| + |x_i−4y_i T_i|
       + 4 R_box ( |x_i|+|y_i|+2|T_i|+2R_box ) + 2R_box

follows by expanding products at coordinate increments bounded by R_box. Its exact rational ceiling L_i is computed. The receipt verifies Σ_i h L_i=27087/1024<30. Thus for two real solutions remaining in this convex box, their Euclidean separation obeys d||u−v||²/dτ≤2 L_i ||u−v||² (mean value along the segment inside the box) and hence separation multiplies by at most exp(hL_i) over a step.

Compare the genuine initial solution from c_0 with the local analytic solution started from center c_i over each interval [ih,(i+1)h]. At step boundaries use the local endpoint error <2^-75. If the comparison stays in the box then global error at each boundary and against a local trajectory inside any step is bounded by at most

    6144 · 2^-75 · exp(Σ_i h L_i)
       < 2^13 · 2^-75 · 2^45 = 2^-17,

using e²<8, so e^30<2^45. This conditional estimate is justified by induction and first exit: the exact local trajectory's coordinate sup displacement from its center is ≤1/3; if the genuine trajectory first left the real box, before the exit both paths and the connecting segments lie in the box, so the same bound up to the exit gives displacement ≤1/3+2^-17<3/8, contradiction. The local ODE solution therefore extends through each step (polynomial smooth field on compact box), and the induction applies through time3. At the last center the exact rational inequalities in cert.py, with margin 2^-17, certify (2). This is a full error proof for the explicit certificate.

The source's Korányi question is thereby answered negatively with a convex polynomial and rational initial point, plus an exact small endpoint certificate. We do not regard the existence of a strict violation as merely a numerical simulation.

## 5. Strictly convex, coercive robustness

Each witness has a strict violation at three specified (or existentially chosen sufficiently small) finite times. Add η(x²+y²+t²) to either potential with η>0. This yields a globally strictly Euclidean-convex coercive polynomial, hence strictly H-convex. The horizontal descent vector fields depend smoothly on η. By standard continuous dependence of ODE solutions on a compact finite interval of existence, for all sufficiently small η>0 the three sampled points approach the original samples, and the strict metric inequalities persist by continuity. For η>0 coercivity also implies forward global existence: along horizontal descent F decreases, so the trajectory stays in a bounded closed sublevel set and no finite-time blow-up occurs. Thus even imposing these stronger convexity and coercivity conditions cannot restore the self-contraction property in either metric. The two witnesses need not be the same potential.

## Prior and scope

Direct primary Q5.3 in arXiv:2504.03362 p.39 and journal DOI10.1112/jlms.70691, exact Kim–Platis group law/gauge and Hajłasz–Zimmerman metric formula checked. Own exact source ID pre-investment zero (separate other-worker Q5.2 endpoint ultrametric packet addresses a different clause). Raw WRS14,045/AIRR5,021 source/title/Durand–Tyson exact gate previously established zero by Q5.2 worker. Targeted current/historical queries for horizontal convex gradient Heisenberg self-contracted flow, either metric, exact source Q5.3 and counterexamples returned original and ordinary Euclidean/metric antecedents, not either witness. Standard ODE certification methodology and classical Heisenberg distance formulas are used and credited; novelty scope is the explicit full negative answer to Q5.3, not a new CC metric or ODE solver theorem. No claim about all Carnot groups, metric gradient flows defined instead by minimizing movement, or exact finite numerical ε for the Korányi triple.
