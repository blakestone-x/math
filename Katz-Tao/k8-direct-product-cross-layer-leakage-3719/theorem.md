# Direct-product K8 lift with explicit cross-layer information credits

**Theorem.** Use the exact row family and weights of 3709 on a finite abelian direct product \(G=A\times B\). Write data \(U=(Y,T)=(U_A,U_B)\) and anchor \(X=(S,W)\) with \(S\in A,W\in B\). For a row \(a\), let \(\ell_a\) be its linear form in the 36 data coordinates, so the row is \(R_a=X+\ell_a(U)\). Its \(A,B\) components are \(P_a=S+\ell_a(U_A)\) and \(Q_a=W+\ell_a(U_B)\). There are 145 total weights. Core weights are one on the empty row and singleton rows and \(6/7\) on pairs; each satellite edge has four unit rows. Define surplus
\[
\Gamma_G=\sum_a w_a H(R_a)-4H(U)-H(X\mid U)
\]
and let \(\Gamma_B\) be the same expression for the \(B\)-marginal. Then
\[
\Gamma_G\ \ge\ \Gamma_B+I(S;U_B\mid W)
 -3 I(U_A;S,W\mid U_B).
\]
In particular any kernel-factor distribution already satisfying the full 145-weight K8 bound lifts whenever \(U_A\) is conditionally independent of \((S,W)\) given \(U_B\), or more generally when \(3I(U_A;S,W\mid U_B)\le \Gamma_B+I(S;U_B\mid W)\). No restriction on the joint data law \((U_A,U_B)\), and the anchor's \(A\)-part may encode arbitrary \(B\) data. The statement is for a direct product, not a nonsplit group extension. It does not settle unrestricted K8.

## Universal constant-anchor input

For any finite group factor here and any data law, even after conditioning on an arbitrary auxiliary variable,
\[
\sum_a w_a H(\ell_a(U))\ge4H(U).
\]
Indeed the weighted core inequality from [3699](https://github.com/blakestone-x/math/blob/dfe308fe08486d761475d4b2327d3a8ca2f0a0f2/Katz-Tao/single-uniform-vertex-k8-3699/theorem.md) with constant anchor gives \(4H(Y)\). For fixed satellite edge \(e\), its four tests conditioned on \(Y\) are translates of \(T_e\), hence their entropy sum is at least \(4H(T_e\mid Y)\). Sum over edges and use subadditivity conditional on \(Y\), followed by the chain rule. Conditioning on an auxiliary variable follows by applying this argument on each fiber. Earlier primary context: [Green–Ruzsa](https://arxiv.org/abs/1712.02108) and [Pohoata–Zakharov](https://arxiv.org/abs/2411.13395). This argument uses standard entropy chain rules; no priority is claimed for entropy lift methods.

## Exact decomposition

Let \(V=(S,W,U_B)\). Each \(Q_a\) is determined by \(V\), and \(P_a\) conditioned on \(V\) is a translate of \(\ell_a(U_A)\). Thus the exact chain rule gives
\[
H(R_a)=H(Q_a)+H(\ell_a(U_A)\mid V)+I(P_a;V\mid Q_a).
\]
For the empty core row the last term is exactly \(H(S\mid W)\). Let \(E\) be the sum of the other weighted mutual information terms, and let \(C=\sum_a w_aH(\ell_a(U_A)\mid V)-4H(U_A\mid V)\) be the conditional constant-anchor surplus. Both are nonnegative, and exact algebra gives
\[
\Gamma_G=\Gamma_B+E+C+I(S;U_B\mid W)
 -3 I(U_A;S,W\mid U_B).
\]
For clarity the data-entropy difference contributes \(-4I(U_A;S,W\mid U_B)\). The remaining anchor difference is
\[
H(S\mid W)+H(W\mid U_B)-H(S,W\mid U_A,U_B)
=I(S;U_B\mid W)+I(U_A;S,W\mid U_B).
\]
This proves the identity. It can be iterated for nested direct-product factors, using any terminal factor certificate and adding layer credits and debits. Each layer needs only its own marginal inputs; this is not a claim of unrestricted K8 tensorization.

## A genuine positive-debit example

Let \(A=\mathbb F_2^2\), \(B=\mathbb F_2\), and use base-two entropy. Let \(U_B\) be uniform on \(B^{36}\), with \(C\) its first vertex bit, and take \(W,J,K\) independent fair bits, independent of \(U_B\). Take independent \(N\) with \(\Pr(N=1)=1/4\) and put \(V_1=J+N\), \(S=(J,C)\). The first vertex coordinate in \(U_A\) is \((V_1,K)\); all other 35 coordinates are fresh independent uniforms on \(A\). Put \(h=H_2(1/4)>2/3\). The \(B\)-marginal is an equality case, since \(W\) is independently uniform and all \(U_B\) coordinates are jointly uniform. The data \(U_A,U_B\) are independently uniform even though the anchor is correlated: \(I(S;U_B\mid W)=1\), and \(I(U_A;S,W\mid U_B)=1-h>0\). Thus the criterion applies even with zero initial \(B\)-surplus and nonzero leakage. For an exact check, every \(B\)-row is a fair bit independent of the corresponding \(A\)-row (the fresh \(W\) masks it). Every \(A\)-row is uniform except the core test \(S+Y_{1,A}=(N,C+K)\), of entropy \(1+h\). Indeed every other nonempty test includes at least one fresh uniform \(A\) coordinate, and the empty test \(S\) is uniform. Therefore the full left side is \(434+h\), while \(4H(U)+H(X\mid U)=432+(1+h)=433+h\), yielding exact surplus 1. This example demonstrates the information criterion; no claim that other previously known sufficient tests fail on it.

The limiting obstacle to an unrestricted reduction is the unabsorbed factor-three information debit. One must pay it using rowwise information \(E\), conditional constant-anchor surplus \(C\), or structural hypotheses; simply applying the subgroup and quotient bounds after conditioning on the entire quotient input does not establish the desired inequality.