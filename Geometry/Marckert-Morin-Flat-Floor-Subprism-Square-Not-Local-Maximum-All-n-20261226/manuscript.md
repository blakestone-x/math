# The square fails to maximize fixed-floor convex-position probability even among subprisms, for every n≥3

Internally independently audited, 26 December 2026 UTC. Distinct strengthening/correction of Marckert–Morin, The Sylvester question in R^d: convex sets with a flat floor, EJP31 (2026) article 114, arXiv:2411.08456v2, §1 Conjecture 1.8. **Priority STOP on literal unrestricted CCSF conjecture:** Zixuan He WRS-P008543-v1 directly disproves literal upper statement via overhanging trapezoid and proves apex-collapse n=3 limit 5/9; this is fully credited, not a new disproof of the literal conjecture. The following first variation is different: it disproves even the natural corrected class SubPrism([0,1]), where overhang constructions do not apply, for all fixed n≥3, and gives an explicit finite rational parabola-hypograph counterexample at n=3. Two independent mathematical audits and direct prior search passed, novelty remains provisional; no external peer review or outreach.

## 1. Statement and exact conventions

Let F=[0,1]×{0}. For compact convex K with floor F and area one, Q_K(n) denotes probability that n independent uniform points in K all lie on boundary of their convex hull together with F (equivalent almost surely to all n points being vertices of the upper convex chain with fixed floor endpoints). In source Defs1.2–1.3, CCSF includes all compact convex area-one K with floor F, while SubPrism restricts K⊂[0,1]×[0,H] for some H. The source proves extremal Q_K(2) in SubPrism, with equality values triangle 1/3 and square 1/2, then Conj1.8 states triangle/square bounds for n≥3 in CCSF. Literal unrestricted upper bound already has He's overhang counterexample. We address the strongest natural repair retaining subprism class.

Write K_0=[0,1]² and q_n=Q_K0(n)=binom(2n,n)/(n!(n+1)!), source square formula. Put
  φ(x)=x(1−x)−1/6,
  g_ε(x)=1+εφ(x),
  K_ε={(x,y):0≤x≤1, 0≤y≤g_ε(x)}.
For 0≤ε≤1, g_ε is positive concave, φ extrema −1/6,1/12, and ∫_0^1 φ=0. Thus K_ε is a compact convex area-one subprism with floor F.

**Theorem.** For every fixed integer n≥3, the right derivative at ε=0 of Q_Kε(n) is strictly positive. Consequently there exists ε_n>0 such that Q_Kε(n)>q_n for every 0<ε<ε_n. Therefore the square is not even a local maximizer within smooth-height subprisms for ANY n≥3. In the case n=3, the derivative is exactly 1/180, and the explicit roof 1+(1/10)(6x(1−x)−1), equivalently ε=3/5 in our perturbation convention, gives a rigorously certified strict rational counterexample by exact source-credited recursion. This does not address the lower triangle bound, determine new maximizers, or contradict the valid n=2 subprism theorem.

## 2. First variation of the multi-point probability

Let I(u_1,...,u_n) be the indicator that all n points are on the boundary of convex hull(F∪{u_1,...,u_n}), defined on R² tuples. It is symmetric, measurable, bounded between zero and one. Let μ_ε denote Lebesgue measure restricted to K_ε; since area one, it is the uniform probability measure. Write Δμ=μ_ε−μ_0, a finite signed strip measure. Its total variation is ε∫_0^1 |φ(x)|dx≤ε/6. Tensor expansion and bounded indicator imply
  Q_Kε(n)−Q_K0(n)
   = n∫ I dΔμ(u_1) dμ_0(u_2)…dμ_0(u_n)+O_n(ε²).
Explicit remainder absolute bound is Σ_{k=2}^n binom(n,k)(ε/6)^k by total variation. Define
  J_n(x,y)=∫ I((x,y),u_2,…,u_n)dμ_0(u_2)…dμ_0(u_n),
  J_n(x)=J_n(x,1).
For fixed x∈(0,1), J_n(x,y)→J_n(x,1) as y→1. Indeed all n−1 uniform points almost surely have distinct x-coordinates different from x and are away from floor; every triple among the n points and fixed floor endpoints almost surely noncollinear at marked (x,1). The only deterministic pair of floor endpoints spans y=0, not marked point. Thus all triple orientation signs involving the marked point are nonzero, and each is continuous under vertical movement; all other signs fixed. For all sufficiently small displacement, each sign remains unchanged, so the random order type and which points are on the hull remain unchanged. Equivalently, sorted interior x-coordinates form strict upper concave chain precisely when consecutive triple signs have the same strict sign with floor endpoints included. Bounded convergence proves the continuity of J_n. x=0 or x=1 irrelevant in the x integral.

The signed strip contribution, including negative φ where height is lowered, is exactly
  ∫_0^1 ∫_1^{1+εφ(x)} J_n(x,y)dy dx
   = ε∫_0^1 φ(x)∫_0^1 J_n(x,1+tεφ(x))dt dx.
Divide by ε and apply dominated convergence since J_n∈[0,1]. Therefore
  Q'_0(n)= n∫_0^1 φ(x)J_n(x)dx.                       (1)
This is a one-sided derivative along ε>0, sufficient because negative ε gives convex (rather than concave) perturbation height and is not admissible. Area normalization exact, so no omitted denominator derivative.

## 3. Exact marked-point probability

Fix x∈(0,1), marked P=(x,1). For all other points inside the unit square, their y-coordinates lie≤1, and their x-coordinates lie strictly between floor endpoints A=(0,0), B=(1,0) almost surely. To be on the upper convex chain, each point left of x must lie above chord AP, each point right above chord PB. Those caps are triangles L=conv(A,(0,1),P) and R=conv(P,(1,1),B), areas x/2 and (1−x)/2. Boundaries of these caps are null and can be included. Suppose k of the m=n−1 ordinary points lie in left cap and m−k right cap. Within each cap the points must form convex chain with its two specified floor endpoints; conditional positions independently uniform within the respective triangles. Conversely, if each cap's points form a convex chain with cap floor endpoints AP or PB, the joined chain is globally concave: the last slope from left cap to P is nonnegative (all y≤1) and first slope from P to right cap is nonpositive. If a cap has no points, slope AP or PB obeys the same sign respectively. Other slopes decrease strictly in each cap by the chain property. Thus the two conditions are jointly sufficient. This does not require independence of counts from convex positions beyond conditional uniformity, and no other point configuration with left points below AP or right below PB can have all upper-hull vertices because the corresponding chord lies inside total convex hull.

For k uniform points in a triangle with two fixed vertices as floor endpoints, the prior exact value is t_k=2^k/[k!(k+1)!] (source Eq.1.7), including t_0=t_1=1. Any nondegenerate triangle with specified two distinct vertices as floor endpoints has same probability by invertible affine transformation; no slope coordinate invariance issue because hull-boundary membership is affine invariant. Hence by summing k,
  J_n(x)=2^−m Σ_(k=0)^m binom(m,k)t_k t_(m−k) x^k(1−x)^(m−k).       (2)
The formula counts each allocation of labeled points via binomial coefficient. Exact cap probability (x/2)^k((1−x)/2)^(m−k) multiplies t_k t_(m−k), correctly excluding ordinary points outside either cap. In particular for n=3,
  J_3(x) = (x²+(1−x)²)/12+x(1−x)/2 =1/12+x(1−x)/3.              (3)

## 4. Positive derivative for every n≥3

Let m=n−1≥2. Put a_k=2^−m t_k t_(m−k), k=0,...,m, symmetric a_{m−k}=a_k. Ratio
  a_(k+1)/a_k = [(m−k)(m−k+1)] / [(k+1)(k+2)].
Thus a_(k+1)>a_k for k<(m−1)/2, equality only at possible middle k=(m−1)/2, and reflects to strict decrease after middle. The binomial polynomial derivative of (2) is
  J'_n(x)=m Σ_(k=0)^(m−1) binom(m−1,k)(a_(k+1)−a_k)x^k(1−x)^(m−1−k).
Pair index k with m−1−k. Coefficient differences opposite by symmetry and binomial factors equal. For 0<x<1/2, and k<m−1−k,
  x^k(1−x)^(m−1−k) > x^(m−1−k)(1−x)^k;
paired positive and negative terms therefore sum strictly positive. At least one pair exists since m≥2; possible middle term has zero difference. Hence J_n strictly increasing on (0,1/2), symmetric about midpoint, and strictly decreasing after it. In particular n≥3 yields nonconstant J_n. For n=2, m=1, both coefficients equal, J_2 constant, first variation zero, as expected from prior valid square bound.

On [0,1/2] φ(x)=x(1−x)−1/6 is strictly increasing, with integral over [0,1/2] zero by symmetry and whole integral zero. Let X,Y independent uniform on [0,1/2]; then
  Cov(φ(X),J_n(X))=(1/2) E[(φ(X)−φ(Y))(J_n(X)−J_n(Y))] >0,
because both functions strictly increasing and X≠Y almost surely. By mean-zero φ on this interval and symmetry, ∫_0^1 φ(x)J_n(x)dx=E[φ(X)J_n(X)]>0. This proves strict positivity of (1) for every fixed n≥3. Since probability at ε=0 is exactly q_n and right derivative positive, Q_Kε(n)>q_n for all sufficiently small admissible ε>0 (depending on n). Thus every square maximum assertion in the natural corrected subprism class fails already locally.

For n=3, put w=x(1−x). Formula (3), ∫w=1/6 and ∫w²=1/30 give
  Q'_0(3)=3∫(w−1/6)(1/12+w/3)dx
         = ∫w²−(∫w)^2 =1/30−1/36=1/180.

## 5. Exact rational parabola-hypograph counterexample at n=3

A complementary independent derivation of Q_K(3), specialized to quadratic roof, gives a simpler finite witness than just the positive derivative. The method is the source's own normalized-height splitting recursion (arXiv2411.08456v2 Thm3.1 Eq.3.23, square Prop3.4, and Q_K(2) via Eq.1.3); we credit that recursion, not claim it novel. A separate research checker obtained the polynomial below by symbolic integration, and here we derive it algebraically without external software.

For any positive concave g:[0,1]→R with ∫g=1, uniform (X,Y) in hypograph K_g has X density g and T=Y/g(X) independent uniform on [0,1]. For three iid samples, choose the unique maximal T. Its coordinate X=t has density g(t), independent of the T values. Conditional on this maximal value M>0 and which sample attains it, the other two ratios are independent uniform on [0,M], independent of all X. This follows from the constant joint density of independent uniform variables restricted by each of the two others being ≤M (or equivalently ordered uniforms density and symmetry). Scale all vertical coordinates by 1/M. This is an invertible affine map fixing F and preserving hull-boundary membership. The distinguished point becomes P=(t,g(t)) and the other two points are independent uniform K_g.

In K_g, any other point left of t that is a chain vertex must lie above chord from A=(0,0) to P, similarly on right above P–B for B=(1,0). Concavity of g ensures each cap contains its chord as lower edge. Define nonnegative residual heights
  h_L(x;t)=g(x)−(x/t)g(t), 0≤x≤t;
  h_R(x;t)=g(x)−((1−x)/(1−t))g(t), t≤x≤1.
The areas A_L,A_R of the caps are integrals of these heights, and A_L+A_R=1−g(t)/2 by triangle area. These definitions are needed only for 0<t<1, a.s. since X continuous. Chain conditions on two sides factor, and they concatenate at P: for x<t<z with ordinary y-coordinates y_x≤g(x), y_z≤g(z), slope (g(t)−y_x)/(t−x) is at least (g(t)−g(x))/(t−x), which by concavity is at least (g(z)−g(t))/(z−t), which is at least (y_z−g(t))/(z−t). Same if one side has no point. Thus a joined chain is admissible iff its two cap chains are.

When both ordinary points lie in left cap, their probability contribution equals A_L²−(t/2)∫_0^t h_L(x;t)² dx. Indeed, conditional on first ordinary point U in the cap, triangle CH(A,P,U) has area t h/2 with h=U's vertical height above AP. Since area of left cap is A_L, probability second independent uniform cap point lies inside triangle is its area/A_L. By symmetry failure of two-point chain is twice this conditional expectation integrated over U; the two strict containment events are disjoint and triangle boundary null. Multiplication by A_L² yields exactly A_L²−t∫cap h dArea=A_L²−(t/2)∫h_L². If both right, use (1−t) analog; one each side gives 2A_L A_R. Sum and average pivot density to obtain exact recursion specialization
  Q_Kg(3)=∫_0^1 g(t)[(1−g(t)/2)^2
                     −(t/2)∫_0^t h_L(x;t)^2 dx
                     −((1−t)/2)∫_t^1 h_R(x;t)^2 dx]dt.       (4)

Now introduce ρ∈[0,1) and g(t)=1+ρ(6t(1−t)−1), symmetric positive concave with area one. This equals previous g_ε with ε=6ρ. For x=t u, exact cancellation gives
  h_L(tu;t)=(1−u)[1−ρ+6ρ t² u].
Integrating the square using ∫_0^1 (1−u)²=1/3, ∫u(1−u)²=1/12 and ∫u²(1−u)²=1/30 gives
  ∫_0^t h_L(x;t)^2 dx = t[(1−ρ)^2/3+ρ(1−ρ)t²+(6/5)ρ²t⁴].
Right expression is mirror t→1−t. Thus integrand bracket in (4) is
  (1−g(t)/2)^2−(1−ρ)^2[t²+(1−t)²]/6
               −ρ(1−ρ)[t⁴+(1−t)^4]/2
               −(3/5)ρ²[t⁶+(1−t)^6].
Write f(t)=6t(1−t)−1. Direct beta integrals ∫f=0, ∫f²=1/5, ∫f³=−2/35 give
  ∫g(1−g/2)^2 = (1/4)∫(1+ρ f)(1−ρ f)^2
               =1/4−ρ²/20−ρ³/70.
Moreover symmetry yields I_k:=∫g(t)[t^k+(1−t)^k]dt
  =2/(k+1)+2ρ[6/(k+2)−6/(k+3)−1/(k+1)],
so I_2=2/3−ρ/15, I_4=2/5−4ρ/35, I_6=2/7−5ρ/42. Substitution in (4) gives
  Q_Kg(3)=1/4−ρ²/20−ρ³/70 −(1−ρ)^2 I_2/6 −ρ(1−ρ) I_4/2−(3/5)ρ² I_6
         =5/36+ρ/30−41ρ²/420+ρ³/90
         =(14ρ³−123ρ²+42ρ+175)/1260.                  (5)
As useful independent normalization checks: ρ=0 gives square value 5/36; derivative 1/30 equals six times 1/180 in our earlier ε convention; at ρ=1 the limiting roof is the source parabola g=6t(1−t), and (5) gives 108/1260=3/35, matching source Theorem3.5 n=3. The latter is only a consistency check because the derivation of (4) above used positive g and ρ<1; limiting equality follows by continuity or source direct formula.

Set ρ=1/10. Then exact (5) gives
  Q_Kg(3)=618/4375 > 5/36=q_3,
since 618·36−5·4375=373>0. Therefore explicit counterexample is the rational quadratic hypograph
  K={(x,y):0≤x≤1, 0≤y≤9/10+(3/5)x(1−x)}.
It has area one, exactly prescribed floor, positive concave roof, and lies in the subprism [0,1]×[0,21/20]. No numerical integration needed. Together with §§2–4 this establishes every-n local negative result and a simple exact finite witness at n=3. For n>3 our proof gives arbitrarily small admissible perturbation, not one parameter working uniformly over all n or an actual new maximizing shape.

## 6. Prior scope and responsible framing

Marckert–Morin arXiv2411.08456v2 https://arxiv.org/pdf/2411.08456, Def1.2, Thm1.5, Eq1.7, Conj1.8 and EJP31(2026)114 published p7 https://projecteuclid.org/journals/electronic-journal-of-probability/volume-31/issue-none/The-Sylvester-question-in-Rd--convex-sets-with-a/10.1214/26-EJP1563.pdf#page=7 directly checked: the conjecture literally uses CCSF, while valid earlier square upper n=2 is for SubPrism. The triangle and square formulas are prior. Zixuan He WRS-P008543-v1 already proves literal n=3 CCSF upper disproof with an overhanging trapezoid and apex-collapse limit 5/9, which we do not duplicate or claim novel. The present result is specifically the stronger negative answer to the natural corrected subprism version, within arbitrarily small smooth-height perturbations of the square, every fixed n≥3. Thus it does more than note a mismatch in the source's class notation. No assertion that the authors explicitly separately asked the corrected version, but it is their directly motivating class. The n=2 square extremal statement unaffected, and lower triangle conjecture remains untouched. Indexed search and internal repo search identified different Marckert–Morin conjectures1.20–1.21 conditional limit shape but no matching square first variation; Direct prior lane checked He exact full text and recent WRS source catalog; no matching corrected subprism result identified. Priority remains provisional. No external acceptance or definitive priority.