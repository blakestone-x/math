# Full coefficientwise cubic-precision odd-character Franel transfer

**Theorem.** Let \(p\ge5\) be prime, \(1\le a<p,\ q\ge1,\ N=ap^q\), and let \(e\) be odd modulo \(p-1\). With the preceding manuscript's \(H_{q,b}, R_q\), one has, separately on each aligned top block \(0\le b<a\),
\[
 H_{q,b}(z)-R_q^zH_{q-1,b}(z)\in p^{3q}\mathbb Z_p\langle z\rangle .
\]
In particular this holds on the full ordinary odd-character branch. The uniform exponent cannot be increased at all inputs, since the known \(q=1,p=5\) example fails modulo \(p^4\). No claim that all deeper individual bounds are sharp.

Put \(c=(1-1/p)\log\langle 2\rangle\in\mathbb Z_p\), so that \(Nc=\log R_q\). Write \(B_m(k)=\sum_{1\le t\le k,\;p\nmid t}t^{-m}\) and \(u(k)=-B_1(k)-c\). Our proof is organized by width \(T=p^s,\ 1\le s\le q\). On a block \(I=[iT,(i+1)T)\), write \(\mathcal S_I f=\sum_{v=0}^{T-1}(-1)^vf(iT+v)\). All harmonic expressions may be evaluated on arbitrary nonnegative indices.

**Aligned harmonic lemma.** For every \(T=p^s\), \(\mathcal S_Iu\equiv0\bmod T^2\) and \(\mathcal S_I B_2\equiv0\bmod T\). Indeed the signed prefix sum of \(B_m\) equals the complete unit sum through \(iT\), plus the even local unit positions in \((iT,(i+1)T)\). On each full aligned length-\(T\) interval, the inverse-square sum vanishes modulo \(T\) (multiply unit residues by a unit with square not one mod \(p\)). The even local half vanishes too by pairing against its complementary half under negation. The full reciprocal sum vanishes modulo \(T^2\) by this pairing and Taylor expansion of aligned shifts; the even-half reciprocal sum is independent of the aligned shift modulo \(T^2\), by the same inverse-square calculation. Finally, as shown in the [first-jet argument](first-jet-depth-two.md), \(-T\sum_{0<v<T,\;2\mid v,\;p\nmid v}1/v\equiv (T-T/p)\log\langle2\rangle\bmod T^3\) by Cai's Theorem 2. This calibrates the constant \(c\).

**A universal quadratic harmonic invariant.** Set
\[
 h_s(k)=-\sum_{1\le t\le k,\ p\mid t,\ p^s\nmid t}1/t,\qquad
 K_s(i)=\mathcal S_I\left(\frac{u^2}2+h_s u\right).
\]
It depends on neither \(a\) nor \(q\). We first show
\[
 K_s(i)\equiv K_s(0)\pmod T. \tag{1}
\]
In the square term, \(u(iT+v)-u(v)\in T\mathbb Z_p\) for every \(v\), by the full aligned reciprocal cancellation and an aligned shift of each unit denominator. In the mixed term, the constant \(h_s(iT)\) contributes zero modulo \(T\), since it has valuation at least \(-(s-1)\) and \(\mathcal S_Iu\in T^2\mathbb Z_p\).

Swap the local sum for \(h_s\) with positions in the block. For each \(0<t<T,\ p\mid t\), put \(l=v_p(t)\in[1,s-1]\) and \(U_i(t)=\sum_{v=t}^{T-1}(-1)^vu(iT+v)\). Its contribution is \(-U_i(t)/(iT+t)\). Partitioning the suffix into aligned length-\(p^l\) blocks gives \(U_i(t)\in p^{2l}\mathbb Z_p\) by the aligned harmonic lemma. Moreover
\[
 U_i(t)-U_0(t)\in p^{s+l}\mathbb Z_p.
\]
Indeed uniformly in \(v\),
\(u(iT+v)-u(v)\equiv iT B_2(v)\bmod T^2\), by the vanished complete reciprocal sum and the aligned denominator expansion. The signed sum of \(B_2\) on each of the same length-\(p^l\) blocks is zero modulo \(p^l\). Since \((iT+t)^{-1}-t^{-1}\) has valuation at least \(s-2l\), the difference between the two mixed contributions is in \(T\mathbb Z_p\). This proves (1), including integrality relative to \(K_s(0)\).

**Scale induction.** Define the actual unit-log discrepancy and partial parent log
\[
 d(k)=\sum_{1\le t\le k,\;p\nmid t}\log(1-N/t)-Nc,\qquad
 w_s(k)=\sum_{1\le t\le k,\; p\mid t,\;p^s\nmid t}\log(1-N/t).
\]
For every aligned block of width \(p^s\) within the row define
\(D_s(i)=\mathcal S_I[\exp(zw_s)(\exp(zd)-1)]\) and \(M_s(i)=\mathcal S_Id\).
As \(\log(1-N/t)=-N/t-N^2/(2t^2)+O(p^{3q})\) on units, the aligned lemma gives
\[
 M_s(i)\equiv N\mathcal S_Iu\pmod{p^{2q+s}},\qquad M_s(i)\in p^{q+2s}\mathbb Z_p. \tag{2}
\]
Induct simultaneously that \(K_s(i)\in p^s\mathbb Z_p\) for every nonnegative \(i\), and that for all \(q\ge s,\ 1\le a<p\),
\[
 D_s(i)\equiv zM_s(i)+z^2N^2 K_s(i)\pmod{p^{3q}\mathbb Z_p\langle z\rangle}. \tag{3}
\]
At \(s=1\) we have \(w_1=h_1=0\) and \(d\equiv Nu\bmod p^{2q}\) with \(d\in p^q\mathbb Z_p\); expansion immediately gives (3), using \(j q-v_p(j!)\ge3q\) for \(j\ge3,\ p\ge5\). We give the argument deriving the divisibility of \(K_1\) below, just as for every subsequent scale.

For \(s>1\), partition \(I\) into \(p\) aligned subblocks \(J\) of width \(p^{s-1}\), using sign \(+,-,+,\ldots,+\). On \(J\), \(w_s-w_{s-1}=W_J\) and \(h_s-h_{s-1}=h_J\) are constant: precisely terms with \(v_p(t)=s-1\) are added, and their indices are subblock starting endpoints. Set \(d_0=q-s+1\ge1\). Then \(W_J\in p^{d_0}\mathbb Z_p,\ h_J\in p^{-(s-1)}\mathbb Z_p\), and \(W_J-Nh_J\in p^{2d_0}\mathbb Z_p\) by the log expansion. Multiply the inductive expression (3) on each \(J\) by \(\exp(z W_J)\). Its linear coefficient is \(M_{s-1}\), of valuation at least \(q+2(s-1)\), and its quadratic coefficient \(N^2K_{s-1}\) has valuation at least \(2q+s-1\). Consequently the former times every exponential term of degree at least two and the latter times every term of degree at least one disappear modulo \(p^{3q}\); indeed the respective lower bounds are \(q+2(s-1)+2d_0=3q\) and \(2q+s-1+d_0=3q\). Moreover
\[
 W_JM_{s-1}\equiv N^2 h_J\mathcal S_Ju\pmod{p^{3q}},
\]
by (2) and the bound for \(W_J-Nh_J\). Summing with subblock signs now yields (3): the quadratic terms combine to \(N^2\mathcal S_I(u^2/2+h_su)\).

To finish **each** induction step, including the base, use (3) only at \(q=s,\ a=1,\ i=0,\ z=1\). This one aligned block is the whole row. The exact binomial odd-branch identity \(D_s(0)|_{z=1}=0\) follows from the literal binomial sum, as can be seen by the splitting below with \(e=1\) and the trivial top coefficient. The linear term is already zero modulo \(p^{3s}\) by (2). Hence \(p^{2s}K_s(0)\equiv0\bmod p^{3s}\), so \(K_s(0)\in p^s\mathbb Z_p\). By (1) this holds for every \(i\). This closes the induction without invoking any conjectural congruence.

**Return to the ordinary interpolant.** At top scale \(s=q\), take \(I=[bP,(b+1)P)\). In the exact binomial coefficient product \(\binom{N-1}k=(-1)^k\prod_{t\le k}(1-N/t)\), removing factors with \(p^q\mid t\) leaves the principal-unit products represented by \(w_q\) and \(d+Nc\). The removed product together with the sign is \((-1)^{k-bP}\binom{a-1}b\); thus the signed sum with \(e\) odd has constant common factor \(\omega(\binom{a-1}b)^e \exp(z\ell(\binom{a-1}b))\). For the parent replicated across the \(p\) child digits with alternating signs, only \(w_q\) remains and the signed digit sum is one. Therefore \(D_q(b)\) multiplied by the stated common factor is exactly \(R_q^{-z}H_{q,b}-H_{q-1,b}\). Formulae (2) and (3), with \(K_q\in p^q\mathbb Z_p\), prove the result block by block. ∎

The proof builds on the prime-power specialization of T. X. Cai’s [Theorem 2](https://www.impan.pl/shop/en/publication/transaction/download/product/83800); the prior odd fixed-exponent mod-\(p^3\) block congruence for \(p\ge7\) of Shen and Cai is credited in the predecessor README. No claim of historical priority is made.

## Consequences for integer exponents and simple roots

With \(\widetilde H_{q,b}=\langle 2^{ap^q-1}\rangle^{-z}H_{q,b}\),
the differences \(\widetilde H_{q,b}-\widetilde H_{q-1,b}\) lie in
\(p^{3q}\mathbb Z_p\langle z\rangle\), because the two normalizing factors
differ by \(R_q^z\). Thus the normalized blocks converge in the restricted-series
norm, with error after level \(q\) divisible by \(p^{3(q+1)}\).

For a positive odd integer \(r\), choose the class \(e\equiv r\bmod(p-1)\).
Evaluating the theorem at \(z=r\) gives
\[
 \sum_{k=0}^{ap^q-1}\binom{ap^q-1}{k}^{r}
 \equiv 2^{ar(p^q-p^{q-1})}
 \sum_{k=0}^{ap^{q-1}-1}\binom{ap^{q-1}-1}{k}^{r}
 \pmod {p^{3q}} .
\]
The proof is stronger than this evaluation: it works coefficientwise and blockwise,
also for \(p\)-adic interpolation arguments not represented by a given literal power.

In the [previously classified branches](deeper-precision.md), take a tracked root
\(\rho_q\) whose exact local factor is \(p^c\) times \(z-\rho_q\) times a
unit, with \(c=1\) in the affine cases and \(c=2\) near the nonzero quadratic root
(the other factor \(z\) is a unit there). Evaluating the new transfer
at \(\rho_{q-1}\) gives
\[
 v_p(\rho_q-\rho_{q-1})\ge 3q-c,
 \qquad \rho_q\equiv\rho_\infty\bmod p^{3(q+1)-c}.
\]
The second assertion follows by the ultrametric inequality and completeness;
these are lower bounds on the precision, not claims of exact drift.

## Independent exact checks

Run the higher-depth literal coefficient checker and the harmonic suffix checker
listed in the review note. They independently probe the conclusion and structural
lemma, respectively. The all-depth assertion rests on the induction above.
