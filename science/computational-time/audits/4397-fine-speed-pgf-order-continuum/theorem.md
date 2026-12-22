# Monotonicity of the exact fine-speed constant under two-variable family pgf order

Dec22 consequence of generalized base2 exact fine-speed theorem, not an assertion of ordinary stochastic order of selected finite-N clouds. This gives a continuum of distinct exact fine-speed constants with identical raw one-generation additive mark law, extending the twin comparison. Requires generalized exact theorem as input.

## Theorem

For fixed bounded nonempty base2 laws \(\mathcal L_1,\mathcal L_2\) satisfying EB=1/4, ED=1, let \(F_i(u,z)=E_i[u^B z^D]\) on [0,1]² be the ordinary family p.g.f. Suppose \(F_1\le F_2\) pointwise. Then microscopic derivative Laplace transforms satisfy \(\phi_1(s)\le\phi_2(s)\) for all s>0, and \(\bar\gamma_1\ge\bar\gamma_2\). Thus
 \[
 \lim_{N\to\infty} L³(v_1(N)-v_2(N))
 =π²(\bar\gamma_1-\bar\gamma_2)\ge0.
 \]
If \(F_1(\phi_2(2s_0),\phi_2(s_0/2))<F_2(\phi_2(2s_0),\phi_2(s_0/2))\) for some \(s_0>0\), the limit is strictly positive. No pointwise-in-N speed monotonicity or pathwise selected coupling claimed.

**Proof of Laplace order.** For fixed upper integer H, let \(D_n^H(x)\) be killed harmonic martingale from root x<H with weight 2^X(H−X), and zero from x≥H. Finite-generation Laplace transforms \(f_{i,n}(x;s)=E_i e^{-s D_n^H(x)}\). Initial values \(e^{-s2^x(H-x)}\) identical (outside upper wall f=1), recursion \(f_{i,n+1}(x)=F_i(f_{i,n}(x+1),f_{i,n}(x-1))\) for x<H, by independent descendants. Positive p.g.f. monotonicity and pointwise order inductively give \(f_{1,n}\le f_{2,n}\). Bounded-law harmonic L² convergence and H→∞ monotone derivative limits imply \(\phi_1≤\phi_2\). At s0 fixed point \(\phi_i(s)=F_i(\phi_i(2s),\phi_i(s/2))\) (full additive masses vanish) and monotonicity yield strict \(\phi_1(s_0)<\phi_2(s_0)\) under condition.

**Strict phase comparison.** Let \(g(s)=(\phi_2(s)-\phi_1(s))/s\ge0\) bounded near zero. Compare F_1 across child transform inputs as in 4331. Because mean child coefficients 1/4,1 and each Laplace input approaches1 with \(O(s(1+\log₂1/s))\), derivatives on the segment bounded below by means times \(1-C s(1+\log₂1/s)\) for small s. After scaling, \(g_n(z)=g(2^{-n-z})\) obeys \(g_n≥(1-\epsilon_n)(g_{n-1}+g_{n+1})/2,\ \epsilon_n≤C(n+1)2^{-n}\) for large n. To propagate from possibly non-small s0, first note if g(s0)>0 then g(s0/2)>0: fixed-point comparison and strictly positive bright partial derivative at positive transform inputs (EB>0), because its child transform difference occurs at 2(s0/2)=s0. Thus down its dyadic ray choose large B with g_B positive at some phase z0 (if phase seam use periodic neighborhood from adjacent index). Continuity yields a nonempty phase interval I with g_B≥c>0 there (and choose B further if needed, positivity persists). Simple-walk stopping at B and killed halfline Green, as in 4331, gives \(g_n(z)≥g_B(z)(1-\sum_{j>B}2(j-B)\epsilon_j)≥c/2\) for z∈I when B sufficiently large. The uniform small-s periodic expansion gives limit \(g_n(z)\to\beta_{\mathrm{micro},1}(z)-\beta_{\mathrm{micro},2}(z)\), nonnegative everywhere and >c/2 on positive-measure I. Hence phase average strict. Since log-reward γ averages differ by β_micro averages (periodic convolution), claimed actual contrast follows from generalized speed theorem.

## Ordered continuum with identical raw mark distribution

Let A,B the explicit twin families. For p∈[0,1], define law \(\mathcal L_p=pA+(1-p)B\): choose independent mixture label per parent family. Every mixture has same tilted means and same entire distribution of raw additive mark \(Y=2B+D/2\in\{1/2,4\}\), probabilities 6/7,1/7. This follows directly from twin family probabilities; all rich families weight 4, poor singleton dark 1/2. Ordinary family p.g.f. difference \(F_A-F_B=-(u-z^4)^2/56\). Therefore for p>q, \(F_p≤F_q\), strict at law q derivative inputs for every s>0: \(\phi_q(2s)=E[(e^{-(s/2)\mathscr D_q})^4]>\phi_q(s/2)^4\) by strict convexity because derivative limit finite positive and not constant (its expectation infinite: it dominates upper-killed harmonic limits of mean H for every H). Thus actual fine coefficient \(p\mapsto b_p=\bar\gamma_p-\log₂C_0-19/6+1/\ln2\) is strictly increasing. This does not follow merely from the raw mark distribution, which is exactly shared.

This map is also continuous. For fixed H and n, killed harmonic Laplace transform continuous in p (finite family support, bounded finite tree, expectation polynomial in p). Its L² martingale tail converges uniformly p because parent variance bound uses same uniform M and expected tilted parent visits independent of p (means fixed). More explicitly tail squared expectation ≤C∑_{x<H}4^x(H−x+1)^2∑_{t≥n}2^{-x}p_t^{kill}(0,x); sum over all t finite by Green and geometric x, so its tail tends0 independent of p. Hence killed harmonic limit Laplace transform continuous p. Global upper contact ≤2^-H uniform, killed derivative coincides full on no contact, gives uniform Laplace difference ≤2^-H as H grows. Thus φ_p(s) continuous p uniformly on compact s intervals (Lipschitz in s of killed transform controlled E D_\infty^H=H). Uniform p constants in bounded-remainder and dyadic second-difference proof of 4331 hold because M fixed and harmonic second moments uniform. Consequently phase limit β_micro,p(z) continuous jointly p,z (uniform convergence from continuous functions), and its average continuous. γ average differs by a common constant independent p, proving continuity of b_p.

Thus exact fine stationary speed constants fill a nontrivial interval under identical raw additive-family mark law by a continuous strictly monotone one-parameter family. The quantitative modulus below also follows.


## Quantitative modulus for the mixture family

There are constants \(0<c<C<\infty\) independent of \(0\le q<p\le1\) such that
 \[
 c(p-q)\le\bar\gamma_p-\bar\gamma_q\le C\sqrt{p-q}.
 \tag{*}
 \]
The same lower and upper bounds apply to β_micro,p−β_micro,q pointwise in phase. 

For the lower bound, write δ=p−q and choose a fixed large dyadic index B so the phase-ray comparison product bound in the strictness proof is ≥1/2 uniformly over p,q (all constants uniform since mixture means and family bound fixed). At s=2^{-B-z}, z∈[0,1], the fixed point and pgf square difference give
 \(\phi_q(s)-\phi_p(s)\ge \delta [\phi_q(2s)-\phi_q(s/2)^4]^2/56\).
The square is uniformly bounded below by a positive constant over (q,z)∈[0,1]²: continuity of φ_q(s) jointly on compact p,s intervals just established, compactness, and strict Jensen because each derivative law is finite nonconstant. Divide by s, propagate by dyadic Green product bound to all large indices, then take phase limit; yields cδ uniformly.

For the upper bound work with upper-H-killed harmonic Laplace f_{p,n}(x;s) as above. For x<H and u=f_{q,n}(x+1;s), v=f_{q,n}(x-1;s), initial/remaining killed harmonic mean \(E D_n^H(x')=2^{x'}(H-x')\) for x'<H (martingale), zero for x'≥H (killed). Thus \(1-u≤Cs2^x(H-x+1)\), \(1-v≤Cs2^x(H-x+1)\) by 1−e^-z≤z, and \(|u-v^4|≤(1-u)+4(1-v)≤Cs2^x(H-x+1)\). Pointwise p.g.f. mixture source difference consequently ≤C δ s²4^x(H-x+1)^2. Recursion for nonnegative \(D_n(x)=f_{q,n}(x;s)-f_{p,n}(x;s)\), subtracting p.g.f. at common q inputs then applying derivative upper bounds EB,ED on monotone p input segment, gives
 \[
 D_{n+1}(x)\le\tfrac14 D_n(x+1)+D_n(x-1)+Cδs²4^x(H-x+1)^2,\quad x<H,
 \]
with D0=0 and D_n=0 for x≥H. Iterate. The source at x is charged expected number of visits in a full upper-H-killed branching walk from root0. By tilted Green that integrated count is ≤2(H-x)2^-x. Sum over x<H:
 \(D_n(0)≤C δs²\sum_{x<H}2^x(H-x+1)^3≤Cδs²2^H\),
uniform in n,H,s. Pass n→∞. The full vs killed derivative Laplace discrepancy for either law is at most probability unrestricted ever contacts H, ≤2^-H, since derivatives equal on no contact. Thus
 \(0≤\phi_q(s)-\phi_p(s)≤Cδs²2^H+2·2^{-H}\).
For s small enough choose integer H≥1 with \(2^H\) between \(1/(s\sqrtδ)\) and \(2/(s\sqrtδ)\). This yields \((\phi_q(s)-\phi_p(s))/s≤C\sqrtδ\) uniformly near zero, so phase limit difference bounded above C√δ. Averaging proves (*). No differentiability or upper Lipschitz claim.

The constants in (*) are for the fixed mixture family, not uniform over all offspring laws; they are not numerically optimized. The continuity proof above is still needed for compact lower square gap, but upper Hölder alone supplies continuity of the phase-average once established.


Dependencies: [general exact speed](../4395-all-bounded-base-two-fine-speed/theorem.md), [microscopic reward and comparison](../4331-microscopic-small-reward/theorem.md), [explicit twins](../4311-finite-height-boundary-barrier/theorem.md). Independent internal cold audit passed Laplace recursion, strict phase propagation, uniform continuity, and the quantitative modulus via killed harmonic Green. Not an external review or claim of finite-N stochastic monotonicity.
