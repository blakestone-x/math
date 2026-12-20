# Boyer comparisons from one path and even cycles

Let a finite simple graph have a spanning subgraph consisting of one path of order \(h\ge2\) and any number of disjoint even cycles. The ordinary Boyer inequalities hold at every rank if \(h\) is odd or every cycle has length at most \(h\). If a terminal of the spanning-factor path is suppressed, the endpoint-rooted comparison holds at every rank if \(h\) is even or every cycle has length at most \(h+1\). Host edges outside the factor may be arbitrary. In particular if the path is at least as long as every cycle, both conclusions hold (the rooted conclusion is for its terminals, not arbitrary internal actors).

There is also a separate condition for arbitrary hosts of order at least two: if deleting the suppressed root leaves a nonempty spanning even-cycle factor, the rooted comparison holds for that root, regardless of its incident edges.

## A path/cycle transfer identity

Write \(P_j(x)\) for the independent-set polynomial of a j-vertex path, with \(P_{-2}=0\), \(P_{-1}=P_0=1\), and \(P_j=P_{j-1}+xP_{j-2}\) for \(j\ge1\). Let \(\lambda_\pm\) solve \(\lambda^2-\lambda-x=0\). The standard path recurrence gives \(P_j=(\lambda_+^{j+2}-\lambda_-^{j+2})/(\lambda_+-\lambda_-)\) for \(j\ge-2\). For \(a\ge3\), write \(C_a=\lambda_+^a+\lambda_-^a\) for the cycle independent-set polynomial. Then for \(r\ge0\),
\[
P_r C_a-P_{r+a}=
\begin{cases}
(-x)^a P_{r-a},&r+2\ge a,\\
-(-x)^{r+2}P_{a-r-4},&r+2<a.
\end{cases}
\]
Here the exponents arise by factoring \(\lambda_+\lambda_-=-x\) from the two cross terms in the product. The boundary \(r+2=a\) gives zero using \(P_{-2}=0\); the boundary \(a=r+3\) uses \(P_{-1}=1\). If \(a\) is even, this difference is coefficientwise nonnegative whenever either \(r+2\ge a\) or \(r+2\) is odd. Under either hypothesis for the initial \(r\) and every cycle, sequentially absorb the even cycles into the path polynomial: the growing path argument increases by even numbers, keeping any odd parity and preserving length inequalities. In the even-r case one may more generally choose an order a₁,a₂,… of the cycles in which aᵢ≤r+2+a₁+⋯+aᵢ₋₁ at each step. Testing ascending order suffices for this criterion, since swapping an adjacent inverted pair in a feasible order preserves feasibility.

## Failed seeds

For the ordinary game, make both path terminals white, and select arbitrary independent vertex sets on the path interior and in each cycle of the spanning factor. Every blue vertex has two distinct white neighbors already in that factor; extra host edges cannot produce an eligible first actor. Thus the failed polynomial dominates \(P_{h-2}\prod_a C_a\), which under the stated guards dominates \(P_{n-2}\). The latter is exactly the ordinary path's failed-set polynomial (no endpoint blue and no adjacent blue vertices).

If the suppressed root is a path terminal, make only the other terminal white and use independent sets on the rest of the path and on the cycles. The root, if blue, cannot act; all other blue vertices still have two white factor neighbors. The identical argument now starts with \(r=h-1\), so the stated rooted guards give \(P_{h-1}\prod_a C_a \succeq P_{n-1}\), the endpoint-suppressed path's exact failed polynomial. For the case of an even factor on the root-deleted graph, independently allow the root to be either blue or white; every other blue vertex has two white neighbors from the factor. By the previous even-cycle merger 4101, the failed polynomial dominates \((1+x)C_{n-1}\), which dominates \(P_{n-1}\) coefficientwise: \(C_{n-1}\succeq P_{n-2}\) by omitting one vertex, and \((1+x)P_{n-2}\succeq P_{n-2}+xP_{n-3}=P_{n-1}\).

## Literature and exact scope

[Boyer et al.](https://arxiv.org/abs/1801.08910) prove the ordinary spanning-path case and give path/cycle counts; [Curtis et al.](https://arxiv.org/abs/2208.12899) and [German](https://arxiv.org/abs/2605.10836v2) study other classes. Repository [4101](../spanning-even-two-factor-4101/theorem.md) already contains the all-cycle even factor theorem and its two-disjoint-perfect-matching and cubic edge-coloring corollaries, which are not claimed here as new. [4107](../odd-cycle-factor-comparison-4107/theorem.md) treats odd cycles in spanning cycle factors. The distinct step here is the mixed path/cycle identity and the differing ordinary/rooted parity guards. Targeted repository and primary-source searches did not locate the mixed result. No general path-extremal solution or external review is claimed.

**Verification.** An independent internal audit reconstructed the two-root transfer and the two stalled-set counts. Optional exact replay checked 6,318 polynomial identities for 0≤r≤80, 3≤a≤80; it is not a proof dependency. No external peer review.
