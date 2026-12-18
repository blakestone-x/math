# K8 with leaking nonlinear anchors using exact marker credit

December 18, 2026. Independently cold audited. Fix any of the 145-total-weight K8 certificates in the polygon of [3806](../homomorphic-anchor-three-information-loss-3806/theorem.md). Write the rows as \(R_i=X+\lambda_i(A)\) with the established integer-linear maps \(\lambda_i\), weights \(w_i\ge0\), and target \(F=4H(A)+H(X\mid A)\). No claim about unrestricted K8.

## Quotient marker theorem

Let \(G\) be a discrete abelian group and \(H\le G\). In \(G/H\), take subgroups \(B,K\) with zero intersection, so \(B+K\) is their internal direct sum. The extension above \(B+K\) in \(G\) need not split. Suppose every input coordinate of \(A\in G^{36}\) lands in \(B\); write \(C=\bar A\in B^{36}\), and assume \(\bar X=D+W\), \(D\in B,W\in K\). Choose arbitrary representative sections. Let \(U=A-s(C)\in H^{36}\) and \(V=X-s(D+W)\in H\). These variables have finite joint entropy. For each \(W\) and each \((C,D,W)\) choose arbitrary homomorphisms (allowed to vary with their specified conditions) and form residuals
\[
 Z_0=D-L_W(C),\qquad Z_1=V-M_{C,D,W}(U).
\]
Then
\[
\begin{aligned}
 \sum_i w_i H(R_i)-F\ \ge\ 
 &144H(W)-3I(A;W)-3I(U;D\mid C,W)\\
 &-3 I(C;Z_0\mid W)-3I(U;Z_1\mid C,D,W).
\end{aligned}
\]
An even stronger version replaces the coarse residual term \(-3I(C;Z_0\mid W)\) by the actual conditional surplus \(\sum_i w_i H(D+\lambda_i(C)\mid W)-4H(C\mid W)-H(D\mid C,W)\), if known. An analogous replacement applies to the fine residual certificate.

**Proof.** The quotient row is \(D+\lambda_i(C)+W\). Its two components recover \(W\) and \(D+\lambda_i(C)\). Using the quotient entropy chain and then conditioning each fine law further,
\[
 H(R_i)\ge H(W)+H(D+\lambda_i(C)\mid W)
      + H(V+\lambda_i(U)\mid C,D,W).
\]
For the last term, given those conditioning variables, the row in \(G\) is a translate of that fine row in \(H\), so the sections need not respect addition. Apply the homomorphic operator inequality of 3806, separately to coarse rows conditional on \(W\) and fine rows conditional on \((C,D,W)\). The sum is at least
\[
145 H(W)+4H(C\mid W)+H(D\mid C,W)
    +4H(U\mid C,D,W)+H(V\mid U,C,D,W)
    -3I(C;Z_0\mid W)-3I(U;Z_1\mid C,D,W).
\]
One copy of \(H(W)\), together with one copy each of the four conditional entropy terms, is \(H(A,X)=H(C,U,D,W,V)\). The remaining three input entropy units satisfy
\[
 H(C\mid W)+H(U\mid C,D,W)
 = H(A)- I(A;W)-I(U;D\mid C,W).
\]
So comparing to \(F=H(A,X)+3H(A)\) gives the formula. All terms are finite. The output marker coefficient \(144\) in this accounting is exact in the pure case \(A=0\), \(D=V=0\), and \(X\) just the marker: each row has entropy \(H(W)\), while the target is \(H(W)\). This does not claim the final loss or sufficient threshold is optimal.

## A useful leaking nonlinear case on the integers

If \(D=0\), the inequality is in particular full whenever
\[
  I(U;Z_1\mid C,W)\le 47H(W),
\]
since the other residual term vanishes and \(I(A;W)\le H(W)\). No independence, group compatibility of the complete anchor, or causality of \(W\) with respect to coarse \(C\) is required. Even the zero choice \(M=0\) is useful: this is a statement for arbitrary nonlinear \(V\), as long as its conditional information with \(U\) fits the displayed budget. In particular, any fair marker bit pays for an arbitrary fine output taking at most \(2^{47}\) values.

For a nonsplit integer example take \(G=\mathbb Z\), \(H=2\mathbb Z\), \(B=0\), \(K=\mathbb Z/2\), \(A_j=2a_j\) for any joint integer input \(a\), and \(X=2P(a)+W\) where \(W\in\{0,1\}\) is arbitrary jointly distributed marker. Every K8 row has parity \(W\). Taking \(M=0\) proves the full weighted inequality if \(I(a;P(a)\mid W)\le47H(W)\), including arbitrary bounded-range \(P\) and a fair marker bit. The anchor parity can be a nonconstant deterministic function of fine input although all coarse inputs are zero; this is genuine fine-to-coarse leakage that is excluded by zero-leakage digit hypotheses. For example take \(a_1,a_2\) fair independent bits, \(W=a_1\), and \(P(a)=a_1a_2\). The anchor on their four input points has mixed second difference \(2\), so no global scalar affine integer anchor plus independent residual represents this deterministic example (an independent deterministic residual would have to be constant). The theorem covers arbitrary fine noise too through the conditional residual certificate, not just this two-bit example.

The proof is an exact row-entropy budget coupled to the already audited factor-three homomorphic theorem (3806) and the coarse/fine organization of 3790. No claim of novelty for entropy chain rules, and the criterion gives no leverage when no output marker or other certified conditional surplus is available.


## Relative-group extension for both the base and marker theorems

The 3806 hypothesis can be relaxed: the input need only be supported on an affine coset \(a_0+S\) of any subgroup \(S\le G^{36}\), and the anchor only homomorphic on \(S\), with an affine offset. There is no requirement that the homomorphism \(L:S\to G\) extend into \(G\) on the ambient domain. The same factor-three information loss and exact independent-residual theorem hold. This applies separately to both conditional certificates in the marker theorem.

Indeed translate the input coset to \(S\), absorbing fixed shifts in the rows. Embed the abelian \(G\) into a divisible abelian group \(E\) (for example its injective envelope). An abelian divisible group is injective as a \(\mathbb Z\)-module: for a homomorphism on a subgroup, extend via Zorn; adjoining a new generator \(x\), if some positive multiple \(nx\) is already in the domain take the least such \(n\), choose the new image with \(n\) times that image the old image of \(nx\) using divisibility, and extend consistently. If no such multiple exists choose its image freely. Thus \(S\to G\to E\) extends to \(E^{36}\to E\). Use 3806 over the discrete group \(E\); all relevant entropies are unchanged by the embedding, including those of the integer-linear measured rows. For example on even integer inputs the anchor can use half an input coordinate despite not extending as an integer homomorphism on all inputs. In \(G=\mathbb Z/2\oplus\mathbb Z/4\), on the order-two subgroup generated by \((0,2)\) one can send \((0,2)\) to \((1,0)\), although no endomorphism of this ambient \(G\) agrees with that map because twice any element has zero first coordinate.

This is a scope extension by standard injective-module algebra, not a new proof of 3806 or an assertion about arbitrary anchors.
