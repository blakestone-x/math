# Fluctuations of hulls of many open and closed Brownian paths by a Gaussian-polytope coupling

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `6b7fecca0a50ab6eb6d288a5e2386acbf92e7a894ec727dc2e78943a8a21e362`. No external review or settled priority. Gaussian-binomial asymptotic variances and CLTs use Bárány–Thäle 2017 Equation 2/Theorem 1 and p1431. Calka–Yukich Theorem 1.4 covers Poisson volume and Theorem 1.5 the other intrinsic volumes; these established results are explicitly credited.

Internally audited mathematical theorem, 26 December 2026. S. N. Majumdar, A. Comtet and J. Randon-Furling, *Random Convex Hulls and Extreme Value Statistics*, arXiv:0912.0631 (2009), §6 (PDF p48), asks for perimeter/area statistics of n independent Brownian paths beyond the first moments; J. Randon-Furling, S. N. Majumdar and A. Comtet, *Convex Hull of N Planar Brownian Motions: Exact Results and an Application to Ecology*, Phys. Rev. Lett. 103 (2009) 140602, arXiv:0907.0921, derives the earlier mean formulae for open and closed paths. We establish exact variance asymptotics and Gaussian fluctuation limits as the number of independent paths increases, simultaneously for open Brownian motion and closed Brownian bridge. The mechanism is a path-to-IID-Gaussian-hull comparison much stronger than a law of large numbers. We do not claim the full exact finite-N distribution requested in that source. Prior Gaussian-polytope variance asymptotics and CLTs are credited in full to Calka–Yukich and Bárány–Thäle; our new candidate contribution is the Brownian path coupling transferring them. Conventional searches for many independent Brownian hulls and Gaussian comparison/perimeter variance CLT found first moments, finite-number large-time walk results and the Gaussian results, not this coupling; internal repo source IDs 0907.0921 and 0912.0631 searches returned none. Specialist priority remains provisional.

## 1. Theorems and constants

Let N independent standard planar Brownian motions start at zero and run for time 1, giving hull K_N^o. Independently for the closed model let N standard planar Brownian bridges from zero to zero on [0,1] have hull K_N^c. Brownian coordinates have variance t (bridge t(1−t)). Let G_N be a hull of N IID standard planar Gaussian vectors. Write P(K) for perimeter, A(K) for area, b_N=sqrt(2 log N). We work with K_N=K_N^o in the open model and K_N=2K_N^c in the closed model; scaling the bridge by2 matches its maximum one-time coordinate variance to one.

For open model set d_N=log 2 / b_N. For scaled closed model set d_N=[log b_N+(1/2)log(2π)]/b_N.

Theorem 1 (strong coupling). In each model there is a coupling with G_N such that, for every fixed real q≥1,
 ||d_H(K_N,G_N+d_N B)||_{L^q}=O_q((log b_N)^(3/2)/b_N²) = o(b_N^(−3/2)),        (1)
where B the closed Euclidean unit disc and + denotes Minkowski sum. Consequently
 ||P(K_N)−P(G_N)−2πd_N||_{L^q}=o(b_N^(−3/2)),
 ||A(K_N)−A(G_N)−2π b_N d_N||_{L^q}=o(b_N^(−1/2)).                              (2)
These are pairwise joint comparisons of the two functionals under the same coupling. The deterministic shifts to the means are thus identified at precision finer than the fluctuation scales. No independence of K_N and G_N claimed or needed.

Let c_{2,l}∈(0,∞), l=1,2, be the binomial Gaussian intrinsic-volume limiting constants, i.e.,
 (log N)^(5/2−l) Var[V_l(G_N)]→c_{2,l}.
Their existence and positivity are by Calka–Yukich and Bárány–Thäle (see §7). In the plane P=2V_1 and A=V_2. Theorem 2. In both the open and scaled closed models,
 Var P(K_N) ∼ 4 c_{2,1}(log N)^(-3/2),
 Var A(K_N) ∼ c_{2,2}(log N)^(-1/2),
and each centered functional divided by its own standard deviation converges in law to standard normal. For unscaled closed K_N^c, divide these two variance equivalents by 4 and 16 respectively. For duration T>0 fixed, multiply perimeter variance by T and area variance by T²; this follows by Brownian scaling. The exact mean formulas from the 2009 papers are not new; (2) provides a shared Gaussian-approximation description with smaller-than-fluctuation error.

## 2. Radial-maximum distribution: planar Brownian motion

Let W(t) be standard planar Brownian motion and R_o=max_{0≤t≤1}|W(t)|. Write Q_o(r)=P(R_o≥r), τ_r=inf{t:|W(t)|=r}. For r→∞ we claim
 Q_o(r)=2 exp(−r²/2)(1+O(r^(−2))).                              (3)

Indeed P(|W(1)|≥r)=exp(−r²/2) exactly. By strong Markov at τ_r≤1, conditional on τ_r and position, endpoint has radial-outside probability
 p_r(s)=P(|r e_1+sqrt(s) Z|≥r), s=1−τ_r, Z standard planar normal.
For s>0 and r≥1,
 1/2 ≤ p_r(s) ≤1/2+C sqrt(s)/r,  0<s≤1.                         (4)
The lower bound follows for Z_1≥0. For Z_1<0 put x=−Z_1,w=Z_2 and η=sqrt(s)/(2r). The outside condition is x≤η(x²+w²). When x≤1/(2η), this implies x≤2η w², an event of probability O(η) by bounded normal density in x and finite E w². The complementary x>1/(2η) has Gaussian tail O(η) as well. This proves (4). The event τ_r=1 has probability zero (it requires |W(1)|=r). In particular
 exp(−r²/2) ≤ Q_o(r) ≤2 exp(−r²/2).
By BM scaling, for v∈[0,r²),
 P(r²(1−τ_r)≥v | τ_r≤1)
 =Q_o(r/sqrt(1−v/r²))/Q_o(r)
 ≤2 exp(−v/2).
Thus E[sqrt(1−τ_r)|τ_r≤1]≤C/r by layer-cake (endpoint v=r² is negligible). Inserting (4) in the endpoint identity yields exp(−r²/2)=Q_o(r)(1/2+O(r^(−2))), proving (3). All estimates are dimension-specific to the exact planar Rayleigh endpoint tail.

## 3. Radial-maximum distribution: scaled planar Brownian bridge

Let W_c be a standard planar bridge from zero to zero on [0,1], and R_c=max_t|2W_c(t)|. We claim
 Q_c(r)=P(R_c≥r)=sqrt(2π) r exp(−r²/2)(1+O(r^(−2))).             (5)

First work unscaled, threshold a=r/2. Write F_a(t)=P_BM(τ_a≤t)=Q_o(a/sqrt(t)) for 0<t≤1 and zero at t=0. The bridge change of measure at a hitting time gives
 P_bridge(τ_a≤1)=∫_0^1 w_a(t) dF_a(t),
 w_a(t)=(1−t)^−1 exp[−a²/(2(1−t))].
In fact the Brownian bridge density on the σ-field up to any stopping time bounded away from 1 is the Brownian heat kernel from the stopped point to zero in remaining time divided by p_1(0,0). At a sphere hit that ratio is the displayed w_a, independent of hit direction. Apply on {τ_a≤1−δ}, then let δ↓0 by monotone convergence of the nonnegative integrals; the bridge endpoint zero excludes a first hit at t=1.

For large a, w_a decreasing, tends to zero at1, and F_a(0)=0. Stieltjes integration by parts gives ∫ F_a(t)(−w_a'(t))dt. By (3), uniformly t∈(0,1],
 F_a(t)=2 exp(−a²/(2t))(1+O(a^(−2))).
Since −w_a'≥0 this relative error passes to the integral. Its main term is
 ∫_0^1 [a²/(1−t)^3−2/(1−t)^2] exp[−a²/(2t(1−t))]dt.
We compute by elementary Laplace approximation. Writing t=1/2+s, exponent is 2a²+8a²s²/(1−4s²). On |s|≤1/4 the coefficient (1−t)^−3 has Taylor expansion 8+A_1 s+O(s²); odd part integrates to zero. The exponent beyond 2a² differs from 8a²s² by O(a²s⁴) nonnegative; the exponential error is bounded by C a²s⁴ exp(−8a²s²). Integration produces relative O(a^(−2)) error in the Gaussian leading term, as does the smooth second amplitude −2/(1−t)^2 of order one. On |s|>1/4 the exponent is at least (2+c)a²; the apparent singular amplitudes at t=1 are absorbed by a small fixed fraction of exp[−a²/(2(1−t))] (the remaining exponent still exceeds (2+c')a²). This outer region is exponentially small times a polynomial, and the same is immediate near t=0. Therefore the integral is
 exp(−2a²)[8a² sqrt(π)/(sqrt(8)a)](1+O(a^(−2)))
 =2 sqrt(2π) a exp(−2a²)(1+O(a^(−2))).
Putting a=r/2 gives (5).

We also need a bound on the first high hit of a bridge after time 3/4. In the bridge integral restricted to t≥3/4, integration by parts has the same positive integral plus a nonpositive lower-end boundary contribution, so it is at most ∫_(3/4)^1 F_a(−w_a')dt. On this range 1/(2t(1−t))≥8/3>2, and the same singular-amplitude argument shows ≤C polynomial(a) exp(−(2+c)a²) with fixed c>0. This concerns the scaled bridge first high hit by threshold a=r/2. In particular it is exponentially smaller than the full tail (5). We will not need the corresponding early bound near t=0.

## 4. Uniform high-point localization for all N paths

In either model let X_i(t) denote the actual path being hulled, W_i(t) for open or 2W_{c,i}(t) for closed. Set R_i=max_t|X_i(t)| and let P_i=X_i(t_i^*) for the earliest maximizing time t_i^*, which exists by compact continuity. Norm maximum earliest selection is measurable and rotation-equivariant. R_i>0 a.s.; rotation invariance implies P_i/R_i uniform on S^1 independent of the radius R_i. Across i these pairs independent.

Write b=sqrt(2 log N) and fix an arbitrary desired polynomial confidence A0>0. Constants below may depend on A0. Choose lower radius u=b−C log b/b and upper radius v=b+C log b/b, with C sufficiently large. We have the following simultaneous events apart from failure O(b^(−A0)):
(i) all paths have R_i≤v;
(ii) the hull of the single-time observations X_i(1) (open) or X_i(1/2) (scaled closed), both IID standard Gaussians, contains uB;
(iii) for every path that hits radius u, all its points with norm≥u lie within a Euclidean distance O(log b/b) of its first radius-u hitting point.

For (i), (3)/(5) give N Q(v)=O(b^(1−C)) up to constant; enlarge C. For (ii), single-direction maxima of IID Gaussian projections miss the threshold u plus a small margin at probability ≤exp(−c b^k) with k>0, by the standard one-dimensional normal tail bound ̄Φ(b−C' log b/b)≥c b^(C'−1)/N, for any C'>1. Use an angular net of mesh b^(−2), cardinality O(b²). The sample's max radius ≤v on (i), so its support function is Lipschitz in direction with constant v; the net margin O(1/b) is absorbed by taking C' slightly smaller than C and positive surplus log b/b. Uniform support≥u means the whole u-disc is contained in that hull. For both models the expected number of radius-u hitting paths is at most N Q(u)=O(b^(C+1)) by their radial tail formulas.

Open case (iii). Let w=D log b/b² with D large fixed. The probability any path hits u before 1−w is at most 2N exp(−u²/(2(1−w))) by BM scaling and the crude tail bound of §2. Relative to exp(−u²/2), there is factor at most exp(−u² w/2)≤ b^(−D/3) for large b. Choose D large vs C,A0. Conditional on first hitting u in the last w time, strong Markov gives all remaining increments dominated by Brownian motion over w. Its sup-norm tail at magnitude E log b/b is ≤C exp(−c E²(log b)^2/(b²w))=C b^(−c E²/D) via coordinate reflection or Gaussian tails. Given the first hit, this bound is uniform; multiply by the expected number of hitting paths O(b^(C+1)), then choose E large. Thus (iii) with arbitrary polynomial confidence. No high point can precede first hit by definition.

Closed case (iii). Let τ be the first radius-u hit of the scaled bridge if it occurs. Section 3 shows the probability any such first hit has τ≥3/4 is ≤N polynomial(u) exp(−(1/2+c')u²), tending to zero faster than any inverse power of b. Conditional on τ≤3/4 and hit position x (|x|=u), the future scaled bridge is
 X(τ+s)=(1−s/L)x+2(B_s−(s/L)B_L), 0≤s≤L=1−τ∈[1/4,1],
 with fresh standard planar BM B; this is the Markov property of the bridge. If some later point has norm≥u, its centered noise has norm at least u s/L by triangle inequality. On |B_L|≤u/8 (failure ≤C exp(−c u²) uniformly L≤1), that requires |B_s|≥3u s/(8L)≥3u s/8. Thus for s≥w=D log b/b², dyadic intervals [2^j w,min(2^(j+1)w,L)] and coordinate reflection give failure probability at most
 Σ_{j≥0} C exp(−c u² 2^j w) + C exp(−c u²) ≤ C b^(−c'D).
This is uniform in τ,x. It shows that all later radius-u points occur by elapsed w, apart from arbitrarily small power probability after multiplying expected hitting count and choosing D. On [0,w], deterministic drift displacement ≤u w/L≤4u w=O(log b/b). The centered noise sup ≤2 sup_{s≤w}|B_s|+2w |B_L|/L. On |B_L|≤u/8 the latter term is also O(log b/b), and the former exceeds E log b/b with probability at most C b^(−c E²/D). Multiply expected hitting count again and enlarge E. This proves (iii). These conditional estimates only use the first hit; no unjustified independence of many points of a path is invoked.

## 5. From the path hull to its radial-max point hull

Let H_N=conv(P_1,…,P_N), a subset of K_N. On events (i)–(iii), for any unit direction e choose a maximizing path point Q, so h_(K_N)(e)=⟨Q,e⟩≥u and |Q|≤v. Let P be the radial-max point of that same path. Both Q and P have norm≥u and thus lie within distance O(log b/b) of its first hit point. Their mutual distance is O(log b/b), hence their directions differ by angle O(log b/b²), using radii≥u∼b. Also the angle between Q and e is at most C sqrt(log b)/b, since its cosine is ≥u/v=1−O(log b/b²). The angle between P and e is small as well, so its cosine positive. Since |P|≥|Q|,
 0≤h_(K_N)(e)−h_(H_N)(e)≤⟨Q,e⟩−⟨P,e⟩
 ≤ |Q|[cos(angle(Q,e))−cos(angle(P,e))]
 ≤ C b [ (sqrt(log b)/b)(log b/b²)+(log b/b²)² ].
The last inequality follows Taylor mean-value on the two small angles. This is uniform in e, giving O((log b)^(3/2)/b²)=o(b^(−3/2)) in Hausdorff distance by the support-function formula. 

## 6. Quantile coupling and transfer of area and perimeter

The radial survival formulas (3)/(5) read Q(r)=C_0 r^s exp(−r²/2)(1+O(r^(−2))) with (C_0,s)=(2,0) or (sqrt(2π),1). The radial maximum distribution is continuous: for a fixed r>0, after first hit before time1, the path almost surely immediately exits the closed r-ball (normal Brownian oscillation; the bridge before terminal time is locally absolutely continuous to BM). First hit exactly at time1 has probability zero because BM terminal radius is continuous and bridge endpoint zero. There is no atom at zero. Thus by probability integral transform, Z_i=sqrt(−2 log Q(R_i)) is Rayleigh distributed, independent of P_i/R_i, and these pairs IID. Equivalently a randomized tie quantile would suffice if needed. Couple Y_i=Z_i P_i/R_i and define G_N=conv(Y_i). These are exactly IID standard planar Gaussian vectors. In both models the original path includes the single-time standard Gaussian observation, so R_i stochastically dominates Rayleigh, Q(r)≥exp(−r²/2), and thus R_i≥Z_i pathwise in this quantile construction.

On a high-probability event of the same kind as (i)–(ii) for G_N (by its IID Gaussian law), all Gaussian radii Z_i≤v and h_(G_N)≥u. Event (i) already bounds R_i≤v. For any direction, a maximizing Gaussian point has Z_i≥u and R_i≥Z_i; a maximizing H_N point has R_i≥u−O((log b)^(3/2)/b²) by previous coupling and (ii). For the latter points the tail identity below then gives Z_i≥b−C' log b/b; increase constant if needed. All such active R_i and Z_i are consequently in b±O(log b/b). From Q(R_i)=exp(−Z_i²/2) and the stated tail formula,
 R_i²−Z_i²=2 log C_0+2s log R_i+O(R_i^(−2)).
Divide by R_i+Z_i=2b+O(log b/b), and use log R_i=log b+O(log b/b²), to obtain uniformly on these active points
 R_i−Z_i = (log C_0+s log b)/b + O((log b)²/b³)
 =d_N+O((log b)²/b³).
Their angle to e has cosine 1−O(log b/b²) by support lower and radius upper. Evaluate H_N support at the Gaussian maximizer and Gaussian support at H_N maximizer to sandwich their difference between (R_i−Z_i)cos(angle) for these respective points. Hence uniformly e,
 h_(H_N)(e)−h_(G_N)(e)=d_N+O((log b)²/b³).
Since support of G_N+d_N B equals h_G+d_N, combining with §5 gives the high-probability form of (1).

For every fixed finite q the maximum path radius and maximum Gaussian radius have L^q norms O_q(b). Indeed union bound N Q(r)≤C N(1+r) e^(−r²/2) for r large, split tail integration at 2b, and integrate the resulting Gaussian tail. On the exceptional event, crude Hausdorff error is bounded by sum of these maxima and d_N. Apply Cauchy–Schwarz to its qth power using 2qth radius moment and failure O(b^(−A0)); choose A0 arbitrarily large. This yields (1) in L^q with the displayed order. 

Perimeter Cauchy formula P(K)=∫_0^(2π) h_K(eθ)dθ gives Lipschitz constant 2π in Hausdorff distance, transferring (1) directly. Area: for compact convex planar K,L at Hausdorff distance η, inclusions K⊂L+ηB and L⊂K+ηB and Steiner formula give
 |A(K)−A(L)|≤η max(P(K),P(L))+πη².
Use L=G_N+d_N B and moment bounds P(K),P(L)=O_{L^q}(b) (perimeter monotone under containment in radius R disc). Then Hölder and (1) give O((log b)^(3/2)/b)=o(b^(−1/2)) area error in L^q. Exact Steiner shifts are
 P(G_N+d_NB)=P(G_N)+2πd_N,
 A(G_N+d_NB)=A(G_N)+d_N P(G_N)+πd_N².
On the good event P(G_N)=2πb+O(log b/b) by support bounds, and the same error in L^q follows from arbitrary polynomial confidence and radius moments. Since d_N=O(log b/b), the difference d_N P(G_N)+πd_N²−2π b d_N is O_{L^q}((log b)²/b²)=o(b^(−1/2)). This proves (2).

## 7. Fluctuation transfer and source scope

The needed prior exact Gaussian results:
P. Calka and J. E. Yukich, *Variance asymptotics and scaling limits for Gaussian polytopes*, Probab. Theory Relat. Fields (2015), DOI10.1007/s00440-014-0592-6, arXiv:1403.1010, Thm1.5 gives variance equivalents for all intrinsic volumes, with constants initially allowed zero.
I. Bárány and C. Thäle, *Intrinsic volumes and Gaussian polytopes: the missing piece of the jigsaw*, Documenta Math. 22 (2017), 1429–1441, Thm1 proves positive limiting constants, and p1431 (PDF p3) explicitly gives the intrinsic-volume CLT for Poisson and by de-Poissonization IID binomial Gaussian polytopes. Their Eq(2) and following Theorem1 give the normalization (log N)^( (d+3)/2−l ) for V_l. We take these earlier results as theorems, not as new work. They apply exactly to G_N in d=2.

For perimeter, after centering by expectations, (2) gives an L² difference o(b^(-3/2)) from centered Gaussian hull perimeter, whereas its std is asymptotic to 2√c_{2,1}(log N)^(-3/4), a positive constant times b^(-3/2). The reverse triangle inequality for L² norms yields the same variance equivalent and Slutsky the same standardized Gaussian limit. For area use its difference o(b^(-1/2)) and Gaussian variance c_{2,2}(log N)^(-1/2). This proves Theorem2. The proof also transfers any previously established joint limit of Gaussian perimeter and area at these individual scales, but no new full joint covariance assertion is necessary.

The original review's open discussion asks for more than the first moments, including full finite-N distributions. These results answer the large-number fluctuation aspect for both open and closed planar paths, not the entire finite-N distribution. They also establish a quantitative strong coupling of the actual random shapes, beyond merely transferring a CLT. Prior BM reflection facts, standard bridge heat-kernel weighting, and Gaussian random-polytope results are credited. No high-dimensional fluctuation claim, interactions, anomalous-diffusion claim, or external acceptance asserted.