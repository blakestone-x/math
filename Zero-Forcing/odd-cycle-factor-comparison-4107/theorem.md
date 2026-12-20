# Zero-forcing comparison with odd cycles in a spanning factor

**The results.** A computable signed-cycle criterion gives the ordinary and rooted Boyer bounds through a third of the ranks; it closes every rank on a bridged cubic graph having a spanning 2-factor with exactly two odd cycles. A separate scale-sensitive criterion closes every rank for arbitrary hosts of cubic factors with suitable odd cycles, with no bridge assumption. A simple extra family with one odd component uses the even-cycle merger directly.

Let \(B_{n,k}=\binom{n-k}{k}\), the failed-set count of the endpoint-suppressed path. The ordinary path target is smaller. Independent sets in any spanning disjoint union of cycles have two white factor neighbors at every blue vertex. They already stall in any supergraph, with or without a suppressed actor.

Use the [4101 Lucas recurrence](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/spanning-even-two-factor-4101/theorem.md): \(c_j=\lambda_+^j+\lambda_-^j\), with \(c_0=2,c_1=1,c_2=1+2x\), and \(c_j\) the cycle independent-set polynomial for \(j\ge3\). All its coefficients are nonnegative. Here \(\lambda_+\lambda_-=-x\). The product of any number of even cycle polynomials coefficientwise dominates the single \(c_d\) of their total length \(d\); if there are no even cycles omit this factor, rather than insert \(c_0\). Let \(l_1,\ldots,l_L\) be the odd cycle lengths and, if present, the one merged even length. In a cubic graph the order \(n=\sum l_i\) is even. Assume at least one odd cycle exists (otherwise 4101 applies).

In the expansion of \(\prod_i c_{l_i}\), pair each subset \(I\) of indices with its complement. Each pair contributes
\[
 (-x)^s c_{n-2s},\qquad s=\min\bigl(\sum_{i\in I}l_i,\sum_{i\notin I}l_i\bigr).
\]
This follows by extracting \((\lambda_+\lambda_-)^s\). The empty/full pair contributes \(c_n\), and negative pairs are precisely those with odd \(s\). A tie at \(s=n/2\) contributes \((-x)^s c_0\), with its correct factor 2.

For \(1\le k<n/2\), put \(q=k/(n-k)\). The coefficient gap between \(c_n\) and \(B_{n,k}\) is exactly \(q B_{n,k}\). A negative term of shift \(s\) contributes nothing unless \(s\le k\). For \(s\le k<n/2\), its coefficient divided by \(B_{n,k}\) is
\[
 \frac{n-2s}{n-k-s}\frac{(k)_s}{(n-k)_s}.
\]
Here \((u)_j\) denotes the falling factorial, and the cycle coefficient formula also holds at index 2 with the Lucas convention. For \(k\le n/3\) this ratio is at most \((3/2)q^s\), because \( (n-2s)/(n-k-s)\le n/(n-k)\le3/2\) and \((k)_s/(n-k)_s\le q^s\). In particular, independent factor seeds suffice through \(\lfloor n/3\rfloor\) if
\[
 \frac32\sum_{\text{negative pairs}}2^{1-s}\le1. \tag{A}
\]
A simple guaranteed case is that the smallest odd cycle has length at least \(L\): complement preserves subset parity (since \(n\) is even), there are exactly \(2^{L-2}\) negative pairs, and each negative shift is at least the smallest odd length. For exactly two odd cycles, even components or no even components, \(L\le3\), so (A) always holds. A less crude check uses all odd-sum subsets weighted by \(2^{-\sum_{i\in I}l_i}\) to upper bound the negative-pair sum: take the smaller-weight subset of the pair in the sense of total length, and use either one on a tie. It is enough that three times the sum over all odd-sum subsets of \(2^{-\sum_{i\in I}l_i}\) is at most 1. This upper bound is explicitly a product difference, and allows odd counts substantially larger than the simple length≥\(L\) condition.

If the cubic graph has a bridge, the [4051 cut-fort argument](https://github.com/blakestone-x/math/blob/main/Zero-Forcing/rooted-bridge-interface-4051/theorem.md) on its smaller side of order \(m\le n/2\) gives a fort \(W\) of size at most \(\lfloor m/2\rfloor+1\) avoiding the interface. All seeds avoiding it fail, so for each \(k\ge\lfloor m/2\rfloor+1\), there are at least \(\binom{n-|W|}{k}\ge B_{n,k}\) failures. The two ranges meet since \(\lfloor n/3\rfloor\ge\lfloor n/4\rfloor\). Thus every bridged cubic graph with a spanning two-odd-cycle factor is ordinary and rooted path-extremal, and the same holds under (A) for more odd cycles. No existence of the indicated factor in an arbitrary bridged cubic graph is assumed. For hosts with extra edges, the low band is automatic but the bridge fort may fail unless separately preserved: vertices outside its bridge side initially see zero white vertices, which may become one.

There is a second criterion requiring no bridge, valid for arbitrary hosts of a spanning cubic factor. Set \(n=2N\). Evaluate the same negative coefficient divided by the margin \(q B_{n,k}\):
\[
 \frac{2N-2s}{2N-k-s}\frac{(k-1)_{s-1}}{(2N-k-1)_{s-1}},
\]
zero for \(k<s\) and nondecreasing until \(k=N-1\), as each factor increases. Its value at \(N-1\) is exactly \(2(N-s)^2/[N(N-1)]\) if \(s<N\), by cancellation, and zero if \(s=N\). Thus if
\[
 2\sum_{\text{negative pairs}}(N-s)^2 \le N(N-1), \tag{B}
\]
all \(k<N\) pass. At \(k=N\), take the smaller side \(W\) of any maximum cut of the spanning cubic factor (its size is at most \(N\)); every outside vertex has at least two white factor neighbors, since otherwise moving across improves the cut. Thus at least one \(N\)-set fails in every host, matching \(B_{2N,N}=1\). Ranks \(k>N\) are trivial for both comparisons. In particular, a spanning cubic factor whose 2-factor consists precisely of two odd cycles of lengths \(a\le b\) passes every rank when \(2(N-a)^2\le N(N-1)\). No requirement of traceability or a bridge is involved. With an even total \(d>0\), two odd cycles of lengths \(a\le b\) have negative shifts \(a,\ a+\min(b-a,d)\), counted with multiplicity and including the equal-shift \(a=b\) situation. With \(d=0\) there is only one negative shift \(a\). These follow directly by listing complement pairs, not by replacing an absent even block with \(c_0\).

## A single odd component in a general host

If a spanning cycle factor has a single odd component, start with that component and merge even components in increasing order of length. It suffices that at every step the next even length is at most the accumulated odd length. The smaller argument in the two-cycle Lucas merger is then even, so the correction is always nonnegative. Independent factor seeds dominate \(c_n\) and give every ordinary and rooted rank in any host, without a cubic assumption. In particular an odd cycle at least as long as every even cycle suffices. Without any size hypothesis, independent seeds alone need not suffice: the union of \(C_3\) and \(C_{10}\) has six independent 6-sets, below the rooted target seven.

Independent internal reconstruction checked each signed complement pair, the exact normalized endpoint ratio, and the bridge/host distinction. The supplementary integer replay checks the algebraic criterion against actual factor polynomials on a range of lengths; it is not a graph census or proof dependency. Run node check.cjs.

Prior check: [Boyer et al.](https://arxiv.org/abs/1801.08910) is the primary conjecture source; [Menon–Singh](https://arxiv.org/abs/2405.01423) addresses other path-extremal classes; [German](https://arxiv.org/abs/2605.10836) covers distance-hereditary structure. [Henning–Davila](https://arxiv.org/abs/1708.05041) treats minimum forcing counts for certain claw-free cubic graphs, not this coefficientwise criterion. Prior repo 4101 is the even Lucas transfer; 4051 is the cut fort and earlier available low band. Search for the odd spanning cycle-factor coefficient comparison did not find a match, not a priority assertion. No full cubic conjecture asserted.