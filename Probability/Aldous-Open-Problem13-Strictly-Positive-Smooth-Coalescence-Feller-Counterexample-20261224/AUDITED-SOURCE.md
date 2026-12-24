# Strictly positive smooth collision kernels of every homogeneity degree need not generate Feller coalescents: Aldous Open Problem 13

Blake Stone (AI-assisted research candidate), December 24, 2026.

## Source and theorem

State space S consists of decreasing nonnegative sequences m with sum m_i=1, norm l1. Zero entries pad finite lists. Every unordered pair of distinct positive clusters x,y merges into mass x+y at rate K(x,y). This exactly matches Aldous's 1999 author-hosted survey draft pp28--29 Eq30, not Eq29 with factor 1/N. The mass-one singleton is absorbing. Section 5.4 p43 assumption (47) requires symmetric continuous K:(0,1)^2 -> [0,infinity); Open Problem 13 asks existence as a Feller process on S. His stated Feller property is fixed-time weak-law continuity in starting configurations. For every bounded continuous f, E_m f(X_t) therefore must be continuous in m.

Theorem. For every prescribed real degree gamma there is a symmetric strictly positive C-infinity kernel K on the positive quadrant, homogeneous of degree gamma, whose finite mass-one coalescent laws admit no Feller extension to S. In particular, Open Problem 13 is false under the stated hypotheses, even with simultaneous strict positivity, smoothness and homogeneity.

## Separated ratio geometry

Set r_i=2^(2i), s_i=2^(2i+1) for i>=1. Define z_1=1, z_{i+1}=z_i/(1+r_i), x_i=r_i z_{i+1}. Then z_i=x_i+z_{i+1}, z_i decreases to zero, and sum_{j>=i}x_j=z_i. Also x_i/z_{i+1}=r_i>=4, so x_i>x_{i+1}. Let a=(x_i)_{i>=1}. Consider
a^(N)=(x_1,...,x_N,z_{N+1},0,...),
b^(N)=(x_1,...,x_N,z_{N+1}s_N/(1+s_N),z_{N+1}/(1+s_N),0,...).
Both are sorted states in S, with common first N coordinates and residual mass z_{N+1}. Their l1 distances to a are at most 2 z_{N+1}, which tends to zero.

Let R be the set of larger-over-smaller positive mass ratios among pairs of distinct clusters from all states a^(i), b^(i), i>=1. These states have distinct masses. We first establish exact arithmetic and local finiteness properties of R.

(1) For j<k, x_j/x_k=(r_j/r_k) product_{l=j+1}^k (1+r_l). The quotient r_j/r_k is an integral power of 2, possibly negative exponent, and the product is an odd integer greater than one. Thus no head-head ratio is a power of 2. For j<=i, x_j/z_{i+1}=r_j product_{l=j+1}^i (1+r_l). This is a power of 2 exactly if j=i, when it equals r_i (the active pair). For j<i the odd product is greater than 1.
(2) In b^(N), the two split-tail masses have ratio s_N, a power of 2 with odd exponent, not any r_i. A head-to-split ratio equals x_j/z_{N+1} times either (1+s_N)/s_N or (1+s_N). Both introduce an odd factor greater than one and no odd denominator. Hence none is a power of 2. In particular the only observed pairs with ratio r_i are x_i,z_{i+1} in a^(i).
(3) For head-head pairs j<k, x_j/x_k>r_j, so bounded ratios force j into a fixed finite set; for each such j, x_j/x_k tends to infinity with k. For head-to-tail or head-to-split pairs j<=i the ratio is at least r_j, and for fixed j the ratio tends to infinity with i as z_{i+1}->0. For split-tail pairs s_i->infinity. Thus every bounded interval contains only finitely many observed distinct ratios, and indeed only finitely many actual mass pairs with their position indices (repeated identical head-head pairs across states count once). All ratios are at least 4, so there is no accumulation at 1 either.

## Smooth homogeneous cascade

For each i choose a nonnegative C-infinity bump phi_i supported in a tiny open interval about r_i, with phi_i(r_i)=2*3^(i-1) z_i^(-gamma). By local finiteness we can choose these intervals disjoint from all other observed ratios, pairwise disjoint, lying in (1,infinity), and locally finite (e.g. each radius at most 1/4 and smaller than a quarter of the distance to any other observed ratio). Their sum phi is smooth and nonnegative. Set K0(x,y)=(x+y)^gamma [phi(x/y)+phi(y/x)]. It is symmetric, smooth and homogeneous of degree gamma. Since reciprocals of all larger-over-smaller ratios are below 1, the arithmetic above gives zero pair rates in every b^(N) and exactly one active pair x_i,z_{i+1} in a^(i).

That pair merges into z_i at rate z_i^gamma phi_i(r_i)=2*3^(i-1), leaving a^(i-1) when i>1, and the absorbing singleton 1 when i=1. By the finite-state Markov property, absorption time T_N from a^(N) is a sum of independent exponentials with rates 2*3^(i-1) for 1<=i<=N. Thus
E T_N=(1/2) sum_{i=1}^N 3^(-(i-1)) < 3/4.
Therefore P(T_N<=2)>5/8 by Markov.

Now x_1=4/5 and x_1 is largest in a^(N), b^(N), and a. Let f(m)=min(1,5|m_1-4/5|), valued in [0,1] and 5-Lipschitz in l1. Its value is zero at every b^(N), one at the singleton. Under K0 the b^(N) is frozen, so
E^0_{b^(N)} f(X_2)=0, E^0_{a^(N)} f(X_2)>5/8.
Already K0 disproves Feller.

## Preserving homogeneity while adding strict positivity

For each observed actual pair (u,v) in a^(i) or b^(i), let j<k be the two position indices in that sorted state and let R(u,v)=max(u/v,v/u). Choose epsilon=1/16. At each R in the locally finite observed ratio set choose a positive number d_R equal to the minimum over all corresponding pairs of epsilon (u+v)^(-gamma) 2^(-j-k). The minimum exists and is positive: the preceding local finiteness proof gives finitely many distinct pairs with indices for a fixed ratio. Repetition of the identical head pair in larger states does not change either index or value.

There is a smooth nonnegative function psi on (0,infinity) which vanishes on (0,1/2], is strictly positive on [1,infinity), and satisfies psi(R)<=d_R at every observed ratio. For explicit existence take psi_0=0 for r<=1/2 and exp[-1/(r-1/2)^2] for r>1/2, and choose smooth disjoint locally finite ratio bumps eta_R valued in [0,1] with eta_R(R)=1 and support in (1,infinity), each avoiding the other observed ratios. Set c_R=min(1,d_R/psi_0(R))>0. Multiply psi_0 by the locally finite product of factors 1-(1-c_R)eta_R. Each factor is strictly positive, and at most one differs from 1 at a point. Thus psi has the required smoothness, positivity and bounds.

Define
K(x,y)=K0(x,y)+(x+y)^gamma [psi(x/y)+psi(y/x)].
This is smooth and symmetric on the positive quadrant, homogeneous of degree gamma, and strictly positive since at least one ratio is >=1. For every observed actual pair with indices j<k the larger ratio is R>=4, so its reciprocal is <=1/4 where psi vanishes. Hence its added rate is at most (u+v)^gamma d_R<=epsilon 2^(-j-k). In every a^(i) or b^(i) the total added pair rate is consequently bounded by epsilon sum_{j<k}2^(-j-k)<epsilon; in the absorbing singleton it is zero. Outside these states no total-rate bound is needed.

For each finite starting state a^(N) or b^(N), couple the K and K0 chains by using shared K0 collision clocks until first disagreement. Before disagreement, the K0 chain always stays among the listed states or the singleton. Use an independent Poisson clock of rate epsilon for additional K collisions, accepting a ring with probability total added rate divided by epsilon and choosing its pair proportionally to the added pair rates, or rejecting in the singleton. This is legitimate thinning because the rate bound holds along every common state before disagreement. After the first added jump independently continue both chains according to their own rates. Each chain has finitely many possible reachable partitions and all rates are finite; this coupling is well defined and has the required marginals. In particular if the Poisson clock does not ring by time two the chains agree. Disagreement probability at time two is at most 1-exp(-2 epsilon)<=2 epsilon=1/8. The expectation of f thus differs by at most 1/8 under the coupled laws.

It follows E_{b^(N)} f(X_2)<=1/8 and E_{a^(N)} f(X_2)>5/8-1/8=1/2 uniformly in N. Both starting sequences converge to a in l1. Any Feller extension agreeing with finite laws would require both expectations to converge to one common value, impossible. QED.

## Scope and literature

A vanishing-mass tail switches availability of a full cascade whose time to affect macroscopic mass remains uniformly bounded. The kernel is unbounded along some sequences of arbitrarily small or disparate masses, as permitted by continuity on the open square. The degree gamma alone imposes no global size/ratio growth bound. This does not decide bounded kernels or kernels satisfying further size, ratio and regularity conditions, or existence of non-Feller processes.

Aldous discusses restrictive existence of Evans--Pitman (boundary Lipschitz). Fournier 2006 Thm2.4 and Cor2.5 later prove Feller existence under boundedness, quantitative regularity and moment conditions. Fournier--Loecherbach 2009 treats homogeneous-like rates in degree-dependent l^lambda. For gamma=-1 the infinite mass sequence a has divergent negative moment sum_i x_i^(-1), outside their state space. For arbitrary gamma, the sharply varying and arbitrarily high ratio bumps have no homogeneous-like size or regularity bounds beyond exact homogeneity. The prior theorems require such additional controls; they do not assert existence for arbitrary homogeneous continuous kernels. These results do not establish unrestricted l1 continuity, and are not contradicted.

Indexed searches December 24, 2026 by exact source/problem, Feller coalescent counterexamples, Fournier kernel literature and WRS domain located exact question and positive prior existence theorems but no matching cascade or direct negative result. Priority remains provisional, no author confirmation or external peer review.

References:
D. J. Aldous, Deterministic and stochastic models for coalescence (aggregation and coagulation): a review of the mean-field theory for probabilists, Bernoulli 5(1) (1999) 3--48, DOI 10.2307/3318611. Author draft directly verified https://www.stat.berkeley.edu/users/aldous/Papers/me78.pdf pp28--29,43.
S. N. Evans and J. Pitman, Construction of Markovian coalescents, Ann. Inst. Henri Poincare Probab. Statist. 34 (1998) 339--383, https://www.stat.berkeley.edu/users/pitman/465.pdf.
N. Fournier, On some stochastic coalescents, Probab. Theory Related Fields (2006), DOI 10.1007/s00440-005-0492-x, https://perso.lpsm.paris/~nfournier/a30.pdf.
N. Fournier and E. Loecherbach, Stochastic coalescence with homogeneous-like interaction rates, Stochastic Process. Appl. 119 (2009) 45--73, DOI 10.1016/j.spa.2008.01.007, https://perso.lpsm.paris/~nfournier/a37.pdf.
