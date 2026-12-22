# Exact stationary width rounding and a rare terminal-threshold extension

Use the critical twins and the [stationary slope law](../4349-exact-stationary-wave-law/theorem.md) \(S=\pi^2\xi\), nonescape/minimum-identification theorem, 4320 stationary sine and raw profile, and 4324 terminal mass law. Set \(L=\log_2 N\), normalize actual rightmost position to zero, write \(Q_N=W/L^2\), \(W=\sum_i2^{X_i}\) and \(J_N=-\min_i X_i\) (integer width). Stationary relative offsets are even integers.

## Width theorem

With \(C=4\pi^2/3\),
\[
 \Pr\left(J_N=-2\left\lfloor
       \frac{\log_2(CQ_N)-L+1}{2}\right\rfloor\right)\longrightarrow1 .
\tag{W}
\]
Hence, along any sequence with \(L\bmod2\to\ell\in[0,2]\) (the endpoints interpreted modulo two), the centered width \(J_N-L\) converges in distribution to
\[
 Y_{i,\ell}=-2\left\lfloor
       \frac{\log_2(CQ_i)-\ell+1}{2}\right\rfloor-\ell,\qquad
 Q_i=E_i2^{U},\quad E_i\sim\operatorname{Exp}(\kappa D_i),\quad
 U\sim\operatorname{Unif}[0,2]
\]
with independent factors as in 4324. Because \(D_A>D_B\), the width law for A is strictly stochastically larger than for B at every lattice threshold of these limiting widths. This is an exact rounding statement plus a distributional limit, not a claim of convergence of the centered-width means.

Proof. The mass frame in the tip-relative coordinates is \(c_N=\lfloor\log_2 Q_N-L\rfloor\) and \(\xi_N=2^{\{\log_2 Q_N-L\}}\). In every joint local subsequential limit the smaller cycle support minimum in the mass frame is \(\lfloor\log_2(\pi^2\xi/(3/4))\rfloor\) by the slope law and allowed half-open parameter interval \(b\in[3/2,3)\). Its other phase has support minimum one greater. The actual minimum equals this current phase support minimum in joint subsequential limits by the preclip strict margins and concentration; the exceptional tangent phase has Haar probability zero. The parity bit relative to the mass frame and c_N parity are compatible with an even relative actual minimum. Thus that current minimum in tip coordinates is the unique even integer in the consecutive pair with smaller member
\[
 c_N+\left\lfloor\log_2((4\pi^2/3)\xi_N)\right\rfloor
 =\lfloor\log_2(CQ_N)-L\rfloor .
\]
For precision, on any subsequence extract a joint limit of the mass-frame local profile, tight mass-frame minimum mark, \(\xi_N\), and c_N parity; all discrete minimum/parity coordinates converge in law, and the floor of \(\log_2(C\xi_N)\) has a.s. no limiting discontinuity by the Haar law. The limiting marks obey the asserted identity almost surely. Thus the probability of integer disagreement tends to zero on every such extracted sequence, and hence on the full sequence. The unique even integer among \(n,n+1\) is \(2\lfloor(n+1)/2\rfloor\). This yields (W). Write \(L=2k_N+\ell_N\), apply the continuous-mapping theorem using the continuous positive law of \(Q_i\), and cancel \(2k_N\) to obtain the displayed limit. The limit at \(\ell=2\) agrees with \(\ell=0\) by shifting the floor index. The positive scaling coupling \(Q_B=(D_A/D_B)Q_A\) and the monotonicity of the rounded function yield stochastic order; each jump corresponds to testing \(Q_i\) against a strictly positive finite threshold, where the larger-mass model has strictly larger survival probability because the product distribution is strictly increasing on \((0,\infty)\). This proves strictness at the lattice thresholds.

## Conditional terminal rare threshold

Fix \(b>0\), \(T/L^2\to b\) with even T, and an even threshold \(K=2\log_2 L+O(1)\) (allow any sequence of such integers). Conditional on a deterministic typical starting cloud with \(F_0=0\), reciprocal compact \(Q_N\), and weighted empirical depths tending weakly to the stationary sine law, the actual selected terminal maximum satisfies
\[
 \Pr(F_T\ge K\mid{\rm cloud})
 =(\kappa D_i e^{-\kappa b}+o(1))\,\frac{W2^{-K}}{L^2}.
\tag{R}
\]
The \(o(1)\) is uniform along such typical sequences; it can equivalently be used in probability under the stationary law restricted to compact Q and the sine-profile good event. This is a rare-terminal, not first-hit, statement. Its scale is \(L^{-2}\). It does not itself imply a stationary near-zero tail at \(Q_N=O(L^{-2})\), since on the rare terminal event the raw mass \(W_T/W_0\) need not follow its usual in-probability limit.

Proof by strengthening the already established 4324 terminal comparison. For clarity put \(S=W2^{-K}/L^2\), which is between constant multiples of \(L^{-2}\) on the compact starts. Use the same even seam distance \(r\) nearest \(4\log_2 L\), seam \(u=K-r\), and lower killed wall \(a/L\to1\), with specifically narrow \(a_-=\lfloor L-8\log_2 L\rfloor\) or wide \(a_+=\lceil L+8\log_2 L\rceil\). For each bulk root \(-j\) with \(j/L\) in a compact subset of (0,1), \(u+j\asymp L\) and \(u/L\to0\). The killed tilted first-upper-exit kernel pointwise bound \(C/L^2\) and paritied local eigenmode asymptotic \(2\mathcal J_b(j/L)/L^2+o(L^{-2})\) through delays \(n\le\sqrt L\) are unchanged: width \(a+u=L+O(\log L)\). Summing the terminal success marks at the seam gives expected count
\[
 2^{-j-K}L^{-2}(2D_i\mathcal J_b(j/L)+o(1)).
\]
The tails \(n>\sqrt L\) are negligible relative to \(2^{-j-K}/L^2\) by the bound \(\sum_{n>\sqrt L} g_{r,n}=o(1)\) of 4324. Within-root union error is \(O(2^{-j-u}2^{-2r})\), hence divided by \(2^{-j-K}/L^2\) it is \(O(L^2 2^{-r})=o(1)\). Thus actual single-root hit probability has the same asymptotic. All these are relative per-root estimates uniform on fixed bulk compacts.

For any seed outside the bulk (including above seam) the direct Mallein terminal bound gives
\[
 \Pr(\text{root terminal}\ge K)
 \le C_b\,2^{-j-K} L^{-2} 
 \frac{j+C(\log L+|K|+1)}{L}.
\]
The weighted mean of \((j+C(\log L+|K|+1))/L\) outside expanding compact bulk tends to zero, by sine weak convergence, absence of endpoint atoms, and deterministic bound \(\sum_{j>ML}(2^{-j}/W)(j/L)\le (M+o(1))N^{1-M}\) for fixed \(M>1\). This controls the outlier contribution **relative to S**, not merely o(1). Summing root probabilities and exhausting bulk gives \((\kappa D_i e^{-\kappa b}+o(1))S\), using the same sine exit flux integral. Individual probabilities tend uniformly to zero even after the high K shift (indeed \(O(L^{-5}\log L)\)); the independent-root cross terms are \(O(S^2)=o(S)\). Hence the probability of any terminal hit in either lower-killed forest equals this expression.

For lower transfer, compare narrow-killed forest and actual selected ranks as in 4315, or retain actual labels on the full additive-martingale safe event. The total narrow overload probability \(W2^{a_-}/N=O(L^{-6})=o(S)\). For upper transfer, charge actual terminal successes whose selected ancestry first reached the wide lower wall as in 4324: there are at most N such particles per generation and each has unrestricted future terminal hit probability at most \(2^{-a_+-K}\), giving error \((T+1)N 2^{-a_+-K}=O(L^{-8})=o(S)\). Others are in the upper-comparison killed forest, proving (R). At even T all actual thresholds and seam choices use compatible parity (odd T can be treated with matching threshold parity by the same reasoning). No rare conditioning of \(W_T/W_0\) is inferred.

## Partial implication for actual small relative mass, on typical starts only

On the compact typical initial-cloud event, one can bound
\[
 \Pr(W_T2^{-F_T}\le w\mid{\rm cloud})=O_{w,\text{compact},b}(L^{-2}),
\]
for every fixed \(w>0\). Indeed choose the narrow lower wall above and an upper wall \(K_0=2\log_2L+O(1)\). Independently killed narrow strip projection from the full starting cloud has expected value \(\ge cW\) and summed second moments \(\le CW(1+2^{K_0}/L^2)=O(W)\), by the harmonic Green/Chernoff proof of 4338 (the upper wall here is even lower than its original \(3\log_2L+O(1)\); the proof is unchanged). Its lower-tail probability is \(\exp(-c W)=o(L^{-2})\). Safe narrow label retention fails with \(O(L^{-6})\); hence actual terminal raw additive mass \(W_T\ge c' W\) except \(o(L^{-2})\), since the raw mass dominates the sine test. If relative mass \(W_T2^{-F_T}\le w\) then \(F_T\ge\log_2(c'W/w)\). Round a lower threshold of this form from the compact lower bound \(W\ge q_-L^2\) to compatible parity; (R) gives the asserted order. Averaging conditional estimates over typical starts leaves the exceptional starts uncontrolled on the rare \(L^{-2}\) scale. It is not a global stationary near-zero upper bound or exact rare-state measure.


Independent cold audits reconstructed the width rounding, Haar-null parameter endpoints, relative-scale terminal seam comparison, and the compact-start small-relative-mass consequence.