# A smooth collision chart for tensor-decomposition conditioning: complete binary three-way formats, grouped formats and coding ranges

## 1. Results and exact source scope

Fix \(d\ge3\), real vector spaces \(V_i=\mathbb R^{n_i}\) with \(n_i\ge2\), Euclidean inner products and their Frobenius tensor-product norm. Write \(S\) for the manifold of nonzero rank-one tensors in \(V=V_1\otimes\cdots\otimes V_d\) and \(\Phi:S^r\to V\) for addition. As in Beltrán–Breiding–Vannieuwenhoven [1], assume generic complex identifiability at rank \(r\ge2\): a generic complex rank-\(r\) tensor has a unique unordered decomposition into \(r\) nonzero rank-one tensors. Let \(M_r\) denote the smooth real identifiable locus, with induced Euclidean volume. The Gaussian identifiable tensor distribution is
\[
 d\mu(A)=Z^{-1}e^{-\|A\|^2/2}\,d\operatorname{vol}_{M_r}(A).
\]
The condition number is \(\kappa(A)=\|D\Psi(A)\|\), where \(\Psi\) is any locally ordered inverse of \(\Phi\) and the summands carry the product Frobenius norm. Permuting summands does not affect the norm.

Theorem 1.5 of [1, preprint arXiv:1903.05527] proves \(\mathbb E_\mu\kappa=\infty\) for rank two; Theorem 1.6 proves the same at higher ranks under the extra condition \(n_i\ge3\) and generic complex identifiability of rank \(r-2\) in the smaller format \((n_1-2,\ldots,n_d-2)\). Conjecture 1.8 removes that condition; the published version [1] labels it Conjecture 1. The exact Gaussian volume-law question is also TR-05 [2]. We give new format families in which the mean is infinite without that extra assumption, including when the format has binary modes. We also quantify divergence of lower fractional moments.

**Theorem.** Under the definitions above, any of the following sufficient conditions implies, for some \(c,K_0>0\),
\[
 \boxed{\quad \mu\{\kappa(A)>K\}\ge cK^{-2/3}\quad(K\ge K_0),\qquad
            \mathbb E_\mu[\kappa^p]=\infty\quad(p\ge2/3).\quad} \tag{1}
\]

1. The modes admit a partition into three nonempty groups such that the product dimensions of two groups are at least \(r\). In this case generic complex identifiability itself follows from the ordinary three-way Kruskal theorem after grouping, so no separate identifiability hypothesis is needed.
2. The coordinate alphabets \([n_1],\ldots,[n_d]\) contain a Hamming-distance-three code with at least \(r-2\) words whose radius-one balls avoid the following explicitly specified small support. Choose a distinguished base symbol in every mode, three distinct anchor modes, and one second symbol in each anchor mode. The forbidden support consists of the all-base word, every word with exactly one nonbase symbol, all words with exactly two nonbase symbols for which at least one of these symbols is the designated second symbol of an anchor mode, and the word with the three anchor second symbols and all other symbols at base. In the two-nonbase part it suffices to use the words actually occurring by varying one mode and one different anchor, as in the proof below. Generic complex identifiability remains a hypothesis here; disjoint coordinate tangent supports alone do not prove global uniqueness.

In particular, writing \(M=\sum_i(n_i-1)\), any distance-three code \(\mathcal C\) gives (1) for
\[
 r-2\le \max\{0,\,|\mathcal C|-(4M+2)\},                         \tag{2}
\]
with the rank-two case unconditional. For all-binary \(d\)-way formats the subtraction can be sharpened to \(4d-4\), and a shortened binary Hamming code gives the explicit sufficient range
\[
 2\le r\le 2+\max\{0,\ 2^{\,d-\lceil\log_2(d+1)\rceil}-4d+4\}.   \tag{3}
\]
This is order \(2^d/d\) up to a bounded factor, subject to generic complex identifiability at the specified rank. The criterion also applies to unequal mode dimensions using any distance-three code in their product alphabets; a greedy code has size at least
\[
 \frac{\prod_i n_i}
 {1+\sum_i(n_i-1)+\sum_{i<j}(n_i-1)(n_j-1)}.
\]
The grouping criterion in part 1 is complementary and often stronger for small formats.

**Complete binary three-way consequence.** In format \(2\times m\times n\), with \(2\le m\le n\), the generically complex identifiable ranks \(r\ge2\) are exactly \(r\le m\). For every such rank, (1) therefore holds. In particular this completely resolves the mean-divergence conjecture for every generically identifiable binary-mode three-way format, where the extra smaller-format assumption in [1] never applies.

The novel mechanism is a smooth full-dimensional analytic chart of output tensors extending to a collision boundary, even though the individual rank-one summands diverge as inverse square roots of the normal coordinate. Its Jacobian stays uniformly positive and the derivative of the inverse decomposition blows up as the inverse three-halves power. The proof does not sample independent Gaussian summands, nor infer a volume-law divergence from an isolated ill-conditioned family. The full-rank chart supplies an open family of the correct dimension.

## 2. An analytic two-summand collision chart

Write \(e_i\) for the first coordinate unit vector in \(V_i\), let \(W_i=e_i^\perp\), and use the real polynomial chart
\[
 p(u)=\bigotimes_{i=1}^d(e_i+u_i),\qquad u_i\in W_i,\quad
 u\in W=\bigoplus_i W_i,\quad \dim W=M .
\]
A nonzero scalar times \(p(u)\) is a unique local coordinate for all rank-one tensors whose factors have nonzero first-coordinate entries. In particular no normalization by Euclidean length is required.

Choose three distinct anchor modes and fix a nonzero second coordinate unit vector \(v_i^0\) in each anchor; set \(v_i^0=0\) at the other modes. Let \(v^0=(v_i^0)\in W\). With variables \(c\in\mathbb R\), \(u,v\in W\) and \(s\in\mathbb R\), define the following polynomial map (a polynomial because the even parts of the Taylor sums contain only powers of \(s\)):
\[
 B(c,u,v,s)=
 c\sum_{j\ge0}\frac{s^j}{(2j)!}D^{2j}p(u)[v^{2j}]
 +\sum_{j\ge0}\frac{s^j}{(2j+1)!}D^{2j+1}p(u)[v^{2j+1}].       \tag{4}
\]
All sums are finite, since \(p\) has degree \(d\). For \(s>0\), \(t=\sqrt{s}\), this is exactly
\[
 B(c,u,v,s)=a_+(c,u,v,s)+a_-(c,u,v,s),\qquad
 a_\pm=\left(\frac c2\pm\frac1{2t}\right)p(u\pm t v).            \tag{5}
\]
At \(s=0\), \(B=c p(u)+Dp(u)[v]\) belongs to the affine tangential variety, so the output has a finite limit. The number of parameters is \(2M+2=2\dim S\).

The derivative of (4) at the base point \((c,u,v,s)=(0,0,v^0,0)\), acting on the four types of parameter directions, is
\[
 \partial_c B=p(0),\quad
 \partial_v B[\delta v]=Dp(0)[\delta v],\quad
 \partial_u B[\delta u]=D^2p(0)[\delta u,v^0],\quad
 \partial_s B=\tfrac16D^3p(0)[(v^0)^3].                         \tag{6}
\]
These have Hamming weights zero, one, two and three respectively in the coordinate tensor basis relative to the all-base word. The first, second and fourth maps are injective on their respective directions: the single-coordinate words are independent and the last value is exactly the nonzero word with the three anchor second symbols.

We verify injectivity of the third map explicitly. In its component with nonbase modes \(i,j\) it has value
\[
                  \delta u_i\otimes v_j^0+v_i^0\otimes\delta u_j             \tag{7}
\]
tensored with the base factors in other modes. If its total vanishes, each such component vanishes separately. For a nonanchor \(i\), choose any anchor \(j\); the second term in (7) vanishes and \(v_j^0\ne0\), so \(\delta u_i=0\). For an anchor \(i\), choose a different anchor \(j\) and project (7) in the \(i\)-th factor onto the orthogonal complement of \(v_i^0\) within \(W_i\). This forces \(\delta u_i=\alpha_i v_i^0\). For each pair of anchors (7) now gives \(\alpha_i+\alpha_j=0\); the three pair equations give all \(\alpha_i=0\). Thus the map is injective. Since the four support weights are disjoint, the full derivative of (4) has rank \(2M+2\). Write \(\mathcal L_{\rm coll}\) for its image.

Formulae (6)–(7) show that the support of \(\mathcal L_{\rm coll}\) is contained in the forbidden support described in condition 2, precisely in the base word, the one-nonbase words, the two-nonbase words obtained by varying one mode and one different anchor, and the anchor triple. Its cardinality is at most \(1+M+3M+1=4M+2\). When every \(n_i=2\), the two-nonbase words are exactly the pairs with at least one of the three anchors, hence \(3(d-3)+3=3d-6\); the total support size is \(1+d+(3d-6)+1=4d-4\).

This full-rank chart at its boundary is a key distinction from a parameterization by the colliding summands themselves. It will enable a volume calculation once independent additional summand directions have been supplied.

## 3. Adding \(r-2\) independent summands by grouping

Suppose the grouping condition holds. Relabel the three nonempty groups as \(G_1,G_2,G_3\) and put \(E_h=\bigotimes_{i\in G_h}V_i\), so \(V=E_1\otimes E_2\otimes E_3\) and \(\dim E_1,\dim E_2\ge r\), \(\dim E_3\ge2\). Choose one anchor from each group in the collision construction above. In each grouped space use the coordinate tensor basis, with first vector \(e_h\) the all-base word and second vector \(f_h\) its anchor second-symbol word. Let \(W_h^{\rm grp}=\operatorname{span}(e_h,f_h)\), and name the remaining coordinate basis vectors of \(E_1,E_2\) as \(e_{h,j}\), \(j\ge3\). Every such vector is decomposable in its original modes.

Pick \(r-2\) nonzero real decomposable vectors \(b_j\in E_3\), \(3\le j\le r\), whose projective lines are pairwise distinct and all different from that of \(e_3\). This is possible in any nonempty group of modes of dimensions at least two: varying one factor through distinct lines suffices. Use the following original rank-one tensors as additional summands:
\[
                         a_j^0=e_{1,j}\otimes e_{2,j}\otimes b_j .
\]
Their original tangent spaces \(T_j=T_{a_j^0}S\) are contained in their grouped three-way rank-one tangent spaces
\[
 \widetilde T_j=
 E_1\otimes e_{2,j}\otimes b_j
 +e_{1,j}\otimes E_2\otimes b_j
 +e_{1,j}\otimes e_{2,j}\otimes E_3.                             \tag{8}
\]
We prove that the sum \(\mathcal L_{\rm coll}+\sum_{j=3}^r \widetilde T_j\) is direct. It then remains direct for the original tangent spaces, each of dimension \(M+1\).

Decompose the ambient space into fibers indexed by the coordinate indices of \(E_1,E_2\), each with value in \(E_3\). Treat the first two coordinates in each space as a single two-dimensional block, with all other coordinates individual. By (8), a grouped tangent \(\widetilde T_j\) is supported only in row \(j\) or column \(j\). Its \((j,j)\) component ranges in \(E_3\); other components range in the line of \(b_j\). Two distinct such tangents overlap in support only at the cross positions \((j,k)\) and \((k,j)\), and there their lines \(b_j,b_k\) are independent. In particular their sum alone is direct. It has zero component on the \(W_1^{\rm grp}\otimes W_2^{\rm grp}\) block.

We need the following precise support properties of \(\mathcal L_{\rm coll}\):
* it is zero in every fiber with both row and column indices outside their first two;
* its projection on a fixed external row \(i\ge3\) and the first-two column block is contained in
\[
 {\cal D}_2=\operatorname{span}\{ e_2\otimes e_3,\ 
                  f_2\otimes e_3+e_2\otimes f_3\}
      \subset W_2^{\rm grp}\otimes E_3,                         \tag{9}
\]
where \(W_2^{\rm grp}=\operatorname{span}(e_2,f_2)\) denotes the second grouped two-dimensional coordinate block. There is the symmetric statement for a fixed external column and the first-two row block, with group indices 1 and 2 exchanged.

To verify these properties without assuming any grouped identifiability, consider \(B(0,0,v^0,s)\) for \(s>0\). The two grouped rank-one coordinate directions in (5) are exactly
\[
        (e_1\pm t f_1)\otimes(e_2\pm t f_2)\otimes(e_3\pm t f_3),
        \qquad t=\sqrt{s}.
\]
The derivative of the original chart at this parameter point lies in the linear sum of the two **grouped** rank-one tangent spaces, by direct differentiation of (5). Those tangent spaces do not have any component with both row and column external, because varying one group changes at most one of those two coordinate blocks. For a fixed external row, the projection onto the first-two column block and \(E_3\) is contained in the two-plane spanned by
\[
                 (e_2+t f_2)\otimes(e_3+t f_3),\quad
                 (e_2-t f_2)\otimes(e_3-t f_3).
\]
Taking their half-sum and their difference divided by \(2t\) gives two vectors with independent limits \(e_2\otimes e_3\) and \(f_2\otimes e_3+e_2\otimes f_3\). Therefore these two-planes converge in the Grassmannian to (9). The derivative of (4) is continuous down to \(s=0\), so each of its projected vectors lies in the stated limiting two-plane. This gives the properties in all coordinates, including directions in nonanchor modes inside each group. The same argument works for external columns.

Now suppose a vector in \(\mathcal L_{\rm coll}\) equals a sum of vectors in the \(\widetilde T_j\). In external-external fibers the left side vanishes, and the independence of the extra lines just proved forces each corresponding right-hand contribution to vanish separately. In the first-two by first-two block the right side vanishes, so the left side does as well. On an external row \(j\) and the first-two column block, the right side equals a vector in \(\operatorname{span}(e_2,f_2)\otimes b_j\) from that single extra tangent, if this row is selected, or is zero otherwise. Its intersection with the two-plane (9) is trivial: if
\[
 \alpha e_2\otimes e_3+\beta(f_2\otimes e_3+e_2\otimes f_3)
                 \in \operatorname{span}(e_2,f_2)\otimes b_j,
\]
the coefficient in \(f_2\) gives \(\beta e_3\in\mathbb R b_j\), hence \(\beta=0\) by the distinct lines; the \(e_2\) coefficient then gives \(\alpha=0\). The same reasoning applies to external columns. All components of the equation are therefore zero, proving the asserted directness.

Use smooth local coordinate charts \(a_j(\theta_j)\) of the original rank-one manifold near \(a_j^0\), each with \(M+1\) variables, and define
\[
                   F(c,u,v,s,\theta)=B(c,u,v,s)+\sum_{j=3}^r a_j(\theta_j). \tag{10}
\]
At the chosen base point with \(s=0\) its derivative has independent images \(\mathcal L_{\rm coll},T_3,\ldots,T_r\) by this directness. Hence its rank is \(2(M+1)+(r-2)(M+1)=r(M+1)\), equal to the total parameter dimension.

For the grouping condition generic complex identifiability requires no extra assumption: a generic original rank-\(r\) decomposition, viewed in the three grouped spaces, has first two grouped factor matrices of Kruskal rank \(r\), since \(\dim E_1,\dim E_2\ge r\); the third has Kruskal rank at least two. These generic rank properties hold for the decomposable columns used here because the ambient coordinate tensor basis consists of decomposable columns (for the third group choose two distinct lines, and generically every pair is independent). Thus the sum of the three Kruskal ranks is at least \(2r+2\). Kruskal's theorem [3] asserts uniqueness up to permutation and factor scalings of the resulting three-way decomposition, and its rank is \(r\). Any original decomposition is also a grouped decomposition, so it must agree in its grouped rank-one summands, hence in the original rank-one tensors. This proves the required generic complex identifiability.

## 4. Adding independent summands using coordinate codes

We give another sufficient construction, independent of grouping. For any coordinate word \(w=(w_1,\ldots,w_d)\) let \(e_w\) be its rank-one coordinate unit tensor. The tangent space of \(S\) at \(e_w\) is exactly the coordinate span of all words within Hamming distance at most one of \(w\): varying one factor gives precisely the corresponding coordinate directions and no others. This tangent space has dimension \(1+M\).

Select \(r-2\) words from a distance-three code such that each of their radius-one balls avoids the forbidden support of §2. Their balls are pairwise disjoint by the triangle inequality. Hence their coordinate tangent spaces are linearly independent of each other and of the image \(\mathcal L_{\rm coll}\) of (6). Use the selected \(e_w\) as \(a_j^0\) in (10). The same full derivative rank \(r(M+1)\) follows. Unlike the grouping argument we make no claim that these codewords prove generic complex identifiability; it is the hypothesis of the theorem in this construction.

For any distance-three code, each word of the forbidden support is in at most one radius-one ball. Removing the centers of all balls meeting that support deletes at most \(4M+2\) centers, by the support calculation. This proves (2) when some centers remain, and rank two has the chart (4) without extras. In an all-binary format at most \(4d-4\) centers are removed. To obtain the explicit count in (3), put \(h=\lceil\log_2(d+1)\rceil\). Select \(d\) different nonzero columns in \(\mathbb F_2^h\) and take the kernel of the resulting parity-check matrix. Its dimension is at least \(d-h\), and no vector of weight one or two is in the kernel because the columns are nonzero and pairwise distinct. Its kernel therefore has distance at least three and size at least \(2^{d-h}\). The claimed shortened Hamming-code range follows. For arbitrary product alphabets, greedily choose a word and delete all words of distance at most two from it, repeating until every word has been removed. Each deleted radius-two ball has the displayed size \(1+\sum_i(n_i-1)+\sum_{i<j}(n_i-1)(n_j-1)\) and selected centers have mutual distance at least three. The number selected is at least the ratio of the total number of words to the ball size, proving the additional explicit criterion.

## 5. Volume and inverse-condition divergence from the full chart

The remaining proof is common to both constructions (and to rank two). Suppose (10) has the full derivative rank \(D_0=r(M+1)\) at the stated base point with \(s=0\). We take the parameter coordinates in a small rectangular neighborhood of that point, with \(0<s<\epsilon_0\) and all other parameter coordinates in a fixed positive-volume open bounded box \(Q_0\). Shrink it as follows.

There is a projection onto \(D_0\) suitable ambient coordinates whose derivative composed with \(F\) is invertible at the base point. The ordinary inverse function theorem into \(\mathbb R^{D_0}\) gives an open neighborhood including \(s=0\) on which that composition is one-to-one with smooth inverse. Shrink the chosen rectangular box into this neighborhood. Consequently \(F\) is injective on the box and induces a smooth immersion there, including at \(s=0\). Its Euclidean \(D_0\)-volume Jacobian is uniformly bounded below by a positive constant on a sufficiently small closed box, by continuity of the derivative and its full rank at the base point. Also the outputs have uniformly bounded Frobenius norms and \(\|\partial_s F\|\) is bounded above there, since \(F\) is smooth at \(s=0\). These are ambient output bounds, not bounds on the two summands (5), which diverge.

For almost every parameter in the box with \(s>0\), the tensor has rank exactly \(r\), is real identifiable in the sense of the hypothesis, and is in the smooth identifiable locus on which the local decomposition inverse is well defined. We justify the generic assertion rather than assume it from local dimension alone. For \(s>0\), the map from \((c,u,v,s)\) to the ordered chart coordinates \((\lambda_+,u_+),(\lambda_-,u_-)\) of two rank-one tensors given by (5) is a local diffeomorphism: \(t=(\lambda_+-\lambda_-)^{-1}>0\), \(c=\lambda_++\lambda_-\), \(u=(u_++u_-)/2\), \(v=(u_+-u_-)/(2t)\), \(s=t^2\) are its explicit inverse where both scalars are nonzero. Shrink the small-\(s\) range to ensure they are nonzero for the bounded \(c\)-interval. The other summand charts are ordinary rank-one coordinates. Thus for positive \(s\), our parameters range locally over open subsets of the real rank-one parameter manifold to which the generic complex identifiability assumption applies. The exceptional proper complex algebraic subset of the complex rank-one parameter manifold has real measure zero in such a chart: it cannot contain a nonempty real open chart, because the chart extends as a parametrization with algebraically independent complex coordinates and a nonzero polynomial cannot vanish on an open real coordinate box. The same holds for the nonsmooth and nongeneric-rank loci and for failure of the local inverse (the full chart shows the addition map attains its expected derivative rank). We may therefore discard parameters of Lebesgue measure zero in the positive-\(s\) box. No generic assertion at the boundary \(s=0\) is required.

At a nonexceptional parameter the inverse \(\Psi\), locally ordered according to the displayed summands, satisfies
\[
 D\Psi(F)[\partial_s F]=
                  (\partial_s a_+,\partial_s a_-,0,\ldots,0)
\]
by the chain rule along the chart with other parameters fixed. Permutation of components does not change the norm. From (5), differentiating the first summand gives
\[
 \partial_s a_+
   =-\frac{1}{4s^{3/2}}p(u+\sqrt{s}\,v)
    +\left(\frac c2+\frac1{2\sqrt{s}}\right)
                  \frac{1}{2\sqrt{s}} Dp(u+\sqrt{s}\,v)[v].     \tag{11}
\]
The second term is uniformly \(O(s^{-1})\) on the parameter box, because \(c,v,u\) remain bounded and \(p\) is polynomial. The norm of the first term is at least \(1/(4s^{3/2})\), since the all-base coordinate of \(p\) equals one identically; indeed the second term has zero all-base coordinate, giving this lower bound for the derivative norm even without a triangle inequality. As \(\|\partial_s F\|\) is uniformly bounded above, we obtain constants \(c_1,\epsilon>0\) with
\[
                         \kappa(F)\ge c_1s^{-3/2}\qquad(0<s<\epsilon) .      \tag{12}
\]
We used the actual local derivative of the inverse decomposition, not a comparison of finite decomposition differences at nonidentifiable points. The condition number is the operator norm in the Frobenius norms in §1, so (12) follows directly from testing the nonzero vector \(\partial_sF\).

The area formula for an injective immersion gives the induced volume density of its image as the Euclidean Jacobian \(\sqrt{\det((DF)^T DF)}\) relative to parameter volume. On the nonexceptional positive-\(s\) box the image is in \(M_r\), of dimension \(D_0\) (generic identifiability and the full derivative rank give this dimension). Thus this area formula is exactly for the induced volume used in the problem. The Gaussian weight is uniformly bounded below by a positive constant on the image, because \(\|F\|\) is bounded and the normalization \(Z\) of the given probability model is finite and positive. Therefore, for \(K\) large enough, integrate over the portion of the box with \(0<s<(c_1/(2K))^{2/3}<\epsilon\), deleting the null exceptions. By (12) it lies in \(\{\kappa>K\}\), and its mass is at least a fixed positive constant times this interval length times \(|Q_0|>0\). This proves the tail lower bound in (1). It also gives directly
\[
 \int\kappa^p\,d\mu\ge c_2\int_0^\epsilon s^{-3p/2}\,ds=\infty
              \qquad(p\ge2/3),
\]
or the same follows from the tail integral formula. The construction remains valid for every input law whose density is bounded below by a positive constant on a neighborhood of this bounded chart image, in particular for the comparable densities of [1]. No sharp upper tail or finiteness of lower fractional moments is claimed.

## 6. Identifiability classification for the binary three-way family

We include the exact classification in the scope claim. For format \(2\times m\times n\), \(2\le m\le n\), all ranks \(2\le r\le m\) are generically complex identifiable by the grouping proof (each group a single mode and the last two groups of dimension at least \(r\)).

Conversely if \(r>n\) or \(r>2m\), the dimension of the rank-one tuple parameter variety is \(r(m+n)>2mn\), the dimension of the whole ambient tensor space, so a generic sum cannot have only finitely many decompositions. Here \(m+n=1+(2-1)+(m-1)+(n-1)\) is the affine rank-one cone dimension. The strict inequality for \(r>n\) follows from \(n\ge m\), and for \(r>2m\) follows directly. Thus generic complex identifiability is impossible in these cases.

It remains \(m<r\le\min(n,2m)\). For a generic collection of \(r\) rank-one summands, view the tensor as a flattening from \((\mathbb C^n)^*\) to \(\mathbb C^2\otimes\mathbb C^m\). Its image is an \(r\)-dimensional subspace \(U\) spanned by \(r\) linearly independent rank-one matrix factors, and the last-mode factors are independent since \(r\le n\). These generic independence assertions hold because one may use \(r\) distinct coordinate rank-one matrices and \(r\) independent last-mode vectors. Thus the flattening has rank \(r\), and no decomposition of smaller rank is possible.

The projective rank-one matrix variety \(X=\mathbb P^1\times\mathbb P^{m-1}\) in \(\mathbb P^{2m-1}\) has dimension \(m\). Its intersection with \(\mathbb P(U)\), of dimension \(r-1\), has local dimension at least
\[
                         m+(r-1)-(2m-1)=r-m>0
\]
at each intersection point by the projective dimension theorem. In particular a basis rank-one line can be varied in a positive-dimensional component of the intersection while staying outside the hyperplane spanned by the other basis lines (the original line is outside). Replacing that basis vector by any of infinitely many nearby rank-one lines gives another basis of \(U\). Expressing the same flattening in that new basis gives an \(r\)-term tensor decomposition with nonzero last vectors (the flattening onto \(U\) is surjective). Different choices of the replacement line, beyond the finitely many original lines, give genuinely different unordered rank-one summands. Hence generic complex identifiability fails also in this last range. This completes the classification \(r\le m\).

## 7. References and limits

[1] C. Beltrán, P. Breiding and N. Vannieuwenhoven, *The Average Condition Number of Most Tensor Rank Decomposition Problems Is Infinite*, Found. Comput. Math. 23 (2023), 433–491, DOI 10.1007/s10208-022-09551-1, [arXiv:1903.05527](https://arxiv.org/pdf/1903.05527). Actual preprint §1.4, Theorems 1.5–1.6, Conjecture 1.8, Lemma 4.3 and §4 proof directly checked. The Gaussian identifiable tensor model, rank-two mean divergence, the smaller-format extension and its asymptotic range are prior. Their Lemma 4.3 gives a Jacobian bound under the smaller-format identifiability assumption. Here the explicit smooth collision chart and grouped or code tangent support give full-rank Jacobians in the asserted additional ranges, including formats with dimensions two. The rank-two mean conclusion is not new.

[2] A. Townsend, *Open Problems in Numerical Linear Algebra*, [TR-05](https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/tensor-computations/TR-05/README.md), last checked September 10, 2026, accessed 1 January 2027; exact volume-weighted model and scope of the original conjecture.

[3] J. B. Kruskal, *Three-way arrays: rank and uniqueness of trilinear decompositions, with application to arithmetic complexity and statistics*, Linear Algebra Appl. 18 (1977), 95–138. Standard three-way uniqueness theorem, imported for the grouping criterion, not asserted as new.

This proves the literal infinite mean for all admissible binary three-way formats and broader grouped and coding ranges, together with a quantitative fractional-moment obstruction. It does not settle all identifiable formats; neither generic identifiability from code packing, exact global tail exponent, nor the separate angular-condition-number conjecture is claimed.

[4] P. Breiding and N. Vannieuwenhoven, *On the average condition number of tensor rank decompositions*, IMA J. Numer. Anal. 40 (2020), 1908–1936, [arXiv:1801.01673](https://arxiv.org/abs/1801.01673). This earlier paper does prove divergence in binary-mode three-way formats for **independently sampled Gaussian factor matrices**, i.e. a different input measure on decompositions. The present chart proves divergence under the identifiable-output volume law explicitly asked in [1,2]. The distinction of sampling models is essential; no first binary-format divergence claim is made without the measure qualification.

## Review and prior-scope receipt

Three independent cold proof reviews reconstructed the full boundary derivative and anchor support, grouped tangent-fiber independence, coordinate code packing, local chart diffeomorphism and null algebraic exceptions, induced output volume and inverse derivative bound, and exact binary-three-way rank classification. Direct current primary-source checks of the original conjecture and the nearby Gaussian-factor and volume-law results, together with targeted searches for the grouped/packing and fractional-moment claims, found no exact overlapping result. Broad live WRS (14,045 records), AIRR (5,274 records) and full own repository snapshot eb5c316 exact aliases were screened with no matching tensor-conditioning manuscript. The scope is the identifiable-output volume measure, with previously solved mean-divergence cases explicitly credited, and the additional group/code families and tail lower bound. No unrestricted higher-rank or sharp tail upper bound is asserted.