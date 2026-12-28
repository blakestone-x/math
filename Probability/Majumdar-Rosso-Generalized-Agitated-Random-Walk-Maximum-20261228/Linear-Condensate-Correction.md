# Source correction: the supercritical linear birth-death maximum has an exponential, not a delta, condensate

Prior-derived editorial companion, not a first branching-process limit theorem. Independent mathematical/source audit passed. Main related generalized agitated-walk manuscript is separate, README.md.

## Exact source

Majumdar–Rosso, *Extreme value statistics in a continuous time branching process: a pedagogical primer*, arXiv:2505.19142v1, https://arxiv.org/html/2505.19142v1, and current unversioned PDF https://arxiv.org/pdf/2505.19142, physical PDF pp.17–18, Eqs. (98)–(100), explicitly gives a Heaviside cutoff for the supercritical CDF with t−ln L/(b−a) fixed and a delta condensate at e^{(b−a)t}. The journal J. Phys. A 58 (2025) 475001, DOI 10.1088/1751-8121/ae1c7e, indexed published abstract repeats the delta description. We have not checked the full final journal equations, so attribute equation numbers to the arXiv text only. The correct normalized condensate is exponential. This follows directly from classical branching theory and even the source's own exact marginal PGF Eq. (11)/(40); it is a source-specific correction, not a new underlying branching law. Classical birth-death distribution prior: D.G. Kendall, *On the Generalized “Birth-and-Death” Process*, Ann. Math. Stat. 19 (1948), 1–15, DOI 10.1214/aoms/1177730285; source cites Harris (1963) and T. Lindvall, *On the Maximum of a Branching Process*, Scand. J. Statist. 3 (1976), 209, as older branching-maxima literature. No claim to priority over these. Targeted source-title correction and Gumbel/exponential condensate searches yielded the source and adjacent branching material, not an explicit correction; this is not an exhaustive literature assertion.

## Exact limit, all moments and moving-window law

Let N_t be the continuous-time linear birth-death process started at 1, births bN_t, deaths aN_t, with b>a≥0. Write d=b−a>0 and c=a/b∈[0,1), τ extinction time, M_t=max_{0≤s≤t}N_s. Then
 e^{−dt}M_t → W a.s. and in every finite L^p,
where W has atom c at zero and conditional on survival is exponential of rate 1−c=d/b. Consequently for any x>0 and any L(t) with L(t)e^{−dt}→x,
 P(M_t≥L(t))→(1−c)e^{−(1−c)x},
 P(e^{−dt}M_t≤x)→1−(1−c)e^{−(1−c)x}.                             (1)
The same asymptotic holds for strict versus nonstrict lattice threshold at every such x since the limit has no atom there. In the source's moving window t−log L/d→u∈R, the corrected version of Eq. (98) is therefore
 q(1,t|L)→1−(1−c) exp[−(1−c)e^{−du}],                              (2)
regardless of whether q uses strict or weak maximum inequality (a one-level shift is negligible). This is not 1−(1−c)1_{u>0}. On the scale e^{dt}, the normalized condensate has density (1−c)² e^{−(1−c)x} on x>0, with total mass 1−c. Equation (1) is a limit distribution/density of the scaled law, not a pointwise asymptotic for discrete finite-time pmfs. Actual sample paths for b>a grow without bound only as t→∞ on survival; there is no finite-time explosion in this linear model.

Proof. The branching property gives E[N_{t+s}|F_t]=e^{ds}N_t. Thus Z_t=e^{−dt}N_t is a nonnegative martingale of mean 1, converging a.s. to W. The source's exact PGF can equivalently be written using the extinction atom and geometric tail:
 P(N_t=0)=c(1−e^{−dt})/(1−c e^{−dt}),
 P(N_t=k | N_t>0)=(1−r_t) r_t^{k−1}, k≥1,
 r_t=(1−e^{−dt})/(1−c e^{−dt}).
Hence 1−r_t∼(1−c)e^{−dt}. Substituting z=e^{−s e^{−dt}} in the PGF, or directly using the geometric tail, yields
 E e^{−sW}=c+(1−c)²/(1−c+s).
The extinction event is contained in {W=0}; its probability is c (source Eq.22 or biased embedded ruin), equal to P(W=0), so W>0 exactly on survival up to a null set. All scaled moments of N_t are bounded for every finite power because scaled geometric variables with parameter of order e^{−dt} have uniformly exponential tails (bounded t also poses no issue). For q>1, Doob gives E sup_{t≥0}Z_t^q<∞ by applying its L^q inequality on finite horizons and using monotone convergence. For the running maximum, lower limit e^{−dt}M_t≥Z_t→W. For almost every sample path and every ε>0 choose S<∞ so Z_s≤W+ε for all s≥S. Then for t≥S,
 e^{−dt}M_t≤max(e^{−dt}M_S,W+ε),
since e^{−dt}N_s=e^{−d(t−s)}Z_s. M_S is finite a.s., so the upper limit≤W+ε. This proves a.s. convergence. Dominated convergence with sup Z_t and any moment q>p gives L^p. Thus (1)–(2) hold. In particular for x=2 when c=1/2 the limiting upper-tail probability is e^{−1}/2>0, whereas the claimed delta at x=1 gives zero. The discrepancy is not a microscopic lattice effect.

The conditional successful passage clock also has an explicit form. On survival let T_m first hit m. Then T_m→∞, N_{T_m}=m and m e^{−dT_m}→W>0 a.s.; hence
 T_m−(log m)/d → −(log W)/d.
Conditioning on eventual survival yields exactly the h-transformed chain with h(i)=1−c^i (same normalization as h in the main manuscript), by the Markov branching extinction probability from i. Thus this equals the single-space clock H_m of the main manuscript. Its limit has CDF exp[−(1−c)e^{−du}] and Laplace transform Γ(1+s/d)(1−c)^{−s/d}, s>−d. The bounded-width centered random delay is therefore exactly a shifted Gumbel in the source linear case. The all-moment centered convergence follows either from the main clock proof or the independent level-increment product there. This supplies the explicit limiting law rather than an ill-defined delta approximation.

## Stationary lattice prefactor

The source Eq. (88) and Eq. (97) use a derivative approximation to a lattice CDF. If construed as asymptotic equivalence of the actual lattice point probabilities, the prefactors should instead be finite differences. For r=a/b>1,
 P(M_∞=L)=(r−1)/(r^L−1)−(r−1)/(r^{L+1}−1)
             ∼(r−1)² r^{-L-1}.
For 0<r<1 (finite maximum, eventual extinction branch),
 P(M_∞=L)=(1−r)/(1−r^L)−(1−r)/(1−r^{L+1})
             ∼(1−r)² r^L.
These are classical gambler's-ruin formulas, exact and independent of power exponent when interpreting the maximum over the full minimal path. The printed derivative prefactors (r−1)log r and (1−r)(−log r) approximate the exact discrete factors only close to r=1, not for fixed r arbitrary. This is a secondary editorial detail, not a separate research result.

No new named conjecture count or external erratum acceptance. Classical exact input is explicitly credited.