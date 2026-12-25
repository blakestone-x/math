# Finite-alphabet extension of universal thermal isolation

**Candidate appendix, 25 December 2026.** This extends the binary theorem in *A sharp thermal isolation theorem for arbitrary binary optimization and random-field spin systems*, exact review source 26573 bytes, SHA-256 82aa4c939d5c2ec6b755c983ccd5808ab0aa103443865d820c4c70a377e624ba. Independent audit required. The parent source remains immutable. This appendix is not a separate claim of the binary theorem or classical isolation lemma.

Let \(\mathcal F\subseteq A_1\times\cdots\times A_N\) be a finite nonempty deterministic configuration family, with finite real alphabets. Discard alphabet values never realized in \(\mathcal F\), order each remaining alphabet as \(a_{i,0}<\dots<a_{i,k_i}\), and discard fixed coordinates (\(k_i=0\)) from the density assumptions and bound. Let the energy be any deterministic finite-valued \(E_0(x)\) plus a random field \(\sum_i W_i x_i\). Assume the conditional density of each active \(W_i\) given all other active fields is bounded almost surely by a finite \(L_i\); independent fields with bounded marginal densities are a special case. Put
\[
 L_{\rm eff}=\sum_i L_i\sum_{j=1}^{k_i}\frac{1}{a_{i,j}-a_{i,j-1}}.
\]
Define \(x_*,Z_*(\beta),Q_{\beta,W},S_\beta,D_\beta\) as in the binary parent theorem (minimum energy, relative partition function, Gibbs law, entropy, conditional expected excess). Then \(x_*\) is unique almost surely, and
\[
 \begin{split}
 E[1-Q_{\beta,W}(x_*)]&\le 2\log2\, L_{\rm eff}/\beta,\\
 E S_\beta&\le \pi^2 L_{\rm eff}/(3\beta),\\
 E\log Z_*(\beta)&\le \pi^2 L_{\rm eff}/(6\beta),\\
 E D_\beta&\le \pi^2 L_{\rm eff}/(3\beta^2).
 \end{split}
\]
Also \(E Q_{\beta,W}(x_*)\ge\exp[-\pi^2 L_{\rm eff}/(6\beta)]\). The first three constants are sharp over this class because the binary subclass already attains them asymptotically; sharpness for every prescribed alphabet is not asserted. For arbitrary model sequences, \(\beta/L_{\rm eff}\to\infty\) suffices for conditional and annealed exact ground state agreement, with the same worst-case sharpness over the class by the binary examples. Integer coordinates in \(\{0,\ldots,M_i\}\) give \(L_{\rm eff}\le\sum_i L_i M_i\), recovering a range-width expression with no dependence on the number of feasible configurations.

## Proof

Two distinct configurations differ in at least one active coordinate with distinct real values; condition on the other active fields. Their energies coincide at at most one value of the remaining field, which has conditional probability zero. Finite union gives uniqueness.

Represent each coordinate by the cumulative binary indicators \(Y_{ij}=1_{\{x_i\ge a_{i,j}\}}\) for \(1\le j\le k_i\). The combined encoding is injective, since the value of a coordinate is determined by which thresholds it exceeds. Thus for any distribution on \(\mathcal F\), including the Gibbs distribution, the disagreement with its largest atom is at most \(\sum_{ij}\min(p_{ij},1-p_{ij})\), where \(p_{ij}=P(Y_{ij}=1)\). This follows from the union bound on disagreement with the vector of marginal bit modes, even if that mode vector is not feasible. Also its entropy is at most \(\sum_{ij}h(p_{ij})\) by entropy invariance under injective encoding and subadditivity, where \(h\) is the binary entropy. These are the deterministic finite inequalities proved in the parent theorem.

Condition on all other active fields and fix \(i,j\). Constants from fixed coordinates cancel; write
\[
 Z_\pm(t)=\sum_{x\in\mathcal F:\, x_i\ {\rm above/below\ threshold}} c_x e^{-\beta t x_i},
 \qquad c_x=\exp[-\beta(E_0(x)+\sum_{\ell\ne i}W_\ell x_\ell)]>0,
\]
where above means \(x_i\ge a_{i,j}\), below means \(x_i\le a_{i,j-1}\). Both sums are positive finite because both sides are realized; their ratio depends on other active fields and argument \(t\), not the sampled own field. The threshold probability at \(t=W_i\) is \(p(t)=(1+e^{\lambda(t)})^{-1}\), with \(\lambda(t)=\log Z_-(t)-\log Z_+(t)\).
Differentiating the finite sums,
\[
 \lambda'(t)=\beta\bigl(E_{+,t} x_i-E_{-,t}x_i\bigr)
 \ge \beta(a_{i,j}-a_{i,j-1}),
\]
where \(E_{\pm,t}\) denotes expectation in the normalized respective partial partition distribution. The lower bound uses only the two disjoint ranges, with no assumptions on interactions or other fields. Thus \(\lambda\) is continuously differentiable, strictly increasing, and onto \(\mathbb R\) (integrate the positive derivative lower bound towards both infinities). The inverse is differentiable with derivative at most \(1/(\beta(a_{i,j}-a_{i,j-1}))\).

For any nonnegative logistic kernel \(g\), conditional bounded-density integration and this change of variables give
\[
 E[g(p_{ij})\mid W_{-i}]
 \le \frac{L_i}{\beta(a_{i,j}-a_{i,j-1})}
 \int_{\mathbb R}g\bigl((1+e^s)^{-1}\bigr)\,ds.
\]
For \(g(p)=\min(p,1-p)\), the integral is \(2\log 2\); for \(g=h\), it is \(\pi^2/3\), as evaluated in the parent theorem. Summing proves the first two inequalities. The identity \(F(\beta)=\beta\int_\beta^\infty S_t/t^2\,dt\) for \(F=\log Z_*\), and \(S_\beta=F+\beta D_\beta\), hold for any finite Gibbs family and no longer depend on the coordinate alphabet. Tonelli and \(F\ge0\) therefore prove the last two inequalities. Jensen on \(Q(x_*)=e^{-F}\) proves the exponential bound. \(\square\)

## Scope

Coordinate-threshold bits generally share one random field and are dependent, so applying the independent binary model to them as if they had independent costs would be invalid. The direct derivative lower bound above is the new ingredient making the extension legitimate. It also works for random fields dependent across coordinates with the stated conditional density property. No continuous or unbounded alphabet, implementation speed, or external verification is claimed. Classical generalized isolating lemma and smoothed integer-programming gap literature (Mulmuley–Vazirani–Vazirani; Beier–Vöcking, and their subsequent smoothed integer-programming work) are prior context for minimum gap, not automatically for the total Gibbs law.

Direct WRS supplementary searches on 25 Dec 2026 for titles 'integer optimization Gibbs thermal isolation entropy', 'multistate random field Gibbs entropy bounded density' and fulltext 'Gibbs entropy adjacent gaps alphabet random fields' all returned zero. Provisional priority gate only.
