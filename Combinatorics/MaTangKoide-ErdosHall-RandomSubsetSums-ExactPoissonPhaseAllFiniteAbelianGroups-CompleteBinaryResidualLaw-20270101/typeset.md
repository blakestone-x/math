# The exact Poisson phase transition for random subset sums: the 1978 Erdős–Hall necessity conjecture is false

Blake Stone — January 1, 2027

## Abstract

In 1978 Erdős and Hall proved an empirical Poisson law for random subset sums under their Condition A, requiring a vanishing proportion of elements of each fixed order, and explicitly suggested that this condition was necessary. We disprove that suggestion and replace it by an exact necessary and sufficient condition. Let \(a_1,\ldots,a_k\) be independent uniform elements of a finite abelian group \(G\) of order \(N\), and suppose \((2^k-1)/N\to\lambda\in(0,\infty)\). We determine exactly when the numbers of nonempty subset representations have the Poisson limit: this holds at zero, and jointly at every fixed number of distinct prescribed group elements, if and only if \(|2G|\to\infty\). The empirical probability distribution of representation counts converges to \(\operatorname{Poisson}(\lambda)\) in the same regime and only in that regime. If \(|2G|\) stays bounded along a subsequence, the group has a growing elementary two-group factor and a fixed finite residual factor. We determine explicitly the limiting distribution at each prescribed element and the random limiting empirical count distribution in this entire complementary regime. The proof uses a Boolean column-space dichotomy and Smith normal form: when the maximum number of Boolean patterns is attained by a genuinely deficient matrix, the first nonunit Smith invariant is exactly two. As an arithmetic application we obtain joint Poisson laws and the empirical residue-class occupancy profile of divisors supported on a large-prime band, conditionally on the number of prime factors in that band, uniformly through every integer modulus.

Erdős and Hall's 1978 Poisson theorem under Condition A, Ma and Tang's 2026 prime-order relative void estimates and Koide's October 2026 constant-accuracy covering threshold for cyclic and generator-restricted groups are important antecedents and explicitly credited. We do not claim a new resolution of the earlier covering threshold question, nor a universal sharp covering-window law. The present result is a distinct exact phase classification at finite mean and with no group generator restriction.

## 1. Historical and mathematical context

Erdős and Rényi (1965) and Erdős and Hall (1978) studied subset sums of \(k\) independently sampled uniform elements of a finite abelian group \(G\), including the covering threshold. The later random-set formulation takes a uniformly random \(k\)-element subset; when \(k=O(\log |G|)\), conditioning on distinctness transfers convergence in probability or in distribution. Ma and Tang [1] answered Erdős Problem 543, and in their revised March 2026 version, Problem 4.1 asks for the sharp worst-case second-order threshold. The directly retrieved October 2026 preprint of Koide [2] goes further: its Theorem 1 and Corollary on all orders give the sharp second-order threshold to constant accuracy, including cyclic groups of every order. Another published proof of the worst-case coefficient by Cinna Davis [3] uses mixed binary and ternary groups. None of those thresholds is asserted here as new.

We study the full count distribution at the earlier, critical mean-one-scale occupancy transition. The exact historical target is [7], printed pp. 448–449. Its Theorem 1 proves \(d(r)\sim N e^{-\lambda}\lambda^r/r!\) in probability when \(k=\log_2N+O(1)\), under Condition A: for each fixed positive integer \(l\), the number of group elements of order exactly \(l\) is \(o(N)\). Immediately thereafter, on printed p. 449, the authors explicitly propose that Condition A is necessary for that theorem. We show it is not: the exact criterion is \(|2G|\to\infty\), and growing elementary three-groups are counterexamples to the necessity assertion. Our proof also gives all joint fixed-residue laws and an explicit classification of the entire regime where the Poisson law fails. Earlier [7, Lemma 1, pp.450–451] already characterizes the full Boolean-cube intersection of a real subspace, and its proof of Theorem 1 uses determinant/torsion bounds (printed p.453). These important historical matrix ingredients are expressly prior. The new argument identifies the first nonunit invariant exactly as two in the critical exceptional configurations. Ma and Tang [1, Lemmas 2.2–2.3, Proposition 3.1] developed a Boolean column-space factorial moment argument for prime groups, including relative void probabilities at means that grow as small powers of \(\log p\). Koide [2, Theorem on relative void estimate] obtains a linear-in-\(k\) growing-mean result for groups with minimum generator number \(d(G)\) limited by \(d(G)\log k\le\delta k\). We use the Boolean-column perspective, but replace prime-field rank by an exact first nonunit Smith invariant criterion, allowing arbitrary groups, including those with exponentially many two-torsion elements. In particular, the positive and negative phases are both identified.

A separate historic connection is Erdős's 1979 Astérisque paper [4], printed p. 81, asking for the density threshold for integers having a divisor \(D>1\) congruent to 1 modulo \(m\), with \(D<\exp(m^\alpha)\). Hall [5] resolved that threshold in 1992 with critical exponent \(1/\log2\); the earlier Erdős 1965 paper [6] studied the general distribution of divisors in residue classes. We make no claim of originating those density thresholds. Section 6 gives a different, conditional count-distribution refinement for divisors made from a specified prime band. The primary publisher abstract of [5] directly confirms its threshold resolution; the full PDF was not accessible in our source check, so no fine-grained priority claim about its critical-window consequences is made.

## 2. Precise statement

Write \(G\) additively, \(2G=\{2g:g\in G\}\). Let
\[
X_g=\#\{\varnothing\ne S\subseteq[k]:\ \sum_{i\in S}a_i=g\},
\quad
\mathcal H_G=\frac1N\sum_{g\in G}\delta_{X_g}.
\qquad \text{(1)}
\]
These count indexed subsets; if all \(a_i\) are distinct, these are exactly the ordinary subsets of the selected set. Let \(N\to\infty\) along any sequence of groups, with an integer \(k=k(N)\) such that
\[
\frac{2^k-1}{N}\longrightarrow\lambda\in(0,\infty).
\qquad \text{(2)}
\]

**Theorem 1.** The following statements are equivalent.
1. \(|2G|\to\infty\).
2. \(X_0\) converges in law to \(\operatorname{Poisson}(\lambda)\).
3. For every fixed \(r\) and arbitrary distinct prescribed group elements \(g_1,\ldots,g_r\) (allowed to depend on \(G\)), the vector \((X_{g_1},\ldots,X_{g_r})\) converges to independent \(\operatorname{Poisson}(\lambda)\) random variables.
4. The empirical measure \(\mathcal H_G\) converges in probability, in total variation on \(\mathbb Z_{\ge0}\), to \(\operatorname{Poisson}(\lambda)\).

All fixed mixed factorial moments in statement 3 converge, uniformly over the distinct prescribed elements. All fixed moments of \(X_g\) remain uniformly bounded over arbitrary finite abelian groups under (2), even in the negative phase.

Every statement about convergence in law or probability continues to hold when the \(a_i\)'s are sampled uniformly without replacement. No moment convergence for the without-replacement version is needed here. In fact its nonnegative moments are bounded by dividing the independent model bound by the probability of distinct samples, which tends to one; standard uniform integrability then gives the same moment limits whenever the corresponding laws converge.

**Historical corollary.** In the full range \(k=\log_2N+O(1)\) of [7], the empirical histogram is within \(o_{\Pr}(1)\) total variation of the Poisson law with the moving mean \(2^k/N\) if and only if \(|2G|\to\infty\). This follows from Theorem 1 by subsequence compactness of the means in a positive finite interval, and by the negligible contribution of the empty subset to the empirical histogram. Condition A implies this criterion (its order-one and order-two proportions imply \(|G[2]|/N\to0\)), but the converse is false. In particular \(G=(\mathbb Z/3\mathbb Z)^j\) has proportion \(1-3^{-j}\) of elements of order three, and \(|2G|=3^j\). The necessity conjecture on p.449 is therefore false even for elementary abelian groups of fixed odd exponent.

**Theorem 2 (complementary phase).** Suppose along a subsequence that \(|2G|\) is bounded. Pass to a further subsequence so that
\[
G=\mathbb F_2^d\times B,\quad B\text{ a fixed finite abelian group},\qquad
k=d+c,\quad c\in\mathbb Z\text{ fixed},\qquad d\to\infty.
\qquad \text{(3)}
\]
Such a subsequence always exists. The possible mean is then \(\lambda=2^c/|B|\). The limiting kernel dimension \(H\) of the uniform \(d\times(d+c)\) binary matrix has probabilities
\[
\Pr(H=h)=
2^{-h(h-c)}
\frac{\displaystyle\prod_{j=h+1}^\infty(1-2^{-j})
      \displaystyle\prod_{j=h-c+1}^\infty(1-2^{-j})}
     {\displaystyle\prod_{j=1}^\infty(1-2^{-j})},
\quad h\ge\max(0,c).
\qquad \text{(4)}
\]

Conditional on \(H=h\), let \(C_\ell\) be independent uniform elements of \(B\), indexed by \(\ell\in\mathbb F_2^h\setminus\{0\}\), and write
\[
F(y)=\sum_{\ell\ne0}C_\ell\,{\bf1}_{\ell\cdot y=1},
\qquad y\in\mathbb F_2^h .
\qquad \text{(5)}
\]
The limiting representation count at \((0,b)\) is
\(\#\{y\ne0:F(y)=b\}\), conditional on \(H=h\). At any prescribed group element with nonzero binary component and residual component \(b\), it is zero with conditional probability \(1-2^{c-h}\); with probability \(2^{c-h}\), it is
\[
\#\{y\in\mathbb F_2^h:C_0+F(y)=b\},
\qquad \text{(6)}
\]
where \(C_0\) is additionally independent uniform in \(B\).

The limiting empirical law is random and has the following exact description. Given \(H=h\), choose independent uniform latent variables \(D_\ell\in B/2B\), for \(\ell\ne0\). Given these marks let the \(C_\ell\) in (5) be independent uniform lifts of \(D_\ell\), and let \(C_0\) be uniform in \(B\) independently. Define \(P_{h,D}\) as the law, over these lifts and \(C_0\), of the random integer in (6) with \(b=0\). Then the limiting random empirical measure is
\[
\mathcal H_\infty=(1-2^{c-H})\delta_0+2^{c-H}P_{H,D}.
\qquad \text{(7)}
\]
The convergence here is in distribution for the total variation metric. Fixed target components \(b\) in (5),(6) can always be arranged along a further subsequence if they vary. These formulas cover every bounded-\(|2G|\) subsequential regime and are not asserted for groups with a nonabelian factor.

## 3. The Boolean Smith-invariant lemma

Let \(V\) be an \(r\times k\) matrix with entries zero or one and with distinct nonzero rows. Let \(C\) denote its set of distinct column patterns in \(\{0,1\}^r\). Let \(s=\operatorname{rank}_{\mathbb Q}V\) and let
\[
h_1\mid h_2\mid\cdots\mid h_s,\qquad h_i\in\mathbb Z_{>0},
\]
be its nonzero Smith invariant factors. Let \(t\) be the number of initial factors equal to one (zero if there are none). Thus
\[
t=\min_{\ell\ {\rm prime}}\operatorname{rank}_{\mathbb F_\ell}V .
\qquad \text{(8)}
\]
Indeed modular rank counts the invariant factors not divisible by the prime. If there is a first nonunit invariant, any prime divisor of it divides every later one. Otherwise all prime ranks equal \(s=t\).

**Lemma 1.** One has \(|C|\le2^t\). If \(|C|=2^t\) and \(t<r\), then \(s\ge t+1\) and \(h_{t+1}=2\).

**Proof.** Choose a prime \(\ell\) giving the minimum in (8). A suitable choice of \(t\) row coordinates projects the \(\mathbb F_\ell\)-column space injectively into \(\mathbb F_\ell^t\). Distinct Boolean columns remain distinct modulo every prime; their chosen coordinate projections lie in \(\{0,1\}^t\). This proves the count.

If \(|C|=2^t\), the projected patterns fill the entire Boolean cube. Suppose \(t<r\) and a minimizing prime \(\ell\) is odd. Every unselected row is a linear function of the \(t\) selected rows over \(\mathbb F_\ell\). Since it takes only Boolean values on the full cube, evaluation at the unit vectors shows that every coefficient is zero or one; evaluation at sums of two distinct unit vectors shows that at most one coefficient is one (as \(2\notin\{0,1\}\) in this field). It is therefore zero or one coordinate projection. The original row is literally zero or duplicates another row, contradiction. Thus the minimum cannot be attained at any odd prime. The identical argument over \(\mathbb Q\) excludes rational rank \(s=t\).

It follows that \(s\ge t+1\), the minimum is attained at \(\ell=2\), and \(h_{t+1}\) is a positive power of two. Suppose it is divisible by four. Choose any odd \(t\times t\) pivot minor (it exists by binary rank \(t\)). Its determinant is a unit in \(\mathbb Z/4\mathbb Z\). Every \((t+1)\)-minor is divisible by four, by the Smith determinantal-divisor identity. Therefore each additional row is a linear combination of the selected pivot rows modulo four, on all columns: its coefficients are uniquely obtained from the pivot columns, and the enlarged minor with any other column equals the pivot determinant times the corresponding row residual. The selected row projections give all Boolean patterns because they form independent row coordinates modulo two. Once again evaluating at unit vectors and their pairwise sums in \(\mathbb Z/4\mathbb Z\) forces the extra row to be zero or a duplicate, contradiction. This rules out divisibility by four and proves \(h_{t+1}=2\). \(\square\)

This lemma is the central refinement of the prime-field Boolean column argument; it applies uniformly to all finite abelian groups and is not a statement requiring cyclicity.

For independent uniform \(a\in G^k\), Smith normal form gives the following exact constraint probability. A homomorphism \(V:G^k\to G^r\) has image of size \(\prod_{i=1}^s |h_iG|\), since left and right unimodular integer basis transformations are automorphisms of the corresponding powers of any abelian group. Hence for every \(b\in G^r\),
\[
\Pr(Va=b)=
\begin{cases} \prod_{i=1}^s |h_iG|^{-1},&b\in\operatorname{im}V,\\
0,&\text{otherwise}.
\end{cases}
\qquad \text{(9)}
\]
In particular its probability is at most \(N^{-t}\). In the exceptional equality case of Lemma 1 it is at most \(N^{-t}/|2G|\).

## 4. Full Poisson criterion

Take any fixed distinct prescribed elements \(g_1,\ldots,g_j\) and positive integers \(r_1,\ldots,r_j\) with sum \(r\). Expand the corresponding mixed falling-factorial moment \(\mathbb E\prod_{\nu=1}^j(X_{g_\nu})_{r_\nu}\). In each coordinate the selected nonempty subsets are ordered and distinct. Any repetition of a subset across distinct targets is impossible for that term and contributes probability zero. All surviving terms are therefore described by \(r\) distinct nonzero Boolean rows, i.e. matrices \(V\) as above, with an exactly prescribed right-hand side in \(G^r\).

Call a matrix generic if its columns include all \(r\) standard unit vectors. It then maps \(G^k\) onto \(G^r\), giving exactly \(N^{-r}\) in (9). Among all \(2^{rk}\) binary matrices with labelled rows and columns, at most
\(r(2^r-1)^k=o(2^{rk})\)
miss a unit column. A generic matrix automatically has distinct nonzero rows. Its contribution is therefore
\[
(1+o(1))\,2^{rk}/N^r\longrightarrow\lambda^r .
\qquad \text{(10)}
\]

For the remaining matrices, classify by their exact column pattern set \(C\subseteq\{0,1\}^r\); there are only \(2^{2^r}\) possibilities independent of \(k\). Such matrices are at most \(|C|^k\) in number. If \(t=r\) and a unit column is missing, there are at most \((2^r-1)^k\) matrices for that pattern set and their probability is at most \(N^{-r}\), giving \(o(1)\). If \(t<r\) and \(|C|<2^t\), (9) bounds their aggregate by
\[
(2^t-1)^k/N^t
=(2^k/N)^t(1-2^{-t})^k=o(1).
\]
The case \(t=0\) is excluded since every nonzero Boolean row makes each modular rank at least one. Finally if \(t<r\) and \(|C|=2^t\), Lemma 1 bounds the contribution by
\[
2^{tk}/(N^t |2G|)=O_r(1/|2G|).
\qquad \text{(11)}
\]
All estimates are uniform in the targets. With \(|2G|\to\infty\), they prove the mixed factorial moment limit \(\lambda^r\). Without that assumption the same estimates give boundedness of each fixed factorial moment in absolute value. The ordinary powers are finite positive linear combinations of falling factorials, so the stated ordinary moment bounds follow. The joint Poisson law is moment-determinate, for example because its multivariate moment generating function is finite for every real vector. Tightness and uniform integrability, or the usual factorial-moment method, give the asserted joint convergence from these limits. In particular it holds uniformly over distinct prescribed targets (otherwise take a witnessing sequence of target choices and repeat the same estimates).

The empirical measure's \(j\)-th atom is the average of \({\bf1}_{X_g=j}\). Its expectation tends to the \(j\)-th Poisson mass by uniform one-target convergence, and its variance tends to zero by uniform convergence for two distinct targets; equal targets contribute at most \(1/N\). These convergences hold simultaneously on every finite set of \(j\)'s. The tail above any \(M\) is uniformly at most \((2^k-1)/(NM)\) by the deterministic total number of nonempty subsets. Thus finite-coordinate convergence in probability implies the asserted total variation convergence.

To see necessity at zero, suppose \(|2G|\) is bounded along a subsequence, say by \(B_0\). Consider the third factorial moment for \(X_0\). In addition to the generic contribution \(\lambda^3+o(1)\), take matrices whose first two rows are Boolean \(u,v\) and whose third row is their bitwise XOR \(u\oplus v\), with all four pair patterns occurring among the columns of \((u,v)\). There are \((1+o(1))4^k\) such ordered matrices; the set of their column patterns is exactly
\[
000,\quad 101,\quad 011,\quad 110.
\]
They have distinct nonzero rows, and Smith invariants \(1,1,2\): a two-by-two minor equals one, and a three-by-three minor using the three nonzero patterns has determinant of absolute value two. Such matrices are not generic. The homogeneous right-hand side is always in their image, so (9) gives exactly \(1/(N^2|2G|)\) for each. Therefore
\[
\liminf\mathbb E(X_0)_3\ \ge\ \lambda^3+\lambda^2/B_0.
\qquad \text{(12)}
\]
The already proved uniform fourth-moment bound gives uniform integrability of the third factorial moment. Convergence to \(\operatorname{Poisson}(\lambda)\) would contradict (12). This proves the equivalence of the first three conditions. Necessity for the empirical law will follow from the full complementary classification.

For sampling without replacement, the independent model's repeats have probability at most \(\binom{k}{2}/N=o(1)\). Conditioning on no repeats gives the uniform ordered sample without replacement, and changes any event probability by at most this repeat probability (or use the direct total variation coupling). This transfers the laws and probability convergences just proved, and the necessity by contradiction. Bounded nonnegative moments transfer by the same conditioning denominator, and one extra bounded moment gives uniform integrability.

## 5. Exact bounded-\(|2G|\) phase

By the finite abelian group decomposition, split off every cyclic factor of order exactly two. The remaining finite group \(B\) has size at most \(|2G|^2\): for an odd-order factor doubling is bijective, and for a cyclic factor of order \(2^e,\ e\ge2\), one has \(2^e\le(2^{e-1})^2\). Hence along a bounded-\(|2G|\) subsequence a further subsequence fixes the isomorphism type of \(B\). Equation (2) then forces the bounded integer \(k-d\) eventually to be a fixed \(c\) after another subsequence. This proves (3).

Represent the sample elements as \((A_j,b_j)\), where \(A_j\in\mathbb F_2^d\) are the independent uniform columns of a binary matrix \(A\) and \(b_j\) are independent uniform elements of \(B\), independent of \(A\). The kernel \(K=\ker A\) has dimension \(h\ge\max(0,c)\). The standard rank count for uniform binary \(d\times k\) matrices is
\[
\Pr(\operatorname{rank}A=r)
=2^{-dk}
\prod_{i=0}^{r-1}
\frac{(2^d-2^i)(2^k-2^i)}{2^r-2^i}.
\qquad \text{(13)}
\]
Indeed factor a rank-\(r\) map through \(\mathbb F_2^r\), choose an injective map into the target and a surjective map from the source, and divide by the number of invertible basis changes. Substituting \(r=k-h=d+c-h\) and factoring powers of two yields the limit (4) for each fixed \(h\).

The convergence is to a proper probability law. For instance the denominator products in (13) are bounded below by \(\prod_{j\ge1}(1-2^{-j})>0\) and the numerator products above by one. Hence uniformly in \(d\) the probability of dimension \(h\) is at most a fixed constant times \(2^{-h(h-c)}\), giving summable tails. This also shows that every fixed \(h\ge\max(0,c)\) has positive limiting probability.

Conditional on the rank, \(K\) is a uniform \(h\)-dimensional subspace of \(\mathbb F_2^k\), by right invariance of \(A\) under invertible linear maps. Independently choose a uniform ordered basis of \(K\), representing its elements by \(y\mapsto(\ell_j\cdot y)_{j=1}^k\), where \(\ell_j\in\mathbb F_2^h\). The basis matrix is uniform among full-column-rank \(k\times h\) binary matrices. Equivalently its rows \(\ell_j\) are independent uniform vectors conditioned on spanning \(\mathbb F_2^h\). For fixed \(h\) the conditioning has probability tending to one, and each type appears \((1+o_{\Pr}(1))k/2^h\) times (by the elementary binomial variance bound). All estimates below may first be made at fixed \(h\) and then extended by the uniform tightness just established.

### 5.1. Target counts

The fiber of the zero binary target is exactly \(K\). For \(\ell\ne0\), the sum \(C_\ell=\sum_{j:\ell_j=\ell}b_j\) is uniform on \(B\) whenever its type is present, independently across the types. This follows because an independent uniform group element plus any independent element of the same group is uniform. Its subset sums on the fiber are thus represented by (5), and nonempty representations exclude \(y=0\). This gives the first assertion.

For a prescribed nonzero binary target \(x\), conditional on \(h\) the image subspace is uniform of dimension \(k-h\). Its probability of containing \(x\) is \((2^{k-h}-1)/(2^d-1)\to2^{c-h}\). Conditional on containing \(x\), the kernel is still uniform because left and right invertible changes of basis act independently. For fixed \(K\) the preimage of \(x\) is a uniformly random nonzero coset of \(K\): right changes of basis preserving \(K\) induce the full invertible group on the quotient, acting transitively on its nonzero elements. Pick a uniform representative \(u\) in that coset. The joint pair \((K,u)\) has \(u\) uniform outside \(K\) given \(K\), so it differs in total variation \(2^{h-k}\) from picking an independent uniform bit vector \(u\). Thus every pair of types \((\ell_j,u_j)\) is present with probability tending to one. On the coset, the bit in position \(j\) is \(u_j\oplus(\ell_j\cdot y)\). Its residual sum equals
\[
C_0(u)+\sum_{\ell\ne0}C_\ell(u){\bf1}_{\ell\cdot y=1},
\quad
C_0(u)=\sum_j u_jb_j,\quad
C_\ell(u)=\sum_{j:\ell_j=\ell}(-1)^{u_j}b_j .
\qquad \text{(14)}
\]
The coefficients for distinct nonzero types are independent uniform \(B\), and the constant is independently uniform because the \(\ell=0,u_j=1\) type contributes an independent uniform term to it and to no other coefficient. The distribution of the residual coefficients is thus exactly (6) on the high-probability event. The coset has no empty subset. This proves all target limits in Theorem 2.

### 5.2. Random limiting empirical histogram

To avoid distinguishing the empty subset in this section, temporarily include it. This changes the empirical histogram in total variation by at most \(1/N\), since only the count at group identity increases by one. Exactly \(2^{k-h}/2^d=2^{c-h}\) of the binary outputs are reachable. Therefore the empirical histogram is the mixture of a point mass at zero of weight \(1-2^{c-h}\) and the histogram averaged over all reachable binary outputs and all residual targets \(b\in B\), of weight \(2^{c-h}\). A uniform reachable binary output can equivalently be sampled by choosing a uniform bit vector \(u\in\mathbb F_2^k\) and taking its image \(Au\); fibers all have the same size.

Fix \(h\) and the type array \(L=(\ell_j)\), with all types having numbers of occurrences tending to infinity. For \(\ell\ne0\) define the actual latent marks
\[
D_\ell=\sum_{j:\ell_j=\ell} b_j\pmod{2B}.
\]
These are independent uniform elements of \(B/2B\) by the nonempty independent type groups. Their values determine the cosets of the coefficients \(C_\ell(u)\) of (14), independent of \(u\), since \(-b_j\equiv b_j\bmod2B\).

For one independent uniform bit vector \(u\), the \(\ell=0,u_j=1\) type is present except with probability tending to zero, uniformly in the marks. Conditional on the marks and such a vector, each \(C_\ell(u)\) for \(\ell\ne0\) is independently uniform in its specified coset: the unconditioned coefficient is uniform, and \(D_\ell\) is exactly its reduction. The constant is independently uniform from the zero type. Thus, given \(h,L,D\), the conditional expectation of the reachable-output histogram atom \(j\) tends to \(P_{h,D}(j)\), uniformly in the finitely many marks \(D\).

For the second moment use two independent uniform bit vectors \(u,v\) and independent uniform residual targets, keeping the same group sample. For every \(\ell\), each of the four pair types \((u_j,v_j)\) is present with probability tending to one, uniformly in the marks (a union bound \(4\sum_\ell(3/4)^{n_\ell}\), where \(n_\ell\) is the count of the type \(\ell\), suffices). Conditional on the vectors and this event, sums of \(b_j\)'s within these disjoint types are independent uniforms on \(B\). For each nonzero \(\ell\), the pair \((C_\ell(u),C_\ell(v))\) is uniform on
\[
\{(x,y)\in B^2:x\equiv y\bmod2B\}.
\qquad \text{(15)}
\]
In fact the image of the two generator families \((b,b)\), \((b,-b)\), \(b\in B\), is exactly this subgroup: if \(x-y=2z\) then \((x,y)=(x-z,x-z)+(z,-z)\). All four sign types are members of this subgroup and the present types generate it. Conditioning on \(D_\ell\) thus gives independent uniform lifts in the same prescribed coset. The two constants in (14) are independently uniform even conditional on all nonzero coefficients and marks, because among the \(\ell=0\) labels the types \((u_j,v_j)=(1,0),(0,1)\) supply independent uniform summands in their respective constants. All the \(\ell=0\) data are independent of nonzero-type data.

It follows that the conditional second moment tends to \(P_{h,D}(j)^2\): on the high-probability pair-type event, the counts at the two residual targets are conditionally independent with that law, since uniform constants make the specified residual targets irrelevant. This gives conditional variance tending to zero. For each fixed \(h\), the reachable-output histogram is supported on \(\{0,\ldots,2^h\}\), so convergence holds simultaneously for every atom, in total variation. The random \(h\) is tight with limit (4), the finite mark arrays are exactly uniform and independent given typical \(h,L\), and the probability of atypical \(L\) tends to zero for fixed \(h\). Integrating these statements and letting a fixed cutoff on \(h\) tend to infinity proves (7) in distribution with the total variation metric.

Finally (7) cannot be the deterministic Poisson law. Indeed choose finite \(h\ge\max(0,c)\) so large that \(2^{c-h}<1-e^{-\lambda}\). By (4) this event has strictly positive limiting probability, and on it the limiting fraction of occupied group elements is at most \(2^{c-h}\). The Poisson histogram has occupied fraction \(1-e^{-\lambda}\). Consequently empirical convergence in probability to Poisson is impossible along any bounded-\(|2G|\) subsequence. Together with §4 this proves the last equivalence in Theorem 1 and completes both phase classifications.

## 6. Application to divisor residues through every integer modulus

Fix real exponents \(0<\epsilon<\beta\), and for each integer modulus \(m\to\infty\) take the prime band
\[
Y=\exp(m^\epsilon),\qquad Z=\exp(m^\beta).
\]
Let \(U_m=(\mathbb Z/m\mathbb Z)^\times\), \(N=\varphi(m)\). Choose an integer \(k=k(m)\) such that \((2^k-1)/N\to\lambda\in(0,\infty)\), if necessary along a subsequence. Let \(n\) be an integer under natural-density sampling, always interpreted by first letting the sampling bound \(x\to\infty\) for each fixed \(m,Y,Z\). Condition on exactly \(k\) distinct prime divisors of \(n\) in \((Y,Z]\). Count divisors \(D>1\) of \(n\) supported entirely on that band, according to their residue in \(U_m\). Then the joint Poisson limit for every fixed number of distinct prescribed unit residues and convergence in probability of the empirical count histogram to \(\operatorname{Poisson}(\lambda)\) hold uniformly through every integer modulus.

Here are all transfer details, including the conditioning on a potentially rare event. For fixed \(m\), the divisibility events for the finitely many band primes are exactly independent Bernoulli variables of probabilities \(1/p\) under natural density, by CRT. Conditional on choosing exactly \(k\), the probability of a subset \(P\) is proportional to
\(\prod_{p\in P}(p-1)^{-1}\). Indeed the common factor \(\prod_{Y<p\le Z}(1-1/p)\) cancels. On the other hand an independent ordered sample of \(k\) primes with weights
\[
w_p=\frac{1/(p-1)}{\sum_{Y<q\le Z}1/(q-1)}
\qquad \text{(16)}
\]
conditional on distinctness gives exactly the same unordered probability law. This is an exact identity, not division of a Poisson approximation error by an event probability. The conditioning event has positive density for large \(m\), since the band contains more than \(k\) primes. Repeated sampling has probability at most \(\binom{k}{2}\max_p w_p=o(1)\); the band weight sum is asymptotic to \((\beta-\epsilon)\log m\) by Mertens, and \(Y\to\infty\) rapidly. Thus independent sampling introduces only \(o(1)\) total variation error.

For every unit residue \(u\) modulo \(m\), the Siegel–Walfisz prime number theorem in arithmetic progressions and partial summation give uniformly
\[
\sum_{\substack{Y<p\le Z\\p\equiv u\bmod m}}\frac1p
=\frac{\log\log Z-\log\log Y}{\varphi(m)}
+O_A((\log Y)^{-A}),
\qquad \text{(17)}
\]
for any fixed \(A>0\). In detail \(m\le(\log t)^{1/\epsilon}\) for \(t\ge Y\); in this fixed Siegel–Walfisz range we can take the uniform prime-counting error \(O_{A,\epsilon}(t/(\log t)^{A+2})\) and integrate against \(dt/t^2\), with the endpoint terms also smaller than \(O((\log Y)^{-A})\). The main term follows by partial summation of \(\operatorname{Li}(t)/\varphi(m)\). The implied constants may be ineffective, which causes no difficulty for an asymptotic law. Replacing \(1/p\) by \(1/(p-1)\) adds total error \(O(1/Y)\) even before separating residue classes. With \(A\) sufficiently large depending only on \(\epsilon\), summing (17)'s errors over \(\varphi(m)\le m\) shows that an independent prime from (16) has unit-residue distribution within \(o(1/k)\) total variation of uniform. The product sample of \(k=O(\log m)\) residues is therefore within \(o(1)\) total variation of independent uniforms on \(U_m\).

The count of all band-supported divisors differs from the count of squarefree band-supported divisors with conditional probability at most \(k/Y\): given the selected prime set, each valuation conditional on at least one has chance exactly \(1/p\) of being at least two, independently by CRT for prime powers. A union bound suffices, also under the conditioning on the entire selected set. No other prime factors affect the band-supported divisors.

Finally \(|2U_m|\to\infty\), in multiplicative notation the size of the subgroup of squares. This follows directly from the prime-power CRT decomposition: at each odd prime-power \(p^a\) the number of squares of units is \(p^{a-1}(p-1)/2\), because the odd prime-power unit group is cyclic; at powers \(2^a\) it is \(2^{a-3}\) for \(a\ge3\) (with the small powers checked directly). If the product were bounded, increasingly many distinct odd primes \(p\ge5\) would be impossible, unbounded individual primes would be impossible, and every exponent would be bounded as well. Thus \(m\) would stay bounded. Theorem 1 now applies, translating its additive identity to unit residue 1. The preceding couplings concern the whole residue sample, so they transfer both prescribed-coordinate laws and the empirical histogram.

For example the density conditional on the band count of having at least one nontrivial band-supported divisor congruent to 1 approaches \(1-e^{-\lambda}\), and the fraction of occupied unit residue classes approaches the same value in conditional probability. Every squarefree represented divisor is at most \(Z^k\). This is a conditional band law, not a claim about the full set of divisors below an arbitrary cutoff, the exact Hall critical density window, nor empirical integer moments in a simultaneous growing modulus and growing integer sampling limit.

## References and scope

[1] J. Ma and Q. Tang, *An Erdős problem on random subset sums in finite abelian groups*, arXiv:2602.05768v2 (19 March 2026), https://arxiv.org/html/2602.05768v2. Direct Lemmas 2.2–2.3, Proposition 3.1 and concluding Problem 4.1 checked. Their prime-order growing-mean estimates and Boolean-subspace mechanism are expressly antecedents, not new here.

[2] A. Koide, *Constant-Accuracy Thresholds for Random Subset Sums in Finite Abelian Groups*, Figshare v1 (15 October 2026), DOI https://doi.org/10.6084/m9.figshare.34528845.v1. Actual TeX file https://ndownloader.figshare.com/files/71447041 retrieved via the primary Figshare API. Its main theorem, all-orders corollary, and relative void theorem were inspected: the latter assumes \(\mu\to\infty\) and \(d(G)\log k\le\delta k\). The present finite-mean unrestricted criterion and complementary count laws are distinct.

[3] C. Davis, *Ma–Tang's random subset-sum threshold conjecture*, https://itsdavis.com/solved-conjectures/results/ma-tang-random-subset-sums/proof/. Direct proof states the exact limsup coefficient using mixed binary/ternary groups, while not claiming prime-order coefficient. We credit this other current approach to the original covering refinement.

[4] P. Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), pp.73–82, particularly printed p.81, https://www.renyi.hu/~p_erdos/1979-21.pdf.

[5] R. R. Hall, *On some conjectures of Erdős in Astérisque, I*, J. Number Theory 42 (1992), 313–319, https://doi.org/10.1016/0022-314X(92)90096-8. The primary publisher abstract directly states the resolved threshold; no priority over its full critical-window scope is implied by this work.

[6] P. Erdős, *On the distribution of divisors of integers in the residue classes (mod d)*, 1965, https://renyi.hu/~p_erdos/1965-10.pdf. Classical residue-distribution context.

[7] P. Erdős and R. R. Hall, *Some new results in probabilistic group theory*, Comment. Math. Helv. 53 (1978), 448–457, DOI https://doi.org/10.1007/BF02566090, [actual author's PDF](https://www.renyi.hu/~p_erdos/1978-45.pdf). Theorem 1 and Condition A on p.448, explicit proposed necessity on p.449, Boolean cube extremal Lemma 1 on pp.450–451 and determinant/torsion bounds in proof on p.453 were directly inspected; the exact printed pages 448 and 449 were also rendered visually, confirming both the independent sampling convention and the proposed necessity. The old elementary two-group example and Miech/Bognár observations are credited in their source. Our exact criterion, not the earlier Poisson theorem under Condition A, is the novelty under investigation.

The original problem's fixed threshold, the 1978 empirical Poisson theorem under Condition A, and the recent all-orders covering threshold are explicitly prior. Independent broad current searches and raw WRS (14,045 records) and AIRR (cached 5,212 records) searches found no exact matching unrestricted finite-mean Poisson criterion or complementary histogram formulas. The closest raw hits concern Ewens subset sums, Ising and Littlewood–Offord estimates, not these laws. Focused current searches for the explicit Condition A necessity conjecture found the 1978 primary source and its modern statement index, but no counterexample or replacement criterion. Three independent cold reconstructions checked the complete mathematical proof, including the Boolean Smith step modulo four, all factorial moment bounds, bounded-phase latent parity histogram, and arithmetic conditioning. Fresh full own-category check requested before release. No absolute priority claim is made.
