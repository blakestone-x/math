# Near-quadratic logarithmic eigenvalue gaps in binary symmetric matrices from spectral counting

## Abstract

Srivastava's 2023 diagonalization survey, §2 (Q3), asks about improving the worst-case distinct-eigenvalue separation for Hermitian integer matrices. The previously cited Hermitian examples have exponentially small gaps on the linear-in-dimension exponent scale. We give a direct transfer from a recently reported graph-spectral counting theorem of Tang and Wang: for every sufficiently large $N$ there is a simple graph on $N$ vertices whose adjacency matrix has two distinct eigenvalues at distance at most $\exp(-cN^2/\log N)$, for an absolute $c>0$. The same bound holds for a connected simple graph of diameter at most two. Thus already binary symmetric matrices attain the quadratic-in-dimension exponent up to a logarithmic factor. The proof needs neither irreducibility of graph characteristic polynomials nor generic simplicity of spectra. Its sole new deep input is the reported Tang–Wang counting theorem; the transfer itself is an elementary unconditional implication, and the input is explicitly identified rather than independently re-proved here.

## 1. Exact source and theorem

Nikhil Srivastava, *The Complexity of Diagonalization*, ISSAC 2023, arXiv:2305.10575v1, printed p. 6, §2 (Q3), asks whether the general integer-matrix bound can be substantially improved for Hermitian matrices. Here $\operatorname{mindgap}(A)$ is the minimum absolute difference $|\lambda-\mu|$ between distinct eigenvalues, not a minimum over repeated positions. His equation (4) gives $2^{-O^*(aN^2)}$ as a general lower bound for matrices of entry bit length at most $a$; the cited Hermitian upper examples are on the $2^{-O^*(aN)}$ scale. The star notation suppresses polylogarithmic factors. The bit-length regime in our result is the strongest constant-height one, not an assertion of optimal joint dependence on arbitrarily increasing $a$ and $N$.

Let $\mathscr G_n$ denote all finite simple undirected graphs on $n$ vertices, with adjacency matrices $A_G$. Define
\[
\mathscr E_n=\bigcup_{G\in\mathscr G_n}\sigma(A_G),
\qquad
M_n=|\mathscr E_n|,
\qquad
\mathscr P_n=\{\det(xI-A_G):G\in\mathscr G_n\}.
\]
Sets of eigenvalues here are taken without multiplicity. The recent input is the following theorem from Quanyu Tang and Wei Wang, *Logarithmic asymptotics for the number of graphs determined by their spectrum*, Hexagon:2612.08567v1, Theorem 1. The authors report
\[
\log_2 D_n\ge {n\choose 2}-C n^2/\sqrt{\log n},
\tag{1}
\]
where $D_n$ counts unlabelled simple graphs determined uniquely up to isomorphism by their adjacency spectra. Consequently
\[
\log|\mathscr P_n|=\left(\frac{\log2}{2}+o(1)\right)n^2.
\tag{2}
\]
Indeed those $D_n$ graphs have pairwise different characteristic polynomials, while the total number of labelled graphs is $2^{\binom n2}$. The source is explicit about both the distinction between ordinary and generalized spectra and the distinction between this logarithmic result and the stronger Haemers asymptotic proportion conjecture. Its §1.4 states that Theorem 1 was formalized in Lean 4 with Mathlib, with a linked public source repository. We have directly read the mathematical statement and its deduction of (2), not independently replayed that external formalization or reproduced the counting proof.

**Theorem A (count-to-gap transfer).** Assuming (2), there are absolute positive constants $c,C$ such that, for every sufficiently large $n$,
\[
\exp(c n^2/\log n)\le M_n\le \exp(C n^2).
\tag{3}
\]
For every sufficiently large $N$ there exists a simple graph $G$ of order $N$ with
\[
0<\operatorname{mindgap}(A_G)\le\exp(-cN^2/\log N).
\tag{4}
\]
There also exists such a graph at every sufficiently large order $N$ with connectedness and diameter at most two imposed. The constant $c$ can change between inequalities.

This is a near-optimal dimension-exponent answer to the qualitative Q3: a universal Hermitian bound with exponent order $O(N^{2-\varepsilon})$ times any fixed polylogarithmic factor is impossible even for binary entries. We do not show a constant-order $N^2$ exponent with no logarithmic loss or optimal dependence on $a$ growing with $N$.

## 2. Factorization entropy

The following general lemma separates the counting input from the construction.

**Lemma.** Let $\mathscr P$ be a nonempty finite family of monic polynomials of degree $n$ in $\mathbb Z[x]$, all of whose roots lie in $[-R,R]$, with $R\ge1$. Let $M$ be the size of their combined root set and $L=\log(1+M)$. Then
\[
\log|\mathscr P|\le n\log 2+C n\sqrt{\log(2+R)\,L}
\tag{5}
\]
with an absolute constant $C$. In particular if $|\mathscr P|\ge\exp(\alpha n^2)$, then $L\ge c_\alpha n^2/\log(2+R)$ for all sufficiently large $n$.

**Proof.** Let $\mathscr F_d$ consist of all distinct monic irreducible degree-$d$ factors occurring in the family. Gauss's lemma gives integral coefficients. Any two different monic irreducibles over $\mathbb Q$ have disjoint root sets; each single irreducible has $d$ distinct roots in characteristic zero. Therefore
\[
|\mathscr F_d|\le M/d\le M.
\tag{6}
\]
Also any monic degree-$d$ polynomial all of whose roots lie in $[-R,R]$ has absolute value of its coefficient of $x^{d-j}$ at most $\binom dj R^j$, by the elementary-symmetric-function formula. In particular every coefficient other than the leading one is at most $(1+R)^d$. Thus
\[
|\mathscr F_d|\le \big(2(1+R)^d+1\big)^d
\le \exp(C_0 d^2\log(2+R)).
\tag{7}
\]
Set $\rho=\log(2+R)$. Combining (6)–(7), whenever this factor set is nonempty,
\[
\log|\mathscr F_d|
\le \min\{L,C_0\rho d^2\}
\le \sqrt{C_0\rho L}\,d.
\tag{8}
\]
The last inequality follows from the elementary inequality $\min(a,b)\le\sqrt{ab}$ for nonnegative $a,b$.

Every polynomial in $\mathscr P$ is a product of a finite list of monic irreducibles; multiplicities are represented by repetitions in the list. Order its factors in any fixed, canonical order. The sequence of factor degrees is an ordered composition of $n$. There are precisely $2^{n-1}$ such compositions since the cuts between $n$ unit positions are arbitrary. For each composition $(d_1,\ldots,d_k)$, the number of possible lists is at most
\[
\prod_{i=1}^k|\mathscr F_{d_i}|
\le\exp\big(\sqrt{C_0\rho L}\sum_i d_i\big)
=\exp\big(n\sqrt{C_0\rho L}\big).
\]
If any factor set is empty, that composition contributes zero, so the estimate continues to hold. The product list determines the original polynomial uniquely, and counting extra lists can only overcount. Summing proves (5). If $\log|\mathscr P|\ge\alpha n^2$, then $n\sqrt{C_0\rho L}\ge\alpha n^2-n\log 2\ge\alpha n^2/2$ for sufficiently large $n$. Squaring and rearranging proves the final assertion. $\square$

A frequent shortcut would count only roots without respecting the degree of their irreducible factors. That gives merely $L\gtrsim n$ from the same spectral count, which does not reach the desired dimension scale. Inequalities (6) and (7) together compensate for the potentially highly reducible family. The proof uses no assumption on how many characteristic polynomials have large irreducible factors.

## 3. Binary and connected graph witnesses

Each $A_G$ is real symmetric and integral; by the maximum row sum or Gershgorin bound all its eigenvalues belong to $[-(n-1),n-1]$. Apply (5) to $\mathscr P_n$ with $R=n$ and (2). It follows that $\log(1+M_n)\ge c n^2/\log n$. For large $n$ this implies the lower bound of (3), changing the absolute constant if necessary. The upper bound follows from $M_n\le n\,2^{\binom n2}$.

Order the $M_n$ distinct elements of $\mathscr E_n$ increasingly. Since the sum of the $M_n-1$ consecutive gaps is at most $2n$, there are two distinct real eigenvalues $\lambda,\mu\in\mathscr E_n$ with
\[
0<|\lambda-\mu|\le \frac{2n}{M_n-1}
\le\exp(-c_1 n^2/\log n)
\]
for large $n$. Choose graphs $G,H$ of order $n$ realizing $\lambda,\mu$, respectively. The disjoint union $G\sqcup H$ has characteristic polynomial equal to the product, so it contains both distinct eigenvalues, even if either has multiplicity greater than one. For a given sufficiently large $N$ take $n=\lfloor N/2\rfloor$ and add $N-2n$ isolated vertices. The selected gap remains and $n^2/\log n\gtrsim N^2/\log N$. This proves (4).

The connected witness is almost as direct. For $n=\lfloor (N-1)/4\rfloor$, take two disjoint copies of $G$ and two disjoint copies of $H$. Introduce a new universal vertex $u$ adjacent to all vertices of these four copies. Add $N-4n-1$ further vertices, each adjacent to $u$ and to no others. This is a simple connected graph of diameter at most two. If $v$ is a nonzero eigenvector of $A_G$ with eigenvalue $\lambda$, then the vector $(v,-v,0,0,0,\ldots,0)$, ordered by copies, universal vertex, and extra leaves, is an eigenvector of the new adjacency matrix with the same eigenvalue: the contribution into $u$ cancels, each copy sees zero at $u$, and the other vertices see zero. Similarly the two copies of $H$ and an eigenvector of $A_H$ furnish $\mu$. Since $\lambda\ne\mu$ and $n^2/\log n\gtrsim N^2/\log N$, this gives the claimed connected form. No assertion of simple spectrum for either construction is implied.

### 3.1 Regular diameter-two adjacency and Laplacian witnesses

The conclusion also holds for a regular graph at every sufficiently large order $N$ divisible by four, with its unnormalized and normalized Laplacian in place of adjacency as well. This is an exact four-sheet character embedding, which we give explicitly rather than invoking a general graph-lift theorem.

For an arbitrary simple graph $F$ on $m$ vertices, set $K=\mathbb Z_2^2$ and choose independent generators $e_1,e_2$. Put $\chi(g)=(-1)^{g_1}$ for $g=g_1e_1+g_2e_2\in K$. The vertices of the lifted graph are $(i,g)$, $i\in V(F),g\in K$. Make each fiber $\{i\}\times K$ a four-clique. Between distinct fibers $i,j$, join $(i,g)$ to $(j,g+s)$ for all $s\in S_{ij}$, where
\[
S_{ij}=\begin{cases}\{0,e_2\}&ij\in E(F),\\
\{0,e_1\}&ij\notin E(F).\end{cases}
\]
The pairs are undirected because every group element is its own inverse; no loops or repeated edges arise. Each vertex has three neighbors in its own fiber and two in each of the other $m-1$ fibers. The graph is therefore $(2m+1)$-regular. Any two vertices in different fibers are joined by a path of length at most two: first cross to any neighbor in the desired fiber, then use the clique edge if needed. Vertices in the same fiber are adjacent. Thus the graph is connected and has diameter at most two.

For any vector $v$ on $F$, let $\widetilde v(i,g)=\chi(g)v(i)$. Acting by the lifted adjacency matrix gives
\[
 (A_{\rm lift}\widetilde v)(i,g)
 =\chi(g)\left[
 \left(\sum_{s\in K\setminus\{0\}}\chi(s)\right)v(i)
 +\sum_{j\ne i}\left(\sum_{s\in S_{ij}}\chi(s)\right)v(j)\right]
 =\chi(g)\big((2A_F-I)v\big)(i).
\]
Here the sum of the fixed nontrivial character $\chi$ over the three nonzero elements is $-1$, while the edge shift sum is $2$ and the nonedge shift sum is zero. Hence every eigenvalue $\lambda$ of $A_F$ induces $2\lambda-1$ in the regular graph. This is a direct special case of the standard character decomposition of regular graph lifts.

Now take $N=4m$ and let $F$ be the arbitrary graph of order $m$ already obtained in (4), including possible isolated vertices. Its selected positive gap is multiplied by two. The new graph is regular and has the required order and diameter. For its unnormalized Laplacian $(2m+1)I-A_{\rm lift}$ the gap is unchanged from the lifted adjacency gap; for its normalized Laplacian $I-A_{\rm lift}/(2m+1)$ it is divided by $2m+1$. These changes preserve the upper bound $\exp(-cN^2/\log N)$, changing the constant if necessary. The matching dimension-exponent lower bound of §4 applies to the integral unnormalized matrices and to the normalized ones after division by the degree. No regularity claim is made here for the other residue classes of $N$.

## 4. Matching lower scale and limitations

For completeness, a simple discriminant bound quantifies the residual logarithmic uncertainty in the binary class without importing the matrix root-separation theorem. If $A$ is any integer real symmetric matrix of order $N$ with entries at most $H\ge1$ in absolute value, let $f$ be the product of the distinct monic irreducible factors of its characteristic polynomial. The polynomial $f$ is monic integral and squarefree; its roots are exactly the distinct eigenvalues of $A$. If it has $s\ge2$ distinct roots, its discriminant is a nonzero integer. All roots have absolute value at most $NH$. For a closest distinct pair with distance $\delta$,
\[
1\le|\operatorname{disc}(f)|
=\prod_{i<j}|\lambda_i-\lambda_j|^2
\le\delta^2(2NH)^{s(s-1)-2}.
\]
It follows that
\[
\delta\ge(2NH)^{1-s(s-1)/2}
\ge\exp(-C_2N^2\log(2NH)).
\tag{9}
\]
Thus if $g_N$ is the least distinct positive adjacency eigenvalue gap over graphs of order $N$ with at least two distinct eigenvalues, and $g_N^{\rm conn}$ is the same minimum restricted to connected graphs of diameter at most two, both satisfy, for large $N$,
\[
 cN^2/\log N \le \log(1/g_N^{(\cdot)}) \le C N^2\log N.
\]
In particular the exponent in the dimension is exactly two in the sense that $\log\log(1/g_N^{(\cdot)})/\log N\to2$. This sharp dimension exponent already occurs at height one. We do not remove the logarithmic uncertainty. The proof is existential; it does not supply a polynomial-time procedure to find the nearest pair of graphs, or a lower bound for the bit complexity of every approximate diagonalization algorithm.

## References and scope

[S] N. Srivastava, *The Complexity of Diagonalization*, ISSAC 2023, arXiv:2305.10575v1, actual https://arxiv.org/pdf/2305.10575, printed pp. 4, 6, equations (3)–(4) and Q3.

[TW] Q. Tang and W. Wang, *Logarithmic asymptotics for the number of graphs determined by their spectrum*, Hexagon:2612.08567v1, actual https://hexagonmath.org/pdf/2612.08567v1, printed p. 2, Theorem 1 and paragraph following it, printed p. 4, §1.4. The source reports the formalization repository https://github.com/QuanyuTang-alt/connected-ds-lower-bound-lean. The new transfer is conditional on the correctness of that separately reported theorem in the ordinary sense of using an imported recent theorem. It is not a re-proof of TW, a claim of Haemers's stronger conjecture, or a claim that the external Lean project was independently replayed.

The general strategy of using many distinct eigenvalues and taking a direct sum to force a nearby pair is already central to A. Abrams, Z. Landau, J. Pommersheim and N. Srivastava, *On eigenvalue gaps of integer matrices*, arXiv:2212.07032v2, https://arxiv.org/html/2212.07032v2, §6 (the symmetric/normal case is explicitly left open). It also appears in the working question list at https://hackmd.io/RlizBW3-TZmxht5qEbR3lw (items 1, 1''), where obtaining symmetric many-spectrum examples is specifically posed. We fully credit this strategy; here the novel step is the degree-aware factorization entropy estimate, which converts the recently reported ordinary graph spectrum count even without near-irreducibility.

Final independent review: the prior and combinatorics reviewers both cold-reconstructed the complete 11,717-byte mathematical draft and found no gap. The current primary search found the ALPS and Srivastava statements, the distinct recent TW ordinary spectral count, and no matching Hermitian near-quadratic separation theorem. Fresh live WRS (14,045 entries) and AIRR (5,295 entries) exact raw scope checks found no matching predecessor. Own main at 9369318ad7d28e885bc8d08ce5454f5aa2b38b7f was screened for Srivastava/Tang-Wang eigenvalue-gap aliases; its nearby Jain complex gap paper was directly inspected and concerns independent continuous complex entry densities, not deterministic integer symmetric matrices. These are scoped checks, not an external peer-review or priority guarantee.
Final incremental review: root independently cold-reconstructed the original degree-aware entropy proof, and both peer reviewers independently cold-reconstructed the final 15,934-byte draft's regular-lift addition (§3.1), including the degree, diameter, character-block eigenvalues and Laplacian scaling. The fresh broad own repository tree at 50ef4f118a… returned no relevant adjacency, integer or characteristic-polynomial separation theorem. No other residue-class regularity or stronger logarithmic estimate is claimed.
