# Exact terminal-packet entropy normalization and tilted transition invariance

Use either critical twin BRW in integer units, no population cap, rooted at zero. Let \(M_n=\max_{|v|=n}X_v\), \(W_n=\sum_{|v|=n}2^{X_v}\), and \(D>0\) the terminal occupation constant of 4324. Let \(\mu\) be the tip-centered terminal-occupation packet law of 4351 (not the law of a first-hit packet). At its old tip, a packet is a sequence of nonnegative integer counts \(P(d)\) at even gaps \(d\ge0\), with \(P(0)\ge1\) and finite weight \(Z=\sum_d2^{-d}P(d)\). Reproduce independently with the twin law for each particle, define \(\widetilde Z\) as the new total weight relative to the *old* tip, let \(\Delta=\pm1\) be the new tip shift, and let \(P'\) be the new tip-centered packet. These operations are well-defined on the infinite-count finite-weight state space: families are bounded, their shifts are bounded, and offspring are nonempty. There is a new finite maximum, either one above or one below the old tip. Define the conditional entropy increment
\[
H(P)=E[\widetilde Z\ln\widetilde Z\mid P]-Z\ln Z.
\]
Then
\[
\boxed{\int H(P)\,\mu(dP)=\frac{4\ln2}{3D}.}
\tag{1}
\]
Also, for every bounded measurable \(f\) on the packet space,
\[
\int f(P)\,\mu(dP)=E_\mu[2^\Delta f(P')],
\qquad P_\mu(\Delta=+1)=1/3.
\tag{2}
\]
No finite mean of \(Z\) is assumed or deduced. These are exact **unselected** terminal-occupation packet identities. They are not by themselves a transfer theorem to the stationary selected cloud.

## 1. Bounded continuous conditional entropy increment

The twin one-generation marked family weight has mean one, support in \([1/2,4]\), and variance \(3/2\) (see 4311 and 4350). Consequently \(\widetilde Z\in[Z/2,4Z]\), \(E\widetilde Z=Z\), and \(\operatorname{Var}\widetilde Z=(3/2)\sum_d4^{-d}P(d)\le(3/2)Z\). These formulas hold for countably many particles by absolute summation, bounded-family domination, and \(L^2\) convergence of the independently centered terms. Taylor's theorem for \(x\ln x\), whose second derivative on the old packet's interval \([Z/2,4Z]\) is at most \(2/Z\), gives
\[
0\le H(P)\le \frac{\operatorname{Var}\widetilde Z}{Z}\le 3/2.
\]
In particular the Jensen-entropy difference is uniformly bounded, even if the packet itself lacks moments.

In the weighted \(\ell^1\) packet metric of 4351 the map \(P\mapsto Z\) is continuous. Couple reproductions at all particles shared by two input packets, using independent remaining families. In old-tip coordinates the offspring discrepancy in weighted norm is at most four times the input discrepancy, because each removed or added family has total child weight at most four times its parent. Along any convergent sequence of packets, input and output total weights therefore converge, are locally bounded above and stay positive. The conditional entropy increment is continuous by bounded convergence on these local ranges. The tip multiplicity is locally constant (integer count at weight one), and the common reproduction draws at old tip particles determine \(\Delta\). Thus in this coupling the tip shifts eventually agree exactly, and recentering multiplies offspring norm discrepancy by at most two. In particular the joint Markov transition \((P',\Delta)\) is Feller, in the sense that expectation against any bounded continuous function of the joint state is continuous.

## 2. Exact-max occupation and tilted invariance

For each positive integer h let \(m_h=\sum_{n\equiv h\ (2)} P(M_n=h)\) and let \(\mu_h\) denote the corresponding conditional occupation law of the tip-centered packet. In the aligned parity, \(M_n=h\) is the difference of terminal thresholds at h and h+2, so
\[
m_h=2^{-h}(V_h-V_{h+2}/4),\qquad
2^h m_h\longrightarrow 3D/4.
\]
By 4351 the occupation conditional on \(M_n\ge h\) converges to the full terminal packet; the zero-overshoot event is open-and-closed in the weighted norm, has limiting probability \(3/4\), and the tip-centered law is independent of limiting overshoot. Hence \(\mu_h\Rightarrow\mu\). The time-occupation measure at exact tip h has no time-zero mass for h>0, so its entire mass arrives in one step from the adjacent tips. For bounded continuous f this gives the exact identity
\[
m_h\mu_h f
=m_{h-1}E_{\mu_{h-1}}[1_{\Delta=+1} f(P')]
 +m_{h+1}E_{\mu_{h+1}}[1_{\Delta=-1} f(P')]
\]
for h large enough that both adjacent occupations are defined. Divide by \(m_h\), pass to the limit using the Feller property and the two relative normalization factors \(2,1/2\), and obtain (2) for bounded continuous f. Equality of finite Borel measures on the Polish packet space implies it for every bounded measurable f. Set f=1 and use \(\Delta=\pm1\) to get \(2p+(1-p)/2=1\), so p=1/3.

## 3. Entropy up to the first global high contact

Let \(\tau_H=\inf\{n:M_n\ge H\}\) for an integer \(H\ge1\); on hit the tip is exactly H because jumps are ±1. Use natural logarithms, with \(0\ln0=0\). Then
\[
E[W_{\tau_H};\tau_H<\infty]=1,\qquad
E[W_{\tau_H}\ln W_{\tau_H};\tau_H<\infty]=H\ln2+O(1),
\tag{3}
\]
where the error is bounded uniformly as H grows. To check the claims without assumptions about overshoot moments, use the upper-\((H+1)\)-killed harmonic additive martingale from 4331 and 4340, with weight \(2^x(H+1-x)\) and second moment at most \((H+1)^2+C2^{H+1}\) uniformly over time. All particles before and at \(\tau_H\) are in this killed tree, and the linear harmonic weight dominates raw weight. Thus for fixed H the stopped raw masses \(W_{\tau_H\wedge n}\) have uniformly bounded second moments by optional sampling of the \(L^2\) harmonic martingale. On no hit, \(W_n\to0\) almost surely: indeed on this event the unrestricted mass equals the upper-H-killed raw additive mass at all times, and that supermartingale converges to zero a.s. by its expectation, the tilted half-line survival probability tending to zero. On hit the stopped raw mass is eventually \(W_{\tau_H}\). Uniform integrability and additive martingale optional sampling give the first identity of (3). Moreover \(W_{\tau_H}\ge2^H\) on hit and its stopped squared expectation is at most \((H+1)^2+C2^{H+1}\) by Fatou. Therefore
\[
0\le E[W_{\tau_H}\ln(W_{\tau_H}/2^H);\tau_H<\infty]
\le 2^{-H}E[W_{\tau_H}^2;\tau_H<\infty]=O(1),
\]
using \(\ln x\le x\). This proves (3).

In any finite generation n, condition on the cloud and tip \(h=M_n\). The conditional entropy increase of the unrestricted additive mass is precisely
\[
E[W_{n+1}\ln W_{n+1}-W_n\ln W_n\mid\mathcal F_n]=2^h H(P_n),
\]
where \(P_n\) is the old tip-centered packet. The term \(h\ln2\) cancels because \(E\widetilde Z=Z\). This increase is nonnegative. Telescope until the bounded stopping time \(\tau_H\wedge n\) and let n grow. The stopped entropy variables are UI for fixed H by the uniform second moment just used and \(x|\ln x|=o(x^2)\) at infinity, bounded near zero. The nonnegative predictable increments sum monotonically. The initial entropy is zero. Consequently
\[
E\sum_{n<\tau_H}2^{M_n}H(P_n)=H\ln2+O(1).
\tag{4}
\]

## 4. Recovering full exact-tip occupation entropy per spatial level

For each integer h define the nonnegative occupation entropy
\[
a_h=\sum_{n\equiv h\ (2),\,n\ge0}E[1_{\{M_n=h\}}\,2^h H(P_n)]
\]
and its first-passage-restricted version \(a_h^{(H)}\) with \(n<\tau_H\). It is zero for \(h\ge H\) in the restricted version. For h>0, \(a_h=2^h m_h\mu_h H\), so by the bounded continuous entropy increment and limiting law
\[
a_h\longrightarrow a=(3D/4)\int H\,d\mu,\qquad
\sup_{h>0} a_h<\infty.
\tag{5}
\]
For nonpositive h the full contributions are summable. To see this, let \(s_h=\max(2,\lceil2^{-2h/3}\rceil)\). At times n<s_h bound each scaled probability by \(2^h\), giving \(O(2^{h/3})\) total. At n≥s_h apply the terminal upper bound of Mallein [arXiv:1605.08292, Lemma 4.2](https://arxiv.org/abs/1605.08292) as in 4324, with \(y=h\ln2+(3/2)\ln(n+1)\ge0\). It gives
\[
2^h P(M_n\ge h)\le C(1+|h|+\ln(n+1))(n+1)^{-3/2}.
\]
The late-time sum is \(O((1+|h|)2^{h/3})\) by elementary integration. Multiplying by the uniform bound on \(H(P)\) proves \(\sum_{h\le0}a_h<\infty\).

Fix R>1. For large H let \(K_H=\lceil4\log_2 H\rceil\). In the range \(1\le h\le H-K_H\) bound the entropy removed by a prior high contact. For n≤RH², \(P(\tau_H\le n,M_n=h)\le P(\tau_H<\infty)\le2^{-H}\) by the critical additive martingale. Thus the sum of losses up to this time, over all h in this range, is at most
\[
C(RH^2+1)\sum_{h=1}^{H-K_H}2^{h-H}=O(RH^2 2^{-K_H})=o(H)
\]
for fixed R. For n>RH² ignore the prior high-contact condition and use the same Mallein terminal bound (now \(h\ge1\)). Its tail over n is bounded by \(C(1+h+\ln(RH^2))/(\sqrt R H)\) per h, with uniform C. Summing \(h\le H\) and dividing by H gives limsup at most \(C'/\sqrt R\). In the remaining positive levels \(H-K_H<h<H\), boundedness of \(a_h\) costs only \(O(\log H)\); nonpositive levels cost at most \(\sum_{h\le0}a_h=O(1)\). Consequently, by taking H large first and then R large,
\[
\frac1H\sum_{h<H}(a_h-a_h^{(H)})\longrightarrow0.
\]
The unrestricted sum divided by H tends to a by (5) and nonpositive summability. On the other hand the restricted sum equals the left side of (4) by monotone grouping in h. So a=\(\ln2\). Combining with (5) gives exactly (1).

## 5. Consequence for the proposed Jensen integral

For any old packet P (even countably infinite but finite Z), the independent reproduction total satisfies \(E\widetilde Z=Z\), \(Z/2\le\widetilde Z\le4Z\). Hence the background-resolved Jensen gap
\[
j(P,B)=\ln(B+Z)-E[\ln(B+\widetilde Z)\mid P]\ge0
\]
for \(B\ge0\) has the exact nonnegative integral
\[
\int_0^\infty j(P,B)\,dB=H(P).
\]
Indeed integrate on \([0,M]\) using the elementary primitive \(x\ln x-x\); the upper difference tends to zero because the affine term cancels by \(E\widetilde Z=Z\) and the second derivative on \([M+Z/2,M+4Z]\) is \(O(1/M)\) for fixed P. The lower difference is exactly \(E[\widetilde Z\ln\widetilde Z]-Z\ln Z\). Nonnegativity permits Tonelli without integrability assumptions on Z. Thus for the proposed stationary rare measure with intensity \(c=3\kappa D/(8\ln2)\) and independent Lebesgue background B,
\[
c\int \int_0^\infty j(P,B)\,dB\,\mu(dP)
=\frac{3\kappa D}{8\ln2}\frac{4\ln2}{3D}=\kappa/2.
\]
That measure's Jensen integral is exactly normalized to the known 4350 expected Jensen half of the leading slowdown. To infer that all stationary rare Jensen loss is captured by it one still needs the compact-terminal selected Palm transfer and the stationary vague lower bound with precisely this intensity; once these are rigorously obtained, nonnegativity, the exact total 4350 expectation and monotone exhaustion identify the full Jensen integral. The result does not establish that transfer by itself or determine the fine speed.

Primary prior context: Mallein arXiv:1605.08292 terminal maximum upper tails; 4324 terminal occupation constant; 4351 exact occupation packet convergence; 4331/4340 upper-killed harmonic second moment. The proof does not presume that arithmetic periodic phases become independent in the selected model, nor assume any terminal packet entropy integrability beyond its finite almost-sure weight.

### Different microscopic tip-count laws

If \(K_0=P(0)\ge1\), the probability of no bright child from any old tip particle is \((6/7)^{K_0}\) in model A and \((7/8)^{K_0}\) in model B. No particle below the old tip can yield a new particle one above it. Therefore the tilt identity \(P(\Delta=+1)=1/3\) gives
\[
 E_A(6/7)^{K_0}=2/3,\qquad
 E_B(7/8)^{K_0}=2/3 .
\]
A common positive integer tip-count law could not give these equal expectations at distinct bases. Thus the terminal tip-count laws of the two models themselves are different. This is a qualitative distinction independent of the strictly different terminal occupation constants.


The tilted invariance, stopped entropy proof and entropy integral passed independent cold reconstruction, including the negative-height occupations and the no-moment assumption.