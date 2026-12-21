# Two-ended occupancy for balanced combs

**Theorem.** For two shafts and any fixed even tooth spacing K≥2, the balanced combs of [4303](theorem.md) fail to dominate the target path for all sufficiently large odd m whenever m≤E≤(1+η)m, for some η=η(K)>0. At K=2 take η=9/500. Here failure means strictly smaller normalized homomorphism density on some finite host.

Use the exact folded-transport reduction and scaling with p shafts from [4303](theorem.md). Write e=lim E/m, beta=e/(K+2), ell=K beta/p, alpha=K beta/(K+1), M=2(K+2), and C=2-4 beta+2 alpha. Assume ell<1/2. In any limiting feasible law F is the hub CDF (continuous, M-Lipschitz, F(0)=0), G the common tip CDF, and I_F and I_G their prefix integrals. In particular G(s)≤F(ell+s) for ell+s<1/2. The first integrated inequality from 4303 is

p I_G(t)+alpha F(t)−(p−2)I_F(t) ≥ C t.

The degree capacity inequality in 4303 can count *disjoint* cones on every shaft for t≤ell: the length-t segment from the tip and length-min(t,ell−t) segment from X, ignoring the hub-to-X unit edge in the limit. The second cone contributes the same degree-density factor 2+2/K times integral from (2t−ell)_+ to t of F. To formalize retain compact subintervals of each cone away from the join, use finite distance blocks with the same right-endpoint CDF argument as 4303, and let gaps and mesh shrink; degree errors are O(K) per block. The two aggregate cones omit X and the whole Y star, whose contribution is exactly as in 4303. At t=ell the hub segment is empty. Therefore

(p−2)I_F(t)+p[I_F(t)−I_F((2t−ell)_+)] ≤ 2(e−1)t,   0<t≤ell.

## Two-shaft regime

For fixed even K≥2, p=2, e=1 gives ell=K/[2(K+2)]<1/2. The enhanced inequality forces F=0 throughout [0,ell]: every 0<s<ell lies interior to [(2t−ell)_+,t] for a suitably chosen t∈(s,(s+ell)/2), and F≥0 and continuous. Now G(s)≤Ms for sufficiently small s, but the first inequality implies 2 I_G(t)≥(2−2/(K+1))t for t<min(ell,1/2−ell), contradiction. If there is no fixed eta>0 excluding all sufficiently large odd m when m≤E≤(1+eta)m, choose a sequence of dominating examples with e→1 and m→∞ and pass to the limiting law as in 4303. Thus the positive source-family gap extends to two shafts for every fixed even spacing.

For p=2,K=2, explicitly exclude 1≤e≤509/500 (1.018). Then ell=e/4, M=8, alpha=e/6, C=2−2e/3. At t=ell/2 the enhanced inequality gives I_F(ell/2)≤(e−1)ell/2. Set t0=19/1000. Monotonicity yields F(t0)≤(e−1)(1/8)/(1/8−t0), since x/(x−t0) decreases and ell/2≥1/8. Let z=F(ell); G(s)≤z+8s through t0, so the first inequality shows

2z ≥ (2−2e/3)−8t0−(e/6)(e−1)(1/8)/(t0(1/8−t0)).

The right hand side is decreasing over the allowed e and exceeds 978/1000 at e=509/500 (exact rational comparison). Now t1=ell−z/32 and t2=ell−z/16=(2t1−ell)_+ are nonnegative, since z≤1 and ell≥1/4. Using F(s)≥z−8(ell−s), integration gives

2 ∫_{t2}^{t1} F(s) ds ≥ 5z²/128 > 5(489/1000)²/128 > 2(9/500)(509/2000).

This contradicts the enhanced inequality, whose budget at t1 is ≤2(e−1)ell≤2(9/500)(509/2000). Compactness yields eventual nondomination through 1.018 for the specified two-shaft family. Existing universal lower bound (adjacent hubs ≥2) and open universal linear threshold unchanged. By [Behague–Crudele–Noel–Simbaqueba, Theorem 2.15](https://arxiv.org/html/2305.16542v2) this means true finite-host nondomination, not failure of a special certificate.

Internal recheck: disjoint limiting shaft intervals, the zero-ramp endpoint argument, and both displayed numerical guards were independently checked with rational inequalities.