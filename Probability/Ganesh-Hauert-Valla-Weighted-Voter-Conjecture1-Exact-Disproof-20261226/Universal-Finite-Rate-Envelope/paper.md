# Weighted voter Conjecture 1: universal strict reversal and sharp finite-population error envelope on complete graphs

Twice internally cold-audited mathematical companion to GHV main manuscript exact 24480 bytes SHA ab847fbda86684dfbf2788e9c6bca24f6ee2391b6d2f6178c25a820d26498e1d. Source A. Ganesh, S. Hauert, E. Valla, *Consensus in the weighted voter model with noise-free and noisy observations*, Swarm Intelligence 19 (2025), 173–214, DOI 10.1007/s11721-025-00248-z, §2.1 Conjecture 1 and Corollary 1. The main manuscript proves finite K3 disproof and exact fast beta-binomial allocation, as well as distinct mixed-resident and regular-graph fast laws. This companion strengthens complete-graph disproof to **every admissible parameter choice**, giving the full sharp range of errors as the inferior rates vary. It does not separately count the same named conjecture. Source's noisy Conjecture 2 remains credited prior aiXiv:2610.02977, untouched. Priority provisional; no external acceptance claim.

## Theorem

In the actual complete-graph model with at least three opinions, rates 1=λ_1<λ_2=λ<λ_3<...<λ_k, initial positive top counts a,b and total inferior count m=N−a−b≥1, define
e_N(x)=(λ^{-x}−λ^{-N})/(1−λ^{-N}),
F_N(a,b)=E[e_N(a+K)]
where K is beta-binomial with m draws, shape (a,b). Then for EVERY choice of the inferior rates,
e_N(Na/(a+b)) < F_N(a,b) < P(error) < e_N(a).
Thus the source conjecture's upper bound is strictly reversed, even without any rate separation. The source valid Corollary 1 upper bound remains valid, now sharp in supremum. The set of possible actual error values for fixed N,a,b, each fixed positive inferior-type initial count and λ, as the strictly ordered inferior rates vary, is exactly the open interval (F_N(a,b),e_N(a)). The lower endpoint is approached as the minimum inferior rate tends to infinity; the upper as all inferior rates decrease to λ. No coordinatewise monotonicity of error in inferior rates is asserted or needed.

## 1. Fast harmonic function

Let t=1/λ∈(0,1), c=1−t, g(u)=1−cu. Given current top counts a,b>0 and m=N−a−b, put
G(a,b)=t^a E[g(U)^m], U~Beta(a,b).
Then F_N=(G−t^N)/(1−t^N), by the beta-binomial mixture. Extend G to all feasible count states by G(0,b)=1 (including a=b=0), and G(a,0)=t^N for a>0. These are precisely the ideal frozen-top final expectation of t^{number of type1} when only one top type or no type1 remains; in particular at actual absorbing consensus G=1 for nonbest consensus, t^N for best consensus.

On a complete graph, the generator only depends on the top counts via four types of top updates and inferior-to-top updates. Inferior-to-inferior updates leave G unchanged. If m>0 and a+b>0 the conditional ratio of new top infection colors is a:b; with both positive, the Pólya recurrence gives
a G(a+1,b)+b G(a,b+1)=(a+b)G(a,b).
This is exact by conditioning the urn on its first draw, and holds also when one initial top count is zero with the above boundary definitions. When a=b=0 there is no such infection. Since the aggregate rate of inferior type i copying a given top color is λ_i n_i times the corresponding top count divided by N−1, all inferior-to-top terms sum to zero. Thus the full generator on G is independent of all actual inferior rates. It remains to analyze top updates.

## 2. Strict positive drift from slow updates

First take a,b>1 as real parameters, m≥1 an integer, N=a+b+m, L=a+b. This allows ordinary integration by parts without endpoint singularities. The expressions for the discrete neighbor G values are simply evaluated by their beta formulas; the calculation then extends continuously to integer boundary parameters a=1 or b=1.

Write E for Beta(a,b) expectation; F for a differentiable function on [0,1]. The following identities follow by integrating the derivatives of u^{a−1}(1−u)^b, u^a(1−u)^{b−1} and u^a(1−u)^b against F:
(a−1)E[(1−U)F(U)/U]=b E F(U)−E[(1−U)F'(U)],
(b−1)E[U F(U)/(1−U)]=a E F(U)+E[U F'(U)],
E[(a−L U)F(U)]=−E[U(1−U)F'(U)].
In particular, rewriting the first two,
(a−1)E[F(U)/U]=(L−1)E F(U)−E[(1−U)F'(U)],
(b−1)E[F(U)/(1−U)]=(L−1)E F(U)+E[U F'(U)].

Let Q denote the generator multiplied by N−1, so transition rates between types i,j are λ_i n_i n_j without the common factor. The two top-to-top transitions have rates ab and ab/t and move to (a−1,b+1) and (a+1,b−1), respectively. Using the exact beta density ratios,
G(a−1,b+1)/t^a=(a−1)/(bt) E[(1−U)g(U)^m/U],
G(a+1,b−1)/t^a=t(b−1)/a E[U g(U)^m/(1−U)].
Therefore the sum of their generator terms, divided by t^a, is
a/t·(a−1)E[(1−U)g^m/U]+b(b−1)E[U g^m/(1−U)]−ab(1+1/t)E[g^m].
Apply the first two integration-by-parts identities with F=g^m:
this equals E[(bU−a(1−U)/t)(g^m)']
=m c E[(a(1−U)/t−bU)g^{m−1}].
It is strictly positive: g^{m−1} is positive and nonincreasing in U, so the g^{m−1}-tilted expectation of U is at most a/L (the covariance of U with a nonincreasing function is nonpositive, by the independent-copy identity). Consequently the tilted expectation of a(1−U)/t−bU is at least ab(1/t−1)/L>0.

The combined top-to-inferior transitions have rates am and bm/t and move to (a−1,b) and (a,b−1), increasing m by 1. Their destination beta ratios are
G(a−1,b)/t^a=(a−1)/((L−1)t) E[g^{m+1}/U],
G(a,b−1)/t^a=(b−1)/(L−1) E[g^{m+1}/(1−U)].
Their generator sum divided by t^a is
m/t [ (a(a−1)/(L−1))E(g^{m+1}/U) + (b(b−1)/(L−1))E(g^{m+1}/(1−U)) −(at+b)E(g^m)].
Use the rewritten first two integration-by-parts identities with F=g^{m+1}. This becomes
m/t E[(L g−at−b)g^m + ((bU−a(1−U))/(L−1))(g^{m+1})'].
Since Lg−at−b=c(a−LU) and (g^{m+1})'=−(m+1)c g^m, the expression equals
m c N/[t(L−1)] E[(a−LU)g^m]
=m² c² N/[t(L−1)] E[U(1−U)g^{m−1}]>0,
where the last equality uses the third integration-by-parts identity.

Combining, for integer a,b≥1 and m≥1,
(QG)(a,b)/t^a
=m c E[(a(1−U)/t−bU)g^{m−1}]
+ m² c² N/[t(a+b−1)] E[U(1−U)g^{m−1}]
>0.
To justify the extension to a=1 or b=1, approach from real a,b>1 with m fixed. In all four neighboring beta expressions, a shape tending to zero while the other is positive yields convergence to δ_0 or δ_1 as appropriate (from the beta mean and Markov's inequality). The resulting values agree with the prescribed boundary G: if the type1 count is zero G=1; if only type1 remains among top colors G=t^N. In the pre-shift beta law both parameters stay positive, so the final displayed expression is continuous. This proves its exact equality at all positive integer top counts, including a=b=1.

If m=0 and both top counts positive, G=t^a and the top-to-top generator vanishes by the two-type harmonic identity. If a=0, G≡1 forever. If b=0,a>0, G=t^N on every state with type1 still present and type2 absent, and can only jump upward to 1 if the last type1 agent is lost. Its generator is thus nonnegative. At a=b=0 it is constant. Consequently G is subharmonic globally and strictly subharmonic on every state with all three groups nonempty.

## 3. Strict bound and complete range

For each fixed finite set of positive rates, the finite chain reaches consensus almost surely: each nonconstant state admits a finite sequence of positive-rate copies making the population constant, and the finite-state embedded chain gives a uniform positive chance of absorption in a fixed number of transitions (for these fixed rates). Let τ be absorption. The bounded submartingale G(X(t)) and Dynkin's formula imply E G(X(τ))≥G(initial), and the inequality is strict from a,b,m>0 because QG is strictly positive in the initial state, which remains unchanged up to its first state-changing jump for a positive time almost surely. More explicitly, integrate until τ∧T for any T>0: the expected integrated drift is positive already on the event of no first jump up to some positive time, and all later drift is nonnegative; then send T→∞ by bounded convergence. Since the absorbing G values are t^N or 1,
P(error)>[G(a,b)−t^N]/[1−t^N]=F_N(a,b).
The strict Jensen inequality F_N>e_N(E[a+K])=e_N(Na/(a+b)), since m≥1 and the beta-binomial is nondegenerate, was proved in the parent and also follows immediately from g's positive exponential coefficient and e_N's strict convexity.

For the upper bound use H=t^{a} where a is the present number of type1 agents. Type1 upward rate is a(Σ_{i≥2} λ_i n_i)/(N−1), downward rate a(N−a)/(N−1). The upward rate is ≥λ times the downward one, and strictly greater at every state with both type1 and an inferior type i≥3 present. Substitution into the generator gives LH≤0 globally, strictly negative initially. The same absorption argument for this bounded supermartingale yields
P(error)<[t^a−t^N]/[1−t^N]=e_N(a).
This is the strict version of the source's valid Corollary 1 for complete graphs.

Sharpness of the lower envelope follows from the parent's exact fast-phase coupling as min_{i≥3}λ_i→∞. For upper sharpness take every λ_i, i≥3, to λ from above in strictly increasing order, e.g. λ_i=λ+(i−2)ε. At ε=0 all nonbest opinions have identical update rate λ, so aggregating them gives the exact two-opinion chain and error e_N(a). The winning probability is continuous in all finite positive rates including rate ties: it is the unique solution of the finite absorbing-chain linear system on nonconsensus configurations with prescribed boundary values. The transient submatrix I−P is invertible at every such rate vector by almost-sure absorption, while its entries are continuous functions of rates (the state-changing total is positive in every transient state), so the solution is continuous. Along the continuous curve ε∈(0,∞), λ_i=λ+(i−2)ε, the endpoints are e_N(a) as ε↓0 and F_N(a,b) as ε→∞; thus the intermediate value theorem supplies every strictly intermediate error, while the global strict inequalities exclude either endpoint and everything outside. No monotonicity on that curve is assumed.

This proves the claimed exact open interval of error probabilities, and the universal reversal of Conjecture 1 on complete graphs. The result is separate from, and does not claim, any corresponding envelope on general regular graphs, where the frozen color-allocation law is geometry dependent as in the parent.
