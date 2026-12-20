# The lopsided Boyer criterion with unmatched vertices

**Theorem.** Let \(G\) have \(n>0\) vertices, and let \(M\) be any matching leaving \(d\) graph vertices unmatched. In ordinary zero forcing assume all vertices have degree at least five; with one suppressed actor assume this only for the other vertices. Form two-element blocks from the edges of \(M\), pairing unmatched vertices arbitrarily, with one formal dummy added to make their count even if \(n\) is odd. Form the following pattern list.

- At a matched eligible actor use the [four-nonmate-neighbor pattern](theorem.md): there is no pattern if the four selected neighbors contain both ends of a block, and otherwise the pattern is the actor and those four neighbors.
- At each unmatched eligible actor choose any five graph neighbors. For each four-subset of these, make a pattern of the actor and those four, discarding the pattern if it asks for both endpoints of the same block.

A pattern requests each of its five vertices as the blue endpoint of its block. Join two patterns if they request opposite endpoints of a common block. Suppose the resulting graph has maximum degree at most 11. If \(n\) is even and \(d\le 5n/12\), or if \(n\) is odd and \(d\le 3n/40\), all ordinary (respectively endpoint-rooted) Boyer coefficients hold. This does not assert these local pattern hypotheses for general near-perfect matchings.

## Lopsided comparison

Choose independently one endpoint per block, uniformly blue, and discard the formal dummy. On the event of avoiding every pattern, each blue eligible actor has at least two white neighbors. This was shown in the matched case in the [perfect-matching criterion](theorem.md), and the proof only uses that the actor's mate is a graph neighbor; other blocks need not be graph edges. In the unmatched case, if at most one of the five designated neighbors is white, then four of them and the blue actor make one of the listed patterns. That pattern cannot be one of the discarded infeasible assignments. Each subset of the resulting transversal stalls too.

All retained events have probability \(1/32\) on five independent bits. The lopsided dependency by opposite requests works exactly as before, and there are at most \(n+4d\) patterns. Consequently the avoiding probability is at least \((23/25)^{n+4d}\). Every fixed \(k\)-set has unconditional probability at most \(2^{-k}\) of being in the blue set. Its size is at least \(\lfloor n/2\rfloor\), so the failed-seed count satisfies
\[
 F_k\ \ge\ (23/25)^{n+4d}2^k\binom{\lfloor n/2\rfloor}{k}.
\]
Use [4155](../uniform-degree-five-468-band-4155/theorem.md) through \(k\le .468n\). For larger \(k\le\lfloor n/2\rfloor\), the stronger rooted benchmark is \(\binom{n-k}{k}\); above \(\lfloor n/2\rfloor\) it is zero.

**Even order.** In fact any construction with the same \(2^{-k}\) containment bound, half-order blue set, and avoidance probability at least \((4/5)^n\) suffices in this high band. Write \(r=k/n\) and \(u=i/k\). Here the factor at index \(i\) in
\[
 \frac{2^k\binom{n/2}{k}}{\binom{n-k}{k}}
 =\prod_{i=0}^{k-1}\frac{1-2ur}{1-(1+u)r}
\]
is nondecreasing in \(r\) for \(u<1\). Replace \(r\) by \(117/250\). The logarithm of the new factor is decreasing in \(u\), so the sum on the \(k\)-point left grid is at least \(k\) times its integral, which is at least \(k\) times its eight-point right average. Let \(A\) and \(B\) be the numerator and denominator products of those eight factors, on scaling individual numerators and denominators by 2000:
\[
 A=\prod_{j=1}^8(2000-234j)=85646314096134522142720,\qquad
 B=\prod_{j=1}^8(2000-117(8+j))=1816285011062767974400.
\]
Thus the ratio is at least \((A/B)^{k/8}\ge (A/B)^{1173n/4000}\). The exact inequality \(4^{2000}A^{117}>5^{2000}B^{117}\) proves the transfer at probability \((4/5)^n\). If \(d\le 5n/12\) the local-lemma probability is at least \((23/25)^{8n/3}>(4/5)^n\), since \((23/25)^8>(4/5)^3\). In particular a perfect-matching asymmetric local-lemma proof only needs the product of its avoidance weights to be at least \((4/5)^n\).

**Odd order.** Here \(d\ge1\), so \(d\le 3n/40\) gives \(n\ge21\). The corresponding product ratio has factors \((n-1-2i)/(n-k-i)\), all at least 1. For \(i<k/2\), writing \(x=i/n\), the factor is at least \((1-r-1/n)/(1-3r/2)>8/5\): the factor decreases in \(x\), and the resulting lower bound increases in \(r\) for \(n\ge21\); evaluate at \(r=117/250,n=21\). The number of such factors is \(\lceil k/2\rceil>7n/30\). Also \(n+4d\le39n/30\), and the exact inequality \((23/25)^{39}(8/5)^7>1\) finishes the transfer.

## Nonvacuity without a perfect matching

Use the 40-vertex core-and-lobes example from [the perfect-matching packet](theorem.md). Add two disjoint copies of \(K_7\), each connected by one bridge to the **same** vertex of that core. The resulting graph is connected, with minimum degree five, and has no perfect matching: the two odd \(K_7\) pieces would each require their unique bridge in every perfect matching, but the bridges share a vertex.

Keep the original matching in the 40 vertices. In each \(K_7\) match six vertices and leave its remaining vertex unmatched, making these two unmatched vertices one artificial block. For an eligible matched vertex in \(K_7\), choose four neighbors containing an additional full pair. For an unmatched vertex, choose five of the six internally matched neighbors: they occupy only three blocks, and any four-subset includes an entire block, so contributes no feasible pattern. At the old vertices keep their old choices. Thus \(n=54,d=2\), the only patterns are the original five identical ones, and the lopsided criterion applies. The example does not assert failure of every prior sufficient condition.

This is a new sufficient condition for the [Boyer et al. conjecture](https://arxiv.org/abs/1801.08910), not a proof of the unrestricted minimum-five case. The [known matching-deficiency theorem](../irregular-degree-mix-4174/theorem.md) applies at the opposite end, when a maximum-matching deficiency proportional to \(n\) is already available. The advantage here is a local test even when the deficiency is zero or small.

The even and odd transfer, including the constants, passed independent internal audit. Run `node nonperfect-check.cjs` to replay the exact arithmetic guards. No external peer review is claimed.
