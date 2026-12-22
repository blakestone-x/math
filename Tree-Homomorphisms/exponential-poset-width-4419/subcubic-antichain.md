# Exponential tree-poset width for subcubic trees

Strengthening of [exponential width theorem](theorem.md), with the same full distance histogram and degree sequence.

## Proof

A slight variant gives the same exponential order within maximum degree three, still with identical degree sequence and full distance histogram. The lower exponent becomes log2/44 rather than log2/40.

Instead of identifying gadget roots with backbone vertices, attach each ten-vertex rooted gadget by one edge to its position on the backbone. This uses 11(L+1) vertices. Every interior backbone vertex has degree3, each gadget root has degree3 (original root degree2 plus connecting edge), other gadget vertices degree≤3. Pad to arbitrary n by a path of r=n−11(L+1) edges attached at far-right backbone endpoint L, where L=floor(n/11)−1 and 0≤r<11. The far-right endpoint then has degree at most3 and padding internals degree2. Choose variable positions i odd with 0≤i<L/2 (opposite parity to the identified-root construction), fixed elsewhere, and restrict to a common number of A's. All degree sequences and distance histograms agree by the same unrooted/depth argument.

The conditional contribution of a gadget at its backbone attachment is now \(T_W F_A\) or \(T_W F_B\), so its switch has even-part difference \(\epsilon(B_A-B_B)=\epsilon^4 d(\delta)+O(\epsilon^6)\) and odd-part difference \(\delta(B_A-B_B)=\epsilon^3\delta d(\delta)+O(\epsilon^5)\). Pairing with the outside rooted message, whose even component is 1+O(ε²) and odd component ε b_out+O(ε³), gives the complete leading change under single replacement
\[
 \epsilon^4 d(\delta)[1+\delta b_{O_i}(\delta)]+O(\epsilon^6).
\]
The outside first-order coefficient depends only on depths regardless of other choices. Telescoping at fixed weight h_i=η_i−η'_i, Σ h_i=0, cancels the constant1 and leaves ε⁴ coefficient \(\delta d(\delta)\sum_i h_i b_{O_i}(\delta)\). Each whole backbone site now has depth polynomial \(D'(z)=1+zD(z)\); hence \(b_{O_i}=D'(\delta)(2-\delta^i-\delta^{L-i})/(1-\delta)+\sum_{\ell=1}^{r}\delta^{L-i+\ell-1}\). As before the first nonzero power of the sum over i is the smallest index i0 with h_i0≠0, with coefficient −h_i0. Here i0 is odd, while δd(δ) begins with 4δ², so first nonzero coefficient power i0+2 is odd. The same sign flip proves pairwise incomparability.

There are k=L/4+O(1)=n/44+O(1) switch positions, and fixed-weight assignments number at least 2^k/(k+1). Thus even among n-vertex trees of maximum degree three with identical degree and distance data, width is exp(Θ(n)). This is a direct strengthening of the proved main theorem; Independent cold proof audit passed.
