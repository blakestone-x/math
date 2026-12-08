# Spacing at the resonant second-prime split

Let \(p=a+1\ge29\) be an odd prime, \(w=p-1,\ t=2^p,\ J=t-1,\ b\ge1,\ B=b+1\). Work at the prefix \(m=2^{p-1}p^b\), with \(P=H(m),\ S=\sigma(m),\ M=2U(m),\ \Delta=M-P\). Write \(k=P/S,\ \ell=\Delta/S\). For a possible solution of [A245212](https://oeis.org/A245212), the [linear-log cutoff](resonant-linear-bound.md) gives \(B\le44p\); in fact the elementary spacing below applies to every such \(B\), whether or not a solution exists.

**Lemma.** Put \(K=wB\) and \(q_*=M/\Delta\). Then
\[
 0<q_*-K<\tfrac16,\qquad 0<k-(K-1)<\tfrac1{10}.
\]
In particular, for every odd integer \(q>p\), the sign of \(M-\Delta q\) is positive when \(q\le K-1\), negative when \(q\ge K+1\), and never zero. A solution has \(q\le2K-1\). Its positive branch \(C=c+1\) satisfies the uniform \(C<pB\); its negative branch \(r\) satisfies \(r<(6K^2+K)/5\).

**Proof.** The formulas in the [lifted-ceiling theorem](resonant-lifted-ceiling.md), with \(T=B/(1-p^{-B})\), give
\[
 k=(w+p/J)(T-1/w),\qquad
 \ell=(t+1/w-T)/J,\qquad
 q_*=\frac{k+\ell}{\ell}=\frac{wT\,t}{t+1/w-T}.
\]
Here \(2\le B\le44p\) gives \(T<45p\), so \(\ell>0\). The decreasing sequence \(B/(p^B-1)\) yields \(0<w(T-B)\le2/(p+1)\le1/15\). Now
\[
 q_*-K=w(T-B)+\frac{wT(T-1/w)}{t+1/w-T}
 <\frac1{15}+\frac{2025p^3}{2^p-45p}<\frac16.
\]
The exponential fraction is less than \(1/10\) at \(p=29\); it decreases for all larger integers since the denominator more than doubles and \((p+1)^3<2p^3\). Likewise
\[
 k-(K-1)=w(T-B)+(p/J)(T-1/w)<\frac1{15}+\frac{45p^2}{2^p-1}<\frac1{10}.
\]
Positivity of both expressions is immediate.

Since \(K\) is even, an odd \(q\) is at least one integer off \(K\). The no-high-slope part of the lifted-ceiling theorem gives \(q-1\le2k\); the second spacing bound implies \(q\le2K-1\). For positive gap put \(\gamma=P L_q/M>1\). The target equality implies \(1>\gamma(1-S_q/q)\) because \(h_r>1\) and the sigma term is positive. Since \(S_q<L_q/C\), this gives
\[
 C<\frac{Pq}{(q-1)(M-\Delta q)}
   =\frac{(q_*-1)L_q}{q_*-q}<K\,\frac{p+2}{p+1}<pB.
\]
For negative gap, the lifted necessary inequality reduces to \(1<\gamma L_r\), so
\[
 r<\frac{q_*(q-1)}{q-q_*}.
\]
The right side decreases with \(q>q_*\) and increases with \(q_*\) at any fixed \(q\). Evaluate its upper bound at \(q=K+1\), \(q_*=K+1/6\) to get the strict inequality in the lemma. This keeps the mixed denominator spaced uniformly from zero without testing any prime near a moving rational equality.
