# K8 product closure with opposite-factor anchors, conditional certificates and row masking

**Setting.** Use the exact 145 rows and weights of [3709](https://github.com/blakestone-x/math/blob/38ea66486eb54253da9306b1ef836b5523b19f4b/Katz-Tao/balanced-stochastic-satellite-masks-3709/theorem.md) and the direct product \(G=A\times B\) of finite abelian groups. Let \(U=(Y,T)=(U_A,U_B)\), \(X=(S,W)\), \(P_a=S+\ell_a(U_A)\), and \(Q_a=W+\ell_a(U_B)\). The abstract row family consists of core forms of supports at most two (weights 1 for empty or singleton, 6/7 for pairs) and four unit forms per satellite edge; the nonempty forms have total weight 144, and each uses at most three data coordinates. Write \(\Gamma_G=\sum_a w_a H(P_a,Q_a)-4H(U)-H(S,W\mid U)\), with marginal surpluses \(\Gamma_A,\Gamma_B\) defined identically over the individual factors.

### 1. Exact conditional-certificate variant of [3719](https://github.com/blakestone-x/math/blob/72c917a959bacb0d0fc840ff08b55e7923dad84f/Katz-Tao/k8-direct-product-cross-layer-leakage-3719/theorem.md)

Let \(V'=(W,U_B)\). Let \(\overline{\Gamma}_{A|V'}\) be the conditional surplus for the pair \((S,U_A)\), averaged over \(V'\). Put \(E'=\sum_{a\ne0}w_a I(P_a;V'\mid Q_a)\ge0\). Then
\[
\Gamma_G=\Gamma_B+\overline{\Gamma}_{A|V'}+E'
 + I(S;U_B\mid W)-3I(U_A;W\mid U_B).
\]
Indeed \(Q_a\) is a function of \(V'\), and the entropy chain rule writes each joint row as \(H(Q_a)+H(P_a\mid V')+I(P_a;V'\mid Q_a)\). For the empty row the last term is exactly \(I(S;U_B\mid W)\). The mismatch in the data entropies is \(-4I(U_A;W\mid U_B)\); the mismatch in anchor entropies contributes \(+I(U_A;W\mid U_B)\), because
\[
H(W\mid U_B)+H(S\mid U_A,W,U_B)-H(S,W\mid U_A,U_B)
=I(W;U_A\mid U_B).
\]
Thus a certified \(B\) marginal and certified conditional \(A\) fibers compose whenever \(W\) is independent of \(U_A\) given \(U_B\). In contrast with 3719, no debit is charged for \(S\)'s information about \(U_A\); its dependence is handled within each \(A\) fiber. The orientation may be swapped.

### 2. Independence across oppositely wired blocks

Assume now that \((U_A,W)\) and \((U_B,S)\) are independent. This is a different condition: anchors may depend arbitrarily on the opposite data factor. Write \(L_B=\log|B|\). Then the original 145-weight K8 inequality holds if
\[
\sum_{a\ne0}w_a\bigl[L_B-H(\ell_a(U_B)\mid S)\bigr]
\ \le\ 4(36L_B-H(U_B))+I(S;U_B)+I(W;U_A).
\tag{1}
\]
In particular it holds whenever all measured nonempty \(B\) forms are Haar conditional on \(S\). No distributional restriction is imposed on \((U_A,W)\), and there is no independence hypothesis on coordinates within \(U_B\); the condition can be used with nonuniform forms when the explicit entropy budget is large enough.

To prove (1), first note the constant-anchor inequality \(\sum w H(\ell_a(U_A))\ge4H(U_A)\): the core alone gives \(4H(Y_A)\) by the weighted core bound of [3699](https://github.com/blakestone-x/math/blob/dfe308fe08486d761475d4b2327d3a8ca2f0a0f2/Katz-Tao/single-uniform-vertex-k8-3699/theorem.md), while each satellite quartet conditioned on \(Y_A\) gives \(4H(T_{e,A}\mid Y_A)\). Since \(S\) is independent of \(U_A\), the total \(A\)-row entropy is at least \(H(S)+4H(U_A)\), retaining the empty test explicitly. For each nonempty row, \(P_a\) is determined by \((S,U_A,W)\) and so
\[
H(P_a,Q_a)\ge H(P_a)+H(Q_a\mid S,U_A,W)
            =H(P_a)+H(\ell_a(U_B)\mid S).
\]
The empty joint row has \(H(S,W)=H(S)+H(W)\). Also data entropies add, and \(H(S,W\mid U)=H(S\mid U_B)+H(W\mid U_A)\) by the opposed-block independence. Subtracting the original target proves the lower bound
\[
\Gamma_G\ge\sum_{a\ne0}w_a H(\ell_a(U_B)\mid S)-4H(U_B)+I(S;U_B)+I(W;U_A).
\]
Since 144 is the nonempty weight, this is precisely (1).

If all measured nonempty \(B\)-forms are Haar conditional on \(S\), the conclusion also follows from exact row independence: \(Q_a\) is Haar independent of \((S,U_A,W)\) and hence of \(P_a\); the empty columns \(S,W\) are independent too. Each marginal already satisfies the known independent-anchor bound, which proves exact product composition in this case.

### 3. Example with neither Haar data nor own-factor anchor locality

Let \(A=B=\mathbb F_2\), and let \(U_A,U_B\) be independent biased-parity laws: on either side choose the parity bit with probability \(1/3\) of one, then take a uniform word on that parity coset in \(\mathbb F_2^{36}\). Set \(S\) equal to the parity of \(U_B\), and \(W\) equal to the first vertex bit of \(U_A\). Both data blocks are non-Haar, \(S,W\) encode the opposite data factors, and \(W\) is fair. Every tested nonempty functional uses one to three coordinates, so is linearly independent of the parity functional; consequently its image from each parity coset is uniform. This proves (1), and both \(P_a,Q_a\) are uniform and independent in every nonempty row. With \(h=H_2(1/3)\), the total joint row entropy is \(2\cdot144+(h+1)\); since the anchors are jointly deterministic given all data, the RHS is \(4(70+2h)=280+8h\). Thus the exact joint surplus is \(9-7h\).

Both orientations of the simple 3719 quick criterion fail here. The two factor surpluses both equal \(4(1-h)\). For the \(B\)-based orientation the credit is \(h\) and debit is 3, so \(4-3h<3\). For the \(A\)-based orientation the credit is 1 and debit is \(3h\), so \(5-4h<3h\) since \(h>5/7\). This compares to the simple tests, not to the full 3719 row-information identity or any other sufficient theorem.

Prior context: [3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md) supplies conditional pair and uniform affine methods. [Pohoata–Zakharov](https://arxiv.org/abs/2411.13395) gives arithmetic Kakeya context. The formulas here concern direct products and the original weights; no priority, nonsplit tensorization, or unrestricted K8 claim.