# The first Franel digit when the multiplier is divisible by the prime

Let \(p\) be an odd prime, \(q\ge1\), \(P=p^q\), and let the positive
multiplier \(a\) have \(h=v_p(a)\ge1\). Write \(a_0=a/p^h\), and
let \(0\le b<a\). Divide child and parent entries of the aligned block
by their common top binomial \(\binom{a-1}{b}\) before forming the odd
interpolants. Let \(D_b(z)\) be child minus parent multiplied by
\(R_q^z\), where \(R_q=2^{a(P-P/p)}\). These are the normalized block
residuals from the [arbitrary-multiplier proof](arbitrary-multiplier.md)
and its [prime-three analogue](prime-three.md).

For \(p\ge5\), put \(C=B_{p-3}/12\). The full first omitted digit is
\[
 \frac{D_b(z)}{p^{3q+h}}
 \equiv 7a_0C(b^2+b+1/2)z \pmod{p\mathbb Z_p\langle z\rangle}.
\]
For \(p=3\) it is
\[
 \frac{D_b(z)}{3^{3q+h-1}}
 \equiv a_0(b^2+b+2)z \pmod{3\mathbb Z_3\langle z\rangle}.
\]
In particular every such block is sharp at three; every such
block gains another digit at seven. For \(p\ge5\), \(p\ne7\),
with \(C\ne0\), the first digit vanishes exactly when
\((2b+1)^2=-1\bmod p\). Thus all blocks are sharp at primes
\(3\bmod4\) in this range, while at primes \(1\bmod4\) exactly two
residue classes of block indices gain a digit. At a Wolstenholme
prime the displayed first digit vanishes for all blocks.
These statements refer to the chosen aligned blocks, not to
the sum regrouped at a coarser depth.

## Why only the linear part can survive

Use the scale induction of the cubic transfer with amplitude
\(N=aP\) and \(Q=v_p(N)=q+h\). Its signed discrepancy moment at
the top scale is
\[
 M_q\equiv N\mathcal S_{[bP,(b+1)P)}u\pmod{p^{2Q+q-\delta}},
 \qquad
 \delta=\begin{cases}0,&p\ge5,\\1,&p=3,\end{cases}
\]
where \(u(k)=-\sum_{t\le k,\ p\nmid t}t^{-1}-(1-1/p)\log\langle2\rangle\).
The quadratic coefficient is divisible by \(p^{2Q+q-\delta}\)
and all higher coefficients by \(p^{3Q-\delta}\).
Since \(Q\ge q+1\), these precisions are at least
\(Q+2q-\delta+1\). Thus the only term which can survive at
precision \(Q+2q-\delta\) is the displayed linear moment.
Replacing the residual normalized by \(R_q^{-z}\) with the
original residual does not change this leading digit:
\(R_q^z\equiv1\bmod p\mathbb Z_p\langle z\rangle\).

## Evaluating the aligned signed sum

Write \(F_j\) and \(E_j\) for the \(j\)-th reciprocal sums over the
units and even units in \(1,\ldots,P-1\). Write \(S_b=\mathcal S u\)
on the indicated block starting at \(bP\), with the initial sign plus.
Reflection gives \(F_1\equiv-PF_2/2\bmod pP^2\) and
\(F_2\equiv2E_2+2PE_3\bmod pP\) for \(p\ge5\). The \(b\) full
blocks have reciprocal sum
\(bF_1-PF_2 b(b-1)/2\bmod pP^2\), because the full cubic sum
vanishes mod \(p\). The terminal even offsets have reciprocal sum
\(E_1-bPE_2+b^2P^2E_3\bmod pP^2\).
The signed sum of prefixes is their sum, with a minus sign for \(u\).
Consequently
\[
 S_b-S_0\equiv PE_2(b^2+b)\pmod{pP^2}.
\]
At unit amplitude the [signed central quotient](sharpness-all-depths.md)
has leading log digit \(C\). The logarithm of its even unit factors gives
\(\log M(P)\equiv P S_0-P^2E_2/2-P^3E_3/3 \bmod pP^3\).
By the [arbitrary-block linear digit calculation](arbitrary-block-linear-digit.md),
\(E_2/P\equiv7C\) and \(E_3\equiv-3C\bmod p\).
It follows that \(S_0/P^2\equiv C+7C/2-C=7C/2\).
Combining with the shift relation and the amplitude factor proves
the \(p\ge5\) formula.

At \(p=3\) do the corresponding shift calculation modulo \(P^2\).
Reflection gives \(F_1\equiv-PE_2\bmod P^2\), \(F_2\equiv2E_2\bmod P\).
The shift identity is therefore again
\(S_b-S_0\equiv PE_2(b^2+b)\bmod P^2\). The
[prime-three digit calculation](prime-three-first-omitted-digit.md)
gives \(E_2\equiv P/3\bmod P\) and \(S_0/(P^2/3)\equiv2\bmod3\).
This proves the other formula. Neither root of \(b^2+b+2\) exists
modulo three, by evaluating its three residues. ∎

The companion checker constructs exact binomial rows, removes the
common binomial, and compares the literal alternating unit products
and three independent odd-power evaluations per block. It verifies
918 derivatives and 2,754 evaluations across \(p=3,5,7,11,13\).
