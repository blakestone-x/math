# All-dimensional fixed-horizon online increasing subsequences: exact logarithmic correction and a constant-gap adaptive rule

Research manuscript, 25 December 2026. Two independent internal mathematical audits passed; no external peer review or formal verification is claimed. Resolves the multidimensional logarithmic-gap question in the final discussion of Arlotto–Wei–Xie (2018), with the stronger uniformly bounded optimality gap and the exact next logarithmic term for the deterministic sample-size problem. The one-dimensional asymptotics and asymptotic comparison method are prior Seksenbayev (2021); the all-dimensional leading constant is prior Baryshnikov–Gnedin (2000). The proposed distinction is the explicit all-dimension logarithmic coefficient, fixed sample horizon and constant-gap adaptive volume rule for d≥2, not the leading term or the comparison principle.

## 1. Model and theorem

Fix an integer d≥1. Let X_1,...,X_n be iid uniform random vectors on [0,1]^d, revealed sequentially, with each observation irrevocably accepted or rejected at its revelation. Accepted vectors must be strictly increasing in all coordinates. The initial last selection may be any s=(s_1,...,s_d)∈[0,1]^d; the usual problem starts from all zero. Equivalently, an arbitrary known continuous product distribution on R^d reduces to this setup via the coordinate probability integral transforms, which preserve strict order almost surely.

Define the remaining feasible orthant volume

    w=∏_(j=1)^d(1−s_j),

and let V_k(w) be the maximum expected number of future selections with k observations remaining. Below we justify that only w, not the full s, matters. Set

    α=1/(d+1), C=[(d+1)!]^(−1/(d+1)), c=C/α,
    b=−d/[2(d+1)(d+2)].

Thus c=(d+1)/[(d+1)!]^(1/(d+1)).

**Theorem.** There exists a finite constant A_d depending only on d such that, for all k≥0 and all w∈[0,1],

    | V_k(w) − c(kw)^α − b log(1+kw) | ≤ A_d.             (1)

In particular, for the standard initial state,

    V_n(1)= c n^(1/(d+1)) − [d/(2(d+1)(d+2))] log n + O_d(1).

Moreover the following explicit adaptive policy π has a uniformly bounded optimality gap:

At last selection s and k remaining observations including the current one, reject every non-increasing candidate x (some x_j≤s_j). Otherwise let

    w'=∏_(j=1)^d(1−x_j),  y=−log(w'/w),  t=(k−1)w.

If t=0, accept every feasible candidate (with w=0 the future attainable length is zero). For t>0 accept if and only if

    y ≤ h(t) := [C t^α]^(−1).                              (2)

Choices with w'=0 have probability zero under the continuous model and may be handled arbitrarily by rejecting when threshold finite. If J_k(w) denotes the expected number of future selections of π, then

    | J_k(w) − c(kw)^α − b log(1+kw) | ≤ A'_d,
    0≤V_k(w)−J_k(w)≤A_d+A'_d                              (3)

for every k,w. Thus the adaptive policy depends on last volume and remaining horizon only, requires no dynamic program, and improves the proposed O(log n) gap to O(1). No CLT, fluctuation law or asymptotic constant for the bounded remainder is asserted.

Primary source: Alessandro Arlotto, Yehua Wei and Xinchang Xie, *An adaptive O(log n)-optimal policy for the online selection of a monotone subsequence from a random sample*, RSA52 (2018),41–53, DOI10.1002/rsa.20728, arXiv:1605.03998v2, Section6 physical PDF p11, explicitly proposes adaptive O(log n)-gap policies for coordinatewise increasing hypercube observations. It cites Baryshnikov–Gnedin's earlier nonadaptive gap O(n^(1/(2d+2))). Their open 1D constant-gap and divergence discussion is adjacent; Seksenbayev later supplied the one-dimensional asymptotic and constant-gap policies, as credited in Section6 below. The present theorem addresses the higher-dimensional problem (d≥2) of that final discussion, using a different explicit product-volume threshold, not a claim that every particular 1D policy in that paper has been newly analyzed.

## 2. Exact dynamic programming in the volume variable

At any current state s, a uniformly sampled new vector falls in the feasible orthant with probability w. Otherwise it must be rejected. Conditional on feasibility, its normalized increments z_j=(X_j−s_j)/(1−s_j) are iid uniform on [0,1]; its remaining relative volume is r=∏(1−z_j). Thus if accepted, w is replaced by wr. For k=0 all value functions are zero. An induction on k establishes that the optimal value indeed depends only on w: rejection leaves w, acceptance changes it to wr, and the future optimal value depends only on that scalar by the preceding induction. The conditional best action compares a reward of 1 plus the optimal continuation after acceptance to optimal continuation if rejected. This gives the exact recursion for all w∈[0,1]:

    V_k(w)=V_(k−1)(w)
          + w ∫_[0,1]^d [1+V_(k−1)(wr)−V_(k−1)(w)]_+ dz. (4)

At w=0 there are no feasible observations, so V_k(0)=0. The value for the prescribed policy (2) has the corresponding same baseline and integral with the bracket (not positive part), restricted to y=−log r≤h((k−1)w); for t=0 use the full feasible cube. Both continuation operators are monotone in the preceding function: the optimal operator is an expectation of a maximum of the two action values, the policy operator is an expectation of the chosen action value. Both commute with addition of a constant to the preceding function. These elementary properties, rather than regularity of V, will support barriers.

Also, for any policy and any starting s, every accepted future point belongs to the starting feasible orthant. The expected number of all such candidate points is kw, so

    0≤J_k(w)≤V_k(w)≤kw.                                    (5)

This elementary local bound is crucial for uniform small-volume comparison.

For the uniform normalized increments, the variables −log(1−z_j) are independent Exp(1), so y=−log r has Gamma(d,1) density

    ρ_d(y)=y^(d−1)e^−y/(d−1)!  for y≥0.

Thus when the preceding test value at k−1 is F((k−1)w), putting t=(k−1)w gives the exact potential increment from (4):

    (T F)(w)−F(t)=w G_F(t),
    G_F(t)= ∫_0^∞ [1+F(te^−y)−F(t)]_+ ρ_d(y)dy.          (6)

For the fixed policy the analogous gain is

    H_F(t)=∫_0^{h(t)} [1+F(te^−y)−F(t)]ρ_d(y)dy          (7)

when t>0. We study both gains at large t, not by Poissonizing the input sample.

## 3. The two-term expansion and tunable residual

Consider for large t the test potential

    F_K(t)=c t^α+b log t+K t^(−α),

where K is an arbitrary fixed real parameter and b initially a real number. Extend it as a bounded continuous nondecreasing function to small t≥0: for sufficiently large fixed T_K, the displayed formula is positive strictly increasing when t≥T_K, and set the function constant equal to F_K(T_K) on [0,T_K]. For fixed K this extension does not affect any large-t integral coefficients: sufficiently large t has F_K(t)−F_K(T_K)>1, so the positive-part region in (6) stops before te^−y reaches T_K. For (7), t e^−h(t)→∞ and all of its range uses the displayed large-t formula. Additive constants in the extension are harmless.

Put h=1/(C t^α). Note c t^α=1/(α h) and t^−α=C h. Rescale y=h u. Then the decrement in potential has the exact expression

    D_K(h,u) := F_K(t)−F_K(te^(−hu))
      = [1−exp(−α h u)]/(α h)
           + b h u + K C h [1−exp(α h u)].                (8)

As h→0 this is analytic near every bounded u and extends at h=0 to u. On bounded u it has the uniform Taylor expansion

    D_K(h,u)=u+h(bu−αu²/2)
          +h²(α²u³/6−K C α u)+O_{d,b,K}(h³).             (9)

For (6), the acceptance threshold is the unique U_K(h) near 1 solving D_K(h,U_K)=1 for small positive h. Indeed F_K strictly increases at large argument, so D_K continuously strictly increases as y increases until that argument reaches T_K; by then D_K>1. Hence all gain-positive y form the interval [0,h U_K(h)), with equality endpoint of zero contribution. At h=0, D_K(0,1)=1 and derivative in u equals one. The analytic implicit function theorem gives an analytic U_K(h) for h near 0 with U_K(0)=1 and first derivative

    U'_K(0)=α/2−b,

independent of K. In (7) the upper u limit is instead fixed at 1 by definition of our policy.

With either upper limit U (optimal U_K or fixed 1) the gain equals

    h^d/(d−1)! ∫_0^U [1−D_K(h,u)] e^−hu u^(d−1) du.     (10)

The integral is an analytic function of h near zero for either endpoint rule. Its zeroth and first coefficients are identical in both cases, since at h=0 the integrand vanishes at u=1. Explicitly,

    I_0 = ∫_0^1 (1−u)u^(d−1) du = 1/[d(d+1)],
    I_1 = ∫_0^1 [αu²/2−b u−u(1−u)] u^(d−1)du
        = (1+α/2)/(d+2) − (1+b)/(d+1).

The coefficient of h² may differ between the two endpoint rules, but its dependence on K is the same. To check this precisely, (9) shows that the inside integrand's h² coefficient changes by K C α u^d relative to K=0. In the optimal-endpoint integral, the boundary terms in the second derivative consist of the zeroth integrand evaluated at u=1 times U'' (zero), first derivative of integrand times U', and the u derivative of the zeroth integrand times (U')². Since U'(0) independent of K and the zeroth and first integrand coefficients independent of K, these boundary terms are themselves independent of K. Hence in either case

    I_2(K)=I_2(0)+K C α/(d+1).

The constants I_2(0) here can depend on which endpoint rule is used, but are finite and independent of K. This argument uses analytic Taylor expansion with bounded derivatives on a fixed compact u-interval about [0,1], and yields an actual O_{d,b,K}(h³) remainder, not just formal series.

Now use h^d=C^−d t^(−α d), h^(d+1)=(d+1)!/t, h^(d+2)=C^−1(d+1)! t^(−1−α). From (10), both gains have expansions

    G_FK(t) = C t^(α−1) + [−db−d/(2(d+2))] t^−1
                 +(A_opt+K α d)t^(−1−α)+O_K(t^(−1−2α)),
    H_FK(t) = C t^(α−1) + [−db−d/(2(d+2))] t^−1
                 +(A_pol+K α d)t^(−1−α)+O_K(t^(−1−2α)), (11)

where A_opt and A_pol are the finite converted I_2(0) coefficients. For the first coefficient, C^−d/(d+1)!=C by its definition. For the second coefficient, multiplying I_1 by d(d+1) and substituting α=1/(d+1) gives exactly −db−d/(2(d+2)). For the third K coefficient, multiply K Cα/(d+1) by C^−1 d(d+1), giving Kαd.

On the other hand F'_K(t)=C t^(α−1)+b/t−Kα t^(−1−α). Matching the log-order terms in (11) uniquely requires

    b = −db−d/[2(d+2)] ,
    b = −d/[2(d+1)(d+2)].

This is the b asserted in the theorem. For this b, since α(d+1)=1, the residuals simplify to

    F'_K−G_FK = (−K−A_opt)t^(−1−α)+O_K(t^(−1−2α)),
    F'_K−H_FK = (−K−A_pol)t^(−1−α)+O_K(t^(−1−2α)).       (12)

In particular K can tune either sign of the residual. This comparison mechanism is the high-dimensional analogue of the known one-dimensional test-function method, and its specific all-d coefficients follow here from the exact Gamma volume reduction.

## 4. Finite-step barriers with no small-state gap accumulation

The Bellman recursion advances t to t+w, not by continuous differentiation. For sufficiently large t (depending on fixed K), the second derivative of F_K on [t,t+1] is bounded in absolute value by C_d' t^(α−2), where C_d' may be chosen independently of K once t is large enough depending on K. This follows by differentiating its explicit formula: the c term dominates, and the b term and K term are smaller powers. Thus for every 0<w≤1,

    |F_K(t+w)−F_K(t)−wF'_K(t)|
       ≤ C_d' w² t^(α−2)
       ≤ C_d' w t^(−1−α),                               (13)

using t≥1 and 2α−1≤0. The case w=0 is immediate.

Choose a large fixed M_0>0 (a constant depending only on d) with M_0>max(|A_opt|,|A_pol|)+2 C_d'+2. By (12)–(13), choose a finite cutoff T sufficiently large (depending on M_0,d) that for all t≥T and w∈[0,1],

    F_(−M_0)(t+w)−F_(−M_0)(t) ≥ w G_(F_(−M_0))(t),
    F_(+M_0)(t+w)−F_(+M_0)(t) ≤ w H_(F_(+M_0))(t).       (14)

For example the first derivative residual normalized by t^−1−α tends M_0−A_opt, positive with a margin greater than C_d'; the second tends −M_0−A_pol, negative with analogous margin. Uniform w bound is (13), so no derivative-to-discrete ambiguity. In both cases T can encompass the extension cutoffs in Section3. 

Define a preceding-state upper barrier B_k^+(w)=F_(−M_0)(kw)+L and a lower barrier B_k^−(w)=F_(+M_0)(kw)−L for a large fixed additive L. Choose L so that for every x∈[0,T+1], B^+(x)≥x and B^−(x)≤0; possible because the extended functions bounded continuous on that compact interval. Then at k=0, and at every state with t=(k−1)w<T, relation (5) gives the desired ordered inequalities directly, since kw=t+w≤T+1:

    B_k^−(w) ≤ J_k(w) ≤ V_k(w) ≤ B_k^+(w).               (15)

For t≥T, assume these inequalities at step k−1 for all w. The monotonicity and additive-translation property of the optimal Bellman operator imply V_k(w) is at most its value on the preceding upper barrier. The first part of (14) precisely bounds this by B_k^+(w). Likewise the fixed-policy continuation operator is monotone and additive, so applying it to the previous lower barrier and the second part of (14) shows J_k(w)≥B_k^−(w). The internal inequality J≤V holds by definition. Induction proves (15) for all k,w, without accumulating any boundary-state error.

For x→∞ the two barriers differ from c x^α+b log x by bounded amounts (±M_0 x^−α and constant shifts), and on the compact x range they are bounded. Replacing log x by log(1+x) therefore yields (1) and (3) for all k,w. This proves the full fixed-horizon theorem and the constant-gap policy, without requiring limiting order of w or an unproved de-Poissonization error.

## 5. Optional checks and broader formulation

For d=1, α=1/2,C=1/√2,c=√2,b=−1/12, agreeing with the known exact fixed-sample and Poisson logarithmic coefficient. For d=2, c=3/6^(1/3), b=−1/12; for d=3, c=4/24^(1/4), b=−3/40. The leading c is the Baryshnikov–Gnedin constant in every dimension. The explicit policy can be expressed as a product-volume threshold w'≥w exp[−1/(C((k−1)w)^α)] when k>1 and w>0, accepting only coordinatewise increasing candidates. Evaluating the policy requires the current and candidate residual volume, not a computed value function or optimized threshold. Formula (3) treats every initial orthant and horizon, including w approaching zero with k; all asymptotics in the proof are invoked exclusively above a fixed state-size cutoff, and below that cutoff (5) suffices.

The proof also identifies an O(log n) gap easily without the logarithmic correction: testing using c t^α alone in (11) produces a bounded O(w/t)=O(1/k) one-step residual for t≥1; for 0<t<1 both gain ≤w and test increment O(1/k), summable to O(log k). The stronger barrier with the exact b yields the bounded gap instead. No assumption of an offline oracle, correlated coordinates, or unknown coordinate laws is introduced.

## 6. Prior attribution and limits

[1] A. Arlotto, Y. Wei and X. Xie, RSA52 (2018),41–53, DOI10.1002/rsa.20728, arXiv:1605.03998v2, Section6 last discussion, primary PDF https://arxiv.org/pdf/1605.03998v2 . Explicit multidimensional adaptive logarithmic-gap suggestion in physical p11. Original 1D work and its logarithmic bound are prior.

[2] Y. M. Baryshnikov and A. V. Gnedin, *Sequential selection of an increasing sequence from a multidimensional random sample*, Ann. Appl. Probab.10 (2000),258–267, DOI10.1214/aoap/1019737672, primary https://projecteuclid.org/journals/annals-of-applied-probability/volume-10/issue-1/Sequential-selection-of-an-increasing-sequence-from-a-multidimensional-random/10.1214/aoap/1019737672.pdf . Multi-dimensional exact leading order c n^α and nonadaptive gap antecedent.

[3] A. Seksenbayev, *Asymptotic Expansions and Strategies in the Online Increasing Subsequence Problem*, Acta Applicandae Mathematicae174 (2021),6, DOI10.1007/s10440-021-00424-3, Lemma1 asymptotic comparison, Theorem1 Eq23 and §2.3 establish deterministic fixed-sample 1D value √(2n)−(1/12)log n+O(1) and near-optimal policies. This includes the central one-dimensional logarithmic correction and the comparison-method precedent used here. We do not claim novelty for d=1 or for the underlying comparison approach.

[4] A. Gnedin and A. Seksenbayev, *Asymptotics and renewal approximation in the online selection of increasing subsequence*, Bernoulli27(3) (2021),1851–1869, DOI10.3150/20-BEJ1294, arXiv:1904.11213, proves an even more precise one-dimensional Poisson-horizon expansion using test functions and renewal approximation. Gnedin's 2019 CIRM lecture slides https://www.cirm-math.fr/RepOrga/1940/Slides/Gnedin.pdf p23 explicitly say that their Poisson online-chain methods, asymptotic expansions and CLT generalize to multidimensional uniform marks, with the same known leading constant. This conceptual extension is prior, and we do not claim first multidimensional asymptotic method. The accessed slide does not provide the explicit logarithmic coefficient or fixed deterministic-horizon uniform comparison and concrete constant-gap adaptive policy above. The substantive distinct scope is the deterministic sample theorem (all d≥2), explicit coefficient and rigorous product-volume policy bound. The stronger convergence of the bounded remainder, variance and CLT remain outside this result.

Conventional targeted primary searches find the above antecedents. Internal repository exact 1605.03998 search returned zero. Indexed Hexagon/EvidencePress targeted queries did not locate an exact duplicate. Direct WRS exact 1605.03998 and multidimensional online increasing subsequence logarithmic gap both returned zero in an independent priority search. All priority claims are provisional, no Lean or external review. 
