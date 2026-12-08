# The exact binary Franel crossover

The proof below covers q ≥ 5. The [small-row appendix](small-rows.md) extends the formula to q = 3, 4 and gives the two constant valuations at q = 1, 2.

Set \(n=2^q-1\) with \(q\ge5\), and write \(r=1+2^m u\ge3\) with \(u\) odd. Let \(S_n(r)=\sum_{k=0}^n\binom nk^r\) and \(c=n-3q+3\). Then
\[
 v_2(S_n(r))=\begin{cases}
 3q+m-3,&m<c,\\
 n,&m>c,\\
 n+v_2(u-\alpha_q),&m=c,
 \end{cases}
\]
where \(\alpha_q\) is the unique odd 2-adic root of the normalized series below. In particular, at the crossover the valuation is strictly larger than \(n\).

## Proof

Write \(b_k=\binom nk\); each is odd. Set \(A=\sum_k b_k\log(b_k^2)\). The 2-adic logarithms have valuation at least three because odd squares are 1 modulo 8. Thus, for \(u\in\mathbb Z_2\),
\[
 \sum_k b_k\exp(2^{m-1}u\log(b_k^2))
     =2^n+2^{m-1}Au+\sum_{j\ge2}a_j u^j.
\]
Here \(v_2(a_j)\ge j(m+2)-v_2(j!)\ge j(m+1)+1\).
At positive odd integer \(u\) the left side is \(S_n(1+2^m u)\), by the logarithm and exponential identities on \(1+8\mathbb Z_2\).

Put \(m_0=3q-5\). For \(q\ge5\), \(2^{q-1}\ge4q-4=m_0+q+1\) and \(n>6q-8\); both inequalities hold at \(q=5\) and are preserved by incrementing \(q\). The preceding [binary valuation theorem](franel_binary_valuation.tex), at \(m=m_0\), gives valuation \(6q-8\). The constant term has valuation \(n>6q-8\), and all higher terms have valuation at least \(2m_0+3=6q-7\). Consequently \(v_2(A)=3q-2\).

For \(m\ge m_0\), the linear term for odd \(u\) has valuation \(3q+m-3\), which is strictly below \(2m+3\). When it is not equal to \(n\), the smaller of the constant and linear valuations determines the answer. For \(1\le m<m_0\), the preceding theorem already applies and its valuation is less than \(n\).

At \(m=c>m_0\), divide by \(2^n\). The normalized series is \(F(u)=1+\lambda u+2R(u)\), where \(\lambda\) is odd and \(R\) has integral coefficients tending to zero. Such \(R\) is 1-Lipschitz on \(\mathbb Z_2\). The map \(u\mapsto-\lambda^{-1}(1+2R(u))\) is a strict contraction, giving a unique root \(\alpha_q\), odd by reduction modulo two. For any \(u,v\in\mathbb Z_2\), \(v_2(F(u)-F(v))=v_2(u-v)\) because the linear contribution has strictly smaller valuation than the remainder. Taking \(v=\alpha_q\) gives the exact crossover formula.

## Exact checks

Run [the crossover checker](verify_crossover.js) with Node.js. It checks 144 modular cases across \(q=5,\ldots,10\), including both sides of the crossover and the crossover itself. At \(q=5\), \(c=19\), \(\alpha_5\equiv333\pmod{4096}\), and \(v_2(S_{31}(2^{19}+1))=33\).

This is a classical proof draft dependent on the preceding binary theorem; it is not a Lean formalization. The odd-prime portion of [Wiesner's question](https://mathoverflow.net/q/496222) is not addressed.
