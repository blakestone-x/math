# Global stability of the Schreiber–Huang–Jiang–Wang endemic SIR map: full conjecture

Two independent internal mathematical and primary-source audits passed; priority provisional. Same discrete SIS/SIR research program, pure mathematical model, no medical claims, no external acceptance.

## 1. Precise source and result

S. J. Schreiber, S. Huang, J. Jiang and H. Wang, Extinction and Quasi-Stationarity for Discrete-Time, Endemic SIS and SIR Models, SIAM J. Appl. Math. 81 (2021), 2195–2217, DOI10.1137/20M1339015, arXiv:2005.08312, [published author PDF, p2201 Eq(4.1)](https://schreiber.faculty.ucdavis.edu/wp-content/uploads/sites/568/2021/10/20m1339015.pdf#page=7). The paper proves SIR persistence when R0>1, proves global stability of the endemic equilibrium for a neighborhood of gamma=0, and after Theorem 4.1 conjectures global stability when a fixed continuous-time parameter triplet is discretized at sufficiently small time step. More broadly Section 6 p2204 explicitly conjectures that R0>1 ALWAYS implies global stability of its SIR endemic equilibrium (based on numerical simulations); p2205 conjectures QSD concentration there. The source natural parameter space P, p2201, is mu>0, beta>0, gamma≥0. We establish the full global deterministic statement without any time-step restriction and obtain QSD concentration by the source's existing Theorem 5.2. Its stochastic subcritical and critical phase proofs are separate manuscripts; this note does not claim the supercritical extinction-rate exponent.

Define q=e^{-mu} in (0,1), a=e^{-mu-gamma} in (0,q], c=q-a≥0. In the domain X={S≥0,I≥0,S+I≤1}, the source update is exactly
$$ S'=1-q+q S e^{-\beta I},\qquad I'=aI+qS(1-e^{-\beta I}). \tag{1}$$
Write R=1−S−I, so R'=qR+cI. The infection growth factor is alpha=a+q beta and R0=q beta/(1−a); alpha>1 iff R0>1.

**Theorem.** If alpha>1, there is exactly one equilibrium (S_*,I_*) with I_*>0 in X. It is globally asymptotically stable relative to X_0={I>0}∩X, for every parameter in P. Thus the source's set C_P is exactly the supercritical parameter region and the original small-step conjecture follows as a special case. If alpha≤1, disease-free equilibrium (1,0) is globally asymptotically stable on X (the source proof already implies equality via its §10 estimate; included for completeness). The finite-N source SIR QSD concentrates at the endemic equilibrium for every supercritical parameter, by Theorem5.2 for C_P; for gamma=0 use the natural no-removal communicating class or Perron QSD interpretation.

## 2. Direct prior scope

Primary published §4 Eq(4.1) and parameter space, lines 395–464, and §6 discussion lines 651–655,688–698 directly verified. Conventional current searches exact source ID/author/global-stability conjecture and indexed specialty domains recovered the source and adjacent discrete epidemic stability work, not an exact settlement of this map. Live repository exact DOI/arXiv searches zero before this program; repeat before release. General discrete-time epidemic Lyapunov functions are classical and not claimed novel. For example [Global stability of the endemic equilibrium of a discrete SIR epidemic model](https://pmc.ncbi.nlm.nih.gov/articles/PMC7100002/), doi10.1186/1687-1847-2013-42, concerns a distinct earlier discrete SIR scheme; [Lyapunov Functions for a Class of Discrete SIRS Epidemic Models with Nonlinear Incidence Rate and Varying Population Sizes](https://doi.org/10.1155/2014/472746) treats a backward-difference model; [Global Behaviors of a Class of Discrete SIRS Epidemic Models with Nonlinear Incidence Rate](https://doi.org/10.1155/2014/249623) also studies backward Euler and additional hypotheses. Recent [On the global stability of the discrete-time epidemic models: A new approach](https://journal.hep.com.cn/mbe/EN/10.3934/mbe.2026027) is a SIS/nonlinear recruitment result per abstract, not evidently this SIR map. These are adjacent prior; no definitive comprehensive priority certificate. The mathematical contribution is the following exact two-coordinate entropy inequality exploiting the exponential incidence map (1), and its all-parameter consequence.

## 3. Equilibrium and positive invariance

Equation (1) preserves X since S',I',R' all nonnegative and sum one. Also S'≥1−q>0 and I'≥aI>0 for I>0. Every orbit of X_0 thus has S,I>0 after at most one step, even from the boundary S=0 or R=0.

At an endemic equilibrium R_*=h I_* where h=c/(1−q)≥0; hence S_*=1−(1+h)I_*. The equation I'=I at I>0 is
$$1-a=q[1-(1+h)I]\frac{1-e^{-\beta I}}{I}.$$
For 0<I≤1/(1+h), the RHS strictly decreases from q beta at zero to zero at the upper endpoint: (1−e^-βI)/I is positive strictly decreasing (differentiate or integrate β∫_0^1 e^-βIt dt), and the linear factor is strictly decreasing and nonnegative. Thus if alpha>1 there is a unique solution strictly inside that interval, in particular S_*,I_*>0. Conversely at that solution I'=I and R'=R imply S'=S by mass conservation, so it is indeed a fixed point. If alpha≤1 there is no positive equilibrium.

## 4. Strict two-coordinate entropy Lyapunov function

Define G(u)=u−1−log u for u>0, nonnegative strictly convex, with equality zero exactly at u=1. For positive S,I use ratios
$$s=S/S_*,\qquad i=I/I_*,\qquad t=\beta I_*>0,\qquad H(i)=\frac{1-e^{-ti}}{1-e^{-t}},\qquad A=q e^{-t}.$$
By the two equilibrium equations, 1−q=S_*(1−A) and q S_*(1−e^-t)=(1−a)I_*. Hence the exact normalized update is
$$s'=A s e^{-t(i-1)}+(1-A),\qquad
i'=a i+(1-a)s H(i).$$
Consider
$$\mathcal V(S,I)=S_*G(s)+I_*G(i).$$
Jensen separately for the two convex combinations (all weights in [0,1], with G(1)=0) gives
$$
\mathcal V(S',I')-\mathcal V(S,I)
\le A S_*G(s e^{-t(i-1)})+a I_*G(i)+(1-a)I_*G(sH(i))-S_*G(s)-I_*G(i).
$$
Use the balance identity A S_*+(1−a)I_*=q S_* to rewrite this as
$$
-(1-q)S_*G(s)-(1-a)I_*G(i)
+A S_*[G(s e^{-t(i-1)})-G(s)]
+(1-a)I_*[G(sH(i))-G(s)].
$$
For any positive u,w, G(uw)−G(u)=u(w−1)−log w. The terms linear in s cancel EXACTLY:
$$A S_*[e^{-t(i-1)}-1]+(1-a)I_*[H(i)-1]=0,$$
as these are respectively qS_*[e^{-ti}−e^{-t}] and qS_*[(1−e^{-ti})−(1−e^{-t})]. The remaining logarithmic terms are A S_* t(i−1)−(1−a)I_*log H(i). Put
$$\eta=\frac{A S_*t}{(1-a)I_*}=\frac{t}{e^t-1}\in(0,1).$$
The exact consequence is
$$\mathcal V(S',I')-\mathcal V(S,I)
\le -(1-q)S_*G(s)+(1-a)I_*[(\eta-1)(i-1)+\log(i/H(i))]. \tag{2}$$

The scalar key is strict concavity on (0,infinity) of
$$f(i)=\log\frac{i(1-e^{-t})}{1-e^{-ti}}.$$
Indeed
$$f'(i)=\frac1i-\frac{t}{e^{ti}-1},\qquad
f''(i)=-\frac1{i^2}+\frac{t^2 e^{ti}}{(e^{ti}-1)^2}<0.$$
The last inequality follows from 2 sinh(x/2)>x for x>0, with x=ti. Since f(1)=0 and f'(1)=1−eta, the strict tangent inequality gives
$$f(i)\le (1-\eta)(i-1),$$
with equality iff i=1. In (2) the entire second bracket is therefore nonpositive, strictly negative for i≠1. The first term is strictly negative for s≠1, because q<1, S_*>0. Hence
$$\mathcal V(F(S,I))<\mathcal V(S,I)\quad\text{for every positive }(S,I)\ne(S_*,I_*).$$
This is the desired global strict Lyapunov inequality. It does not require a small time step, small gamma, or monotonicity of the two-dimensional map; it is valid on boundaries R=0 as long as S,I positive.

## 5. Global convergence and stability; subcritical/critical equality

From any X_0 orbit, after one step S,I>0. The Lyapunov function is continuous there, nonnegative and vanishes only at the equilibrium; finite sublevel sets restricted to X are compact and bounded away from S=0 and I=0 because G(u)→infinity as u↓0 and S_*,I_*>0. Every later iterate remains in its initial sublevel. Values decrease to a finite limit. For any subsequential limit z in the compact sublevel, continuity gives V(z)=lim V_n=V(F(z)); strictness forces z=(S_*,I_*). Thus whole orbit converges. Lyapunov stability relative to X_0 also follows because V is continuous positive definite near the fixed point, and sufficiently small sublevel around zero lies inside any given relative neighborhood of it (compactness and unique zero). This holds for gamma=0, when the equilibrium is on R=0, with relative neighborhoods in X. Therefore convergence is global asymptotic stability in the exact source sense.

If alpha≤1, from S≤1−I and 1−e^-βI≤βI,
$$I'\le\alpha I-q\beta I^2\le I-q\beta I^2.$$
Infection is nonnegative nonincreasing and hence tends to zero (otherwise the decrease is bounded below by a fixed positive constant). Since R'=qR+cI with q<1, R→0 by geometric convolution, and S→1. Stability follows directly: I_k≤I_0 and R_k≤R_0+cI_0/(1−q), so both remain arbitrarily small when initially small. This recovers the source's subcritical/critical global stability by an elementary estimate; the equality case is prior-derived.

For supercritical SIR, source Theorem 5.2(ii) p2203 states QSD concentration on the unique endemic equilibrium for parameters in C_P, its set of supercritical parameter triplets admitting globally stable positive equilibrium. We have established C_P={alpha>1} within natural domain P, so that conclusion holds throughout, closing the additional §6 conjecture directly by the source theorem (or use its invariant-limit support statement and global attraction: any invariant measure supported in X_0 must be the point mass by dominated convergence of continuous functions under F^n). At gamma=0 the stochastic removal class is transient, R=0 is the endemic boundary face; on that natural class the source SIS and SIR infected processes coincide, giving concentration also there. No occurrence of strictly positive removed fraction when gamma=0 is claimed.

## 6. Audit targets

Check source exact Eq(4.1), parameters and broad p2204 conjecture (versus narrower p2201 formulation); all normalized coefficients, cancellation and strict scalar concavity, relative boundary stability at gamma=0, and prior SIR stability literature scope. The stochastic QSD concentration consequence is by source theorem, not a claim of new general QSD machinery. No supercritical SIR exact extinction exponent included in this manuscript.
