# Exact starting-law classification for persistence of contractive AR(1) sequences

**Internally audited mathematical manuscript.** 2026-12-26. This answers the starting-distribution question at the end of Section 2 of Günter Hinrichs, Martin Kolb and Vitali Wachtel, *Persistence of one-dimensional AR(1)-sequences*, arXiv:1801.04485 (printed p.7, directly read), under all the hypotheses of their Theorem 1 for positive fixed-start exponential persistence. No claim of priority, externally accepted proof or formal verification is made.

## Abstract

For a contractive autoregression with arbitrary independent initial law, the exponential persistence rate need not be universal and need not exist. We give the exact necessary and sufficient condition for agreement with the deterministic-start rate, including the critical tail index without any finite critical moment requirement. More generally, we determine every logarithmic subsequential rate by a one-dimensional truncated moment of the initial law. If the initial positive-tail exponent exists and equals \(\beta\), the rate is the minimum of the intrinsic fixed-start rate and \(\beta\log(1/a)\). We require only the logarithmic innovation moment, one positive-side power moment and innovations of both signs, exactly as in the source Theorem 1, without assuming a density. The key is a uniform logarithmic approximation of the survival kernel at **all** starting heights. A high initial value delays entry into the fixed-start regime by its logarithmic contraction time, while an exterior polynomial Lyapunov estimate proves the matching upper bound.

## 1. Model, scope and statements

Let \(a\in(0,1)\), \(h=\log(1/a)>0\), and
\[
 X_{k+1}=aX_k+\xi_{k+1},
\]
where the real innovations are independent identically distributed, independent of \(X_0\), with
\[
 E\log(1+|\xi_1|)<\infty,\qquad E[(\xi_1^+)^\delta]<\infty
 \quad\text{for some }\delta>0,\qquad
 P(\xi_1>0)P(\xi_1<0)>0.
 \tag{1}
\]
Set \(T_0=\min\{k\ge1:X_k\le0\}\), with the empty minimum infinite. Let
\[
 S_n(x)=P_x(T_0>n),\quad S_n(\mu)=\int S_n(x)\mu(dx),\quad S_0(x)=1.
\]
HKW Theorem 1, arXiv:1801.04485, Eq.(4), proves that a finite positive constant \(\lambda=\lambda_a\) exists such that for **every** fixed \(x>0\),
\[
 -n^{-1}\log S_n(x)\longrightarrow\lambda.
 \tag{2}
\]
We use (2) as a published theorem, not as a novel result. Here strict positivity is tested at times \(1,\ldots,n\), not at time zero.

For any probability law \(\eta\) on \(\mathbb R\), define
\[
 b(\eta)=\liminf_{t\to\infty}\frac{-\log\eta((t,\infty))}{\log t}
 \in[0,\infty],\qquad -\log0:=+\infty.
 \tag{3}
\]
The condition \(b(\eta)\ge r\) is equivalent to \(E_\eta[(X^+)^p]<\infty\) for every \(0<p<r\). This is the standard tail-integral criterion: finiteness of moment \(p\) implies \(P(X>t)\le t^{-p}E(X^+)^p\); conversely if \(p<b\), choose \(p<q<b\) and use the eventual bound \(P(X>t)\le t^{-q}\) in \(E(X^+)^p=\int_0^\infty p t^{p-1}P(X>t)dt\). If \(b=0\) the condition for \(p<b\) is empty. In particular no condition on negative initial moments is implicit.

**Theorem 1 (uniform kernel).** Let \(r=\lambda/h>0\). For every \(\varepsilon>0\) there exist constants \(c_\varepsilon,C_\varepsilon>0\), depending on \(a\), the innovation law and \(\varepsilon\), such that for all integers \(n\ge0\) and all \(x\ge0\),
\[
 c_\varepsilon e^{-\varepsilon n}
 \min\{1,e^{-\lambda n}(1+x)^r\}
 \le S_n(x)\le
 C_\varepsilon e^{\varepsilon n}
 \min\{1,e^{-\lambda n}(1+x)^r\}.
 \tag{4}
\]
Consequently the logarithmic discrepancy, divided by \(n\), between \(S_n(x)\) and the explicit comparison kernel tends to zero uniformly in \(x\ge0\).

**Theorem 2 (all initial distributions).** If \(\mu\) is a probability law on \([0,\infty)\),
\[
 -\frac1n\log S_n(\mu)
 =
 -\frac1n\log E_\mu[\min\{1,e^{-\lambda n}(1+X_0)^r\}]+o(1).
 \tag{5}
\]
The error tends to zero uniformly over all probability laws on \([0,\infty)\), including sequences of laws depending on \(n\). In particular,
\[
 \liminf_{n\to\infty}-\frac1n\log S_n(\mu)=
 \min\{\lambda,h b(\mu)\}.
 \tag{6}
\]
The rate in (2) is preserved precisely when
\[
 b(\mu)\ge \lambda/h,
 \tag{7}
\]
or equivalently \(\mu\) has every positive-side moment strictly below \(\lambda/h\). There is no requirement that the moment of order \(\lambda/h\) itself be finite.

For an arbitrary independent real initial law \(\mu\), put \(q=P_\mu(X_1>0)\). If \(q=0\), survival is impossible for every \(n\ge1\), so its rate is \(+\infty\). If \(q>0\), (6) and (7) hold as stated, with \(b(\mu)\) from (3). The full sequence of logarithmic rates, not only its lower limit, is obtained by replacing \(n\) with \(n-1\) and the initial law in (5) with \(\eta=\mathcal L(X_1\mid X_1>0)\). An equivalent convention testing positivity also at time zero is handled by conditioning \(\mu\) on its positive half-line when that half-line has positive mass.

**Corollary 3 (regular logarithmic tails).** For a real initial law with \(P(X_1>0)>0\), if the limit
\[
 \beta=\lim_{t\to\infty}\frac{-\log P(X_0>t)}{\log t}
\]
exists in \([0,\infty]\), then the full limit in (2), now under \(\mu\), exists and equals
\[
 \lambda(\mu)=\min\{\lambda,h\beta\}.
 \tag{8}
\]
This includes power-tailed initial laws with arbitrary slowly varying corrections, initial tails heavier than any power with a logarithmic exponent zero, and super-polynomial or bounded positive initial tails.

**Corollary 4 (complete subsequential prescription).** For an initial law \(\eta\) on \([0,\infty)\), let \(L=h^{-1}\log(1+X_0)\), \(B_j=-\log P_\eta(L\ge j)\) for integers \(j\ge0\) (so \(B_0=0\)). Then
\[
 -\frac1n\log S_n(\eta)
 =\frac1n\min_{0\le j\le n}
 \{\lambda(n-j)+B_j\}+o(1).
 \tag{9}
\]
The error in (9) is uniform over initial laws. Thus (9) also specifies exactly when a nonuniversal exponential rate exists and its value, for arbitrary irregular or oscillatory upper tails.

## 2. Lower bound for a large starting value

For any \(0<a<1\), the random series
\[
 Z=\sum_{\ell=0}^\infty a^\ell \xi_{\ell+1}^-
\]
is finite almost surely. Indeed, write \(U=\log(1+\xi_1^-)\); by (1), \(EU<\infty\), and for any \(c>0\) the series \(\sum_{\ell\ge1}P(U>c\ell)\) converges by comparison with the tail integral of \(U\). Choose \(0<c<h\); Borel--Cantelli eventually bounds \(a^\ell\xi_{\ell+1}^-\le e^{-(h-c)\ell}\). Choose \(R\ge1\) so large that \(P(Z\le R/2)\ge1/2\).

For every integer \(m\ge1\), the finite sum \(\sum_{j=1}^m a^{m-j}\xi_j^-\) has the law of the first \(m\) terms of \(Z\), hence the event \(E_m=\{\sum_{j=1}^m a^{m-j}\xi_j^-\le R/2\}\) has probability at least \(1/2\). If \(x\ge R a^{-m}\), then on \(E_m\), for \(1\le k\le m\),
\[
 a^{m-k}X_k
 =a^m x+\sum_{j=1}^k a^{m-j}\xi_j
 \ge R-\sum_{j=1}^m a^{m-j}\xi_j^-\ge R/2.
\]
The whole path survives through \(m\) and \(X_m\ge R/2\). Applying the Markov property at deterministic time \(m\), and monotonicity of the AR recursion in the starting value, gives for \(0\le m\le n\)
\[
 S_n(x)\ge\tfrac12 S_{n-m}(R/2)\quad (x\ge R a^{-m}),
 \tag{10}
\]
where \(m=0\) follows directly by monotonicity.

The critical exponent \(r\) cannot exceed the positive moment index of the innovations. To see this, start from a fixed \(x>0\). If \(\xi_1>R a^{-m}\), then \(X_1>R a^{-m}\) and the next \(m\) steps survive with conditional probability at least \(1/2\), by (10) applied with \(n=m\). Thus
\[
 S_{m+1}(x)\ge\tfrac12 P(\xi_1>R a^{-m}).
\]
By (2), for every \(0<\gamma<\lambda\) the right tail at the geometric sequence \(R a^{-m}\) is bounded by a constant times \(e^{-\gamma m}\). Monotonicity fills the gaps between consecutive points: for \(t\in[R a^{-m},R a^{-(m+1)})\), \(P(\xi_1>t)\le C_\gamma e^{-\gamma m}\le C'_\gamma t^{-\gamma/h}\). Letting \(\gamma\uparrow\lambda\) proves
\[
 b(\mathcal L(\xi_1))\ge r,\qquad
 E[(\xi_1^+)^p]<\infty\quad(0<p<r).
 \tag{11}
\]
This argument does not use regular variation or positive moments of the negative innovation part.

By (2), for every \(\varepsilon>0\) there is \(c>0\) such that \(S_j(R/2)\ge c e^{-(\lambda+\varepsilon)j}\) for all \(j\ge0\). The constant can be chosen strictly positive at the finitely many small \(j\) because the event of \(j\) positive innovations has positive probability. For \(x\ge R\), choose
\[
 m=\min\{n,\lfloor h^{-1}\log(x/R)\rfloor\}.
\]
Then (10) proves
\[
 S_n(x)\ge(c/2)e^{-(\lambda+\varepsilon)(n-m)}.
\]
Let \(z=h^{-1}\log(1+x)\). For \(x\ge R\), the difference between \(m\) and \(\min(n,z)\) is bounded in absolute value by \(1+h^{-1}\log(2R)\). Therefore there is \(c'>0\) independent of \(n,x\) such that
\[
 S_n(x)\ge c'e^{-\varepsilon n}
  e^{-\lambda(n-\min\{n,z\})}
 =c'e^{-\varepsilon n}\min\{1,e^{-\lambda n}(1+x)^r\}.
 \tag{12}
\]
For \(x\in[0,R)\), choose \(d>0\) with \(P(\xi_1\ge d)>0\). For \(n\ge1\), monotonicity after the first innovation gives \(S_n(x)\ge P(\xi_1\ge d) S_{n-1}(d)\), so by (2) the lower bound in (12) holds after reducing the constant, because \((1+x)^r\le(1+R)^r\). The \(n=0\) case follows by further reducing the constant if necessary. This proves the lower half of Theorem 1.

## 3. Upper bound by logarithmic return time

Fix \(0<p<r\) and \(0<\gamma<ph\). Let \(V(y)=1+(y^+)^p\) on all of \(\mathbb R\). By (11),
\[
 \limsup_{x\to\infty}\frac{E[V(ax+\xi_1)]}{V(x)}\le a^p<e^{-\gamma}.
 \tag{13}
\]
For clarity: when \(p\le1\), \(((ax+\xi_1)^+)^p\le (ax)^p+(\xi_1^+)^p\). For \(p>1\), use \((ax+\xi_1)^+\le ax+\xi_1^+\) and Minkowski's inequality in \(L^p\). Dividing by \(x^p\) proves (13) in both cases, and no negative-side power moment is needed.

Choose \(M>0\) such that \(EV(ax+\xi_1)\le e^{-\gamma}V(x)\) for all \(x>M\). For a deterministic \(x>M\), set \(\tau=\min\{k\ge0:X_k\le M\}\), without any killing. The process \(e^{\gamma(k\wedge\tau)}V(X_{k\wedge\tau})\) is a nonnegative supermartingale by the conditional drift on \(\{k<\tau\}\). All finite stopped expectations are well-defined: \(X_k^+\le a^k x+\sum_{j\le k}a^{k-j}\xi_j^+\) and (11) imply finite moments of every finite-time value. Thus for each \(n\)
\[
 E_x[e^{\gamma\tau};\tau\le n]\le V(x),
 \qquad P_x(\tau>n)\le e^{-\gamma n}V(x).
 \tag{14}
\]
No assumption about recurrence or density is needed. Because \(\gamma<ph<\lambda\), (2) gives \(S_j(M)\le K e^{-\gamma j}\) for all \(j\ge0\), some \(K\ge1\). On \(\{\tau=t\le n,T_0>t\}\), one has \(0<X_t\le M\), so the future survival probability is at most \(S_{n-t}(M)\). If \(\tau>n\) the path is positive through \(n\). Conditioning on each possible finite entrance time and using (14) yields
\[
 S_n(x)\le P_x(\tau>n)+
  K e^{-\gamma n} E_x[e^{\gamma\tau};\tau\le n]
 \le (1+K)e^{-\gamma n}V(x).
 \tag{15}
\]
For \(0\le x\le M\) the same bound follows from monotonicity and \(V\ge1\).

Now choose \(p<r\) and \(\gamma<ph\) with \(\gamma>\max(0,\lambda-\varepsilon)\) when \(\varepsilon<\lambda\); if \(\varepsilon\ge\lambda\), any positive \(\gamma<ph\) suffices. Since \(V(x)\le2(1+x)^r\) for \(x\ge0\), (15) and \(S_n(x)\le1\) imply
\[
 S_n(x)\le C_\varepsilon e^{\varepsilon n}
    \min\{1,e^{-\lambda n}(1+x)^r\}.
\]
Together with (12) this proves (4).

## 4. Mixtures: exact criterion and every subsequence

For \(\eta\) on \([0,\infty)\), integrate (4), take logarithms, divide by \(n\), and then let \(\varepsilon\downarrow0\). The constants in (4) do not depend on \(\eta\), so (5) is uniform. In particular for every sequence of initial laws on the nonnegative half-line the same error \(o(1)\) works.

Write \(\beta_-=b(\eta)\). For every \(p<\min(r,\beta_-)\), one has \(EV(X_0)<\infty\), so (15) gives \(\liminf -n^{-1}\log S_n(\eta)\ge\gamma\) for each \(0<\gamma<ph\). Taking suprema over \(p,\gamma\) gives the lower bound in (6), including the trivial lower bound zero if \(\beta_-=0\).

The kernel lower bound with \(m=n\) in (10) gives
\[
 S_n(\eta)\ge\tfrac12\,\eta((R a^{-n},\infty)).
 \tag{16}
\]
The logarithmic tail lower index can be computed on this geometric grid without changing its value. Indeed the nondecreasing function \(-\log P(X_0>t)\) is squeezed between its values at the two adjacent grid points, and their logarithms differ by the constant \(h\). Equivalently, for \(R a^{-n}\le t<R a^{-(n+1)}\), the quotient lies between the two endpoint numerators divided by the opposite endpoint denominators; their denominator ratio tends to one. This proves from (16) that \(\liminf -n^{-1}\log S_n(\eta)\le h\beta_-\). Independently, (4) gives the upper bound \(\lambda\) on the **limsup**, since its comparison kernel is everywhere at least \(e^{-\lambda n}\), and \(\varepsilon\) is arbitrary. This proves (6) and shows (7) is necessary and sufficient for the full rate to equal \(\lambda\), not merely for a lower limit.

If the initial logarithmic tail exponent exists, the same geometric-grid argument in (16) bounds the limsup by \(h\beta\). Together with the lower limit and the universal limsup bound, this proves (8) on the nonnegative half-line.

For a general independent real initial law \(\mu\), recall \(q=P_\mu(X_1>0)\). The case \(q=0\) is immediate. Otherwise the Markov property at time one gives the exact identity
\[
 S_n(\mu)=q S_{n-1}(\eta),\qquad
 \eta=\mathcal L(X_1\mid X_1>0),\quad n\ge1.
 \tag{17}
\]
For \(t>0\), \(q P_\eta(Y>t)=P(aX_0+\xi_1>t)\). The upper-tail moment index obeys
\[
 b(\eta)=\min\{b(\mu),b(\mathcal L(\xi_1))\}.
 \tag{18}
\]
The inequality \(\ge\) follows for every order strictly below both indices from \((aX_0+\xi_1)^+\le aX_0^++\xi_1^+\) and the triangle/subadditivity estimates. The inequality \(\le b(\mu)\) follows by intersecting \(X_0>t/a\) with the independent event \(\xi_1>0\), and \(\le b(\mathcal L(\xi_1))\) follows by choosing a finite \(D>0\) with \(P(X_0\ge-D)>0\) and intersecting that event with \(\xi_1>t+aD\). Fixed positive shifts, scalings and multiplicative probability constants leave the liminf logarithmic exponent invariant; this follows directly by change of variable in the definition (3). Formula (11) then makes (6) and (7) hold with \(b(\mu)\) for every \(\mu\) with \(q>0\). For (8) with general \(\mu\), use the same lower-tail transfer \(P_\eta(Y>t)\ge q^{-1}P(\xi_1>0)P(X_0>t/a)\) in (16) for a limsup bound if \(\beta<\lambda/h\); if \(\beta\ge\lambda/h\) use (7). This does not require that the innovation logarithmic tail exponent itself exists.

Finally, with \(L=h^{-1}\log(1+X_0)\), the expectation in (5) is
\[
 A_n=E[e^{-\lambda(n-\min(n,L))}].
\]
For every integer \(0\le j\le n\), \(A_n\ge e^{-\lambda(n-j)}P(L\ge j)\); put \(Q_n\) equal to the largest of these \(n+1\) lower bounds. Conversely partition the sample space into \(\{j\le L<j+1\}\) for \(0\le j<n\) and \(\{L\ge n\}\). The first terms contribute at most \(e^\lambda e^{-\lambda(n-j)}P(L\ge j)\), and the last contributes \(P(L\ge n)\). Consequently
\[
 Q_n\le A_n\le (n+1)e^\lambda Q_n.
\]
Taking logarithms proves (9) via (5); no continuity or atomlessness of the initial law is required.

## 5. Examples and the sharp critical boundary

(a) Any Pareto-type upper tail with logarithmic exponent \(\beta<\lambda/h\) produces the rate \(h\beta\), strictly slower than the deterministic-start rate. A bounded initial law with \(q>0\) always preserves the deterministic-start rate.

(b) A critical Pareto tail \(P(X_0>t)=t^{-r}\) for \(t\ge1\) has infinite moment of order \(r=\lambda/h\), yet (7) implies it has the full deterministic-start exponential rate. Thus requiring the critical moment itself would incorrectly exclude valid starting laws.

(c) Nonexistence of a rate is not restricted to Gaussian innovations. For any \(0\le\theta<\lambda\), take an increasing integer sequence \(n_j\) with \(n_1\ge2\) and \(n_{j+1}=n_j^4\). Let \(L\) have mass \(w_j=c \exp(-\theta n_j-\sqrt{n_j})\) at \(n_j\) and the remaining mass at \(0\), choosing \(c>0\) small enough so the total of the \(w_j\) is below one. Let \(X_0=e^{h L}-1\ge0\). Then \(A_{n_j}\ge w_j\) implies that the lower limit of the rate is at most \(\theta\). Conversely, if \(\theta>0\), for every \(u>0\), \(P(L\ge u)\le C e^{-\theta u}\): whenever the first atom with index \(n_j\ge u\) is identified, all later masses form a summable geometric upper tail because successive \(n_j\)'s are distinct integers; the case \(\theta=0\) needs no bound beyond one. Hence \(b(\mu)\ge\theta/h\), and (6) gives lower limit exactly \(\theta\).

For the upper subsequence, choose intermediate times \(m_j=\lfloor n_j^{3/2}\rfloor\), so \(n_j/m_j\to0\) and \(\sqrt{n_{j+1}}/m_j\to\infty\). The bound \(\sum_{i\ge j+1}e^{-\sqrt{n_i}}\le C e^{-\sqrt{n_{j+1}}}\) follows from \(\sqrt{n_{i+1}}\ge\sqrt{n_i}+1\). Thus \(A_{m_j}\le e^{-\lambda m_j+o(m_j)}\). The universal lower bound \(A_{m_j}\ge e^{-\lambda m_j}\) gives rate tending to \(\lambda\). By (5), the persistence sequence has liminf \(\theta\) and limsup \(\lambda\) for every innovation law satisfying (1). This generalizes the Gaussian oscillatory phenomenon of Aurzada--Mukherjee--Zeitouni (AMZ) while retaining the same basic explanation in terms of irregular large starts.

## 6. Source placement and prior-art limitations

- Primary target: G. Hinrichs, M. Kolb and V. Wachtel, *Persistence of one-dimensional AR(1)-sequences*, [arXiv:1801.04485](https://arxiv.org/pdf/1801.04485), printed p.4 Theorem 1, Eq.(4), and printed p.7 end of Section 2. Their exact question concerns starting distributions for which Theorem 1 remains valid. Our answer is (7), including the critical boundary. The source also distinguishes the degenerate nonpositive innovation case and studies stronger precise asymptotics under more restrictive conditions. We do not address the latter asymptotic prefactors or quasistationary convergence. Their Eq.(2) and source monotonicity (7) are the elementary foundations used here. Their Proposition 19 in Section 6 already uses high-start scale lower bounds and a weighted innovation truncation for regularly varying laws; credit these as close precursors to Section 2 above. We do not claim novelty for either elementary contraction or Lyapunov method separately.
- F. Aurzada, S. Mukherjee and O. Zeitouni, *Persistence exponents in Markov chains*, [arXiv:1703.06447](https://arxiv.org/pdf/1703.06447), current version Proposition 2.5(b) (older numbering Proposition 2.2 in HKW), already proves that Gaussian autoregression can have nonconvergent logarithmic persistence rates under sufficiently oscillatory initial tails; Theorem 2.6 gives a sufficient finite exponential moment assumption more generally for contractive AR(p) and exponentially decaying innovation densities. These are explicitly credited; the general moment-index criterion for every innovation law in (1), uniform comparison kernel, exact subsequential law (9), and all logarithmic-tail rates (8) are the proposed contributions.
- J. R. G. Mendonça and B. Smii, *Near-unit-root persistence of symmetric stable autoregressive sequences*, arXiv:2608.17927, establishes bounds and a limit formulation for the intrinsic stable near-unit rate. This manuscript does not presume their sharp near-unit constant, and addresses all fixed \(a\in(0,1)\) and general innovation laws instead.
- Conventional primary-source and indexed searches on 2026-12-26 checked exact source ID 1801.04485, author/title + initial/starting distribution, persistence exponent and initial tail/moment, and indexed WRS/AI Proof Watch terms. Returned adjacent AMZ, HKW, 2026 Mendonça--Smii, recent perturbation work, not a matching general moment-index and uniform kernel theorem. Exact source-ID search in blakestone-x/math gave no files at this check. No direct archive full-text gate was performed in this worker turn; independent priority check is still required. Priority remains unresolved. No external repository edits or outreach.

## 7. Exact scope

The proof covers arbitrary independent real initial laws and every fixed \(0<a<1\) under the exact sign and moment conditions (1). It also proves (4)--(5) uniformly in starting heights/laws for fixed \(a\), not uniformly as \(a\uparrow1\). It does not claim an explicit numerical \(\lambda\) for arbitrary innovations, precise multiplicative survival asymptotics, noncontractive autoregression, higher-order autoregression, or positivity when a negative initial law has no chance of surviving the first step. If one is in the second, zero-exponent case (5)--(6) of HKW Theorem 1 rather than its positive-moment case, and the source's deterministic positive-start rate is zero, monotonicity plus the \(P(X_1>0)>0\) entrance condition trivially extends that zero rate to any independent initial law: the conditional entrance distribution puts positive mass on some fixed interval \([d,\infty)\), hence its later survival dominates a positive constant times \(S_{n-1}(d)\). The all-start question in that case needs no further tail criterion.
