# General upward skip-free deterministic fixed wave and exact discrete trim centroid

December 22, 2026 frontier, independently useful deterministic result. Does not assert actual stationary speed transfer. Let offspring tilted displacement δ have finite support \(\{-R,\ldots,-1,0,1\}\), centered \(E\delta=0\), \(\Pp(\delta=1)>0,\Pp(\delta=0)>0\), variance σ²>0 and third moment μ3. Set β>1 (raw exponent), and assume the stationary nonlinear count obstacle in integer frame is
 \[
 u\mapsto {\cal F}u=\min(\beta^x,Pu(x)),\qquad P f(x)=E f(x-\delta).
 \]
Here u=β^x H(x), H nonnegative nonincreasing and ≤1. Assume a law on such H invariant and \(\E\sum_x \ell(x)<\infty\), \(\ell(x)=(Pu(x)-\beta^x)_+\). This is the same finite expected loss premise obtained from raw trim at fixed-N local limits. Tilted mbar=E β^{-δ}>1 by strict convexity and centered nondegenerate walk.

## Theorem: fixed-wave classification

Every invariant law as above is supported on either the zero tail or translated proper fixed waves
 \[
 H(m+j)=
 \begin{cases}1&j\le0,\\ (1+s j)\beta^{-j}&j\ge0,\end{cases}\qquad
 1-\beta^{-1}\le s<\beta-1 .
 \]
Proof extends the prior nearest-neighbor lazy fixed-wave theorem without assuming discrete convexity of the stationary mean.

Write \(m(x)=Eu(x),L(x)=E\ell(x)\). By stationarity \(Pm-m=L\ge0\), ∑ L<∞. Let p=P(δ=1)>0, \(q_k=P(\delta=-k)\) for k=1..R. Centered \(p=\sum kq_k\). Define \(w_i=p^{-1}\sum_{k\ge i}q_k\), i=1..R; nonnegative sum1 and w1>0. Sum stationary mean equation over z≤x (absolutely convergent due m(x)≤β^x as x→−∞ and finite range):
 \[
 T(x):=\sum_{z\le x} L(z)=p\left[\sum_{i=1}^R w_i m(x+i)-m(x)\right].
 \]
In particular forward positive-jump walk with increments i under w has drift in m between zero and constant C. Starting at0, stop at first reaching ≥y for y>R. Bounded stopping time ≤y, so expectation m(stopped position)≤m(0)+Cy. Chance to land exactly y bounded below uniformly (at first reaching ≥y−R+1, position ≤y, then all unit steps to y, probability ≥w1^R). Nonnegativity of m gives \(m(y)\le C'(1+y)\). Lower side still m(x)≤β^x. This supplies linear mean bound without convexity.

For stationary iterations \(u_t\), set \(d(x)=E|u_{t+1}(x)-u_t(x)|\). Nonexpansive monotone obstacle gives \(d\le Pd\); d≤2m, d(x)→0 as x→−∞. Show d(x)=o(x) on right. Exact iterated equation
 \(u_n=P^n u_0-\sum_{j=0}^{n-1}P^{n-1-j}\ell_j\).
For n=x positive integer, stationarity means loss at time j has mean L, and the expected absolute difference between u_n and P^n u_0 at x is ≤\(\sum_{k<n}P^k L(x)\le n\sup_{z\ge x/2} L(z)+C n e^{-c x}=o(x)\) by bounded centered increments' exponential Chernoff (for k≤x) and L summable. Same n+1. Meanwhile TV difference between P^n and P^{n+1} increments is O(n^-1/2): decompose the law of −δ as mixture of Bernoulli(−1,0) with positive fixed weight \(2\min(p,P(\delta=0))\) and residual; conditional number of such increments, their sum has binomial shift TV O(1/√(count+1)); other increments are convolutions, do not increase shift TV. Binomial lower-tail yields O(n^-1/2), and shift by any bounded possible step costs finite times unit shift. Both n and n+1 increments lie in [-R'n,R'n] (R'=max(R,1)); mean m at x+increment bounded O(x). Thus \(E|P^{n+1}u_0(x)-P^n u_0(x)|=O(x/\sqrt n)=o(x)\). Combine gives d=o(x).

A nonnegative P-subharmonic d with d→0 on left and d=o(x) on right vanishes: stop the centered P walk from fixed x on leaving integer interval (−A,B), overshoot bounded R'. Optional submartingale bound by boundary d (all states finite, exit time integrable for fixed interval via positive −1 run). Martingale position implies probability of right exit ≤(x+A+R')/(B+A). First let B→∞ at fixed A: right boundary supremum o(B) times O(1/B)→0. Then A→∞, left boundary d→0. Thus d=0 at every coordinate and law is fixed almost surely.

For a fixed tail, left limit H(-∞) satisfies H(-∞)=min(1,mbar H(-∞)), so either 0 (then identically zero) or1. In latter case clipping at all sufficiently negative integers gives H=1 there. Right limit zero by mean linear bound, e.g. \(EH(x)\le C(1+x)\beta^{-x}\to0\), monotonicity. Translate last saturation H=1 to min m=0. For x≥1 fixed recurrence is Pu=u. Since downward P jumps at most1, define increments \(a_x=u(x)-u(x-1)\) for x≥1. Equation gives \(a_x=\sum_i w_i a_{x+i}\) for every x≥1. By mean linear bound and Borel-Cantelli, u(x)=O(x³) a.s. (and translations by finite random m preserve polynomial bound); hence a_x polynomial bounded. Finite-order recurrence with characteristic \(\sum_i w_i z^i=1\). The only root on |z|≤1 is z=1, simple (w1>0, derivative ∑i w_i>0); all others modulus>1. Recurrence solutions are linear combinations polynomial-times-characteristic powers (standard finite recurrence), so polynomial boundedness excludes every other term, giving a_x=s constant. If R=1 directly constant. u=1+s x above0; H≥0 forces s≥0, H(1)<1 forces s<β−1. Clipping at0 yields by centeredness \(P u(0)-u(0)=p[s-(1−β^{-1})]\ge0\), so s≥1−β^-1. Conversely these slopes give discrete convex u (left exponential slope at -1→0 is 1−β^-1, right slope s greater) and nonincreasing H, positive. Jensen convex gives Pu≥u on x≤0 and affine-harmonic on x≥1, proving fixed property. Classification complete.

## Exact trim centroid via cumulant flux, not merely local-wave perturbation

For any such proper wave in min-zero frame, put \(\nu(y)=u(y+1)-2u(y)+u(y-1)\ge0\). The discrete ramp representation \(u(x)=\sum_y (x-y)_+\nu(y)\) follows by summing differences from −∞, and affine behavior on right yields \(\sum\nu=s,\ \sum y\nu(y)=-1\). Define compact nonnegative kernel \(J(z)=E(z-\delta)_+-z_+\). Centering lets insert δ 1_{z>0} inside expectation. For δ=+1 term identically0 on integers; for δ=0 identically0; for δ=−k term k−r at z=−r, r=0..k−1, otherwise0. Hence \(\sum_z J(z)=\frac12\sum q_k k(k+1)=\sigma²/2\); \(\sum_z zJ(z)=-\sum q_k k(k²-1)/6=\mu_3/6\). Clipped loss \(\ell=(Pu-u)=\nu*J\), zero positive side, so
 \[
 \sum_x\ell(x)=s\sigma²/2,\quad
 \sum_x x\ell(x)=-\sigma²/2+s\mu_3/6.
 \]
Discarded **tail count** in this deterministic wave is \(q_x=\beta^{-x}\ell(x)\), so discarded point count at x is q_x−q_{x+1}. Weighted raw point total \(T=\sum\beta^x(q_x-q_{x+1})=(1-\beta^{-1})\sum\ell\). Weighted raw first moment \(M=\sum x\beta^x(q_x-q_{x+1})=(1-\beta^{-1})\sum x\ell+\beta^{-1}\sum\ell\). Thus exactly
 \[
 T=\frac{(1-\beta^{-1})s\sigma²}{2},\qquad
 \frac{M}{T}=-1/s+\frac1{\beta-1}+\frac{\mu_3}{3\sigma²}.
 \]
The cluster of discarded positions may extend to m−R (unlike ±1 model), accounted for by convolution. If future actual local slope matching yields same tilted point slope κ_0 ξ (κ_0=π²/2) and Haar phase f with s=(1−β^-1)β^f, the fixed linear center remains \(h=c+m+f,\ C_*=\kappa_0\beta²/(\beta-1)²\), and predicted Haar centroid shift is
 \[
 g_*=\frac1{\beta-1}-\frac12-\frac1{\ln\beta}+\frac{\mu_3}{3\sigma²}.
 \]
Actual scaled T would be κ_0σ²/2 as before. This last implication is conditional on actual slope/phase transfer, not yet proved for nonsymmetric tilted walk. Deterministic classification and centroid above require only finite expected loss and specified upward skip-free aperiodic support.
