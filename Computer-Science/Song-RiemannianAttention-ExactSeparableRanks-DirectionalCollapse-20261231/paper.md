# Exact separation dimension and rank collapse of pair-averaged Riemannian attention

## 1. Source and results

Sen Song, *Riemannian Attention Mechanisms for Transformers: A Theoretical Framework and Architecture Design*, arXiv:2608.01283v2 (26 August 2026), https://arxiv.org/html/2608.01283v2, defines its pair-averaged metric and negative squared Mahalanobis scores in Eqs. (5)–(7). Theorem 3.2 proposes a general non-factorization result of order \(d\) from metric heterogeneity; Conjecture 3.6 and O1 in §6.6 ask whether sufficiently strong, diverse, directionally active metrics preserve the rank of a pure self-attention stack. The revised version already provides orthogonal-subspace and row-constant correction obstructions in §3.4, and the positive sufficient permutation-margin criterion in Proposition 3.7. Those results are credited here: the obstruction below is different, since its correction is nonconstant in every row and arbitrarily large in every competing-key contrast, and its metric ranges fill the active difference space.

Three conclusions are proved. First, exact universal feature dimension of the raw pair-averaged metric kernel is determined by the affine metric space and the span of its range differences, not by mere heterogeneity. This gives the full universal separation rank over all low-rank metric factors, and an order-\(d\) counterexample to the blanket heterogeneous claim of Theorem 3.2. Second, a rank-two metric realization with ordinary shared linear query/key maps and a shared metric generator satisfies the stated directional and large-contrast conditions of corrected Conjecture 3.6 and still collapses exactly in one layer. More generally every pure stack with uniformly bounded scores converges to consensus, and uniform Lipschitz dependence of the metric on the token gives sharp cubic local contraction. Third, a complete necessary and sufficient condition for preservation of full row rank through arbitrary stochastic attention products gives the exact scope in which the source's permutation-margin sufficient condition is also asymptotically necessary. In particular it is necessary and sufficient for preservation of rank two in the two-token setting. There is no generic criterion here for preservation of just rank two when there are more than two tokens, nor a claim concerning residual/FFN architectures.

## 2. Exact unrestricted functional separation rank

Let \(\mathcal G\) be any nonempty family of real symmetric positive definite \(d\times d\) matrices. Choose \(G_0\in\mathcal G\), define the real vector space
\[
 V=\operatorname{span}\{G-G_0:G\in\mathcal G\}\subseteq\operatorname{Sym}(d),
 \quad m=\dim V,
 \quad W=\sum_{M\in V}\operatorname{ran}M,\quad w=\dim W.
\]
The definitions of \(V,W\) are independent of the choice of \(G_0\); \(W\) is the common-kernel orthogonal complement \((\cap_{M\in V}\ker M)^\perp\). Consider the symmetric scalar kernel
\[
 K((q,G),(k,H))=(q-k)^{\mathsf T}\frac{G+H}{2}(q-k),
 \qquad q,k\in\mathbb R^d,\ G,H\in\mathcal G. \tag{1}
\]
The universal separation rank is the smallest integer \(D\) such that the kernel is a sum of \(D\) products of unrestricted real-valued functions of the two arguments; equivalently \(K=\Phi(q,G)^{\mathsf T}\Psi(k,H)\) with maps into \(\mathbb R^D\). Multiplication by the nonzero scalar \(-1/\tau\) gives the source's raw score and does not affect this rank.

Theorem 1. If \(m>0\), the exact separation rank is
\[
                 D=2+d+w+2m. \tag{2}
\]
For a constant metric family (\(m=w=0\)) the rank is \(d+2\). The exact rank in (2) is attained by some finite input matrix, even with the same list of states on both sides. The ranks after subtracting one reference-key score in each row, or subtracting both a reference row and column with their common entry added back, are respectively \(D-1\) and \(D-2\) for the universal centered kernels (with the same formulas also for \(m=0\)).

Proof. Write \(G=G_0+M,\ H=G_0+N\). Use Euclidean inner products on vectors and the Frobenius product on symmetric matrices. Let \(P_V\) denote orthogonal projection onto \(V\). Define
\[
 a(q,M)=q^{\mathsf T}G_0q+\tfrac12 q^{\mathsf T}Mq,\qquad
 F(q,M)=\big(1,\ a(q,M),\ q,\ Mq,\ M,\ P_V(qq^{\mathsf T})\big)
\]
as a vector in the space \(\mathbb R^2\oplus\mathbb R^d\oplus W\oplus V\oplus V\). Expansion of (1) gives exactly
\[
\begin{split}
 K((q,G_0+M),(k,G_0+N))
 &= a(q,M)+a(k,N)-2q^{\mathsf T}G_0 k
       -(Mq)^{\mathsf T}k-q^{\mathsf T}Nk\\
 &\quad+\tfrac12\langle M,P_V(kk^{\mathsf T})\rangle
       +\tfrac12\langle P_V(qq^{\mathsf T}),N\rangle. \tag{3}
\end{split}
\]
This is \(F(q,M)^{\mathsf T}\mathcal B F(k,N)\) for a fixed symmetric bilinear form \(\mathcal B\). Its \(1,a\) block and the two \(V\) blocks are nonsingular exchange pairings. Its \(\mathbb R^d\oplus W\) block is
\[
 \begin{pmatrix}-2G_0&-\iota\\-\iota^{\mathsf T}&0\end{pmatrix},
\]
where \(\iota:W\hookrightarrow\mathbb R^d\) is inclusion. This block is nonsingular, because its Schur complement on \(W\) is \(\frac12\iota^{\mathsf T}G_0^{-1}\iota\), positive definite on \(W\). Thus \(\mathcal B\) is nondegenerate.

It remains to prove that the set of vectors \(F(q,M)\) spans its entire feature space. Suppose
\[
 c+\eta a(q,M)+b^{\mathsf T}q+z^{\mathsf T}Mq
       +\langle T,M\rangle+\langle R,qq^{\mathsf T}\rangle=0
 \tag{4}
\]
for every \(q\in\mathbb R^d,\ G_0+M\in\mathcal G\), with \(z\in W,\ R,T\in V\). The set of allowed \(M\) includes zero and spans \(V\). Subtract (4) at \(M=0\) from (4) at each allowed \(M\) and extend linearly in \(M\). This gives the polynomial identity
\[
 \tfrac{\eta}{2}q^{\mathsf T}Mq+z^{\mathsf T}Mq+\langle T,M\rangle=0
 \qquad(q\in\mathbb R^d,\ M\in V).
\]
Because \(V\ne0\), the quadratic part proves \(\eta=0\). The linear part proves \(Mz=0\) for every \(M\in V\), hence \(z\in W\cap W^\perp=\{0\}\). The constant part gives \(T=0\). Returning to (4), the remaining quadratic, linear and constant parts give \(R=b=c=0\). Thus the span is full. For \(m=0\), the simpler map \((1,q^{\mathsf T}G_0q,q)\) also spans its \(d+2\)-dimensional space by polynomial independence, and the same exchange and positive definite block argument applies.

Select \(D\) feature vectors forming a basis, by full span. Their square kernel matrix is the congruence of the nondegenerate form \(\mathcal B\) by an invertible square feature matrix. It therefore has rank \(D\), forcing every universal factorization to have at least \(D\) coordinates, while (3) provides at most \(D\). This proves (2), including finite attainment.

For a fixed reference state \(y_0\), differences \(F(y)-F(y_0)\) span the entire first-coordinate-zero subspace \(E_0\) of codimension one: all differences are there, and otherwise the affine span of the original vectors would have dimension at most \(D-2\), contradicting their \(D\)-dimensional linear span. The row-centered kernel \(K(x,y)-K(x,y_0)\) is the bilinear form on the full span in its first argument and \(E_0\) in its second. Its rank is \(D-1\) by nondegeneracy of \(\mathcal B\). Double centering uses \(E_0\) in both arguments; the restriction of \(\mathcal B\) to \(E_0\) has one-dimensional radical, spanned by the coordinate vector for \(a\), since \(a\) pairs only with the first coordinate and all remaining blocks are nondegenerate. Hence its rank is \(D-2\). The same proof applies when \(V=0\). Rectangular matrices realizing the centered ranks can be obtained from bases of the corresponding spans; lower bounds hold without imposing linearity on alternative feature maps.

### Consequences for the source's non-Gram claim

For the full family \(G=I_d+UU^{\mathsf T}\) with \(U\in\mathbb R^{d\times r}\), \(r\ge1\), rank-one choices already span \(\operatorname{Sym}(d)\), as can be seen using \(e_i e_i^{\mathsf T}\) and \((e_i+e_j)(e_i+e_j)^{\mathsf T}\). Thus \(m=d(d+1)/2\), \(w=d\), and the exact full-family raw rank is
\[
                         d^2+3d+2.
\]
For unrestricted metric factors the source's quadratic-order lower bound is therefore correct, and this gives its sharper exact value plus exact upper factorization. On a metric subfamily, Theorem 1 is stronger and distinguishes the affine metric dimension from the dimension of the linear span of the factors.

For instance let \(d\ge2\), \(r=1\), and allow just \(U=e_1\) and \(U=2e_2\). These are genuinely different rank-one directions whose matrices \(UU^{\mathsf T}\) span a two-dimensional linear space, but the allowable metric family \(\{I+e_1e_1^{\mathsf T},I+4e_2e_2^{\mathsf T}\}\) has \(m=1,w=2\), hence exact raw rank \(d+6=O(d)\) for arbitrary queries and keys and arbitrarily long sequences drawn from these metrics. Thus the statement of source v2 Theorem 3.2 excluding an \(O(d)\) universal factorization merely from span dimension at least two is false when interpreted as a claim on the given heterogeneous metric family. If instead interpreted as universal over the entire unrestricted low-rank metric space, the rank is the quadratic value just proved, regardless of whether individual inputs happen to be heterogeneous. The distinction between these two quantifier choices matters. This is a functional separation-rank result; it does not assert the rank of a particular score matrix from a constrained single MetricNet with queries and keys coupled to its input.

## 3. Counterexample to the corrected directional hypothesis

The source v2 §3.4 counterexample uses metric corrections vanishing on the active query-key difference space, and also notes that row-constant corrections do not affect softmax. Neither of these obstructions is used here.

Take \(L=2\), \(d\ge4\), temperature \(\tau>0\), rank \(r=2\), and row-vector hidden tokens \(h_1=e_3+e_4\), \(h_2=e_3-e_4\). Choose shared linear projections so that \(q_1=e_2,q_2=-e_2\), \(k_1=e_1,k_2=-e_1\): e.g. let the query map send \(e_4\) to \(e_2\) and vanish on the other basis vectors, and the key map send \(e_4\) to \(e_1\) and vanish on the others. These are valid linear maps on all of \(\mathbb R^d\). The displayed queries and keys are unit and distinct in both lists, and their active difference space is \(D=\operatorname{span}(e_1,e_2)\). This example can be embedded in arbitrarily high \(d\) with \(r=2\ll d\).

For \(t>0\), set \(M_1=U_1U_1^{\mathsf T}=t\operatorname{diag}(1,2)\) and \(M_2=U_2U_2^{\mathsf T}=t\operatorname{diag}(3,4)\) on \(D\), extended by zero on \(D^\perp\). Both metric ranges are the whole active space \(D\), and the restrictions are positive definite there, with eigenvalues bounded below by \(t\). They are not proportional to each other. Their rank-two factors can be taken explicitly as
\[
 U_1=(\sqrt t\,e_1,\sqrt{2t}\,e_2),\qquad
 U_2=(\sqrt{3t}\,e_1,2\sqrt t\,e_2).
\]
They are realized by the single shared affine MetricNet map
\[
 U(h)=\tfrac12(U_1+U_2)+\tfrac12(U_1-U_2)\langle h,e_4\rangle
\]
on these token inputs. This affine map is exactly realizable by the source's two-layer SiLU MetricNet (Definition 5.2), since the scalar identity \(\operatorname{SiLU}(x)-\operatorname{SiLU}(-x)=x\) uses two hidden units and the final affine layer provides the constant offset. The strength and variance in source §3.4 are \(\bar U^2=7t\) and \(\sigma_U^2=\operatorname{Var}(3t,7t)=4t^2\), tending to infinity.

For all \(i,j\), \(q_i-k_j\) has coordinates \(\pm1,\pm1\) on \(D\), so the Euclidean score energy \(E_{ij}=2\), while the source's metric correction energy is
\[
 G_{ij}=\tfrac12(q_i-k_j)^{\mathsf T}(M_i+M_j)(q_i-k_j)
        =\tfrac12(\operatorname{tr}M_i+\operatorname{tr}M_j).
\]
Consequently \(G_{i2}-G_{i1}=2t\) for each row \(i\). Every row has a nonconstant correction, and its competing-key contrast tends to infinity relative to fixed \(\tau\). Both metric ranges completely cover the active subspace rather than just intersecting it. But the total score is
\[
 S_{ij}=-(2+\tfrac12\operatorname{tr}M_i+\tfrac12\operatorname{tr}M_j)/\tau,
\]
a sum of a row-only and a column-only term. Exactly identical softmax rows result:
\[
 A=\begin{pmatrix}p&1-p\\p&1-p\end{pmatrix},
 \qquad p=(1+e^{-2t/\tau})^{-1}.
\]
Thus \(\sigma_2(A)=0\) for every \(t>0\), and after one pure layer the two distinct initially independent hidden rows become the same nonzero vector \(e_3+(2p-1)e_4\). Rank collapse is exact, at arbitrarily large supercritical strength, arbitrary normalized contrast, and full overlap with the active difference subspace. This disproves the positive implication under the literal directional conditions in v2 Conjecture 3.6, and hence the proposed singular-value bound in its O1.

The missing issue is *which keys* different rows favor, not how much each row distinguishes two keys. A column-only correction affects the softmax distribution but does not differentiate rows. Unlike §3.4's row-constant correction, it can change attention very strongly, as above, while giving everyone the same distribution. The sufficient permutation-margin condition of source Proposition 3.7 is not satisfied by this example and remains valid.

A supplementary nonadditive example reinforces the distinction. Keep the same normalized queries and keys, and take instead
\[
 M_1=t\begin{pmatrix}1&1/4\\1/4&1\end{pmatrix},\qquad
 M_2=t\begin{pmatrix}4&1/4\\1/4&4\end{pmatrix}
\]
on \(D\). Both are positive definite with rank-two factors on \(D\), again realizable by interpolating factors at the two tokens. With \(s_1=1,s_2=-1\) and \(q_i=s_i e_2,k_j=s_j e_1\), direct expansion gives
\[
 G_{ij}=\tfrac12(\operatorname{tr}M_i+\operatorname{tr}M_j)
          -s_i s_j\big((M_i)_{12}+(M_j)_{12}\big).
\]
The first row's contrast \(G_{12}-G_{11}=4t\), the second row's contrast \(G_{22}-G_{21}=2t\), and their difference is \(2t\), so even the two-row, two-column mixed contrast is arbitrarily large, not zero. Both rows, however, favor the first key and tend to the same deterministic distribution \((1,0)\) as \(t/\tau\to\infty\). In particular \(\sigma_2(A)\to0\) even with arbitrarily strong mixed contrast and complete directional overlap. This latter limiting example alone need not refute a lower bound allowed to decay with strength; the previous exact-zero example already refutes the literal corrected sufficient conditions.

## 4. Global and sharp local consensus for bounded pure stacks

At layer \(\ell\), let hidden row vectors be \(h_1,\ldots,h_L\in\mathbb R^d\), and suppose the next row is \(h'_i=\sum_j A_{ij}h_j\), with the row-wise softmax attention of (1) at temperature \(\tau_\ell\). This is the source's pure-stack recurrence, with no value matrix, residual, or feed-forward sublayer. There are no assumptions of stochastic independence of the matrices from the hidden tokens; the bounds are deterministic.

Let \(K_0\) be the compact convex hull of the initial finite token set. All token vectors stay in \(K_0\), and their successive convex hulls are nested. Assume all score ranges within rows at every layer are bounded by a common finite \(B\). This holds, for example, if the query/key maps, metric operator norms, and inverse temperatures are uniformly bounded on \(K_0\), regardless of how metrics are generated. Each attention row entry is at least \(e^{-B}/L\) because all exponentials in that row are within a factor \(e^B\). For \(D_\ell=\max_{i,j}\|h_i-h_j\|\),
\[
                         D_{\ell+1}\le(1-e^{-B})D_\ell. \tag{5}
\]
Indeed, for any probability weight vectors \(a,b\), the difference of their barycenters of this token set has norm at most \(D_\ell \|a-b\|_{\rm TV}\), by subtracting their common coordinatewise minimum and expressing the remaining positive and negative parts as two normalized convex combinations with the same coefficient \(\|a-b\|_{\rm TV}\). In this application the common mass is at least \(e^{-B}\), proving (5). The nested nonempty compact convex hulls have diameters tending to zero, so their intersection is a single vector \(h_\infty\) and all row vectors tend to it. Bounded metric heterogeneity, even if persistent because external position-specific metrics are used, therefore cannot prevent absolute token consensus in a pure stack. If \(h_\infty\ne0\), the normalized singular spectrum converges to rank one. The condition \(0\notin K_0\) suffices for \(h_\infty\ne0\); without such a condition one should not infer relative singular collapse solely from absolute differences tending to zero.

Now assume a shared layerwise query map \(q_\ell\), key map \(k_\ell\), and metric map \(g_\ell\) on \(K_0\) with uniform bounds
\[
 \|q_\ell(x)\|\le Q,\ \|k_\ell(x)\|\le K,\ \|g_\ell(x)\|_{\rm op}\le M,\ 
 \operatorname{Lip}(q_\ell)\le L_q,\ \operatorname{Lip}(k_\ell)\le L_k,\
 \operatorname{Lip}(g_\ell;\|\cdot\|_{\rm op})\le L_g,\quad \tau_\ell\ge\tau_0>0.
\]
Here each \(g_\ell(x)\) is positive definite and the pair metric is \((g_\ell(x)+g_\ell(y))/2\). This includes the source form \(g_\ell(x)=I+U_\ell(x)U_\ell(x)^{\mathsf T}\) for uniformly bounded Lipschitz \(U_\ell\). These hypotheses give a finite uniform score bound, since squared energies are between zero and \(M(Q+K)^2\). We prove the local cubic estimate
\[
 D_{\ell+1}\le C D_\ell^3,\qquad
 C=\frac{2M L_q L_k+L_g(Q+K)(L_q+L_k)}{4\tau_0}. \tag{6}
\]
The coefficient is a valid explicit bound, not asserted optimal.

Let \(s(x,y)=-\tau^{-1}(q(x)-k(y))^{\mathsf T}(g(x)+g(y))(q(x)-k(y))/2\) at one layer. Write \(q=q(x),q'=q(x')\), \(k=k(y),k'=k(y')\), \(G=g(x),G'=g(x'),H=g(y),H'=g(y')\). Expansion of the squared score energy and cancellation of row-only and column-only terms in its mixed increment shows that only
\[
 \tfrac12 q^{\mathsf T}Hq+\tfrac12 k^{\mathsf T}Gk-q^{\mathsf T}Gk-q^{\mathsf T}Hk
\]
contribute. For its first term the mixed increment is bounded in magnitude by \(Q L_q L_g\|x-x'\|\|y-y'\|\), using \((\|q\|+\|q'\|)\|q-q'\|\|H-H'\|/2\). For the second it is at most \(K L_k L_g\|x-x'\|\|y-y'\|\). The third term factors in the mixed increment as \((Gq-G'q')^{\mathsf T}(k-k')\), with norm bounded by \((M L_q+Q L_g)L_k\|x-x'\|\|y-y'\|\). The fourth analogously contributes at most \(L_q(M L_k+K L_g)\|x-x'\|\|y-y'\|\). Therefore every pair of rows of the score matrix has row-difference oscillation (maximum minus minimum over the keys) at most \(4C D_\ell^2\). Scaling by the temperature is included in \(C\).

For logits \(u,v\in\mathbb R^L\), the softmax total variation bound
\[
 \|\operatorname{softmax}(u)-\operatorname{softmax}(v)\|_{\rm TV}
      \le\tfrac14(\max_j(u_j-v_j)-\min_j(u_j-v_j)) \tag{7}
\]
follows by considering the segment between them. If \(p(t)=\operatorname{softmax}(v+t(u-v))\), then \(p'_i(t)=p_i(t)(u_i-v_i-\mathbb E_{p(t)}(u-v))\); the half-\(\ell_1\) norm is half the mean absolute deviation of a variable of the stated range. This is at most one quarter of that range by variance at most one fourth the squared range and Cauchy–Schwarz. Integrate from zero to one. Combine (7) with the barycenter bound preceding (5) to obtain (6).

By (5), eventually \(\rho=\sqrt C D_{\ell_0}<1\) if \(C>0\); iterating (6) then proves
\[
 D_{\ell_0+j}\le C^{-1/2}\rho^{\,3^j}.
\]
If \(C=0\), (6) gives immediate consensus. Thus bounded Lipschitz pair-averaged metrics do not remove the familiar very fast pure-attention contraction. When the consensus vector is nonzero, all nonleading singular values have this absolute rate up to a dimensional constant (distance to a rank-one matrix with all rows equal to an actual token is at most \(\sqrt L D_\ell\) in operator norm); the leading singular value stays bounded away from zero. This is an extension of the cubic pure-attention contraction mechanism analyzed for conventional dot-product pure attention by Dong, Cordonnier, Loukas, *Attention is not all you need: pure attention loses rank doubly exponentially with depth*, ICML 2021, arXiv:2103.03404, rather than a claim to have first discovered fast rank collapse.

The exponent three in (6) is sharp already for two tokens, even with a smooth heterogeneous shared metric generator. Take \(h_\pm=e_1\pm u e_2\) for \(u>0\), query=key given by projection on \(\mathbb R e_2\), rank-one metric factor \(U(h)=(a+b\langle h,e_2\rangle)e_2\) with \(a,b>0\), and a fixed temperature. The metric generator is smooth and bounded Lipschitz on the initial segment. At \(h_\pm\) the diagonal scores are zero and the two off-diagonal scores equal
\[
 -4u^2(1+a^2+b^2u^2)/\tau.
\]
The two-token output remains of the same form \(e_1\pm u' e_2\), with
\[
 u'=u\tanh\!\big(2u^2(1+a^2+b^2u^2)/\tau\big)
     =\frac{2(1+a^2)}{\tau}u^3+O(u^5).
\]
The coefficient of \(u^3\) is positive. The metrics are unequal whenever \(u>0\), because their squared factor norms differ by \(4ab u\). As \(D=2u\), this produces a positive limit of \(D'/D^3\) as \(u\downarrow0\), excluding any strictly higher power in the general estimate. It also gives a nonzero consensus vector. By embedding the two-dimensional states in larger \(d\), the factor rank can be taken arbitrarily small relative to width.

## 5. Exact necessity of summable permutation leakage for full row rank

This section isolates the precise full-rank version of source Proposition 3.7. Let \(A_0,A_1,\ldots\) be arbitrary \(L\times L\) nonnegative row-stochastic matrices, \(L\ge2\); no origin in a geometric scoring rule is required. Let \(P_n=A_{n-1}\cdots A_0\). Define
\[
 \rho(A)=\min_{\pi\in\mathfrak S_L}\sum_{i=1}^L(1-A_{i,\pi(i)}).
\]
Theorem 2. The following are equivalent:
1. \(\inf_n \sigma_{\min}(P_n)>0\).
2. Every \(A_\ell\) is nonsingular and \(\sum_\ell(1-|\det A_\ell|)<\infty\).
3. Every \(A_\ell\) is nonsingular and \(\sum_\ell \rho(A_\ell)<\infty\).

Furthermore, if \(A_\ell=\operatorname{softmax}(S_\ell)\) for real finite score matrices, these conditions are equivalent to nonsingularity of every factor and the existence of permutations \(\pi_\ell\) such that, for
\[
 \Gamma_\ell=\min_i\min_{j\ne\pi_\ell(i)}
                (S_\ell[i,\pi_\ell(i)]-S_\ell[i,j]),
\]
one has \(\sum_\ell e^{-\Gamma_\ell}<\infty\). A finite number of early negative margins is permitted; their factors must be nonsingular.

If hidden matrix \(H_0\in\mathbb R^{L\times d}\) has full row rank \(L\) (in particular \(d\ge L\)), these equivalent conditions are also equivalent to \(\inf_n\sigma_L(P_nH_0)/\sigma_1(P_nH_0)>0\). For \(L=2\), this is exactly depth-uniform avoidance of relative rank-one collapse when the initial rows are independent, as in the source's rank-preservation question. For \(L>2\) the theorem addresses preservation of all \(L\) singular directions, not merely preservation of a second one.

Proof. A row-stochastic matrix \(P\) satisfies \(P\mathbf1=\mathbf1\), \(\|P\|_{\rm op}\le\|P\|_F\le\sqrt L\), since each row has Euclidean norm at most one. Therefore
\[
 |\det P|\le(\sqrt L)^{L-1}\sigma_{\min}(P),\qquad
 |\det P|\ge\sigma_{\min}(P)^L.
\]
In particular the minimum singular value of \(P_n\) stays positively bounded below exactly when \(|\det P_n|\) does. Hadamard's inequality gives \(|\det A_\ell|\le1\); the product of these moduli has a positive infimum exactly when none vanish and the sum of their deficits from one is finite. This proves (1) iff (2), by the usual logarithm test for infinite products (for numbers near one, \(-\log x\) is comparable to \(1-x\)).

For a fixed permutation \(\pi\) and its matrix \(R\), subtract the two determinants one row at a time. Every unreplaced/replaced row has Euclidean norm at most one. The norm of the row difference \(a_i-e_{\pi(i)}\) is at most \(\sqrt2(1-a_{i,\pi(i)})\), since the remaining coordinate masses are nonnegative and their sum is \(1-a_{i,\pi(i)}\). Multilinearity and Hadamard give
\[
 1-|\det A|\le|\det R-\det A|
       \le\sqrt2\sum_i (1-a_{i,\pi(i)}).
\]
Minimizing over \(\pi\) proves \(1-|\det A|\le\sqrt2\,\rho(A)\).

For the converse near zero deficit, let \(\eta=1-|\det A|\). Hadamard gives \(|\det A|\le\|a_i\|_2\) for each row, and \(\|a_i\|_2^2\le\max_j a_{ij}\). Thus \(1-\max_j a_{ij}\le 1-(1-\eta)^2\le2\eta\). If \(\eta\) is sufficiently small depending only on \(L\), these row maxima occur in distinct columns: otherwise take a convergent subsequence of offending stochastic matrices with \(\eta\to0\), using compactness and a fixed pair of repeated maximizing columns after subselection. Its limit has determinant modulus one and each row is a standard basis vector, and nonsingularity forces a permutation, contradicting the repeated maxima. Hence for all sufficiently small \(\eta\) the maximizing columns give a permutation and \(\rho(A)\le 2L\eta\). This is enough for equivalence of the sums: if the determinant deficits are summable they tend to zero and only finitely many terms lie outside the small-deficit range; \(\rho(A)\le L\) always. This proves (2) iff (3).

For any \(\pi\), write the per-row leakage \(v_i=1-A_{i,\pi(i)}\). By softmax,
\[
 v_i/(1-v_i)=\sum_{j\ne\pi(i)}
         \exp(-(S[i,\pi(i)]-S[i,j])).
\]
The maximum of the right sides lies between \(e^{-\Gamma}\) and \((L-1)e^{-\Gamma}\). Thus if \(\sum_\ell e^{-\Gamma_\ell}<\infty\) then \(\sum_\ell\rho(A_\ell)<\infty\). Conversely take an optimizing permutation in \(\rho(A_\ell)\). If its sum is summable then each \(v_i\le\rho(A_\ell)\to0\); eventually \(e^{-\Gamma_\ell}\le\max_i v_i/(1-v_i)\le2\rho(A_\ell)\). This proves the stated equivalence; finitely many early finite logits give finite terms. Notice that the source's stronger hypothesis \(\varepsilon_\ell<1\) at every layer in Proposition 3.7 can be replaced by actual nonsingularity at every early layer, without requiring these early layers to be almost permutations.

Finally, for full row rank \(H_0\) with smallest singular value \(s>0\) and largest \(S\), the matrix \(H_0H_0^{\mathsf T}\) is bounded between \(s^2 I_L\) and \(S^2 I_L\). Thus each singular value of \(P_nH_0\) is between \(s\) and \(S\) times the corresponding singular value of \(P_n\). Since \(1\le\sigma_1(P_n)\le\sqrt L\), the relative full-rank condition is equivalent to the positive uniform lower bound of (1). For \(L=2\) there is additionally a simple expression: for rows \((a,1-a),(b,1-b)\), the signed difference between the two hidden vectors is multiplied by \(a-b=\det A\), so the product criterion directly measures the persistence of their difference. This completes the necessity comparison.

## References and scope

- Sen Song, arXiv:2608.01283v2 (26 August 2026), https://arxiv.org/html/2608.01283v2, Theorem 3.2, Conjecture 3.6, §3.4, Proposition 3.7 and O1 in §6.6. The author's prior orthogonal-subspace and row-constant counterexamples and permutation-margin sufficient condition are explicitly antecedents. The negative example above meets the explicitly stated revised directional and per-row nonconstant contrast conditions, but not the much stronger sufficient hypothesis of a distinct designated key for every row.
- Y. Dong, J.-B. Cordonnier, A. Loukas, *Attention is not all you need: pure attention loses rank doubly exponentially with depth*, ICML 2021, PMLR 139, arXiv:2103.03404. Their conventional pure-attention cubic contraction is antecedent; §4 treats the pair-dependent learned metric correction explicitly and gives a sharp-order example.
- The consensus bound is the classical common-mass stochastic contraction applied to the present scores; the proof makes no claim to have invented stochastic-matrix contraction, the determinant criterion for general products, or feature expansion as methods.

No claims are made about the training behavior of a full practical Transformer, residual mixing, feed-forward sublayers, unbounded depthwise metric scales, or preserving only the second singular value for arbitrary \(L>2\). The score feature rank treats independent allowed query and metric arguments, as in the source's universal functional formulation; actual coupled MetricNet inputs can further reduce rank.
