# A rigorous principal-sine lower reward from a real selected breakout

Consider either bounded two-level law A or B in 4311, with integer displacements \(\pm1\), additive weights \(2^x\), and at most eight children. Write \(L=\log_2N\), fix \(A_0>3\), \(b>0\), and let the integer threshold \(K=3\log_2L+O(1)\). Start a fixed-size selected process anywhere below \(K\) and let \(\tau<\infty\) be its first actual selected hit at \(K\). The claims below hold conditional on the full history at \(\tau\), uniformly in the selected cloud at that time; no stationary or entrance approximation is needed. Set \(H=K+1\), \(a=\lfloor L-A_0\log_2 L\rfloor\), \(M=H+a\), and \(t=\lfloor bL^2\rfloor\). On integer positions define
\[
w(x)=
\begin{cases}
0&x\le -a,\\
2^x\sin(\pi(H-x)/M)&-a<x<H,\\
2^{H-1}\sin(\pi/M)&x\ge H .
\end{cases}
\]
There exists a nonnegative, nonconstant random variable \(Y_i\), depending only on the law, with \(\mathbb E Y_i=1/2\), finite second moment, and positive probability of zero, such that the conditional projected mass of the actual selected cloud at \(\tau+t\), divided by \(2^K/L\), stochastically lower bounds an auxiliary law converging to \(2\pi e^{-\pi^2b/2}Y_i\), up to a uniform error of \(O(L^{3-A_0})\) in tail probabilities. In particular there are constants \(c_b,p_b>0\) for which that actual projected mass is at least \(c_b2^K/L\) with probability at least \(p_b\) for all sufficiently large \(N\). At the proposed breakout threshold this is order \(L^2\). The result is an absolute proxy lower bound; it is not a net increment of the preexisting cloud.

## Rank embedding and test function

From one of the selected particles at \(K\) at time \(\tau\), start a fresh unselected proxy killed on hitting either wall \(-a,H\). Ordered ranks initially dominate this one-seed proxy. Couple each proxy parent with a distinct selected parent at least as high and use its own fresh common family vector. Before the proxy count first exceeds \(N\), the top \(N\) selected children preserve ordered domination; after overflow no comparison is needed. The full unselected additive mass from the single seed is a nonnegative martingale with initial value \(2^K\). At overflow, more than \(N\) proxy particles lie above \(-a\), so total full mass exceeds \(N2^{-a}\). Maximal inequality gives overflow probability at most \(2^{K+a}/N=O(L^{3-A_0})\), even on the infinite time horizon. The proof does not assert actual genealogical survival of the entrant.

The test \(w\) is nonnegative and nondecreasing on integer sites. On the strip, with \(r=H-x\ge1\) and \(\theta=\pi/M\), the inequality needed between consecutive sites is \(2\sin(r\theta)\ge\sin((r+1)\theta)\). This holds since \(\sin y/y\) decreases on \((0,\pi]\) and \((r+1)/r\le2\). The constant extension preserves monotonicity. Therefore ordered domination implies that the actual selected total \(w\)-mass is at least the proxy total, on no overflow.

## Killed sine martingale and microscopic limit

Use upper-wall distance \(r=H-x\), and \(\lambda_M=\cos(\pi/M)\). For the proxy, with a single seed at \(r=1\), define the martingale
\[
Z_s^{(M)}=\lambda_M^{-s}\sum_{u\ {\rm alive\ at}\ s}
 2^{-r_u}\frac{M}{\pi}\sin(\pi r_u/M).
\]
It is a martingale because under the additive tilt the two steps have equal probability, and the sine is the positive Dirichlet eigenvector of the symmetric walk on \(\{1,\dots,M-1\}\). For every fixed generation \(m\), the two-wall proxy agrees with the process killed only at \(r=0\) through \(m\) once \(M>m+1\). Thus \(Z_m^{(M)}\) converges in \(L^2\) there to the half-line martingale \(Y_m=\sum_{u}2^{-r_u}r_u\). The latter is a martingale by the harmonicity of \(r\) for the killed tilted walk.

Here is a uniform \(L^2\) tail estimate. For an alive parent at distance \(z\ge1\), each possible next summand before \(\lambda\) scaling (zero if killed) is at most \(2^{1-z}(z+1)\), since \(M\sin(\pi r/M)/\pi\le r\). Family size is bounded, so its contribution's conditional variance is at most \(C4^{-z}(z+1)^2\). Distinct parents have independent family choices. By many-to-one the expected number of parents at \(z\) in generation \(s\) is \(2^{z-1}\) times the tilted killed-walk kernel from 1 to \(z\). That kernel is no larger than the one-wall kernel \(p_s(z-1)-p_s(z+1)\), with \(p_s(k)=\Pr(S_s=k)\) for a simple symmetric walk. On its allowed parity, the binomial ratio gives \(p_s(z-1)-p_s(z+1)=p_s(z-1)\,2z/(s+z+1)\), interpreted as zero past the support; hence it is at most \(Cz(s+1)^{-3/2}\). This bound includes \(s=0\) by enlarging \(C\). Therefore the expected squared martingale increment is at most
\[
 C\lambda_M^{-2(s+1)}(s+1)^{-3/2}
       \sum_{z\ge1}2^{-z}(z+1)^2 z.
\]
For \(s<t\) the \(\lambda\) factor is bounded by a constant depending on \(b\), since \(M/L\to1\). Orthogonality gives \(\mathbb E|Z_t^{(M)}-Z_m^{(M)}|^2\le C_b(m+1)^{-1/2}\). The same argument without \(\lambda\) and without the far wall makes \(Y_m\) \(L^2\)-Cauchy. Its limit \(Y_i\) has mean \(1/2\), while the positive-probability two-bright/no-dark first-generation family gives \(Y_i=0\). This proves nonconstancy and positive mass above some positive level. Letting \(N\to\infty\) at fixed \(m\), then \(m\to\infty\), shows \(Z_t^{(M)}\Rightarrow Y_i\).

The actual unnormalized proxy projection is \(2^H(\pi/M)\lambda_M^t Z_t^{(M)}\). Divide by \(2^K/L\) and use \(\lambda_M^t\to e^{-\pi^2b/2}\). Rank coupling and the uniform overflow error prove the stated stochastic lower bound at continuity levels of the limit, and a uniform positive-probability bound.

## Scope and possible next gate

This identifies a reproducible microscopic amplitude for a **killed comparison process begun at a true selected stopping time**. It is not the law of the actual selected descendant labels, not a reward on top of a baseline, and not a fine-speed estimate. Its projection is clipped above \(H\); using an unclipped sine can destroy monotonicity and invalidate rank transfer. The [single-particle addition theorem](theorem.md) compares laws against a counterfactual baseline, but an entire entrance cluster and the event-biased background still need separate control. The lower wall is \(L-O(\log L)\) behind the fixed initial frame; replacing it by the realized moving left edge requires a separate argument.


## The fixed-wall microscopic amplitudes distinguish the twins

At distance \(z\) the variance of the next summed half-line martingale weight from that parent is \(4^{-z}(3z^2/2-3z+27/14)\) for A and \(4^{-z}(3z^2/2-3z+5/2)\) for B. To check, divide the potential child sums by \(2^{-z}\): they are \(4(z-1),4z,(z+1)/2\) with A probabilities \(3/28,1/28,24/28\), and \(4(z-1),4(z+1),(z+1)/2\) with B probabilities \(7/56,1/56,48/56\); either mean is \(z\). The exact half-line symmetric-walk Green function from distance 1 is 2 at every positive \(z\) (hit \(z\) with probability \(1/z\) and expect \(2z\) visits once there by ruin and recurrence). By many-to-one, integrated unselected parent visits to \(z\) therefore have expectation \(2^z\). Orthogonality and the sums \(\sum_{z\ge1}2^{-z}(1,z,z^2)=(1,2,6)\) give \(\operatorname{Var}Y_A=69/14\) and \(\operatorname{Var}Y_B=11/2\).

Moreover \(\mathbb E e^{-sY_A}<\mathbb E e^{-sY_B}\) for every \(s>0\). At any finite generation start from common terminal test \(e^{-s z2^{-z}}\), with test 1 at the absorbing distance 0. The exact 4311 generating-operator difference \(F_B-F_A=(u-z_0^4)^2/56\) at common bright/dark failure inputs \(u,z_0\) and coordinatewise monotonicity show the Laplace inequality at all distances under iteration. Pass to the half-line \(L^2\) limits, whose existence for fixed starting distance follows by the same killed-walk argument. At initial distance 1, apply one fresh generation to the limiting test vectors. The bright input is 1; the dark input for B is strictly smaller than 1 because the distance-2 martingale limit has positive mean \(2\cdot2^{-2}\) and is nonnegative. Thus the operator gap is strictly positive at the B inputs; comparison of A's input vector with B's makes the final inequality strict. This is a distinction for the fixed upper-wall auxiliary amplitudes, not automatically for the unrestricted derivative-martingale law or stationary speed.
