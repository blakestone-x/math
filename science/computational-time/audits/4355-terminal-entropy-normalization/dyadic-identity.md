# Exact entropy normalization of the unselected terminal decoration

Use the unselected terminal-occupation packet theorem of this checkpoint. Let \(\widehat P_i\) be the tip-centered terminal occupation limit of twin i, with weights \(w_j\le1\) (list multiplicities), \(\widehat A=\sum_j w_j<\infty\) almost surely, and independent fresh one-family additive multipliers \(Y_j\in\{1/2,4\}\) of mean one. Define, for deterministic packet P and background \(x>0\),
\[
 \mathcal J(P,x)=\ln(x+A)-E_Y\ln(x+\widetilde A),\qquad
 A=\sum_jw_j,\quad\widetilde A=\sum_j w_jY_j .
\]
It is nonnegative and bounded by \(\ln2\) because the ratio inside the log lies in \([1/2,4]\).

**Theorem (exact normalization).** For every \(u\in[0,1]\),
\[
 \frac{3D_i}{4}\sum_{k\in\mathbb Z}2^{u-k}
          E\mathcal J(\widehat P_i,2^{u-k})=1.
\tag{I}
\]
In particular
\[
 \frac{3D_i}{4\ln 2}\int_0^\infty E\mathcal J(\widehat P_i,x)\,dx=1,\qquad
 E[\widetilde A\ln\widetilde A-A\ln A]\ \text{in the conditional-difference sense}
 =\frac{4\ln2}{3D_i}.
\tag{II}
\]
The last expression means \(E_P[E_Y(\widetilde A\ln\widetilde A\mid P)-A\ln A]\), a nonnegative conditional entropy increment. The two individual unconditioned terms need not separately be integrable. This normalization uses **only** the unrestricted additive-martingale telescope and the terminal occupation packet theorem. It does not rely on rare selected atypical-start control.

## 1. Terminal packet occupation estimates and uniform raw tail

For an integer absolute tip height h let \(m_h=\sum_{n\ge0}P(M_n^{\rm tip}=h)\) be the total unselected time occupation. Since terminal positions have parity n, only \(n\equiv h\bmod2\) occur in that sum. For h≥1, exactly
\[
 m_h=2^{-h}\left(V_h-\tfrac14 V_{h+2}\right),
 \qquad 2^h m_h\longrightarrow \tfrac34 D_i .
\tag{3}
\]
In particular \(2^h m_h\) is bounded uniformly for h≥1. Under the exact-tip-h occupation law, the tip-centered packet \(\widehat P_h\) converges in weighted norm distribution to \(\widehat P_i\): this is the earlier terminal-occupation law \(\Pi_h\) conditioned on overshoot zero, which has probability \(1-V_{h+2}/(4V_h)\to3/4\); the event is clopen, and recentering is continuous there. These exact-tip probabilities are bounded below uniformly for all h≥1: for large h by their limit, and for each finite h by the positive event of an all-bright path reaching height h at time h (at which height h+2 is unreachable). Thus tail bounds for \(\Pi_h\) transfer with a fixed constant factor.

We claim a uniform power-type raw packet tail, for all h≥1 and \(y\ge2\):
\[
 P_{\Pi_h}\!\left(\sum_d2^{-d}P_h(d)>y\right)
 \le C(1+\ln y)y^{-1/3}.
\tag{4}
\]
This is a probability estimate, not a finite mean claim. To verify it whenever \(h=O(1+\log y)\) (in particular \(h\le r=\lceil\log_2 y\rceil\)), truncate the occupation sample to generations \(n\le M=\lfloor y^{2/3}\rfloor\). The unrestricted additive mass \(M_n^{\rm add}=\sum 2^X\) has expectation one for every generation. The event that its normalized packet raw mass at threshold h exceeds y is included in \(\{M_n^{\rm add}>2^h y\}\). Summing Markov bounds over those n and dividing by \(2^{-h}V_h\) costs at most \(C(M+1)/y\), since \(V_h\) has a positive uniform lower bound. The omitted occupation tail from \(n>M\), using the terminal estimate in 4324, has probability at most
\[
 C\sum_{n>M}(1+h+\log(n+1))(n+1)^{-3/2}
 \le C'(1+h+\ln(M+1))/\sqrt{M+1}.
\]
Both bounds together give (4) for \(h\le r\). For \(h>r\), couple \(\Pi_h\) and \(\Pi_r\) by the proved bounded Wasserstein estimate \(C(r+1)2^{-r}\). The probability their norm distance exceeds \(1/2\) is at most twice that bound; otherwise their total raw masses differ by at most \(1/2\). Apply the previous tail bound at r and \(y-1/2\) (the same direct truncation works because \(r=O(1+\ln(y-1/2))\)); this proves (4). In the exact-tip-h packet its tip weight sum \(A_h\) is the threshold-normalized raw mass on overshoot zero, so by the bounded-below conditioning probability,
\[
 \sup_{h\ge1}P(A_h>y)\le C(1+\ln y)y^{-1/3}.
\tag{5}
\]

For h≤0 absolute-tip occupation is also finite and satisfies
\[
 m_h\le\sum_n P(M_n^{\rm tip}\ge h)\le C(1+|h|)\,2^{-2h/3}.
\tag{6}
\]
Indeed put \(r=-h\ge0\). Up to \(n_0=\lceil2^{2r/3}\rceil\) the probability is at most 1, and thereafter Mallein's terminal bound applies with nonnegative shift \(-r\ln2+(3/2)\ln n\), giving \(C(1+r+\ln n)2^r n^{-3/2}\). Sum its tail beyond \(n_0\); the resulting bound is \(O((1+r)2^{2r/3})\). Include generation zero separately. The even/odd restriction is not needed for an upper bound.

## 2. Uniform summable Jensen bounds

For a tip-centered packet with weights at most one, \(\operatorname{Var}(\widetilde A\mid P)\le C\sum_j w_j^2\le C A\). Conditional Taylor bound for the logarithm of the normalized ratio (between 1/2 and 4, with conditional mean 1) gives
\[
 0\le\mathcal J(P,x)\le C A/(x+A)^2 .
\tag{7}
\]
Consequently \(x\mathcal J(P,x)\le C\) always, and for a fixed packet \(x\mathcal J(P,x)\to0\) as \(x\to\infty\). For h≥1, apply (5) with threshold \(\sqrt x\) for \(x\ge2\):
\[
 \sup_{h\ge1} x E\mathcal J(\widehat P_h,x)
 \le C x^{-1/2}+C P(A_h>\sqrt x)
 \le C'(1+\ln x)x^{-1/6}.
\tag{8}
\]
For \(0<x\le2\) use \(\mathcal J\le\ln2\), giving the upper bound \(Cx\). Thus the expected scaled gaps are uniformly summable on geometric x meshes, in both directions. For fixed x, \(\mathcal J(P,x)\) is continuous in packet weighted norm and bounded: integer particle multiplicities can be coupled by matching depth-by-depth common particles and assigning the same independent multipliers to matched particles; unmatched total weighted mass bounds the change in \(\widetilde A\) by at most four times the norm discrepancy. The positive background x and bounds \([1/2,4]\) make the log expectation continuous. Hence exact-tip packet weak convergence gives expectation convergence for fixed x.

## 3. Unrestricted martingale telescope and passage to the occupation limit

Let \(M_n^{\rm add}\) be the unselected total additive martingale from one particle, with \(M_0^{\rm add}=1\), \(EM_n^{\rm add}=1\), and \(M_n^{\rm add}\to0\) almost surely in the critical boundary case (the standard boundary additive-martingale fact used in 4340; applicable since families bounded, centered tilted walk, non-degenerate). For every deterministic B>0, \(\ln(1+M_n^{\rm add}/B)\to0\) in expectation: it converges a.s., and log growth is sublinear, so the expectation tail at \(M_n^{\rm add}>R\) is at most \(\sup_{x>R}\ln(1+x/B)/x\) by the unit first moment. Thus telescoping nonnegative conditional Jensen gaps gives the exact identity
\[
 \sum_{n\ge0}E\left[\ln(B+M_n^{\rm add})
    -E[\ln(B+M_{n+1}^{\rm add})\mid\mathcal F_n]\right]
 =\ln(1+1/B).
\tag{9}
\]
At generation n whose absolute tip height is h, \(M_n^{\rm add}=2^h A\) for its actual tip-centered packet, and the next total additive mass is \(2^h\widetilde A\) by independent reproduction. Partition (9) by h and use the exact-tip occupation law:
\[
 B\ln(1+1/B)=
 \sum_{h\in\mathbb Z} (2^h m_h)\, x_h E\mathcal J(\widehat P_h,x_h),
 \qquad x_h=B2^{-h}.
\tag{10}
\]
For h≤0 use its finite occupation law (whether or not h has nonzero occupation; omit zero masses). Its total contribution tends to zero as B→∞: by (6) the coefficients \(2^h m_h\le C(1+|h|)2^{h/3}\) are summable there, and for each fixed h, \(x_h \mathcal J(P,x_h)\to0\) for each finite generation packet, uniformly bounded by (7). Dominated convergence twice proves the assertion. For h>0 choose \(B=2^{H+u}\), \(H\to\infty\) integer and fixed \(u\in[0,1]\), and write k=h−H. Then \(x_h=2^{u-k}\). Uniform bounded coefficients (3), summable bounds (8) in k (and the small-x bound), and weak packet convergence allow dominated convergence termwise. The left side tends to 1, yielding (I). Integrate u over \([0,1]\); nonnegative summation and the substitution \(x=2^{u-k}\) combine these disjoint logarithmic mesh intervals into \((0,\infty)\), giving the integral identity in (II).

For a fixed packet A>0, \(\widetilde A\in[A/2,4A]\) and \(E_Y\widetilde A=A\). Integrating \(\ln(x+A)-E_Y\ln(x+\widetilde A)\) from zero to infinity gives \(E_Y[\widetilde A\ln\widetilde A]-A\ln A\): use primitive \((x+a)\ln(x+a)-(x+a)\), and cancel linear and logarithmic terms at infinity using equality of the means (the remaining difference is \(O(A^2/x)\) for the fixed packet). The integrand is nonnegative, so Tonelli and the finite integral just proved give the conditional entropy identity, without separate integrability of the two unconditioned terms. This completes the proof.



Independent cold audit verified the uniform raw-tail bound, negative-height occupation summability, martingale telescope, dyadic dominated convergence and pointwise phase identity. This is a second proof of the integrated normalization in the companion theorem, with the stronger pointwise dyadic constraint.