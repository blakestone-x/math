# Perron smoothing along terminal chains in tree–path domination

**Theorem.** Let \(W\) be a finite nonnegative symmetric weighted host on a probability space with positive point masses \(\mu_i\). Suppose \(Tf=\rho f\) for the operator \(Tf(i)=\sum_jW_{ij}\mu_j f(j)\), with \(f>0\), \(\rho>0\), and \(\sum_i\mu_i f(i)^2=1\). Define
\[
 \pi_i=\mu_i f(i)^2,\quad K_{ij}=\frac{W_{ij}\mu_j f(j)}{\rho f(i)},
 \quad \psi=1/f,\quad a=\mathbb E_\pi\psi=\mathbb E_\mu f,\quad A=a^2.
\]
For any tree \(H\) with \(E\ge2\) edges, select pendant chains with distinct leaf ends, degree-two internal vertices, disjoint vertex sets except that their attachment vertices may coincide. Let their lengths be \(\ell_i\). Then
\[
 \log\frac{t(H,W)}{\rho^E}
 \ \ge -D+\sum_i J_{\ell_i},
 \qquad D=2\mathbb E_\pi\log f,\quad
 J_\ell=\mathbb E_\pi\log (K^\ell\psi)+\mathbb E_\pi\log f\ge0.\tag{1}
\]
Moreover, suppose \(h\ge1\) and \(\alpha a\le K^h\psi\le\beta a\) pointwise with \(0<\alpha\le1\le\beta\). For any source with two such chains of lengths at least \(h\), and any target path with \(m\ge h\) edges (either parity),
\[
 t(H,W)\ge \rho^E\alpha^2 A,\qquad
 t(P_{m+1},W)\le \rho^m\beta A.
\]
Consequently when \(\beta A<1\), domination holds for
\[
 E\ge m\frac{\log(\alpha^2 A)}{\log(\beta A)}.
\]
In particular \(E\ge 2m\) suffices when \(A\le\alpha^2/\beta^2\) and \(\beta A<1\). For \(h=1\) the source condition is automatic; the one-step entropy identity is prior. The genuinely different regime is smoothing at \(h\ge2\) despite a poor one-step leaf bound.

## Proof

The Perron chain is Markov and reversible under \(\pi\). Root the source in the nonempty tree remaining after removal of chain interiors and leaves (a single attachment is allowed); choose the root from \(\pi\), and sample children independently conditional on their parents using \(K\). Every vertex has marginal \(\pi\). Multiplication of the transition probabilities shows
\[
 t(H,W)=\rho^E\,\mathbb E\left[\prod_{v\in V(H)} f(X_v)^{\deg_H(v)-2}\right].
\]
Indeed the Markov density relative to product \(\mu\) is \(\rho^{-E}\prod_{uv\in E(H)}W_{X_uX_v}\prod_v f(X_v)^{2-\deg_H(v)}\), including the factor \(f(X_{\rm root})^2\) from the root. Original degrees are used. On each selected chain the only factor depending on removed vertices is the leaf factor \(\psi\). Conditional on the remaining vertices, the factors integrate independently to \(K^{\ell_i}\psi(X_{\rm attachment})\), including when attachments coincide. Jensen on the logarithm of the resulting positive product yields (1): the original exponent sum is \(-2\), and each integrated leaf removes one exponent \(-1\). Also \(\log K^\ell\psi\ge K^\ell\log\psi\) and stationarity give \(J_\ell\ge0\).

Pointwise bounds on \(K^h\psi\) persist for all larger powers because \(K\) is Markov. Select exactly two qualifying chains and use their two factors' lower bounds \(\alpha a\) before Jensen. The remaining powers of \(f\) have total exponent zero; Jensen and the stationary marginals give an expectation at least one. For an \(m\)-edge path only the endpoint factors remain, so its normalized density is exactly \(\mathbb E_\pi[\psi\,K^m\psi]\), at most \(\beta A\). Comparing powers gives the claimed thresholds. When \(\alpha=\beta=1\) and \(A=1\), \(f=1\) and both sides equal the same constant per edge, so this excluded logarithmic case is harmless.

## A two-step regime with no useful one-step Perron leaf estimate

Take \(0<r\le1/64\) and \(q\ge1\). On three types define
\[
 \pi=\big((1-r)/2,(1-r)/2,r\big),\quad
 K=\begin{pmatrix}
  1/2&1/2&0\\
  1/2&1/2-v&v\\
  0&1&0
 \end{pmatrix},
 \qquad v=\frac{2r}{1-r}.
\]
These are reversible. Put \(Z=1+(1-r)r^{2q}\) and \(x=r^q/\sqrt Z,\ z=r^{-1/2}/\sqrt Z\), set \(\psi=(x,x,z)\), \(\mu_i=\pi_i\psi_i^2,\ f_i=1/\psi_i\). Then \(\mu\) is a probability measure. The kernel \(W_{ij}=\rho f_iK_{ij}/(\mu_j f_j)\) is nonnegative symmetric by detailed balance, with positive Perron function \(f\); scale \(\rho>0\) so \(W_{ij}<1\). The host is irreducible. Here \(a=x+(z-x)r\) and \(A\le(9/8)^2 r\) since \(r^q\le r\).

For each state \(i\), write \(p_i=(K^2)_{i3}\). The ratios \(p_i/r\) equal \(1/(1-r), (1-2v)/(1-r), 2/(1-r)\), respectively. Since \(v\le2/63\), they lie in \([1/2,3]\), so \(K^2\psi(i)=x+(z-x)p_i\) lies in \([a/2,3a]\). The criterion applies with \(\alpha=1/2,\beta=3\); \(A\le81/4096<1/36\). Two chains of length at least two suffice for \(E\ge2m\) for every \(m\ge2\). The threshold factor from the logarithms is \(1+O(1/\log(1/r))\) as \(r\downarrow0\).

This comparison need not follow from the one-step Perron leaf entropy. In fact \(K\psi=(x,x+v(z-x),x)\), whose first term divided by \(a\) goes to zero as \(r^{q-1/2}(1+o(1))\). For fixed \(q\) and \(r\downarrow0\),
\[
 D=(2q+o(1))\log(1/r),\qquad
 J_1=(q/2-1/4+o(1))\log(1/r).
\]
For \(m\ge2\) the exact path's normalized deficit \(-\log\mathbb E_\pi[\psi K^m\psi]=\log(1/r)+O(1)\), uniformly in \(m\) by the two-sided pointwise bounds on \(K^2\psi/a\). Thus the plain stationary Perron theorem's threshold factor tends to \(2q\), and for three-leaf trees the one-step Perron leaf Jensen bound's factor tends to \(q/2+3/4\). These refer to fixed Perron-chain certificates, not optimizing across all alternative stationary transition laws. The two-step result for three-leaf spiders with arms at least two has a factor tending to one even as the fixed one-step factor can be made arbitrarily large by choosing \(q\). The example with \(r=1/100,q=2\) meets all explicit bounds.

It is not a totally ordered cone-preserving example. Degrees are \(d_i=\rho f_iK\psi(i)\), so \(d_2>d_1>d_3\), which forces the unique order of these types because \(T1\) must be increasing. The upper-tail indicator of state 2 would then require \(W_{22}\ge W_{12}\), but since \(f_1=f_2\) we have \(W_{22}<W_{12}\) from \(K_{22}<K_{12}\).

**Exact simple-host realization.** For \(r=1/100\), integer \(q\ge1\), and sufficiently small rational \(\rho\), both the \(\mu_i\) and \(W_{ij}\) are rational and \(W_{ij}<1\). Choose a large common multiple \(N\) so \(n_i=N\mu_i\) are integers and \(c_{ij}=N\mu_jW_{ij}\) are integers, with even \(c_{ii}<n_i\). Inside blocks 1 and 2 use the regular circulants with offsets \(\pm1,\ldots,\pm c_{ii}/2\) (and no edges inside block 3). Between any distinct blocks use a simple biregular graph of left degree \(c_{ij}\) and right degree \(c_{ji}\). One construction assigns successive rows of block \(i\) consecutive \(c_{ij}\)-element cyclic intervals of block \(j\), with starts incrementing by \(c_{ij}\); every right vertex has equal load since \(n_i c_{ij}=n_jc_{ji}\). The graph is connected for large \(N\): blocks 1 and 2 are internally connected and joined, and each block-3 vertex has a neighbor in block 2. These quotas make the three-block quotient exact for every tree, by the rooted-tree recursion, including all Perron-chain and path comparisons above. Any order-preserving criterion using vertex degrees must put the entire block 2 at the top; its indicator violates monotonicity on a comparison between block 1 and block 2. This uses exact realization, not an asymptotic graphon claim.

## Prior art and scope

Csikvári and Lin's [Graph homomorphisms between trees, Theorem 3.1 and Remark 3.2](https://arxiv.org/html/1307.6721#S3.SS1) already give the one-step leaf entropy gain: sample the leaves from their original uniform-neighbor law rather than the stationary chain. With the Perron law this is exactly (1) when selecting all unit terminal edges for an unweighted graph (see their Theorem 3.3 for the stationary Perron part). The two-step chain integration extends this argument, and the explicit example separates the Perron certificates. Do not claim the one-step bound, the rank-one application, or the harmonic-graph special case as new methods. Galvin, Marmorino, McMillon, Nir and Redlich [Hoffman–London graphs, Theorem 1.5 and Corollary 4.3](https://arxiv.org/html/2512.23828v1) give ordered-quotient sufficient conditions in finite graphs; the example explicitly fails this type of global tail-order hypothesis. This is distinct from disproving Hoffman–London membership or optimizing the older leaf entropy over all chains. Targeted search checked both sources and [the underlying tree domination conjecture](https://arxiv.org/abs/2305.16542). Internal proof only; no unrestricted linear threshold or external review claim.

### Optional near-harmonic form

The localization restriction can be removed by scaling the flattening error to the Perron deficit. If \(|K^h\psi/a-1|\le \eta(1-A)\), with \(0\le\eta<1\), the same two-chain hypothesis gives
\[
 E\ge \frac{1+2\eta}{1-\eta}m .
\]
Indeed \(\alpha=1-\eta+\eta A\ge A^\eta\) by concavity of the logarithm, and \(\beta=1+\eta(1-A)\le A^{-\eta}\) by \(\log(1+x)\le x\) and \(1-A\le-\log A\); then \(\alpha^2A\ge A^{1+2\eta}\) and \(\beta A\le A^{1-\eta}\). The case \(A=1\) is regular. Thus \(\eta\le1/4\) gives \(E\ge2m\) at every Perron localization.

For a numerical anchor at \(r=1/100,q=2,\rho=\mu_1\), the symmetric matrix is \(((1/2,1/2,0),(1/2,95/198,1/100000),(0,1/100000,0))\). The normalized first and second endpoint messages are approximately \((.0009990,2.01918,.0009990)\) and \((1.01009,.96932,2.01918)\), respectively. The proof uses the explicit rational guards, not rounding.

Independent internal audit checked the conditional chain integration, asymptotic separation, uniform constants and exact simple-graph realization.
