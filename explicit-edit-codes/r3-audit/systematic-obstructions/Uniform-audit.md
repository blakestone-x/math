# Audit of the alphabet-independent coefficient

Private internal review of the public file Explicit-Edit-Codes.tex in the 12 December snapshot, focusing on Theorem 1 and Corollary 2. I found no gap in their second-order arithmetic or in the witness-to-framing implications used there. This is a paper audit without external review or proof-assistant certification.

## Quantifiers and units

Fix \(t\ge2\) and \(C>0\). All logarithms below are binary unless a base is written. Put \(\lambda=\log q\), \(h=\lceil\log n\rceil\), \(T=h+b\lambda\). When \(q^b\le n^C\), \(T\le(1+C)h\). The local parameters give
\[
 L\lambda=3(2\lceil\log_q n\rceil+2b+3)\lambda
 \le 6h+(6b+15)\lambda\le 6h+21b\lambda.
\]
The ceiling on \(\log_q n\) is harmless even if \(q>n\). The width formula gives \(w=O_t(b\lambda+\log h)\). In particular \(\log(q+1)\le2\lambda\), \(\log T\le\log h+O(b\lambda)\) and \(R_*=1+6th=O_t(h)\). The implicit constant in this estimate need not depend on \(C\). Consequently \(r=O_t(T)\), \(a=O(T)\), \(W=O_t(T^2)\), \(S=raW=O_t(T^4)\), and \(M=O_t(T^4)\).

The short-tag collision count satisfies
\[
 \log B(j)=O_t(b\lambda+\log(j+2)+\log(b+1)).
\]
Since \(e=\lceil\log(q+1+MB(M))\rceil\), this yields \(e=O_t(b\lambda+\log h)\). The same inequality at \(j_0=\lceil A(b+\log_q h)\rceil\) gives \(\log B(j_0)=O_t(b\lambda+\log h+\log A)\). One fixed \(A=A(t)\) suffices for \(j_0\lambda\ge 2e+\log B(j_0)\), so \(j=O_t(b+\log_q h)\). Even with growing \(q\), the suffix search size \(q^j\le2^{O_t(T)}\) stays polynomial in \(nq^b\). Thus \(M+j=O_t(T^4)\) leaves \(N>L\) and the needed margins for sufficiently large \(n\) depending only on \(t,C\). The literal \(r\) gives \(M>2tb\), so every intermediate start fits in \(h\) bits. There is no circular dependence on the payload length.

The rank conversion loses constant **symbols**. Indeed
\[
 k_{\rm msg}=\left\lfloor\frac{S+\lfloor(N-1)\lambda\rfloor-1}{\lambda}\right\rfloor
 \ge N+S/\lambda-2-2/\lambda.
\]
Hence \(n-k_{\rm msg}\le r/\lambda+j+O(1)\). The conversion \(\log_q h\le\log_q(1+\log_q n)+(\log\lambda)/\lambda\) follows from \(h\le\lambda(1+\log_q n)\) and \(\lambda\ge1\). The additive bounded term is absorbed by \(b\ge1\). This proves the simultaneous form.

## Fixed-parameter coefficient

Only now fix \(q,t,b\) and send \(n\) to infinity. Write \(z=\log h\). The square in the width formula gives \(w=2z+O_{q,t,b}(1)\). The seed bound gives \(\log M\le4z+O_{q,t,b}(1)\), so \(e\le4(2t+1)z+O_{q,t,b}(1)\). If \(j>1\), minimality gives \((j-1)\lambda<2e+\log B(j-1)\le2e+\log B(j)\). The corresponding weak upper bound on \(j\lambda\) is immediate for \(j=1\). Since \(j=O_{q,t,b}(z)\), \(\log B(j)=O_{q,t,b}(\log(z+2))\). We therefore obtain
\[
 n-k_{\rm msg}\le(2t-1)\log_q n+
 [1024(t+1)+8(2t+1)]z/\lambda+O_{q,t,b}(\log(z+2)).
\]
The bracket is \(1040t+1032\), and \(z/\lambda=\log_q\log_q n+O_q(1)\). For each fixed \(q,t,b\), one further unit of \(\log_q\log_q n\) eventually absorbs the remainder. The stated \(1040t+1033\) is valid with a parameter-dependent threshold. This calculation gives no claim of a common threshold independent of \(q,b\) for that particular formula.

## Proof dependencies checked

* For one local change, removing the new letters or splitting at the deleted source gaps leaves at most three aligned slices of total length \(m-2b\ge3k\) in any comparison of the two windows. A length-\(k\) aligned slice fixes its source position. Prefix and suffix bounds then give both nonempty paths and keep shared internal vertices out of the bubble. The no-cancellation projection relies on the two edges of a bubble differing and on disjoint vertices across bubbles of one rule.
* The dependence stop uses a relation with at least two retained rules after duplicates are skipped. Each support component then sees at least two occurrences including the dependent row. The inequality \(t(|I|+1)\le(2t-1)|I|\) holds even at equality for \(t=2,|I|=2\). Disjointness of the **prior blocks** makes each nonzero contributing block responsible for a whole bubble of the new rule. Keeping all those blocks preserves earlier suppliers. For the size stop it is enough to keep blocks supplying the last rule's designated windows and extend by additional adjacent blocks until over threshold. At most \(6t\) prescribed blocks and the cap \(1+6th\) suffice.
* The first bubble within a support component must source all designated windows from the payload. Their overlap exceeds \(k\), so they align uniquely. The positive-to-negative transfer follows by removing the known part of the replacement, joining the common flanks, extending by at most \(b\) symbols, and restoring the old middle if needed. A recursive supplier gets its known segment from the current incomplete negative window. The strictly decreasing rule index prevents a cycle. At most one transfer and three fills per nonroot suffice, including recursive recoveries. All fields used in the literal description fit \(w\). The extra absolute \(h\)-bit component only occurs when \(R>h\), and the advertised budget \(512(t+1)wR\) dominates the instruction overhead.
* The Vandermonde map must preserve the **union** of supports, not just each row separately. The bound \(4t(L+b)R_*\) does so. The \(S-1\) inverse cut recovers exactly the previous conditioning tail. Integer signed prefix allocations may have excess capacity, so re-encoding is required for membership, as in the manuscript. Trimming at an initial insertion preserves a legal length-\(|V|\) insertion after the trim. Both the suffix and payload projection arguments therefore hold for records crossing field boundaries.

## R2 separation

The short-seed paper's construction with \(K=\lceil h/\lceil\log h\rceil\rceil\) has a different cap and seed length. The source's bit budget remains ample for its two-bit witness slack because the extra component contributes at most \(R\lceil\log h\rceil\) bits. At fixed \(q,t,b\), its \(\log M\le2z+O_{q,t,b}(1)\) would reduce the short-tag coefficient from \(8(2t+1)\) to \(4(2t+1)\) if the same framing is used. A direct application with the unchanged \(r\) gives \(1032t+1029\) after the same final absorption. This uses the main shrinking buffer, not an unproved combination of every faster or compact variant. The original public coefficient needs none of these changes.
