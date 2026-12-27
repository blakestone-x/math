# Unique optimal chorded ball and sharp high-dimensional profile for maximum torsion stress at fixed circumradius

Two independent internal mathematical audits passed; priority provisional. Mathematical Saint-Venant torsion model only; no physical validation or design claim.

## 1. Source, scope, and priority

Michiel van den Berg, Dorin Bucur, Mickaël Nahon, *Shape optimisation of the maximum of the gradient of the torsion function on convex sets*, [arXiv:2610.08408](https://arxiv.org/abs/2610.08408). The direct unversioned abstract confirms v1 October 6 and latest v2 October 23, 2026. [Latest full text](https://arxiv.org/html/2610.08408v2), Section 7, Proposition 20, equation (27), asks the circumradius-constrained variational problem and proves that there is a chorded ball maximizer, with a lower bound (i) and a planar upper bound (ii). The result here is a sharpening of that result, not a claim that their original existence/reduction was unproved. Their Theorems 1–3, Proposition 13 and 16 give boundary differentiability, existence of boundary fail points, continuity and flat faces for inward maximizers. Proposition 20 proves the optimal value is strictly above the ball stress R/d, using their explicit lower bound. Their lower bound is asymptotic to R/sqrt(2 pi d), a factor two below the sharp asymptotic here. Their Theorem 4 proves Minkowski closure for planar perimeter optimizers, explicitly leaves uniqueness undecided there. We do not resolve the perimeter/volume/diameter problems.

Classical prior includes Borell's torsion Brunn–Minkowski inequality and the pointwise square-root Minkowski convolution argument of A. Colesanti, *Brunn–Minkowski inequalities for variational functionals and related problems*, Advances in Mathematics 194 (2005), 105–140, DOI 10.1016/j.aim.2004.06.002. We provide a short proof of the pointwise form needed. Related source papers Burdzy–Ftouhi–Mariano [arXiv:2512.09400](https://arxiv.org/abs/2512.09400), Huang [arXiv:2504.07340](https://arxiv.org/abs/2504.07340), Hoskins–Steinerberger J. Geom. Anal. 31 (2021) 7812–7841 are credited for maximum torsion gradient questions, not the present precise circumradius classification. Conventional searches for source ID, circumradius / chorded ball / uniqueness / maximum stress / high-dimensional torsion found no matching result; live blakestone-x/math default branch search for the exact source ID returned no hit. Indexed specialty searches clopen, LTS, Hexagon, certXiv, aiXiv, WRS and AI Proof Watch did not identify a matching proof; not an exhaustive direct-catalog check and not a priority guarantee. No external publication.

## 2. Theorem

Let d>=2 and R>0. For a nonempty bounded open convex Omega in R^d, let w solve -Delta w=1, w=0 on boundary, and M(Omega)=||grad w||_infinity. Let R(Omega) be its circumradius. Define
    D_h={ (y,z): z>0, |y|^2+(z-h)^2<1 }, -1<h<1,
    g_d(h)=partial_z w_{D_h}(0,0),
and extend the endpoint values g_d(-1)=0, g_d(1)=1/d.

(i) The function g_d is strictly concave on (-1,1), has a unique global maximum at a parameter h_d in [0,1), and the full class of optimizers of M(Omega) subject to R(Omega)=R consists, up to rigid motion, of R D_{h_d}. Its maximum is attained on the flat chord at its midpoint; that point is its unique fail point (no other boundary maximum or interior maximum). The exact optimal value is R g_d(h_d). No assertion that h_d>0 for every d is needed.

(ii) Uniformly over h in [-1,1],
    sqrt(d) g_d(h) = sqrt(2/pi)*sqrt(1-h^2) + O(d^(-1/6)).
Consequently sqrt(d) sup_{R(Omega)=R} M(Omega)/R -> sqrt(2/pi), h_d->0 and the optimal chord radius /R ->1. The estimate gives h_d=O(d^(-1/12)); refining the same cylinder comparison in the central parameter range gives h_d=O(d^(-1/6)) and normalized optimal value sqrt(2/pi)+O(d^(-1/3)). We prove the latter refinement explicitly in Section 5.

## 3. Strict concavity and equality geometry

Normalize R=1. The pointwise torsion Minkowski inequality for open bounded convex sets A,B, lambda in (0,1), C=(1-lambda)A+lambda B reads
    sqrt(w_C((1-lambda)x+lambda y)) >= (1-lambda)sqrt(w_A(x))+lambda sqrt(w_B(y)).
For completeness, put v_i=sqrt(w_i); these are concave by the classical torsion power-concavity theorem (also used in source Section 3). First take smooth convex sets and the supremal convolution v of v_0,v_1. At x interior C the maximizing pair x_i is interior: if one touches its smooth boundary, move that point inward toward an interior representation of x, compensating with the other; if the other is interior its loss is O(epsilon), while the boundary term gains order sqrt(epsilon) by Hopf. Both cannot be boundary since v(x)>0. For a smooth test phi touching v from above, common first derivative p_i=p follows by varying x_0,x_1 with weighted sum fixed. Also phi is above the selected pair functions locally under displacements x_i -> x_i+(v_i/v) xi, whose weighted sum displacement is xi. Therefore
    Delta phi >= sum lambda_i (v_i/v)^2 Delta v_i
              = -(1/2+|p|^2)/v
because -Delta(v_i^2)=1. The square of the test yields -Delta(v^2)<=1 in the viscosity sense. It vanishes on boundary of C because each pair representing a boundary point lies on its own supporting face. Comparison with w_C gives the inequality. General convex sets follow by smooth convex exhaustion (or inner/outer smooth approximation and standard torsion convergence on compact subsets). This is the standard pointwise proof from the classical Brunn–Minkowski mechanism, not a novelty claim.

If A and B have a horizontal flat face containing the origin in relative interior and inward slopes a,b there, the Minkowski domain C also has a flat face containing origin. For small t>0 use x=t a/[(1-lambda)a+lambda b] e_d and y=t b/[(1-lambda)a+lambda b] e_d in the pointwise inequality. Square and divide by t, then take t down to zero by boundary differentiability. The result is the linear slope inequality
    partial_z w_C(0) >= (1-lambda)a+lambda b.           (1)
Both a,b are positive by Hopf. (This optimization of heights is essential: using equal heights would only yield the smaller squared average of square roots.)

For A=D_{h0}, B=D_{h1}, the Minkowski domain C is contained in D_{hbar}, hbar=(1-lambda)h0+lambda h1, by convexity of the unit ball after translating each ball center. Its base flat disk has radius (1-lambda)sqrt(1-h0^2)+lambda sqrt(1-h1^2), strictly smaller than sqrt(1-hbar^2) when h0 != h1, by strict concavity of the circle profile. Thus C is a proper subdomain, and its flat midpoint is interior to the common flat faces. The harmonic function w_{D_hbar}-w_C is nonnegative, nonzero, with zero at this midpoint. It is nonzero because some boundary points of C lie inside D_hbar (strict inequality of base disks and convexity imply strict difference of bodies; an interior separating segment gives the boundary point). Hopf on the flat local half-ball yields
    g_d(hbar)>partial_z w_C(0)>=(1-lambda)g_d(h0)+lambda g_d(h1).
Strict concavity.

For any optimizer Omega in an enclosing unit ball, use source Theorem 1 for a boundary fail point p and source Theorem 3/Prop13 for a flat face neighborhood at p: Omega is an inward maximizer, since any convex subset can be dilated up to circumference radius one, increasing stress by homogeneity. Since source Prop20 lower bound is >1/d, p cannot lie on the sphere of the enclosing ball: on a common boundary point compare Omega to the ball torsion (1-|x-center|^2)/(2d) along the inward normal of Omega at p. The source boundary gradient exists, magnitude equals inward derivative; the comparison bounds it by 1/d. Thus p is strictly inside enclosing ball. Cut the ball by the supporting plane at p to its inward half-space. This gives a true cap congruent to D_h. On a flat neighborhood of p, both torsions vanish. If the cap strictly contains Omega, strict harmonic comparison and Hopf yield a strictly larger cap boundary derivative at p. Even if the cap has circumradius <1, its dilation to unit circumradius only increases this positive derivative. This contradicts optimality. Hence every optimizer is the full cap. If h<0 its minimal enclosing radius is sqrt(1-h^2): the cap lies in the ball of that radius centered at the midpoint, since |y|^2+z^2<1-h^2+2hz <=1-h^2, and the chord itself forces that radius. So h>=0, while h=1 full ball is excluded by >1/d. Conversely the circumradius of D_h for h>=0 is exactly one, since its closure contains the full equatorial unit (d-1)-disk at z=h.

The unique maximum over the flat chord is its midpoint. To see this, rotate coordinates so an off-center chord point has y=(r,0,...), r>0. Reflect the part y_1>r/2 across y_1=r/2. Every reflected point lies in cap at the same height; its transverse radius decreases strictly away from reflection plane. The difference w(reflected)-w(original) is harmonic and nonnegative on boundary of this reflected half-cap, and positive somewhere on the spherical portion. The maximum principle makes it strictly positive inside, and Hopf at the chord point gives strictly larger inward slope at midpoint than at the off-center point. Thus if Omega is an optimizer its fail point must be the unique chord midpoint, and no point of spherical boundary has stress >1/d by comparison with the enclosing ball. The rim cannot maximize (source angular boundary derivative is zero, or the ball comparison already bounds it), and the interior cannot maximize by subharmonicity of |grad w|^2, with strictness since Delta w=-1 implies |D^2 w|^2>=1/d.

Source existence of optimizer therefore implies at least one h>=0 maximizing g_d over [0,1), with value >1/d. A value at h<0 would be strictly increased by dilation to the constraint, so cannot attain the global maximum, nor can it exceed it. Strict concavity implies at most one interior h; the endpoint values 0 and 1/d are smaller than the optimum. This proves (i), with the source's known existence and reduction explicitly credited.

## 4. Sharp finite-dimensional cylindrical bounds

Let n=d-1. Take independent Brownian motions Y in R^n, Z in R, both generators Delta (coordinate variance 2t), starting (0,a), 0<a<delta<1. T_h=exit time from D_h. T_R^Y is first exit of Y from radius R; tau_0,tau_delta are hitting times of Z. Write
    r_-^2=max(0,1-h^2-2|h|delta-delta^2),
    r_+^2=1-h^2+2|h|delta+delta^2 .
At heights z in (0,delta), the cap transverse radius squared is 1-h^2+2hz-z^2, if positive. It is bounded above by r_+^2, and bounded below by r_-^2 whenever r_->0. Thus in that slab the cap lies between the two cylinders. The lower cylinder may be empty; then use the trivial lower bound zero.

Before the earlier of tau_0,tau_delta,T_{r_+}^Y, survival in the cap is bounded above by survival in the upper cylinder; if tau_delta occurs first and the cap still survives, the remaining expected lifetime is at most 1/(2d), the maximum torsion of the unit enclosing ball. The strong Markov property and P_a(tau_delta<tau_0)=a/delta yield
    E T_h <= E min(tau_0, T_{r_+}^Y) + a/(2d delta).
Likewise min(tau_0,tau_delta,T_{r_-}^Y)<=T_h. Compared to the infinite lower cylinder, the contribution lost on hitting delta first is at most a/delta times r_-^2/(2n), since from any transverse point in its ball the expected remaining transverse exit time is bounded by that number. Hence
    E T_h >= E min(tau_0,T_{r_-}^Y) - a r_-^2/(2n delta).
These are inequalities for a small positive a within the cap, for each fixed h in (-1,1).

The independent infinite cylinder expectation is
    E min(tau_0,T_R^Y)=integral_0^infty erf(a/sqrt(4t)) P(T_R^Y>t) dt.
Divide by a and let a ->0. Dominated convergence uses erf(a/sqrt(4t))/a <=1/sqrt(pi t), whose integral against exit survival is 2 E sqrt(T_R^Y)/sqrt(pi)<infty. The exact cylinder slope is therefore 2 E sqrt(T_R^Y)/sqrt(pi). With beta_n=2 E sqrt(T_1^Y)/sqrt(pi), Brownian scaling gives
    beta_n r_- - r_-^2/(2n delta) <= g_d(h) <= beta_n r_+ + 1/(2d delta).       (2)

The first two transverse exit moments follow by solving -Delta m_1=1 and -Delta m_2=2m_1 with zero boundary on the unit n-ball:
    E T_1^Y=1/(2n), Var(T_1^Y)=1/[2n^2(n+2)].
Thus E[(2n T_1^Y-1)^2]=2/(n+2). By |sqrt(x)-1|<=|x-1| for x>=0, 
    sqrt(d) beta_{d-1} = sqrt(2/pi)*(1+O(d^-1/2)).
All constants here absolute. This gives explicit finite-dimensional bounds as well as an asymptotic.

## 5. Uniform profile and quantitative equatorial convergence

Choose delta=d^-1/3 (for large d). The difference between r_± and sqrt(1-h^2) is uniformly at most sqrt(2delta+delta^2)=O(d^-1/6). Also sqrt(d)/(d delta)=d^-1/6. Equation (2) proves (ii) uniformly for -1<h<1; endpoints satisfy the same estimate by their explicit values.

The uniform limit curve sqrt(2/pi)*sqrt(1-h^2) has unique maximum at h=0. From the global maximum property of h_d, g_d(h_d)>=g_d(0), the profile gives h_d->0 and h_d^2=O(d^-1/6). In particular eventually |h_d|<=1/2. We may now refine (2) at h=0 and h=h_d: take delta=d^-1/6, and since sqrt(1-h^2)>=sqrt(3)/2, both radii differ from sqrt(1-h^2) by at most C(|h|delta+delta^2), with absolute constant C, by rationalizing square roots. Normalized error of exit correction is O(d^-1/2/delta)=O(d^-1/3), so
    sqrt(d) g_d(h)=sqrt(2/pi)*sqrt(1-h^2) + O(|h|d^-1/6+d^-1/3)
uniformly in |h|<=1/2.
Comparing optimizer with h=0 gives h_d^2<=C(|h_d|d^-1/6+d^-1/3). Absorb half the left side using 2ab<=a^2+b^2; h_d=O(d^-1/6). The normalized optimal value is sqrt(2/pi)+O(d^-1/3). Sharper rates/second-order constants are not asserted.

Scaling back by R multiplies the boundary slope by R. The proof is deterministic shape comparison and exact Brownian exit estimates; no simulations, empirical claims, or unproved geometric equality theories are used. 
