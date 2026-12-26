# Two explicit counterexamples to mixture and compounding preservation of weak joint stochastic dominance

Companion to *Exact test-function, transport, transformation and compounding characterizations of weak joint stochastic dominance*, 26 December 2026. Internally audited counterexamples to Belzunce–Martínez-Riquelme, arXiv:2601.17511v1, Theorems 2.11 and 2.12, not an accepted erratum. Throughout \(X\preceq Y\) means \(X-Y\le_{\mathrm{st}}Y-X\), the source Definition 2.2. The following finite counterexamples satisfy the literal assumptions without any unspecified dependence.

## 1. Theorem 2.11 fails even with independent mixing variables and strictly increasing difference

Let \(S=\{0,1\}\). For each \(\theta\in S\), take the deterministic pair
\[
X(\theta)=4-2\theta,\qquad Y(\theta)=4-\theta.
\]
Then \(D(\theta)=X(\theta)-Y(\theta)=-\theta\le0\), hence \(X(\theta)\preceq Y(\theta)\) for both values of theta, while the reflected difference \(Y(\theta)-X(\theta)=\theta\) is strictly increasing in the usual stochastic order. Let \(\Theta_1,\Theta_2\) be independent Bernoulli random variables of parameters 1/4 and 3/4, respectively. They have common support S and satisfy \(\Theta_1\le_{\mathrm{st}}\Theta_2\). Thus all three assumptions of Theorem 2.11 hold, even with strict monotonicity of one difference and strict ordering of the mixing laws.

However the cross-parameter mixed difference is
\[
D=X(\Theta_1)-Y(\Theta_2)=\Theta_2-2\Theta_1.
\]
It takes values \(0,1,-2,-1\) with probabilities \(3/16,9/16,1/16,3/16\), respectively. Consequently
\[
\Pr(D>0)=9/16>4/16=\Pr(-D>0),
\]
which contradicts the requisite stochastic dominance. Hence the literal mixed comparison is false. The issue is that a stochastic-order mixture comparison between the same-parameter differences \(X(\Theta_1)-Y(\Theta_1)\) and \(Y(\Theta_2)-X(\Theta_2)\) does not give a comparison between the cross-parameter difference and its reflection. In contrast, mixing both coordinates with the *same* parameter preserves the paired order: condition on that parameter and integrate each of the defining tail inequalities. No assertion concerning a maximal repair of Theorem 2.11 with separate mixing variables is made here.

## 2. Theorem 2.12 fails even if the two counts themselves are independent

Use n=2 independent bivariate pairs, with \((X_1,Y_1)=(0,0)\) deterministically, and \((X_2,Y_2)=(10,8)\) or \((0,3)\), equiprobably. At index 2 the difference takes 2 and −3 equiprobably, while its reflection takes −2 and 3 equiprobably; the increasing quantiles of the former are (−3,2), coordinatewise no larger than (−2,3). Thus both paired comparisons hold and all summands are nonnegative.

Let N,M be independent uniforms on \(\{1,2\}\), independent also of the entire pair sequence. Both counts have the same law, so \(N\le_{\mathrm{st}}M\). Write \(D=\sum_{i=1}^N X_i-\sum_{i=1}^M Y_i\). Conditioning on (N,M), the four equiprobable possibilities give:
- (1,1): D=0;
- (2,1): D=10 or 0 equiprobably;
- (1,2): D=−8 or −3 equiprobably;
- (2,2): D=2 or −3 equiprobably.

Thus \(\Pr(D>9)=1/8\) but \(\Pr(-D>9)=0\). The required weak joint dominance fails even under independence of N and M, a stronger independence assumption than the source actually states. It is the count coupling, not merely its marginal stochastic order or independence, that is decisive. The companion main theorem provides the exact universal repair for independent paired nonnegative or signed summands, respectively.

## 3. Source alignment

Direct primary source https://arxiv.org/pdf/2601.17511 PDF pp10–11 (printed pp9–10) gives Theorem 2.11's three assumptions exactly as exercised in §1; Theorem 2.12 explicitly assumes independent bivariate summand pairs, integer counts independent of those pairs, and marginal stochastic dominance of the counts. Our counts are positive and bounded by n, and mutually independent. Neither theorem imposes continuity; the continuity condition introduced later in §3 of that paper applies to a separate asymptotic test. The discrete examples therefore refute the literal reported inequalities. They are not claims about an alternative definition of mixtures or a changed joint coupling, and no new external priority or peer-review claim is made.