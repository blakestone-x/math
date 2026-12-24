# Smooth collision kernels need not generate Feller coalescents: Aldous Open Problem 13

Blake Stone (AI-assisted research candidate), December 24, 2026.

## Source and theorem

State space S consists of decreasing nonnegative sequences m with sum m_i=1, norm l1. Zero entries pad finite lists. Every unordered pair of distinct positive clusters x,y merges into mass x+y at rate K(x,y). This exactly matches Aldous 1999 author-hosted survey draft pp28--29 Eq30, not Eq29 with factor 1/N. The mass-one singleton is absorbing. Section 5.4 p43 assumption (47) requires symmetric continuous K:(0,1)^2->[0,infinity); Open Problem 13 asks existence as a Feller process on S. His stated Feller property is fixed-time weak-law continuity in starting configurations. For every bounded continuous f, E_m f(X_t) therefore must be continuous in m.

Theorem. A symmetric nonnegative C-infinity kernel homogeneous of degree minus one has finite mass-one coalescent laws admitting no Feller extension to S. A symmetric strictly positive C-infinity kernel also has this failure. Strict positivity and homogeneity are separate examples; no combined claim.

## Homogeneous kernel and cascade

Choose smooth nonnegative bump phi supported in (1.9,2.1), with phi(2)=1. Set K0(x,y)=2/(x+y)[phi(x/y)+phi(y/x)]. It is symmetric, smooth on the positive quadrant, nonnegative and homogeneous of degree -1. Its boundary divergence at (0,0) is allowed under (47). Positive clusters in a distinct pair both have mass below 1.

Set x_i=2*3^(-i), z_i=sum_{j>=i} x_j=3^(-(i-1)); let a=(x_i)_{i>=1}. For N>=1 define finite sorted states
a^(N)=(x_1,...,x_N,z_{N+1},0,...),
b^(N)=(x_1,...,x_N,z_{N+1}/2,z_{N+1}/2,0,...).
Both lie in S and converge to a in l1 because they match its first N coordinates and all three residual tails have total mass 3^(-N). Distance to a is at most twice this mass.

All ratios of larger over smaller distinct cluster masses in b^(N) belong to 1, positive integral powers of 3, or 4*3^k for integer k>=0. Neither these nor their reciprocals lie in the bump support. Thus b^(N) never changes under K0.

For the state (x_1,...,x_i,z_{i+1},0,...) with i>=1, ratios among x_j are powers of 3, while x_j/z_{i+1}=2*3^(i-j) for j<=i. Only the ratio for j=i belongs to bump support. The unique active pair x_i,z_{i+1} merges into z_i at rate 2/z_i=2*3^(i-1); now the same description holds with i-1 until the singleton 1 is reached. Its absorption time T_N from a^(N) is a sum of independent exponentials at these rates by the finite-state Markov property. Hence E T_N=sum_{i=1}^N (2*3^(i-1))^(-1)<3/4 and P(T_N<=2)>5/8 by Markov.

Test f(m)=min(1,3|m_1-2/3|), taking values in [0,1] and 3-Lipschitz in l1. It is zero at b^(N), one at the absorbing singleton. Thus E^0_{b^(N)} f(X_2)=0 and E^0_{a^(N)} f(X_2)>5/8. Both initial configurations converge to a. Feller continuity would force both expectations to converge to the same E^0_a f(X_2), contradiction. No construction at infinite states is needed.

## Strictly positive variant

Let epsilon=1/8 and K(x,y)=K0(x,y)+epsilon xy. This symmetric C-infinity kernel is strictly positive on the positive quadrant. In each finite mass-one state total extra rate is epsilon sum_{i<j}m_i m_j = (epsilon/2)(1-sum_i m_i^2)<=epsilon/2.

Couple finite K and K0 chains from the same initial state by sharing K0 collision clocks until disagreement. Add an independent Poisson clock of rate epsilon/2 to the K chain; at each ring accept with probability current total extra rate divided by epsilon/2; on acceptance choose a pair proportionally to m_i m_j. If no distinct positive pair exists, reject. Ordinary finite-chain constructions apply as each starting state has finitely many clusters and reachable partitions. If no ring by time two chains coincide, after disagreement couple arbitrarily. Disagreement probability by time two is at most 1-exp(-epsilon)<=epsilon uniformly across initial states. Expectations of f in [0,1] differ by at most this probability.

It follows E_{b^(N)} f(X_2)<=1/8 and E_{a^(N)} f(X_2)>1/2. Again uniform separation at the common initial limit disproves Feller extension. QED.

## Scope and literature

A vanishing-mass tail switches availability of a full cascade, with uniformly bounded elapsed time to macroscopic effect. The homogeneous kernel has unbounded rates near comparable zero masses. This is permitted by continuity on the open positive square. The result does not address bounded kernels, positive homogeneous kernels of specific degree, or existence of non-Feller processes.

Aldous discusses restrictive existence of Evans--Pitman (boundary Lipschitz). Fournier 2006 Thm2.4 and Cor2.5 later prove Feller existence under boundedness, quantitative regularity and moment conditions. Fournier--Loecherbach 2009 treats homogeneous-like rates in degree-dependent l^lambda. Our homogeneous kernel has lambda=-1; the infinite mass sequence a has divergent negative moment sum_i x_i^(-1), outside their state space. These positive prior results do not establish unrestricted l1 continuity and are not contradicted.

Indexed searches December 24, 2026 by exact source/problem, Feller coalescent counterexamples, Fournier kernel literature and WRS domain located exact question and positive prior existence theorems but no matching cascade or direct negative result. Priority remains provisional, no author confirmation or external peer review.

References:
D. J. Aldous, Deterministic and stochastic models for coalescence (aggregation and coagulation): a review of the mean-field theory for probabilists, Bernoulli 5(1) (1999) 3--48, DOI 10.2307/3318611. Author draft directly verified https://www.stat.berkeley.edu/users/aldous/Papers/me78.pdf pp28--29,43.
S. N. Evans and J. Pitman, Construction of Markovian coalescents, Ann. Inst. Henri Poincare Probab. Statist. 34 (1998) 339--383, https://www.stat.berkeley.edu/users/pitman/465.pdf.
N. Fournier, On some stochastic coalescents, Probab. Theory Related Fields (2006), DOI 10.1007/s00440-005-0492-x, https://perso.lpsm.paris/~nfournier/a30.pdf.
N. Fournier and E. Loecherbach, Stochastic coalescence with homogeneous-like interaction rates, Stochastic Process. Appl. 119 (2009) 45--73, DOI 10.1016/j.spa.2008.01.007, https://perso.lpsm.paris/~nfournier/a37.pdf.