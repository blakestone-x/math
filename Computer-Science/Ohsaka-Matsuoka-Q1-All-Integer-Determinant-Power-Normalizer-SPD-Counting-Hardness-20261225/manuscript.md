# Exact counting hardness for every integer DPP exponent p≥2, even for strictly positive symmetric positive definite kernels

Blake Stone — independent mathematical research with substantial AI assistance, December 25, 2026.

## Statement and source scope

For a square matrix \(A\), define
\[
 Z_p(A)=\sum_{S\subseteq[n]}\det(A_{S,S})^p,
 \qquad \det A_{\varnothing,\varnothing}=1.
\]
Ohsaka and Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theor. Comput. Sci. 997 (2024), 114513, arXiv:2111.14148, Section 9 Q1, ask whether exact evaluation of \(Z_p\) is intractable for exponents other than positive even integers, explicitly including \(p=3\). Their Section 4 proves UP-hardness and Mod3P-hardness for fixed positive even integer exponents on general matrices, including P-matrices. Gurvits' 2005 mixed-discriminant reduction, as recalled in Barvinok arXiv:1806.05105v2 Section 1.2, additionally implies ordinary exact \(\#P\)-hardness specifically for \(p=2\) on positive definite matrices. Separate large-exponent approximation hardness was proved by Ohsaka arXiv:2109.00727.

**Theorem.** For every fixed integer \(p\ge2\), exact computation of \(Z_p(A)\) is \(\#P\)-hard under polynomial-time Turing reductions, even on symmetric positive definite integer matrices having strictly positive entries and strict row diagonal dominance. On this promised class the integer-valued exact problem is \(\#P\)-complete. Hence unlike a merely nonsymmetric P-matrix reduction, the theorem applies to the usual symmetric DPP kernels, including the explicitly open exponent 3 and all other odd integer exponents. It also establishes ordinary \(\#P\)-hardness on this class for every even \(p>2\). The case \(p=2\) on positive definite matrices is prior work; we give a uniform alternative proof. The identity \(Z_1(A)=\det(I+A)\) gives the contrasting polynomial-time exponent.

Moreover hardness persists for rational symmetric positive definite kernels arbitrarily close to the identity in operator norm, or satisfying \(0\prec A\prec I\) if interpreting A as an operator-bounded kernel; these restrictions follow by the final interpolation argument.

This resolves the entire integer-exponent portion of source Q1. Fractional exponents, approximation factors and modular complexity are not addressed. In particular we do not claim to solve Q1 for p=1.1. Strictly positive symmetric positive definite matrices are a subclass of P-matrices, meaning all principal minors are strictly positive. Every queried matrix in our final oracle reduction belongs to that more restrictive class. The proof below uses just one matrix and its integer-powered principal minors, not a product of different matrices.

## 1. A symmetric edge-selector gadget

Fix integer \(p\ge2\), and let \(k=2p\). Fix a primitive \(2k\)-th root of unity \(z_*\), and write \(\zeta=z_*^2\), a primitive k-th root. Complex numbers serve only for specializing an explicitly interpolated polynomial; no complex oracle input will be made.

Reduce from exact counting of perfect matchings in a bipartite graph \(G=(V,E)\) specified by a 0/1 square matrix, which is \(\#P\)-complete by Valiant. Treat G as an undirected simple graph with an even number \(n=2m\) of vertices. If \(|E|<m\), return zero immediately. Label the two endpoints of each edge e arbitrarily as \(u_e,v_e\).

For each edge e create k pairs of distinct auxiliary selector vertices \(a_{e,j},b_{e,j}\), \(j=0,\ldots,k-1\), with no sharing across edges or slots. The total matrix order is \(N=n+2k|E|\). Define a symmetric matrix \(C(z)\) with zero diagonal and exactly the following potentially nonzero offdiagonal entries, always with equal entries in the two symmetric positions:
\[
 C_{a_{e,j},b_{e,j}}=s,\quad
 C_{u_e,a_{e,j}}=z^j,\quad
 C_{v_e,b_{e,j}}=z^j .
 \tag{1}
\]
Here \(s\ge2\) is a fixed integer depending only on p, chosen later. There are no other entries, in particular no edges between main vertices. Each selector vertex has exactly two possible neighbors in the matrix pattern: its own partner and its associated main endpoint.

Let \(D(y)\) be diagonal with entry y on the n main vertices V and entry 1 on all auxiliaries. Put
\[
 P(y,z)=Z_p(D(y)C(z)D(y)).
\]
The congruence preserves symmetry. A principal minor containing exactly r main vertices acquires a factor \(y^{2r}\); after raising to p the factor becomes \(y^{2pr}\). Thus
\[
 F(z)=[y^{2pn}]P(y,z)
     =\sum_{J\subseteq\{\text{all selectors}\}}
           \det C(z)_{V\cup J,V\cup J}^{\,p}.
 \tag{2}
\]
This is one coefficient extraction from the desired partition function; it forces inclusion of all main vertices without imposing conditions on selector inclusion.

We next evaluate (2) exactly at \(z=z_*\), using an independent cyclic rotation filter on each group of selectors associated with one edge.

## 2. Local permutation structure and root-of-unity cancellation

Expand each summand in (2) as an ordered p-tuple of determinant permutations of its selected vertices. Terms using a zero matrix entry contribute zero and may be ignored. We carefully characterize nonzero permutations on the selected selector vertices.

At any slot j of edge e:

- If neither selector is in J, it has no effect.
- If only one is in J, it has just its attached main endpoint as possible image and preimage. Thus it necessarily forms the transposition with that endpoint, consuming that main vertex's incoming and outgoing permutation positions. Its weight is \(z^{2j}\).
- If both are in J, there are exactly three types (with the second type allowing two directions):
  1. The two selectors map to one another, an internal transposition of weight \(s^2\), consuming no main positions.
  2. They form the directed path \(u_e\to a_{e,j}\to b_{e,j}\to v_e\), or its reversal; this is a segment of a permutation cycle from one main vertex to the other, consuming one main outgoing and one main incoming position, weight \(s z^{2j}\).
  3. Each selector forms a transposition with its own main endpoint, consuming both main vertices' incoming and outgoing positions, weight \(z^{4j}\).

To check exhaustiveness in the full-pair case, both internal directed edges give type 1. Exactly one internal directed edge forces the predecessor and successor of that two-selector path to be its respective main endpoints because no other connections exist; this is type 2. Neither internal edge forces both selectors to map to and receive from their respective main endpoint, type 3. This argument also shows no additional structures arise when a main permutation cycle visits several distinct edge groups.

In each replica, assign local phase exponent 0,1,2 according to the number of main outgoing positions consumed by the slot: internal transposition 0; singleton transposition or directed transfer 1; double endpoint transposition 2. This is also the number of main incoming positions consumed. Each slot contributes \(z^{2j}\) raised to that exponent, times a power of s. Thus at \(z=z_*\) its phase factor is \(\zeta^{j}\) to that exponent. For a whole edge group e, let \(r_e\) be the sum of these exponents across its k slots and all p replicas. In each replica that group can consume at most two main outgoing positions (only those of \(u_e,v_e\)), so
\[
 0\le r_e\le 2p=k .
 \tag{3}
\]
This bound accounts for the constraint of using a given main row or column only once in each permutation, even if different slots of the same edge are used.

Partition the entire determinant expansion of (2) by the vector \((r_e)_{e\in E}\). For any fixed edge e, cyclically rotate all its slot labels \(j\mapsto j+1\bmod k\) in the selected subset J and simultaneously in each of the p permutations. This is a bijection of terms preserving the usage vector, the powers of s, and permutation signs, since it is just conjugation by a relabeling. It multiplies their phase values at \(z=z_*\) by \(\zeta^{r_e}\). Indeed a slot has phase \((\zeta^j)^{a}\) with integer local exponent a, so the wrap-around is harmless since \(\zeta^k=1\). This argument does not assume independent selector choices within a determinant; it is an exact bijection of signed terms.

The summed contribution with that usage vector equals itself times \(\zeta^{r_e}\). Therefore it vanishes unless \(r_e\) is a multiple of k. Applying this to every edge, the only surviving usage vectors satisfy
\[
 r_e\in\{0,k\}\quad(e\in E).
 \tag{4}
\]

If \(r_e=k\), its at-most-two bound per replica must be saturated in every replica. The edge group uses both endpoints' outgoing positions and, by the same local balance of incoming/outgoing counts, both endpoints' incoming positions. Therefore no other used group can share either endpoint in any replica. Every main vertex belongs to some used group since there are no main-to-main edges and all main vertices occur in each selected permutation. It follows that the groups with \(r_e=k\) form a perfect matching of G. Conversely a usage vector satisfying (4) and corresponding to a perfect matching permits precisely the permutations with all nonmatching groups using only internal slots and with each matched pair of main endpoints fully consumed within its matching group. There is no residual cross-group permutation interaction in this case.

The contribution of each surviving usage vector therefore factors over its edge groups: determinant permutation signs are products of the signs of their disjoint cycle permutations; all chosen selector sets and local permutations factor; a simultaneous permutation of rows and columns to group the disjoint local components changes no determinant sign. Every unused group contributes the same constant \(C_0\); every matched group contributes the same constant \(C_1\) computed next. Accordingly,
\[
 F(z_*)=C_1^m C_0^{|E|-m}\,\#\{\text{perfect matchings of }G\}.
 \tag{5}
\]
It remains essential to prove that the constants do not vanish, since terms have complex phases and determinant signs.

## 3. Exact local constants and nonvanishing

Write \(\tau=(-s^2)^p\). For an unused edge group no singleton is allowed (it would force use of a main endpoint). Each slot is either absent, of weight 1, or the selected full pair is an internal transposition in every replica, of determinant-factor weight \(-s^2\) per replica. Thus
\[
 C_0=(1+\tau)^k.
 \tag{6}
\]
This is nonzero because \(s\ge2\), so \(|\tau|>1\).

For a matched edge group, all p permutations are local on its two main endpoints and its selected selectors. Equivalently \(C_1\) is the sum of \(p\)-th powers of the determinants of these local principal matrices with both main endpoints selected. A nonzero local permutation necessarily consumes both main vertices using the described slots; there are no other edges available to them. Consequently every nonzero term of these local determinant powers has the desired saturated total usage \(k=2p\). We may evaluate the complete local determinants, not just selected monomials. At the root-of-unity specialization put \(x_j=\zeta^j=(z_*^j)^2\). There are two possible types of selector subsets that can have nonzero determinant.

**No singleton slots.** Let \(H\subseteq\{0,\ldots,k-1\}\) be the set of selected full pairs. The selector block consists of copies of \(\begin{pmatrix}0&s\\s&0\end{pmatrix}\), with determinant \((-s^2)^{|H|}\). Its inverse exists for \(s\ne0\). The Schur complement in the two main rows has zero diagonals and both offdiagonal entries equal to \(-s^{-1}\sum_{j\in H}x_j\). Thus the local determinant is
\[
 (-s^2)^{|H|}\left(-s^{-2}\big(\sum_{j\in H}x_j\big)^2\right).
\]
This also gives zero for the empty H, as it should. Raising it to p and summing gives
\[
 C_{1,\mathrm{full}}=\tau^{-1}M_k(\tau),
 \qquad
 M_k(\tau)=\sum_{H\subseteq[k]}\tau^{|H|}
           \left(\sum_{j\in H}x_j\right)^k ,
 \quad k=2p.
 \tag{7}
\]
In (7) the index set [k] is \(\{0,\ldots,k-1\}\). The equality uses \((-1)^p s^{-2p}=\tau^{-1}\).

**Singleton slots.** A singleton forces its own main endpoint into a transposition. Two singleton selectors attached to the same endpoint cannot both occur in a nonzero term, since they would both require that endpoint. If exactly one endpoint has a singleton and the other has none, a nonzero local permutation is impossible: after consuming the first endpoint, all other selected full pairs can only be internal transpositions, directed transfers require both endpoints, and the remaining main vertex has no possible cycle. Therefore a nonzero subset with singletons has exactly two of them, one at u and one at v, at distinct slots \(j,\ell\); if both selectors of one slot are chosen, that slot is a full pair, already treated in (7). All remaining selected full pairs must be internally matched. The two singleton transpositions contribute determinant \(x_jx_\ell\) (two transposition signs cancel), and the remaining pairs contribute \((-s^2)^{|H|}\). Its p-th power is \(\tau^{|H|}x_j^p x_\ell^p\). Sum over ordered \(j\ne\ell\) (first slot belongs to u, second to v) and over full-pair subsets H of the remaining k−2 slots. Because \(x_j^p=(-1)^j\), we obtain
\[
 C_{1,\mathrm{single}}
 =(1+\tau)^{k-2}\sum_{j\ne\ell}(-1)^{j+\ell}
 =-k(1+\tau)^{k-2}.
 \tag{8}
\]
Indeed the sum of the k alternating signs is zero and the sum of their squares is k.

Combining (7),(8) gives the exact expression
\[
 C_1(\tau)=\tau^{-1}M_k(\tau)-k(1+\tau)^{k-2}.
 \tag{9}
\]
This is a polynomial because \(M_k(0)=0\). Its degree is at most k−1, and it is not identically zero. We calculate one coefficient to demonstrate this rigorously, without relying on numerical tests.

The coefficient of \(\tau\) in \(M_k\) is \(\sum_j x_j^k=k\), since all \(x_j\) are k-th roots of unity. The coefficient of \(\tau^2\) is
\[
 \begin{aligned}
 \sum_{j<\ell}(x_j+x_\ell)^k
 &=\frac12\sum_{a=0}^k\binom ka\sum_{j\ne\ell}x_j^a x_\ell^{k-a}\\
 &=\frac12\big(2k(k-1)-k(2^k-2)\big)
 =k(k-2^{k-1}).
 \end{aligned}
\]
For a=0 or k the inner sum is \(k(k-1)\); for every 1≤a≤k−1 it is \((\sum_jx_j^a)(\sum_\ell x_\ell^{k-a})-\sum_jx_j^k=-k\), by the root-of-unity sums. It follows from (9) that the coefficient of \(\tau\) in \(C_1\) is
\[
 k(k-2^{k-1})-k(k-2)=k(2-2^{k-1})\ne0
\]
because k=2p≥4. Thus (9) is a nonzero polynomial of degree at most k−1. Choose any s in the k-element set \(\{2,3,\ldots,k+1\}\) with \(C_1((-s^2)^p)\ne0\); such a choice exists since these k values of \(\tau\) are distinct and a nonzero polynomial of degree ≤k−1 has at most k−1 roots. The choice can be made by exact finite arithmetic depending only on fixed p.

All coefficients of \(M_k(\tau)\) are integers: they are sums of powers of algebraic integers and invariant under every cyclotomic automorphism \(\zeta\mapsto\zeta^a\) with a coprime to k, which permutes subsets of the root set. Hence \(M_k\), \(C_0\), \(C_1\) have rational-integer coefficients and their chosen values are exact nonzero integers. Alternatively the entire calculation can be made in the constant-degree cyclotomic field. This establishes the nonzero divisor in (5). Note that for odd p choosing s=1 would incorrectly make \(C_0=0\); our fixed choice \(s\ge2\) is necessary.

## 4. Exact rational interpolation and oracle-domain restriction

We have now shown that exact evaluation of \(F(z_*)\) computes the number of perfect matchings by (5), using known nonzero constants. We explain how to obtain it with only polynomially many queries on integer symmetric positive definite matrices satisfying the stronger promised restrictions.

First, \(P(y,z)\) in (2) is a polynomial with integer coefficients of degree at most \(2pn\) in y and at most \(pN(k-1)\) in z. The y degree follows from the row-and-column scaling; the z degree follows because each determinant term contains at most N matrix entries, each with z-degree ≤k−1. Consequently \(P\) can be reconstructed exactly from its values on a rectangular grid of nonnegative integers in y and z with those degrees plus one points in each dimension. Interpolation can be done successively in each variable. Extract the coefficient of \(y^{2pn}\) and reduce the resulting univariate polynomial in z modulo \(\Phi_{2k}(z)\), the cyclotomic polynomial of the primitive \(2k\)-th root \(z_*\). The resulting residue gives \(F(z_*)\), represented exactly in the field \(\mathbb Q[z]/(\Phi_{2k})\). By (5),(6),(9), it is a rational integer, so its representative in the ordinary power basis is actually constant. Divide it by the known nonzero integer factor \(C_1^mC_0^{|E|-m}\). No irrational or complex matrix is ever queried.

Second, the symmetric integer matrix \(B=D(y)C(z)D(y)\) at a grid point need not be positive definite. Its entries, however, are nonnegative integers because y,z are nonnegative integers and s≥2. For each such B, define
\[
 T_B(v)=Z_p(B+J_N+vI_N),
\]
where \(J_N\) is the all-ones matrix. This polynomial has degree at most pN in v. For any integer \(v>1+\max_i(|B_{ii}+1|+\sum_{j\ne i}|B_{ij}+1|)\), the symmetric matrix \(B+J_N+vI_N\) has strictly positive integer entries and positive diagonals strictly larger than the sums of all offdiagonal entries in their rows. Gershgorin's theorem, or the elementary quadratic-form domination by diagonal dominance, gives positive eigenvalues. Thus these are symmetric positive definite matrices of exactly the promised type. There is one remaining shift by \(J_N\) to undo; more explicitly interpolate the bivariate polynomial
\[
 Q_B(u,v)=Z_p(B+uJ_N+vI_N).
\]
Its degree in each variable is at most pN. Evaluate at pN+1 distinct integers u≥1 and, for each u, at pN+1 distinct positive integers v larger than \(1+\max_i(|B_{ii}+u|+\sum_{j\ne i}|B_{ij}+u|)\). All such matrices have strictly positive integer entries and are symmetric strictly diagonally dominant positive definite. First interpolate at v=0 for each u, then at u=0, recovering \(Q_B(0,0)=Z_p(B)=P(y,z)\). This step does not assume that the unshifted matrix or an intermediate polynomial evaluation lies in the promised input class; only actual oracle arguments have to satisfy the promise, and every one does.

The number of original graph edges is polynomial in its encoding length. Since p and k are fixed, N is polynomial and all interpolation degrees, grid-point counts and total oracle-query counts are polynomial. The fixed s has constant bit size. Entries at the nonnegative integer grid points, and the subsequently chosen dominant shifts, have polynomial bit length. Hadamard's bound gives polynomial bit length for every determinant at these matrix orders and entry sizes, and thus for the sum of at most \(2^N\) powers of determinants raised to the fixed p. Exact rational interpolation uses products of polynomially many point differences and polynomial-degree coefficients, all of polynomial bit length; standard exact rational arithmetic therefore has polynomial bit cost. Fixed-degree cyclotomic reduction has polynomial bit cost too. The integer divisor in (5), with exponents at most |E|, also has polynomial bit length. This is an ordinary polynomial-time Turing reduction in the Turing bit model.

For integer positive definite matrices all principal minors are positive integers. Membership as a \(\#P\) counting function on the promised class follows by a nondeterministic machine guessing a subset S once, computing its determinant raised to p by exact polynomial-time arithmetic, then guessing a uniform sufficiently large polynomially many bits representing an integer b, and accepting iff \(b<\det A_{S,S}^p\). Use a fixed polynomial Hadamard bit bound from the whole matrix encoding so that the same number of guessed bits works for all subsets. Every subset yields exactly its intended number of accepting branches, including the empty subset. Thus on the promised class the function is \(\#P\)-complete under deterministic polynomial-time Turing reductions, by Valiant's permanent theorem and (5). No difficult matrix-class membership test is needed because all queries satisfy elementary checked diagonal dominance/positivity conditions.

## 5. Further quantitative domain restrictions, and what remains open

The same argument can make all actual rational positive definite arguments arbitrarily close to any scalar positive multiple of the identity. For any fixed rational \(b>0\), and any fixed rational \(0<\epsilon<b\), take a symmetric rational B and consider \(Z_p(bI_N+tB)\), a polynomial in t of degree at most pN. On sufficiently small positive rational t (of polynomial bit length) with \(t\|B\|_{\mathrm{op}}<\epsilon\), all arguments are positive definite and within \(\epsilon\) of \(bI_N\) in operator norm. Choose pN+1 such rational values by bounding the operator norm by the maximum absolute row sum, and interpolate to recover the entire polynomial in t. To recover \(Z_p(B)\) itself rather than just the shifted family, use the bivariate polynomial \(Z_p(uI_N+tB)\) and sample u in a short positive interval around b and t sufficiently small; first interpolate in t to t=1 for each u, then interpolate in u to u=0. All degree and bit counts stay polynomial. Thus for every fixed \(\epsilon>0\), exact hardness persists even on rational symmetric positive definite matrices within operator-norm \(\epsilon\) of the identity. Choosing \(b=1/2\) and \(\epsilon<1/2\) similarly gives \(0\prec A\prec I\). This is exact arithmetic hardness, not hardness of accurate approximation in those domains; in particular it does not contradict Barvinok's prior quasi-polynomial approximation results near small norm or the identity.

Our earlier different nonsymmetric selector reduction (private preceding version) used independent phase-moment filters and the positive cycle-weighted permanent for odd p. The symmetric paired-selector proof here is stronger and does not require that auxiliary hardness result. They should not be counted as two independent resolutions of the same source question.

Fractional \(p\) is outside this theorem. The determinant expansion and fixed-degree exact polynomial interpolation explicitly use integer p, so this does not imply a fractional-exponent lower bound. We make no new claim about approximate inference, modular hardness, parameterized complexity or matrix subclasses other than those stated.

## References and priority

- N. Ohsaka and T. Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theor. Comput. Sci. 997 (2024), article 114513, arXiv:2111.14148. The original Section 9 Question Q1, p. 54, explicitly asks about p=3 and p=1.1; Section 4 Theorem 4.1 and Corollary 4.2 prove prior even-int UP-hardness and Mod3P-hardness on rational general/P-matrices. Direct primary https://arxiv.org/pdf/2111.14148.
- L. Gurvits, *On the complexity of mixed discriminants and related problems*, MFCS 2005, LNCS 3618, 447–458. A. Barvinok, *Stability and complexity of mixed discriminants*, Math. Comp. 89 (2020), 717–735, arXiv:1806.05105v2, Section 1.2 p. 4 explicitly credits the prior implication that \(Z_2\) on positive definite matrices is \(\#P\)-hard. Direct primary https://arxiv.org/pdf/1806.05105. The operator-norm-near-domain interpolation principle is also classical and noted there. We do not claim either as new.
- N. Ohsaka, *Some inapproximability results of MAP inference and exponentiated determinantal point processes*, arXiv:2109.00727, earlier AISTATS 2021. Prior very-large-exponent approximation hardness does not cover fixed p=3 exact complexity. 
- A. Kulesza and B. Taskar, *Determinantal point processes for machine learning*, arXiv:1207.6083, Section 7.2 (Eq. 290), original higher-order sums open question.
- L. Valiant (1979), exact counting of bipartite perfect matchings is \(\#P\)-complete, used as primary counting-hardness source.
- Schur complement, exact polynomial interpolation, cyclic permutation invariance and Gershgorin bounds are classical tools. The uniform paired-selector construction, phase filter and local nonvanishing polynomial (9) are the proposed new argument for all integer exponents.

Direct indexed searches December 25, 2026 for odd-integer determinant-power partition normalization hardness found the original even-modulo result, the Gurvits/Barvinok p=2 exact result, larger fractional-exponent approximation hardness, and related mixed-matrix products, but no exact integer p≥3 proof on symmetric positive definite input. Independently checked direct WRS exact2111.14148, title/summary exponentiated determinantal point processes, and fulltext Ohsaka Matsuoka odd exponent all returned zero matching works/pages. The old p=2 hardness is prior; the exact solution for p≥3 on symmetric positive definite kernels is the candidate novelty. Literature completeness is not guaranteed. This is a candidate requiring independent mathematical audits; no Lean verification or external human peer-review claim is made.
