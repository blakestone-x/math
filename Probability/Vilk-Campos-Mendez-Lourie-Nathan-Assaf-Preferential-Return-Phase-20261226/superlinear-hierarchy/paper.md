# Superlinear preferential returns: all losing-visit levels and the eventual-return-monopoly threshold

Companion to the actual discrete preferential-return phase theorem, exact parent 22556B SHA 8f39f4b81e3dad4fc9157bfc5b925559d02b004a70534ada0c131bc5dce7b13c. 26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: a2fb8585edb4f8ff52cae7d3fef458e8cb120bcc15a1547d616f9033cbabd3ba. Priority remains provisional; no external peer review or complete Lean formal verification claimed. Same research program, not a separate named source-problem count.

Source: Vilk, Campos, Méndez, Lourie, Nathan and Assaf, PRL 128 148301 (2022), Eq. 1, primary https://webs.uab.cat/vmendez/wp-content/uploads/sites/97/2009/05/120.pdf. The paper derives a mean-field phase transition at return exponent alpha=1 and predicts rank-one mass dominance for alpha>1. The following exact hierarchy distinguishes asymptotic dominance from eventual monopoly of every return step.

**Material prior**: Sethuraman–Venkataramani, "On the Growth of a Superlinear Preferential Attachment Scheme", arXiv:1704.05568, Theorem 1(1) and Eq. (1.4), rigorously establish the analogous hierarchy of power/logarithmic/finite degree counts in the standard preferential-attachment graph where each step adds a vertex (effectively delta=1 in the level-count exponent). Their argument uses degree count rate equations and martingales. Oliveira–Spencer, arXiv:math/0510446, previously prove the corresponding qualitative connectivity stratification and unique infinite-degree node. Sethuraman–Venkataramani also explicitly credit earlier mean-order urn stratification by Chung–Handjani–Jungreis, Ann. Combinatorics 7 (2003), 141–153. Thus neither the general mechanism nor analogous hierarchy in standard PA is claimed novel. The source-specific distinction is sublinear immigration N_t~C t^delta (delta strictly less than one) and the actual nonlinear animal-return urn, where the winner takes essentially all visits while new sites account for a sublinear deficit. Direct conventional prior search found no exact hierarchy for the source Eq. 1; specialist searching remains incomplete. No external acceptance or first priority.

## Statement

Keep the parent notation and parameters. For alpha>1 let J be the unique infinitely visited site. Set c=alpha-1, delta=1/(1+beta), C=[q(1+beta)]^delta. For each k>=1 define

A_k(t)=#{i!=J:m_i(t)>=k}, lambda_k=delta-(k-1)c.

For all fixed integer k simultaneously almost surely:

* If lambda_k>0, A_k(t)~a_k t^{lambda_k}, where a_1=C and a_k=(k-1)^alpha a_{k-1}/lambda_k, or a_k=C [(k-1)!]^alpha / product_{j=2}^k lambda_j.
* If lambda_k=0, necessarily k>=2 and lambda_{k-1}=c>0. Then A_k(t)~b_k log t, b_k=(k-1)^alpha a_{k-1}.
* If lambda_k<0, A_k(t) has a finite integer limit.

The same asymptotics hold for exact k-visit counts A_k(t)-A_{k+1}(t) when lambda_k>=0; if lambda_k<0 these counts also stabilize at finite integers. Thus there are infinitely many sites outside the winner ever reaching level k iff alpha<=1+delta/(k-1) for k>=2. At each equality only logarithmically many attain the critical level. The event count D_t of return visits outside the winner by time t (birth visits excluded) satisfies:

* 1<alpha<1+delta: D_t~C t^{1+delta-alpha}/(1+delta-alpha);
* alpha=1+delta: D_t~C log t;
* alpha>1+delta: D_t converges to a finite random integer.

Consequently with probability one there is a finite time after which every return (not every visit) chooses the winner iff alpha>1+delta. If alpha<=1+delta, infinitely many returns go to other sites even though the winner's share of all visits tends to 1. Equivalently t-M_t=N_t-1+D_t eventually. The return clock also has sharp residual B_infinity-B_t~ t^{1-alpha}/(alpha-1).

## Proof

The parent theorem gives A_1=N_t-1~C t^delta, a uniformly finite bound on all losers' counts, a vanishing fraction of non-singleton losers, and m_J(t)~t. Consequently

sum_{i!=J}m_i(t)^alpha~N_t, W_t~t^alpha.

The first identity follows by bounding every mass contribution by the a.s. finite maximum-loser bound raised to alpha, and counting the o(N_t) nonsingletons. The second then uses the winner and N_t=o(t).

We will use the predictable Bernoulli count law directly, with no conditioning on the future winner. If Z_{t+1} is an adapted {0,1}-valued event with predictable probability p_t, write Q_n=sum_{t<n}p_t and H_n=sum_{t<n}Z_{t+1}. Almost surely on {Q_infinity=infinity}, H_n/Q_n->1, whereas on {Q_infinity<infinity}, H_infinity<infinity. Here is a standard elementary proof. The martingale with increments (Z_{t+1}-p_t)/(1+Q_{t+1}) is L2 bounded: predictability of denominator and conditional variance <=p_t give pathwise conditional variance sum at most integral_0^infinity (1+x)^(-2)dx=1 by upper endpoint monotonicity. It converges a.s.; ordinary Kronecker lemma for an increasing unbounded sequence of denominators proves the ratio limit. On the finite-compensator event localize to Q_n<=L: the counting process stopped before its predictable cumulative sum first exceeds L has expected total <=L (or include the last step with bound L+1), hence is finite a.s.; use integer L and union. In particular one may bound H_n by O(1+Q_n) pathwise for an event sequence whose compensator diverges or stays finite.

Fix deterministic candidate winner i. For every k>=1 let A_k^{(i)} count existing sites except i with mass at least k. These are adapted nondecreasing counts. Conditional on the visit history through time t,

P(A_{k+1}^{(i)} increases at t+1 | F_t)
= (1-q N_t^{-beta}) k^alpha [A_k^{(i)}(t)-A_{k+1}^{(i)}(t)]/W_t.

This holds even before i is born, for k+1>=2, because only a return to a currently exactly k site can increase this count; a birth starts at mass 1. Apply the preceding Bernoulli count law simultaneously for countably many pairs (i,k). Now restrict this probability-one event to J=i, where the above asymptotic W_t~t^alpha is valid. This restriction is a pathwise evaluation of an already-proved martingale result, never a claim of unchanged conditional probabilities under conditioning on J.

Induct from k=1. If A_k(t)~a_k t^{lambda_k} with lambda_k>0, use the crude upper bound p_t<=k^alpha A_k/W_t to obtain Q_n=O(n^{lambda_{k+1}}) when lambda_{k+1}>0, O(log n) at equality, O(1) when lambda_{k+1}<0. Here lambda_{k+1}=lambda_k+1-alpha, strictly smaller than lambda_k. The count law gives the same upper bounds for A_{k+1} (with finite random constants), so A_{k+1}=o(A_k). The exact predictable probability is therefore asymptotic to k^alpha a_k t^{lambda_k-alpha}, since q N_t^{-beta}->0. Summation gives the claimed positive-power or logarithmic constants followed by exact count asymptotics, and the negative exponent already gives finite count. If lambda_k=0, A_k=O(log t); then p_t=O(t^{-alpha}log t) summable, so A_{k+1} remains finite. If lambda_k<0 then A_{k+1}<=A_k bounded. This proves all cases by induction and countable intersection, including exact level counts. Monotonic finite integer counts stabilize; since A_k is eventually bounded and nondecreasing, the set of k-hitting labels over all time is finite precisely in the negative regime. All statements remain valid after union over deterministic candidate indices i.

For D_t fix i again and count all return events to labels different from i. Their predictable probability is (1-qN_t^{-beta})(W_t-m_i(t)^alpha)/W_t with m_i=0 before birth. Applying the same count law then restricting to J=i gives probability asymptotic to C t^{delta-alpha}. The integral sum yields the displayed three cases. If the exponent yields convergence of compensation, finitely many such events occur, exactly the stated eventual monopoly. In the divergent cases, infinitely many occur; this also follows from the A_2 hierarchy. At all t after birth of J, every nonwinner visit is either one initial visit at each nonwinner site or a nonwinner return, so t-m_J(t)=N_t-1+D_t. Eventual rank-one identification changes m_J to M_t.

For the residual internal clock use the parent exact expression

B_infinity-B_t = sum_{j>=t} 1_{j+1 is return} e_j/W_j.

The cumulative return-duration sum S_n=sum_{j<=n}1_return e_j obeys S_n/n->1 a.s. (parent innovation and exponential maximum bounds). Consequently sum_{j>=t}1_return e_j j^{-alpha}~ t^{1-alpha}/(alpha-1): summation by parts, or squeeze S_j=j+o(j) uniformly for j>=t at relative error epsilon and integrate the derivative of j^{-alpha}. For example partial summation gives boundary term -S_{t-1}t^{-alpha} plus sum_{j>=t}S_j(j^{-alpha}-(j+1)^{-alpha}); the leading coefficient is -1+alpha/(alpha-1)=1/(alpha-1), and the relative error is O(epsilon) on the t^{1-alpha} scale. Since W_j/j^alpha->1 uniformly eventually for j>=t, the desired residual follows by squeeze. It is an auxiliary-clock result; no physical-time explosion of discrete visit counts is asserted.

This is a proof of exact source-specific phase hierarchy, building on parent pathwise uniqueness and prior related standard PA count hierarchy. It adds no assumptions, no critical varying alpha claim, no fluctuation CLT, no graph connectivity law, and no novelty assertion about the established martingale technique.
