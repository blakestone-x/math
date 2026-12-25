# Independent cold mathematical audit — all-dimensional AWX fixed-horizon increasing subsequences

Date 2026-12-25. Audited exact 18,046 UTF-8 bytes SHA256 001a53d2957585f52834c2e5b31c2fc4a234bf6c181fc91ff2fc4ea98ebb3cff, manuscript `Arlotto-Wei-Xie-All-Dimensional-Fixed-Horizon-Online-Increasing-Subsequence-Exact-Logarithmic-Correction-Constant-Gap-Volume-Policy-Review-20261225.md`. I did not develop its proof or coordinate conclusions with the author.

**Mathematical PASS.** The all-(d) deterministic-horizon logarithmic correction, uniform initial-volume bound and explicit constant-gap policy follow. No mathematical correction required. No external or Lean verification, and priority remains provisional.

## Reconstruction

1. For last feasible state (s) and initial residual volume (w), a uniform candidate lies coordinatewise beyond it with probability (w). Given feasibility, the normalized remaining relative coordinate lengths are iid uniform, so (r=w'/w) has (Y=-log rsimGamma(d,1)). Independence of future observations and induction make the value exactly a scalar function of (w). The Bellman operator on the preceding value (f) is (f(w)+wE[1+f(wr)-f(w)]_+). For the fixed log-volume-threshold policy it is the expectation of the chosen acceptance/rejection reward-plus-continuation, and so is monotone as well, even though the accepted gain need not be positive for an arbitrary test function. Both commute with constants. The value is at most (kw) because every selected point must belong to the *original* orthant, and at least zero. Covers (w=0,k=0), and (k=1) policy accepts every feasible point.

2. Write (alpha=1/(d+1)), (C=[(d+1)!]^{-alpha}), (c=C/alpha), (h=1/(Ct^alpha)), (F_K(t)=ct^alpha+blog t+Kt^{-alpha}). For (y=hu), the exact decrement is ((1-e^{-alpha hu})/(alpha h)+bhu+KCh(1-e^{alpha hu})). Expanding gives (u+h(bu-alpha u^2/2)+h^2(alpha^2u^3/6-KCalpha u)+O_K(h^3)). The positive-gain integration endpoint solves (D_K=1), uniquely for large (t) by the monotone extension and strict growth above its cutoff. Implicit-function endpoint (U=1+(alpha/2-b)h+O(h^2)). Both integrands analytic near the fixed compact interval, so ordinary Taylor remainders valid (not merely formal). The optimal endpoint has no contribution to first-order integral since (1-u) vanishes at 1.

3. Direct term-by-term integration of ([1-D_K]e^{-hu}u^{d-1}) gives
[
 I_0=(d(d+1))^{-1},qquad
 I_1=(1+alpha/2)/(d+2)-(1+b)/(d+1),
]
and (I_2(K)-I_2(0)=KCalpha/(d+1)). Independently the moving-endpoint correction at second order relative to the prescribed (U=1) equals
[
 I_{2,mathrm{opt}}-I_{2,mathrm{pol}}=
 	frac12(alpha/2-b)^2,
]
because the integrand first coefficient at (u=1) is (alpha/2-b), the zeroth derivative in (u) there is (-1), and (U'(0)=alpha/2-b). This confirms its independence of (K). Multiplying by (h^d/(d-1)!), the leading coefficient is (C t^{alpha-1}), the second ([-db-d/(2(d+2))]/t), and the (K)-part of the third (Kalpha d,t^{-1-alpha}). Matching (F'_K)'s (b/t) gives precisely (b=-d/[2(d+1)(d+2)]); residual third coefficient (-K-A) uses ((d+1)alpha=1). Signs are correct for both operators.

4. The discrete time step is (t+w) with (0le wle1), so the Taylor error is (O(w^2 t^{alpha-2})) uniformly in (w), bounded by (C'w t^{-1-alpha}) because (2alphale1). For every fixed (K), the bound on the second derivative can take a (K)-independent constant after increasing the time cutoff (the lower powers from log and (Kt^{-alpha}) are then smaller). Thus fixing sufficiently large (M), (K=-M) gives an upper super-solution to optimal recursion and (K=+M) a lower sub-solution to the prescribed policy, after one common finite cutoff. Residual margins exceed the Taylor-error constant, so validity holds uniformly all (w), including the borderline (d=1) exponent equality. Extending (F_K) constantly below its monotonicity cutoff does not affect the large-(t) gain integral, as the potential difference to the cutoff exceeds one, and the fixed (yle h) acceptance range remains above it. No circular choice of constants.

5. Adding and subtracting a single finite constant to the two test functions simultaneously dominates (kw) and is dominated by zero on the compact (kwle T+1) region. These directly handle every small previous state regardless of (k), and the monotone Bellman/policy recursions propagate the inequalities for the large states. Therefore no accumulation of small-volume errors or implicit Poissonization is used. The bounded deviation from (c(kw)^alpha+blog(1+kw)) follows globally, and the policy gap is bounded by the difference of these barriers.

6. Numerical coefficient checks (d=1,2): (b=-1/12) both, (d=3): (b=-3/40); (c=(d+1)/[(d+1)!]^{1/(d+1)}) is the familiar leading-order multidimensional coefficient. This is precisely the source's coordinatewise problem, not a lexicographic or arbitrary dependent-coordinate chain.

## Source and priority

Direct primary PDF arXiv:1605.03998v2 physical page 11, section 6 lines 757–763 explicitly proposes a log-gap adaptive online rule for coordinatewise increasing subsequences of independent uniform hypercube points, referring to Baryshnikov–Gnedin nonadaptive gap (O(n^{1/(2m+2)})). The specific one-dimensional AWX named policy is discussed separately in the following lines; this manuscript does not conflate an arbitrary new near-optimal policy with a proof about that specific original policy. Baryshnikov–Gnedin 2000 DOI10.1214/aoap/1019737672 provides all-d leading-order result. Seksenbayev 2021 DOI10.1007/s10440-021-00424-3 already proves 1D two-term expansions with O(1) fixed-horizon error and near-optimal strategies. Gnedin 2019 CIRM p23 explicitly credits general multidimensional extension of Poisson asymptotic and CLT methods without displaying this coefficient in the retrieved slide; the manuscript cites that conceptual priority. Indexed primary searches for multidimensional online log correction yielded these antecedents, not a matching explicit deterministic-horizon uniform log coefficient/gap theorem for (dge2). Existing direct WRS zero search reported by the priority lane is provisional. No novelty on d=1, leading constant, or general barrier technique. No assertion on CLT, convergence of bounded remainder, or arbitrary dependent coordinate distributions.

Optional direct simplification: writing the threshold's second-order endpoint correction explicitly as the square above proves immediately the common K dependence; it is not necessary to revise the exact audited source.
