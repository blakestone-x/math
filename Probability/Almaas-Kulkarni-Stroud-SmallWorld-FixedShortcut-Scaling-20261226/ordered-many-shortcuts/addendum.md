# Joint almost-sure ballistic range and displacement on the ordered small-world metric-tree limit

Independently internally audited short addendum to the many-shortcut ordered intermediate candidate, exact parent 32983B SHA 58730394019cdf7edd7207398e98e02f459acbe6323c90b0ec5a976a796148c2. Same source research program, not separate named solve. Rely only on the precise metric-tree, stationarity/ergodicity, integrability and mean range already proved in that parent; both cold reviewers verified the parent dependency and this addendum. Exact frozen addendum source SHA256: 0bc2cdb4ac89d961da1ad474ca136092c6e812a1d117475535aba7e5c66db4ca. No external priority or acceptance claim.

Recall T is the infinite 4-regular tree with iid Exp(2) metric edge lengths and length-Palm root (split root edge into two independent Exp(2) segments); B is conservative Kirchhoff Brownian motion generator (1/2)Delta. Write V(t) for length of its trace [0,t], D(t) for metric distance from its initial point to position at t. The parent establishes the actual length-root environment path law stationary and ergodic under unit time shift by Cayley mass transport, reversible positive heat kernel and iid rerooting ergodicity; its arbitrarily fast exponential tail of the maximum visited combinatorial depth at each fixed time, together with arc-length moment bounds, gives E V(1)^r<infinity for every finite r>0. It also establishes D(t)/t->1 a.s. and L², and E V(t)/t->kappa, where kappa=E[1/(2 R_eff(o,infinity))]=E[(L+W)^(-1)] is finite positive, L~Exp(2) independent of actual wired resistance W of a ternary forward subtree.

Then stronger joint limit holds:

V(t)/t -> kappa, D(t)/t -> 1

almost surely and in L^p for every finite p>0. In fact the two continuous-time observables satisfy the joint uniform fluid limit

sup_{0<=u<=T} ( |V(tu)/t - kappa u| + |D(tu)/t-u| ) ->0

almost surely and in L^p for every fixed T<infinity and finite p>0.

Proof: consider the invariant rooted-environment path probability space, with theta_s re-rooting at B_s and shifting the future path to start there. The actual metric tree is unchanged, so arc length of any path segment is unchanged under this re-root operation. This is a measurable additive-origin-free range functional, not the displacement from the original fixed root. For integers 0<=m<n define V_{m,n} to be length of the trace over times [m,n] (equivalently V(n-m) after theta_m). The union of two adjacent traces gives V_{0,n}<=V_{0,m}+V_{m,n} exactly. Thus the nonnegative array is stationary subadditive under the ergodic unit shift of the parent, with integrable V_{0,1}. Kingman's subadditive ergodic theorem gives V_{0,n}/n->inf_{n>=1} E V(n)/n a.s. and in L1. The deterministic means divided by n have this same infimum as their limit by subadditivity/Fekete, and the parent already proves the limit kappa using the Green/resolvent Tauberian identity. Thus the almost-sure limit is kappa. Monotonicity of trace length sandwiches every real t between neighboring integers.

For higher moments, for integers n use V(n)<=sum_{j=0}^{n-1} V_{j,j+1}. Jensen for r>=1 and stationarity give E[(V(n)/n)^r]<=E[V(1)^r] for all n. For real t>=1, use n=ceil(t) and n/t<=2. Because the bound holds at arbitrary higher r, V(t)/t is uniformly integrable in every finite p-th power. The a.s. limit gives every stated Lp convergence. Distance always satisfies 0<=D(t)<=V(t), since the connected range on a tree contains the geodesic from the root to current position. The parent's a.s. speed conclusion, together with this domination and the higher moment bound, upgrades distance convergence to every finite Lp as well.

For uniform fluid convergence, on an a.s. path where both scalar linear limits hold, choose a finite T0 so that for all s>=T0 the two errors are <=epsilon s. For s<=T0, continuity and bounded trace length over a compact time interval give finite maximum errors. Divide by t and take supremum over s<=Tt to obtain limsup <=2epsilon T; then epsilon decreases to zero. The supremum is dominated, for either coordinate together, by 2 V(Tt)/t + (kappa+1)T, whose arbitrary higher moments are bounded for t large (if T=0 trivial). This establishes the Lp uniform version. Thus the ordered infinite-small-world intermediate limit has a joint deterministic fluid law of both observables, not merely their mean scalings. Invoked general Kingman theorem classical and not asserted novel.

A simple analytic bound on the resistance coefficient may be useful for interpreting the second limit. In the actual iid Exp(2) ternary subtree, send a unit current equally to three children at every generation. The mean energy is (1/2) sum_{j>=1} 3^{-j}=1/4; Thomson implies E W<=1/4. Strict Jensen, since independent L is nonconstant, gives kappa>1/(E L+E W)>=4/3. For an upper bound W>= (min of the first three outgoing edge lengths)/3 by shorting beyond those three edges and using sum conductance <=3/min. This minimum has exponential rate 6, so after division by 3 it has rate 18. Independent L has rate 2. Therefore

kappa <= E[(Exp(2)+Exp(18))^{-1}] = [2*18/(18-2)] log(18/2) = (9/4) log 9.

The inverse-sum identity follows by integrating the convolution density ab(e^{-at}-e^{-bt})/(b-a) divided by t; finite by elementary cancellation at zero. The two bounds are not asserted optimal; they simply delimit the exact resistance expectation without claiming a fitted numerical coefficient.

Source scope remains the ordered limits L->infinity at fixed pL, then x=pL->infinity with scaled time fixed, then scaled time large on the infinite model. No simultaneous finite network fluid limit, fluctuation CLT or externally settled novelty is asserted. No external publication or repo edits.
