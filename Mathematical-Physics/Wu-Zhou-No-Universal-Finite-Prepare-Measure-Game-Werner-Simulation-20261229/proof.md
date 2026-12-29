# Finite-output prepare-and-measure games cannot detect all entangled states across unrestricted input dimensions

Candidate frozen 29 December 2026. Zhen Wu and Si-Qi Zhou, *All Entangled State are Useful in Symmetric Prepare-and-Measure Scenarios*, arXiv:2612.26396v1, https://arxiv.org/html/2612.26396v1, Definition1 and Eq1–2, Corollary2, Conclusion line136 explicitly asks whether a single measurement-fixed game exists in which every entangled state outperforms all separable states. Their state spaces are finite-dimensional but not universally bounded across games/states, see Definition2 and Theorem1 arbitrary input Hilbert spaces (including different dimensions). We answer the **dimension-unrestricted** reading negatively and uniformly for all games of bounded numbers of preparation inputs and bounded message dimensions. We do not resolve the fixed shared-input-dimension version, which is mathematically different. Source Theorem1 and Corollary2 already give for every individual entangled state some suitable game, and no contradiction because our states depend on game size. Source allows arbitrary fixed POVMs, signed payoffs, LOSR; simulation is at level of whole output density matrices, so even arbitrary optimized joint POVMs indistinguishable. No physical or computational hardware claims.

Own GitHub math/science exact source ID zero. Initial focused historical/rolling searches find classical Werner local models for Bell measurements, Buscemi semiquantum games, Shahandeh–Hall–Ralph PRL118 150505 (2017) different trusted quantum input game, 2018 generalized robustness operational subchannel discrimination, and source. Such resource-theoretic score duality is prior, not novel technique. Direct WRS and source-linked supplementary/other registry gate requested; no publication before two fresh independent hard audits. This is not a claim of first finite-setting Bell-local state; our stronger simulation requires simultaneous local quantum output states and allows arbitrary joint receiver POVMs.

## 1. Theorem

Fix positive integers N_A,N_B and output dimension bound m>=1. Let C=N_A N_B m^3 (ordinary positive integer). Choose t in (0,1/(4C)] and an integer d>1/t (thus d>=5). Let H_A=H_B=C^d and let F_swap exchange the two tensor factors. Define the Werner state

 rho_t = (I - t F_swap)/(d^2 - td).

It is entangled (indeed NPT, as shown below). For **every** family of at most N_A and N_B local CPTP channels E_x:M_d→M_{m_A}, F_y:M_d→M_{m_B}, where m_A,m_B<=m, there is a finite ensemble of local density matrices a_{x,λ}, b_{y,λ} indexed by a common classical variable λ (distribution independent of x,y) such that simultaneously for every x,y,

 (E_x ⊗ F_y)(rho_t)=sum_λ p_λ a_{x,λ} ⊗ b_{y,λ}.                  (1)

The same statement holds if some output ranks or local preparation index counts are smaller. Thus the full family of output quantum states is achievable by any separable input (ignore the input, use local state preparation with shared randomness). For optimization of a *linear* game score it is also attainable in the relevant inequality sense without using shared randomness, because one deterministic component scores at least the mixture. Consequently, every game in the source with these preparation counts and output dimensions has optimal score exactly equal to its separable benchmark when played with rho_t. This includes any number of finite receiver inputs, any POVMs (fixed or optimized), probability distributions and real payoffs. For any finite list of games take maxima of their sizes. A single entangled state is then simultaneously undetected by every game in the list. In fact rho_t is at positive trace distance from SEP:
 
 dist_tr(rho_t,SEP) >= (td-1)/(2(d-t)).                            (2)

For instance t=1/(4C) and d>=8C give dist_tr>=t/4, independent of d once the game complexity is bounded. This answers the literal dimension-unrestricted universal finite game question; no assertion about a universal game at each predetermined bounded shared-input dimension.

## 2. Werner state and output support

F_swap is Hermitian unitary, trace d. Since 0<t<1, rho_t is positive definite and has trace one. Its two marginals are I_d/d. With normalized maximally entangled vector Φ_d, F_swap^{T_B}=d |Φ_d><Φ_d|, so rho_t^{T_B} has eigenvalue (1-td)/(d²-td)<0. PPT necessity for separability proves entanglement. Alternatively F_swap itself is block-positive (expectation on a product pure state is |<a,b>|²); Tr(F_swap rho_t)=(1-td)/(d-t)<0. As ||F_swap||∞=1, for any separable σ, ||rho_t−σ||_1 >= Tr(F_swap(σ−rho_t)) >= (td−1)/(d−t), proving (2) with dist_tr defined as half trace norm inf. If d>=2/t then (td−1)/(2(d−t))>=t/4.

Given arbitrary local channels, define A_x=E_x(I_d/d), B_y=F_y(I_d/d). They are density matrices of ranks r_x,s_y>=1, at most m. Restrict their output spaces to supports. Any image of a Hermitian input H is supported there because -||H|| I_d <=H<=||H|| I_d and positivity imply -d||H|| A_x <= E_x(H) <= d||H|| A_x, forcing zero matrix elements off support, including cross terms (e.g. each positive operator in the upper/lower bounds has zero diagonals in orthogonal kernel, hence zero rows/columns). Complex-linear extension handles arbitrary matrices. Define the maps to the support algebras

 U_x(H)=A_x^{-1/2} E_x(H/d) A_x^{-1/2},
 V_y(H)=B_y^{-1/2} F_y(H/d) B_y^{-1/2}.

The inverses are only on supports. These maps are completely positive and unital (output identity is support identity). Their tensor product is unital CP, hence sends Hermitian contractions to Hermitian contractions. In particular

 K_xy=(U_x⊗V_y)(F_swap),   -I<=K_xy<=I.

All actual channel outputs are supported on A_x⊗B_y, since rho_t bounded between positive scalar multiples of I⊗I and maps are positive. On supports the whitened output is

 R_xy=(A_x^{-1/2}⊗B_y^{-1/2})(E_x⊗F_y)(rho_t)(A_x^{-1/2}⊗B_y^{-1/2})
     =(I⊗I - t K_xy)/(1-t/d).
 
Define Delta_xy=R_xy−I⊗I. Its exact form is t(d^{-1}I−K_xy)/(1−t/d), so
 ||Delta_xy||∞ <= t(1+1/d)/(1−t/d) <= 2t,                    (3)
because d>=5 and t<=1/4. The output marginal states are A_x and B_y by trace-preservation of other channel; equivalently the deviation satisfies the two weighted marginal identities
 (Tr(A_x·)⊗id)(Delta_xy)=0,  (id⊗Tr(B_y·))(Delta_xy)=0.       (4)
For example tracing actual output over Alice equals B_y^{1/2} [(Tr(A_x·)⊗id)(I⊗I+Delta_xy)] B_y^{1/2}=B_y. Since B_y invertible on support and Tr A_x=1, (4) follows. Nothing is assumed about rank uniformity or minimum eigenvalues.

## 3. Exact simultaneous classical simulation

In real Hilbert spaces of Hermitian support matrices with inner product Tr(HJ), choose orthonormal bases H_{x,α}, α=1,...,r_x²−1 for the codimension-one subspace Tr(A_x H)=0, and G_{y,β}, β=1,...,s_y²−1 for Tr(B_y G)=0. Each basis element has HS norm1 and hence opnorm<=1. The remaining orthonormal direction is A_x/||A_x||_2 or B_y/||B_y||_2. Tensor products of these complete real Hermitian bases form an orthonormal real Hermitian basis on the bipartite support (dimension count r_x²s_y²). Weighted zero marginals (4) say exactly that Delta_xy has no term containing either remaining direction: partial contraction against A_x kills each component by linear independence on Bob, and similarly against B_y. Thus

 Delta_xy=sum_{αβ} h_{xyαβ} H_{x,α}⊗G_{y,β},     h real,

with sum h² = ||Delta_xy||_2². By Cauchy–Schwarz and (3),

 sum_{αβ}|h_{xyαβ}| <= sqrt((r_x²−1)(s_y²−1)) ||Delta_xy||_2
  <= 2t sqrt(r_x(r_x²−1)s_y(s_y²−1)) <= 2t m³.

If a rank is one the relevant index set is empty, marginal identities imply Delta=0, and the same bound holds. Sum over every x,y:
 
 H_total=sum_{xyαβ}|h_{xyαβ}| <= 2t N_A N_B m³ =2t C <= 1/2.       (5)

For each nonzero coefficient h=h_{xyαβ}, define a strategy component with a fair shared sign ε=±1, independently of the actual inputs. Alice's local density matrices are

 a_{u,ε}= A_u  if u≠x,
         A_x^{1/2}(I+ε H_{x,α}) A_x^{1/2}  if u=x;

Bob similarly uses B_v if v≠y and
 B_y^{1/2}(I+ε sign(h) G_{y,β}) B_y^{1/2} if v=y.

They are positive since basis opnorm<=1; trace one since basis elements are weighted-traceless. All states extend by zero off supports. Averaging over the two signs, for any input pair u,v, the output mixture is exactly A_u⊗B_v if (u,v)≠(x,y) (linear perturbations average to zero). At (u,v)=(x,y) it is exactly

 A_x⊗B_y+sign(h) [A_x^{1/2} H_{x,α} A_x^{1/2}]
                        ⊗[B_y^{1/2} G_{y,β} B_y^{1/2}].

Choose this strategy component with probability |h|, and within it fair sign, independently of x,y. Choose baseline (all A_u,B_v) with probability 1−H_total>=0. By (5) this is a valid finite shared random variable; number of nonzero atoms at most 1+2N_A N_B(m²−1)^2. For every pair x,y, the product baseline is retained exactly with coefficient sum1, and all perturbations for that same pair add to whitened Delta_xy de-normalized by A_x^{1/2}⊗B_y^{1/2}. All other perturbations average to zero. Thus the entire simultaneous family equals original output, proving (1).

Importantly, this is stronger than merely asserting each output state is separable. It supplies a SINGLE common ensemble of local preparations for ALL sender inputs simultaneously, not one depending on the pair. The ensemble is allowed to depend on the chosen channel strategies, as is standard when proving a separable benchmark. It does not depend on the private input pair per trial. It is not claimed one ensemble independent of all channels, nor a simulation of arbitrary unbounded-message protocols. No memory or sequential multi-round game is asserted.

## 4. Exact consequence for source scores

For any source game with these finite sizes, fix arbitrary admissible local channels on rho_t; (1) reproduces all conditional receiver probabilities through any fixed POVM, by Born linearity. For a shared randomness input, the players can directly run the simulated strategy with local discard-and-prepare. Even if shared randomness not used in the optimization, the simulated linear score is the convex average of scores of deterministic local discard-and-prepare channel ensembles, hence at most the maximum over such ensembles. Any such strategy works on any input state (including separable). Therefore score of each arbitrary strategy on rho_t <= separable benchmark. Taking sup gives S(rho_t)<=S(SEP). Conversely any optimal separable strategy can be reproduced on every state by discarding input and using its separable output preparation, or use source Corollary2, giving >=. Compactness of finite channel sets ensures maximum, though sup would suffice. Equality holds for each game even if payoff signed. Since the simulation is exact at quantum outputs, optimization of receiver POVMs does not affect the inequality.

One cannot fix a single finite measurement-fixed game and expect strict score advantage for every entangled state across all local input dimensions. The same state avoids a whole bounded-complexity class of games; the dimensions d and t may depend on the bounds, not on receiver POVMs/payoff. Source Conclusion line136 asks this literally, but if one fixes a bounded shared-input dimension in advance the theorem does not settle that differently quantified question. We explicitly do not assert no universal game in two-qubit, fixed dxd, fixed arbitrary finite dimensions, or unrestricted game complexities. We also do not claim undistillability, local hidden variables for all Bell POVMs, or any many-copy statement.

## 5. Related literature and gate

Source's Theorem1, Corollary2 and exact symmetric prepare-and-measure definition are credited. Standard Werner states, block-positivity, PPT necessity, finite-dimensional Hermitian tensor bases and convex decomposition are classical. Conventional Bell-local Werner models and semiquantum nonlocal games with trusted quantum inputs are distinct operational settings; exact simultaneous local quantum output simulation is needed here since Charlie can make arbitrary entangled measurements. Prior public gate provisional pending direct WRS and source supplement/registry scan. Quantitative second source question (optimal advantage normalized via trace distance and generalized robustness) under separate consideration, with classical operational robustness prior mandatory; do not conflate this proof with that duality. No external priority claim, no publication before two independent hard audits.