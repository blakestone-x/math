# Elimination and attachment for rooted Ising cumulants

1 January 2027 · [Summary and checks](README.md)

## 1. Statement

On a finite loopless multigraph $X$ with finite positive couplings let

$$
Z_X(h)=\sum_{\sigma\in\{-1,1\}^{V(X)}}\exp\left(
\sum_{ij\in E(X)}J_{ij}\sigma_i\sigma_j +\sum_j h_j\sigma_j\right),
\quad
L_X(y)=-\log\frac{Z_X(\mathrm i y)}{Z_X(0)},\quad M_{X,x}=\partial_{y_x}L_X.
$$

Parallel edges have separate terms. Use Taylor series at zero. For a list of $2k$ sites write

$$
 C_X(i_1,\ldots,i_{2k})=\partial_{i_1}\cdots\partial_{i_{2k}}L_X(0)
 =(-1)^{k-1}\kappa_X(\sigma_{i_1},\ldots,\sigma_{i_{2k}}).
$$

Put $C_X=0$ for odd lists and extend multilinearly to sums of spins. The symbol $\succeq$ means coefficientwise comparison of multivariate series.

Let $\pi:H\to G$ be a finite cover of a connected base with the same couplings on corresponding edges. Write $S_j=\sum_{\pi z=j}\sigma_z$. Our comparison, at a specified lift $x$ of $a$, is

$$
 C_H(\sigma_x,S_{j_2},\ldots,S_{j_{2k}})
 \ \ge\ C_G(a,j_2,\ldots,j_{2k}). \tag{1}
$$

Call the comparison **strict on nontrivial components** if it is strict for every list whenever the component of $x$ has degree greater than one over $G$. The component degree counts the sheets of that component. If the degree is one, equality holds because a joint cumulant vanishes across independent components. We can always restrict to the component of $x$. Equivalently, (1) compares the coefficients of $M_{H,x}(\pi^\ast y)$ with those of $M_{G,a}(y)$. Differentiate at the single site before tying the variables.

**Theorem.** Suppose every block of $G$ with nontrivial transport is a cycle. Then (1) holds for every $k\ge1$, every list, every lift and every choice of edge strengths. It is strict on nontrivial components.

Here blocks are the maximal biconnected pieces and the bridges. Two parallel edges count as a cycle. Trivial transport on a block means that every closed walk there fixes all sheet labels, equivalently its restricted cover is a union of separate copies. A cactus, in which every block is a bridge or a cycle, meets the hypothesis with no condition on the cover.

This is the corresponding case of [Watanabe, Conjecture 12.5 and Remark 12.7](https://arxiv.org/pdf/2612.02542v2), abbreviated W. We use the [December repeated-mark argument](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/marks.md). The additional case where the two ends of a suppressed path coincide downstairs is the step that closes the induction on a cactus.

## 2. Positive coefficients and repeated marks

We use the signed cumulant inequality and monotonicity under increasing a ferromagnetic interaction from [Camia, Jiang and Newman, corrected proof, Theorem 1 and Remark 1](https://arxiv.org/pdf/2611.09151). This applies to lists with repetitions. In particular enlarging the edge set cannot lower any coefficient of $L$ or $M$ for the sites already present. A discarded vertex can first be isolated. Tying variables preserves coefficientwise inequalities.

On a connected graph with strictly positive couplings all the even signed cumulants are strictly positive. We recall a proof to ensure strictness for every list. For two specified sites $u,v$, possibly identical, duplicate the spins and use

$$
 \partial_u\partial_v L_X(y)=
 \tfrac12\langle(\sigma_u-\tau_u)(\sigma_v-\tau_v)\rangle^{\otimes2}_{\mathrm i y}.
$$

The disagreement set contains $u,v$ in any nonzero summand. On it the fields cancel, crossing interactions cancel, and internal interactions double. Expand the doubled interactions on this set in exponential series. Summing spins requires odd degree at $u,v$ when they differ and even degree everywhere else. When $u=v$ all degrees are even. Extract the connected component of $u$ in the positive-multiplicity edges, allowing an isolated $u$. It contains $v$ by parity. On the complement the two spin sums resume without restriction. Consequently

$$
 \partial_u\partial_v L_X(y)
 =\sum_{U\supseteq\{u,v\}} c_U
 \left(\frac{Z_{X-U}(\mathrm i y)}{Z_X(\mathrm i y)}\right)^2,
 \qquad c_U\ge0.
$$

Here the constants include the factor from the two differences and the spin sums on the extracted component. For $U=V(X)$ a path between the marks together with a doubled spanning tree shows $c_U>0$, using the empty path for identical marks. The single-vertex graph is included. Each ratio is a positive constant times $\exp(L_X-L_{X-U})$, coefficientwise nonnegative by monotonicity. All quadratic coefficients of $L_X$ are positive by the displayed formula at zero. Hence the full-set summand supplies every monomial of even degree.

**Repetition rule.** To prove (1) for a fixed cover and couplings it is enough to prove it on distinct lists, including order two. Strictness on distinct lists lifts to strictness on every list in components of degree at least two.

Indeed $\partial_b^2L=1+(\partial_b L)^2$ because $\sigma_b^2=1$. For a nonempty even list $I$, differentiation gives

$$
 C_X(b,b,I)=\sum_{J\subseteq I} C_X(b,J) C_X(b,I\setminus J). \tag{2}
$$

The subsets are of the labeled positions. Every nonzero factor has smaller order. For order two with identical marks retain the term at $x$ itself, equal to one. Otherwise proceed by induction on the order. If the root repeats, retain only the summand with that second lift equal to $x$, and use (2) and the two smaller comparisons. If a pair of nonroot marks repeats, keep the terms where both use one common lift $z$. In each product of (2) apply induction first to the factor without $x$, rooted at $z$. Its base bound is independent of $z$. Summing the other factor over $z$ then gives the comparison rooted at $x$. All omitted terms are nonnegative. On a component with at least two sheets we can omit a term with distinct lifts of the repeated mark and all sites in this component. It is strictly positive by the preceding paragraph.

## 3. Removing a vertex of degree at most two

Let $z$ be a leaf or a vertex of degree two, with the two slots in the latter case leading to $u,v$. Suppose that (1), with its stated strictness, holds on the reduced cover below. Then it holds on the original cover.

For a leaf, remove $z$ and its fiber. For degree two with strengths $J_1,J_2$, trace out $z$ at zero field. The weight on its two incident slots is

$$
 2\cosh(J_1\sigma_u+J_2\sigma_v)
 =c\exp(K\sigma_u\sigma_v),\qquad
 \tanh K=\tanh J_1\tanh J_2,\qquad c>0. \tag{3}
$$

The same constants apply at every lift. For $u\ne v$ the replacement edge with strength $K>0$ has the composed matching. The reduced base stays connected, and suppression gives a bijection of components preserving sheet degrees. Constants in (3) cancel from normalized expectations.

**The return to the same vertex.** If $u=v$, the new downstairs bond is constant. The reduced base is $G-z$. Upstairs let $H_0$ be the cover of $G-z$ obtained by removing the fiber of $z$ and all its incident bonds. Tracing out the spins instead gives a model $H_+$ on the same vertices with one extra bond of strength $K$ for each suppressed path between distinct lifts of $u$. A bond whose ends agree is constant and is omitted. These extra bonds preserve or increase every signed cumulant by Section 2. Thus for all lists of remaining types we have the comparisons

$$
 C_{H_+}(\sigma_x,S_{j_2},\ldots)
 \ \ge\ C_{H_0}(\sigma_x,S_{j_2},\ldots)
 \ \ge\ C_{G-z}(a,j_2,\ldots). \tag{4}
$$

We apply induction to $H_0$. The graph $H_+$ need not be a cover.

For strictness, restrict the starting cover to a connected component of degree at least two. The traced graph $H_+$ is connected, since paths through the removed sites have been replaced by edges or constant returns. If $x$ already lies in a multisheet component of $H_0$, use induction. Otherwise a new bond joins its component $A$ to another component $B$. Add this bond first, with endpoints $i\in A,j\in B$. The increase of $L$ on their union is

$$
 -\log\big(1-\tanh K\,M_{A,i}M_{B,j}\big).
$$

This follows by expanding the bond weight and using zero-field spin symmetry for the normalization. Its linear term in the product already gives strict gain. Differentiate the first factor at $x$, and put all other marks on $B$. The first derivative is positive at zero and the second factor has every odd coefficient positive. This choice is available because $B$ covers every remaining base site. Further bonds preserve the gain.

**If $z$ is marked.** By Section 2 it suffices to handle distinct marks. Thus $z$ occurs at most once. At degree two the conditional mean is

$$
 \mathbb E(\sigma_z\mid\text{remaining spins})
 =\alpha\sigma_u+\beta\sigma_v,\qquad
 \alpha,\beta=\tfrac12\big(\tanh(J_1+J_2)\pm\tanh(J_1-J_2)\big). \tag{5}
$$

Both coefficients are strictly positive. For a leaf the single coefficient is $\tanh J_1$. Formula (5) also holds on coincident slots, with coefficient $\alpha+\beta$ there. Replacing a mark occurring once by its conditional mean preserves every moment in the moment–cumulant expansion. Upstairs a specified lift therefore gives two specified neighbor lifts. A fiber sum gives the corresponding neighbor fiber sums by bijectivity in each slot. When $u=v$ these two sums are the same, even if the two matchings differ. Apply the reduced comparisons, including (4) in the coincident case. The new lists may have repetitions, which is why the induction hypothesis includes them. All positive weights preserve strictness. Applying (2) now completes the degree reduction.

A cactus with more than one vertex has a leaf block. A bridge there ends in a leaf. On a cycle pick any vertex except the possible articulation. Suppression shortens the cycle until only the two-edge return remains, which (4) removes. The one-vertex base is immediate. This already proves the theorem for every cactus.

## 4. Attaching a block with trivial transport

Here is the additional argument for arbitrary untwisted blocks. Let $B$ be a connected base with a cover $D$ satisfying (1) with strictness on nontrivial components. Attach a connected graph $T$ at one shared vertex $v$, using one separate copy per lift of $v$. No other new vertex or edge is shared. We prove the comparisons for this enlarged cover. We can restrict to a connected component of $D$ of degree at least two, since each attached copy meets just one lift of $v$.

**Root on the attached side, including $v$.** Let $x$ be in the chosen copy of $T$ and let $Y$ consist of $D$ and every other copy, with contact $z$ for the chosen copy. Give all fields at the contact $z$ to the chosen copy and field zero there on $Y$. On the base give the contact field to $T$ and zero there on $B$. The remaining fields are the pulled-back fields on their sites. Write $N=M_{Y,z}$ at these fields and $N_0=M_{B,v}$ with the stated zero at $v$. Then $N\succeq N_0$ by removing the other copies and using the comparison for $D$. We have

$$
 M_{\rm enlarged,x}=M_{T,x}
 +(\partial_v M_{T,x})\,\frac{N}{1-M_{T,v}N}. \tag{6}
$$

Indeed, matching the two contact spins multiplies the two spin sums by $(1-M_{T,v}N)/2$. The formula also applies to $x=z$ by varying the contact angle on the $T$ side. Downstairs use $N_0$ instead. The difference has nonnegative coefficients. The linear coefficient of $N-N_0$ is strictly positive in every angle variable. For the variables of $B-v$ this follows from the comparison for $D$. For the other variables use a different copy of $T$ in this connected component, including its contact for the $v$ variable. The corresponding two-point correlations from $z$ are strictly positive and $N_0$ lacks these variables.

For a monomial of odd degree, take all its factors from $B-v$ in $N-N_0$ if their number is odd. The coefficient is strictly positive by the comparison on $D$, and the remaining even list is supplied by $\partial_v M_{T,x}$. If the number of factors from $B-v$ is even, take them and one of the attached-side variables in $N-N_0$. That coefficient comes from a connected graph $Y$ with the indicated marked sites, including a different attached copy, and $N_0$ has no such term. This proves strictness already from the term of (6) linear in $N$.

**Root in $B-v$.** Work first with distinct marks. In tangent variables $z_j=\tan y_j$, W, Lemma 7.18(i),(iii) compares the root magnetization series on $D$ and $B$ coefficient by coefficient when the root-type angle is zero and lift variables of each type are tied. Its hypotheses are just the distinct-mark comparisons on $D$ at all roots. In more detail, the normalized spin polynomial in the $z_j$ is the sum over disjoint even subsets of products of their signed cumulants times their monomials, with one minus sign per subset. Separating the subset through the root and successively dividing by vertex-deleted polynomials gives the comparison in that lemma. This is a comparison **in the tangent variables**, before substitution.

Tracing out all copies of $T-v$ replaces the variable $z_v$ in those series by $M_{T,v}$ with the entire contact angle assigned to $T$. To see this, at prescribed contact spin $s$ the weight from $T$ is $Z_T(\mathrm i y)(1+\mathrm i s M_{T,v})/2$. The common factor is independent of the exterior root angle. At other sites of $B$ use $z_j=\tan y_j$. These substitutions have nonnegative coefficients and zero constants. The zero angle at the root type is legitimate since that type occurs only at the specified mark. This proves the desired weak inequality.

For strictness let $l$ be the number of other marks in $T$, including $v$ if marked. Choose exponent $b=0$ for $l=0$, $b=1$ for odd $l$ and $b=2$ for positive even $l$. Consider the coefficient before substitution of $z_v^b$ times the product of the other exterior marked variables. This is the same as the corresponding coefficient in the angles, since no individual exponent exceeds two and $\tan y=y+O(y^3)$. Its difference is strictly positive by (1) on $D$, allowing a repeated contact when $b=2$. And $M_{T,v}^b$ supplies the desired attached marks with positive coefficient. For $b=2$ split their even list into two odd lists. This proves strictness. The repetition rule finishes the attachment step.

## 5. Conclusion

Induct on the number of base vertices. An untwisted leaf block is covered by Section 4. A twisted leaf block must be a cycle, so Section 3 applies. Every reduction preserves the block hypothesis, since the remaining transport on a shortened cycle is its original transport and other blocks are unchanged. This proves (1) at every order. A one-sheet component gives equality for every list and every component of higher degree gives strict inequality for every list.

The same steps apply to any initial cover already satisfying (1) with the stated strictness, followed by an arbitrary succession of such leaf attachments. Neither the order of the cycle permutations nor the group they generate enters the proof.
