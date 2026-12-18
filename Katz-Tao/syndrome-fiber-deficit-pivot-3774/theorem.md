# Nonbinary K8 deficit bounds via omitted pivots on syndrome fibers

Let \(p\) be prime, \(n\ge7\), \(m=\binom n2\), \(N=n+m\), and \(\ell=\log p\). Use the [K8 row convention and cube inequality](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md): inputs \(A=(Y,T)\in\mathbb F_p^n\times\mathbb F_p^m\); arbitrary jointly distributed anchor \(X\in\mathbb F_p\); rows \(R_i=X+\lambda_i(A)\). Core directions \(0,Y_i,Y_i+Y_j\) have weights \(1,1,6/(n-1)\), respectively. Every edge \(e\) has four unit-weight satellite directions \(T_e+\sum_{j\in F}Y_j\) for \(F\subseteq e\). Total weight is \(4N+1\). Write \(D_X=\ell-H(X\mid A)\) and \(D=\sum_iw_i(\ell-H(R_i))\).

Let \(S=B T+C Y\), where \(B\) has rank \(r\) and \(r\) rows, and assume that conditional on each positive-probability value of \(S\), \(A\) is uniform on the entire affine fiber. The distribution of \(S\) is arbitrary. Then \(D_A=N\ell-H(A)=r\ell-H(S)\), and the entropy target is equivalent to \(D\le D_X+4D_A\).

## Exact coefficient one for low-dimensional conditional anchors

On each fiber let \(E=\ker[C\ B]\), translate the fiber to \(E\), and suppose the conditional anchor law depends on a linear quotient with dual image \(U_s\subseteq E^*\). Let \(J_s\) be the satellite edges with a measured direction whose restriction to \(E\) lies in \(U_s\). If the columns of \(B\) outside \(J_s\) have rank \(r\) on every such fiber, then \(D\le D_X\).

In fact on that fiber, any row outside \(U_s\) is uniform: condition on the quotient, use uniformity on a coset of \(U_s^\perp\), and use conditional independence of the anchor from that residual uniform variable. Pick a column basis \(P\) outside \(J_s\). On the fiber \(Y,T_{P^c}\) are independent uniform coordinates, since \(T_P\) is recovered uniquely. All possibly nonuniform satellite rows avoid \(P\); together with the core they have distinct binary directions in those free coordinates, and all weights are at most one. The full-uniform cube inequality bounds their deficit by \(\ell-H(X\mid A,S=s)\); the omitted rows have zero deficit there. Average and use \(H(R_i)\ge H(R_i\mid S)\).

If \(r>0\) and the row space of \(B\) has minimum nonzero Hamming weight \(d\ge2\), then the basis condition holds whenever the image of \(U_s\) restricted to \(\{0\}\times\ker B\) has dimension at most \(d-2\). Otherwise some nonzero row-space vector of \(B\) is supported on \(J_s\), because the complementary columns fail to span. Take an inclusion-minimal such support; its coordinate vectors modulo \(\operatorname{row}(B)\) form a circuit, of cardinality at least \(d\) and rank at least \(d-1\). On the other hand all those coordinate vectors are restrictions of satellite directions from \(U_s\), with span of dimension at most \(d-2\). This is impossible. For \(r=0\) the unrestricted anchor already follows by full uniformity. In the dense \(n=8\) sum syndrome with nonzero coefficients at all 28 edges, the sufficient satellite quotient dimension is 26, at every prime. This is sufficient, not claimed necessary.

## Arbitrary anchors and randomized bases

For any pivot basis \(P\) of \(B\), omit its \(r\) satellite groups. On each fiber the remaining rows have distinct binary directions in \(Y,T_{P^c}\), so their deficit is at most \(D_X\) after averaging and discarding the syndrome. Under a distribution over pivot bases with individual omission probabilities at most \(\rho<1\), let \(C_0\) be any sum of deficits of rows guaranteed to be retained (for example the core). Averaging gives
\[
 (1-\rho)D+\rho C_0\le D_X.
\]
Consequently \(4(1-\rho)D_A\ge\rho(D_X-C_0)\) suffices for the entropy target. For a rank-one dense syndrome on \(b\ge2\) nonzero columns, choose the one pivot uniformly: \(\rho=1/b\), so the deficit coefficient is \(b/(b-1)\), with the additional subtraction \(C_0/(b-1)\). In the 28-column case \(D_A\ge D_X/108\) suffices by this certificate alone (or \(D_A\ge (D_X-C_0)/108\) if the retained deficit is known).

The optimal uniform omission budget is
\[
 \rho_*=\max_{\varnothing\ne J\subseteq[m]}
 \frac{r-\operatorname{rank}(B_{J^c})}{|J|}.
\]
Every basis uses at least \(r-\operatorname{rank}(B_{J^c})\) columns from \(J\), proving necessity. For sufficiency, by finite minimax the optimum is the maximum, over nonnegative column weights summing to one, of the minimum basis weight. A basis obtained by choosing independent columns greedily in increasing weight contains a maximal independent set from each strict sublevel set of weights (except at irrelevant threshold ties). With threshold \(t\), it has exactly \(r-\operatorname{rank}(B_{\{i:a_i<t\}})\) columns of weight at least \(t\), bounded by \(\rho_*|\{i:a_i\ge t\}|\). Integrate over \(t>0\); the latter expression integrates to \(\rho_*\sum a_i=\rho_*\). This proves the claimed uniform budget, not sharpness of the entropy coefficient.

If the minimum nonzero row-space weight is \(d\ge2\), for each \(J\) with \(u=r-\operatorname{rank}(B_{J^c})>0\), puncturing \(d-1\) coordinates is injective on the \(u\)-dimensional subspace supported on \(J\). Hence \(|J|\ge u+d-1\) and \(\rho_*\le r/(r+d-1)\). It suffices that \(D_A\ge r(D_X-C_0)/(4(d-1))\).

For a deterministic syndrome no anchor restriction or distance assumption is needed for the entropy target: retain one pivot-free subfamily of total weight \(4N+1-4r\) to get entropy sum at least \(4(N-r)\ell+H(X\mid A)=4H(A)+H(X\mid A)\), then add the omitted nonnegative entropies. This applies even to mixed \(Y,T\) constraints. For example, a single constraint with both \(B\ne0\) and \(C\ne0\) has \(H(T)=m\ell\) and \(H(Y\mid T)=(n-1)\ell\), so for \(n=8\) it lies outside the sufficient ratio of the original-coordinate trie theorem in 3690.

## Scope and verification

When \(C=0\), \(Y\) is uniform independent of \(T\). The trie result in 3690 already proves the original entropy target there for arbitrary \(T\); the new content in this product regime is the stronger deficit estimate against the full-uniform baseline. The mixed setting above uses full uniformity conditional on a syndrome, not unrestricted dependence. For small-prime dense sums covered by the compatible basis in 3690, that prior exact coefficient already holds even for arbitrary anchors. General context: [Pohoata–Zakharov, *Generalized Arithmetic Kakeya*](https://arxiv.org/abs/2411.13395). No priority claim or external submission.

Internally audited by reconstructing the fiber pivot, the possible nonuniform rows, and the row-space circuit from first principles, and separately averaging pivot-free subfamilies. No numerical or computational assumption; the threshold characterization uses only finite minimax and greedy basis selection. No claim of full K8 resolution or formal verification.
