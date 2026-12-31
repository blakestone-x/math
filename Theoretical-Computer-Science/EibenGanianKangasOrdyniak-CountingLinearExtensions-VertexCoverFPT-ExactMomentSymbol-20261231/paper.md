# Counting linear extensions is FPT by vertex cover of the cover graph

Blake Stone — 31 December 2026

## Abstract

We resolve the vertex-cover cases of the structural question posed in Section 5 of Eiben–Ganian–Kangas–Ordyniak, *Counting Linear Extensions: Parameterizations by Treewidth*, Algorithmica 81 (2019), 1657–1683, DOI 10.1007/s00453-018-0496-4 (conference ESA 2016, paper 39). The exact number of linear extensions of an arbitrary finite poset is computable in deterministic fixed-parameter time parameterized by the vertex cover number of its undirected cover graph, and hence also by the vertex cover number of its comparability graph. The latter implication is immediate because every cover edge is a comparability edge. Our proof fixes the order of a small cover and expresses the resulting extension count as a coefficient of a product of reciprocals of linear forms. This is the classical normalizing constant also encountered in closed multiclass product-form queueing networks. To avoid a dependence of the polynomial-time exponent on the number of forms, we give an enlarged-basis version of the method-of-moments recurrence, prove its full column rank through a simple polynomial-symbol argument and Hilbert's Nullstellensatz, and remove all coefficient degeneracies by exact one-parameter interpolation. No generic invertibility assumption or approximate evaluation is needed. This does not settle the source's treedepth, width, or comparability-treewidth questions in general.

## 1. Statement and reduction to a fixed number of linear factors

**Theorem.** There is a computable function f such that for every finite poset P on n elements, with k the minimum size of a vertex cover of its undirected cover graph, the exact number e(P) of linear extensions can be computed in f(k) n^{O(1)} bit operations. The same is true when k is instead the vertex cover number of the comparability graph.

The input poset is explicit, either by its order relation or by its Hasse diagram. Its cover graph is the undirected graph underlying the Hasse diagram. Its comparability graph has an edge between every two distinct comparable elements. We need only a supplied vertex cover S of the cover graph of size s≤2k: one can find such a cover in polynomial time by taking the endpoints of a maximal matching. Indeed this covers all edges by maximality, and each disjoint matching edge requires a different vertex of any cover. If no edges exist the answer is n!, and we may also use the formulas below with s=0. The empty poset has one extension.

Label each element independently and uniformly by a real number in [0,1]. With probability one the labels are pairwise distinct; their relative order is a uniformly random total order. The event that the labels respect every cover relation is equivalent to respecting the entire poset, because the cover relation generates the partial order by transitive closure. Thus the probability of the event equals e(P)/n!.

Enumerate the s! possible increasing orders c_1,...,c_s of the distinguished elements S. We may discard any order which fails a cover relation with both endpoints in S, or more generally fails any comparability within S. In one remaining order, write 0<y_1<...<y_s<1 for their labels and put y_0=0, y_{s+1}=1. Every element v outside S has all its lower and upper cover neighbors in S, since S is a vertex cover, though such outside elements can of course be comparable via paths going through S. Set

    a(v)=max({i : c_i is a lower cover neighbor of v} ∪ {0}),
    b(v)=min({i : c_i is an upper cover neighbor of v} ∪ {s+1}).

Conditional on the given S labels, the cover-relation constraints involving v require exactly y_{a(v)}<label(v)<y_{b(v)}. If any a(v)≥b(v), the chosen S order contributes zero. Otherwise the labels of the outside elements remain independent and their conditional probability of obeying every cover relation is

    ∏_{v∉S}(y_{b(v)}−y_{a(v)}).

No independence of the entire poset is assumed: the conditioning on S is what makes all the remaining cover-edge constraints separate, and all indirect relations are automatically satisfied when the cover edges are satisfied.

Let M=s+1. Change coordinates to gaps x_i=y_i−y_{i−1} for i=1,...,M. These gaps lie in the unit simplex Δ_M={x≥0, Σ_i x_i=1}; the coordinate Jacobian for dy_1...dy_s and dx_1...dx_{M−1} is one. For each pair 0≤a<b≤M the difference y_b−y_a is the linear form Σ_{i=a+1}^b x_i. Group the identical forms, retaining their positive multiplicities N_j, j=1,...,d; there are d≤M(M+1)/2 types and their total N=Σ_j N_j=n−s. Each form has coefficients A_{ij}∈{0,1}. The contribution of this chosen S order to e(P) is

    n! ∫_{Δ_M} ∏_{j=1}^d (Σ_{i=1}^M A_{ij}x_i)^{N_j} dx.      (1)

Here dx is dx_1...dx_{M−1}, with simplex volume 1/(M−1)!, and for M=1 the integral is evaluation at x_1=1. If d=0 then N=0 and the contribution is 1 for this order. Every extension has exactly one S order, so summing (1) gives e(P).

For a matrix θ with M rows and d columns let

    L_i(z)=1−Σ_{j=1}^d θ_{ij}z_j,
    G_δ(N)=[z_1^{N_1}...z_d^{N_d}] ∏_{i=1}^M L_i(z)^{−(1+δ_i)}, (2)

where δ∈Z_{≥0}^M, N∈Z_{≥0}^d. Define G_δ(N)=0 if any coordinate of N is negative. The all-zero subscript is denoted G_0. For arbitrary θ an elementary Dirichlet integral identity is

    ∫_{Δ_M} ∏_j (Σ_i θ_{ij}x_i)^{N_j} dx
      = (∏_j N_j!)/(N+M−1)! · G_0(N).                        (3)

Indeed expand the product on the left with arrays a_{ij}≥0 of column sums N_j and row sums A_i'=Σ_j a_{ij}. The expansion coefficient is (∏_j N_j!)∏_{ij} θ_{ij}^{a_{ij}}/a_{ij}!, and the monomial integral is ∏_i A_i'!/(N+M−1)!. The coefficient on the right from (2) without replica shifts is the sum of ∏_i A_i'! ∏_{ij} θ_{ij}^{a_{ij}}/a_{ij}!, by the multinomial expansion of each reciprocal linear factor. This proves (3), including zero coefficient entries, N=0, and M=1. In (1) we have n=N+M−1 exactly. Therefore the contribution of the order is the integer

    (∏_j N_j!) G_0(N)                                  (4)

for θ=A.

The ordinary multivariate coefficient DP for (2) would have ∏_j(N_j+1) states, whose exponent depends on k. We now prove a fixed-parameter coefficient computation with parameters M,d and total exponent N when θ belongs to the fixed coefficient alphabet {0,1}. In fact the argument applies to any fixed finite rational coefficient alphabet, with alphabet-dependent parameter constants.

## 2. Classical coefficient recurrences

All formal series have constant denominator term one. We use the exact identities known in queueing network theory as the convolution expression and the population constraint. Here they follow directly from multiplication by L_i and formal differentiation:

    G_δ(N) = G_{δ+e_i}(N) − Σ_{j=1}^d θ_{ij} G_{δ+e_i}(N−e_j),
                                                                   (CE)
    N_j G_δ(N) = Σ_{i=1}^M (1+δ_i) θ_{ij} G_{δ+e_i}(N−e_j).
                                                                   (PC)

In CE e_i is the i-th unit of the row/replica vector, and e_j in N−e_j is the j-th unit of the population vector; their spaces are always clear from the argument. The second equation uses [z^N] z_j ∂_{z_j} of the generating function, so the factor N_j is exact. Also G_δ(0)=1 for all δ, and the convention for negative coordinates makes these identities valid at the boundary. Restricting to a subset of columns, all others with target exponent zero, simply sets their z variables to zero: the coefficients for the retained variables are unchanged.

Casale's classical method of moments combines CE and PC to compute a finite basis of coefficients at one population from a basis at a neighboring population. The original recurrence can suffer singularities for certain demand matrices, a difficulty explicitly emphasized in his 2011 paper, Appendix B. We give a larger basis, certified by a full-rank argument, and an exact interpolation at the end. The recurrences themselves are not new.

## 3. A uniform full-column-rank symbol over a field

Work first over any field K of characteristic zero. Consider M×r demand coefficients θ_{ij}, 1≤j≤r, and assume every square minor of the augmented matrix with rows (1,θ_{i1},...,θ_{i,r−1}) is nonzero, wherever that square minor is defined. In particular, every square minor of its submatrix of θ columns is nonzero. We do NOT require a particular sign of entries. The last column θ_{ir} will occur on known right hand sides of our recursion and does not enter the symbol.

Let ξ=(ξ_1,...,ξ_M) be indeterminates. Define a matrix of linear polynomials B_r(ξ) with r columns indexed by 0,1,...,r−1, representing the following equations on an r-vector F=(F_0,...,F_{r−1}):

    ξ_i (F_0 − Σ_{j=1}^{r−1} θ_{ij} F_j)=0,      i=1,...,M,
    (Σ_{i=1}^M θ_{ij} ξ_i) F_j=0,               j=1,...,r−1.
                                                               (5)

There are M+r−1 rows. We claim B_r has full column rank at every nonzero ξ over the algebraic closure of K.

Let S={i:ξ_i≠0} and s=|S|≥1. Let J be the subset of indices j∈[r−1] for which Σ_i θ_{ij} ξ_i=0. If |J|≥s, choose s distinct columns in J. Their s×s matrix on rows S is nonsingular by the minor hypothesis, but ξ restricted to S gives a nonzero vector annihilating that matrix, contradiction. Hence |J|≤s−1; this is also automatic if there are fewer than s θ columns. If B_r(ξ)F=0, the second group of equations forces F_j=0 outside J. The first group, restricted to i∈S, then says F_0−Σ_{j∈J}θ_{ij}F_j=0. There are s equations in |J|+1≤s unknowns; by the minor hypothesis on the augmented matrix these columns are linearly independent on S. Hence all remaining unknowns vanish, proving the claim. For r=1 the assertion is simply that at least one ξ_i is nonzero.

It follows that the homogeneous ideal in K[ξ_1,...,ξ_M] generated by the r×r minors of B_r has common zero set consisting precisely of the origin over the algebraic closure. By Hilbert's Nullstellensatz, for each i there exists a positive integer D_i such that ξ_i^{D_i} belongs to this ideal. We can take a common D≥r for all i, multiplying a suitable representation by a power of ξ_i if necessary. Because the generating minors are homogeneous of degree r, their membership representations may all use homogeneous polynomial coefficients of degree D−r: take just the matching homogeneous component in any representation. This also proves effective computation over K whenever its arithmetic is effective: for increasing D, solve the finite linear system of coefficients of degree D to express each ξ_i^D as a combination of the minors with coefficient polynomials of degree D−r. Existence over the algebraic closure implies existence over K by ordinary finite linear algebra. The search terminates. We will use K=Q(t), where t is one indeterminate and all matrix sizes/entries in this precomputation will be independent of N.

Now regard the same symbol as a matrix of constant-coefficient differential operators B_r(∂), with ξ_i replaced by ∂/∂X_i on polynomials in M dummy variables X. If an r-vector F of polynomials satisfies B_r(∂)F=0, every maximal minor of B_r(∂) annihilates each component: apply the adjugate to the square subsystem for that minor. All differential operators commute, so the polynomial ideal memberships give

    ∂_{X_i}^D F_j=0 for every i and every component j.          (6)

Over characteristic zero this means each F_j has individual degree at most D−1 in every variable X_i. In particular if all components are homogeneous of common degree H>M(D−1), each must be zero. We have proved that the linear system B_r(∂)F=0 on homogeneous degree-H polynomial vectors has only the zero solution in that range. This is the precise full-column-rank certificate for the enlarged recurrence; it replaces any unverifiable assumption of generic nonsingularity of a smaller system.

## 4. Perturbation and precomputation independent of population

Now fix θ=A∈{0,1}^{M×d} from (1). Introduce t and choose distinct positive integers u_i=i (1≤i≤M). For all j=1,...,d set

    θ_{ij}(t)=A_{ij}+t u_i^j.                               (7)

Over K=Q(t), every square minor of the augmented matrix [1,θ(t)] is nonzero. To see this, for a minor with no constant column, its highest-degree term in t has coefficient det(u_i^{j}) over its selected rows and columns. This generalized Vandermonde matrix is nonsingular: a nonzero polynomial consisting of at most q distinct monomials with real coefficients has at most q−1 distinct positive zeros, by Descartes' rule of signs (remove zero coefficients), whereas a singular q×q such matrix gives q distinct positive u_i zeros. The same reasoning applies when the constant column is included, now using exponent 0 for that column and leading t-degree q−1. Since all coefficients are rational, nonzero real determinant also means nonzero rational coefficient. Thus the full minor hypothesis of Section 3 holds for every submatrix consisting of some retained columns, in any order, augmented by the all-one column.

We shall increment positive-population classes in a fixed order (the original column order with absent zero classes omitted), and for each prefix of each possible retained subset apply Section 3 to its r−1 earlier columns. There are finitely many such choices depending only on d. Use its effective ideal membership search over Q(t) to find certificates for powers of all ξ_i in each corresponding maximal-minor ideal. Choose their common maximum D, increasing exponents by multiplication where necessary, and choose

    H=M(D−1)+1.                                          (8)

Thus the full-column-rank guarantee holds for every active stage for degree H. The finitely many certificates use rational functions of t with finitely many nonzero polynomial denominators. Let Q(t) be the product of all these denominators and any nonzero rational scaling denominators (a constant factor is harmless); Q is a nonzero polynomial after clearing rational coefficients. For every rational t_* with Q(t_*)≠0, specialize all identities to t=t_*. This preserves the ideal memberships and the rank guarantee (6) at that evaluation. We need not prove generic invertibility at every positive t, nor assume that distinct column entries alone suffice.

This precomputation is independent of the populations N_j. Although its sizes may be large, it is bounded by a computable function of M,d alone: for each pair M,d there are only finitely many 0/1 matrices A, and the terminating ideal-membership search is an explicit algorithm for each. One can even perform all these finitely many searches in advance to compute a uniform bound, including the bit lengths of the rational polynomial identities, H and deg Q. This finiteness argument is sufficient for FPT and avoids any need for a sharp effective Nullstellensatz degree estimate. No field or symbolic operation with input n occurs in the precomputation.

## 5. Computing all high moments at one population for a good rational evaluation

Fix t_* with Q(t_*)≠0 and write θ=θ(t_*). A target population vector with some zero entries is handled by dropping those columns; formal series coefficient extraction is then unchanged. Let r denote the number of currently active columns, which are already introduced in their fixed order. Keep as state, for every replica vector γ∈Z_{≥0}^M with |γ|=H, the coefficients

    G_γ(N), and G_γ(N−e_j) for 1≤j<r.                    (9)

In addition, when needed to start the next class, keep the immediately previous state's unshifted coefficients. The number of high replica vectors is binom(H+M−1,M−1), depending only on M,d. At zero population every unshifted coefficient is 1 and every shifted coefficient with a negative coordinate is zero. For an all-zero requested population we can return these values directly.

Start with the first positive-population class alone at population zero, and increment its population to the requested positive integer. Then activate the second class at population zero, increment it, and continue. A new class starts from the completed preceding population and then increases by one; prior class populations stay fixed. We detail the transition and its initialization to establish that no unexplained shifted coefficients are required.

Suppose N_r≥1 at an increment step of active class r, and all earlier r−1 class populations are already positive. The state at N−e_r (same r columns; the coefficient convention and dropping zero columns agree) supplies every high coefficient G_γ(N−e_r) and G_γ(N−e_r−e_j) for j<r. It supplies exactly the previous basis in (9). For every lower replica vector δ with |δ|=H−1, PC in class r gives

    G_δ(N)=(1/N_r) Σ_i (1+δ_i) θ_{ir} G_{δ+e_i}(N−e_r),   (10)

all known. If desired the same identity computes G_δ(N−e_j) for j<r because subtracting e_j leaves the r population equal to N_r>0; these shifted low moments are not needed for the equations below.

Define unknowns Y_γ^0=G_γ(N) and Y_γ^j=G_γ(N−e_j) for j=1,...,r−1, all |γ|=H. For every |δ|=H−1 and row i, CE gives the linear equation

    Y_{δ+e_i}^0 − Σ_{j<r} θ_{ij} Y_{δ+e_i}^j
       = G_δ(N)+θ_{ir}G_{δ+e_i}(N−e_r).                  (11)

For every such δ and each j<r, PC gives

    Σ_i (1+δ_i) θ_{ij} Y_{δ+e_i}^j = N_j G_δ(N).        (12)

Every right hand side is known. There is always a solution, namely the actual coefficients of the formal generating function. For uniqueness, take a homogeneous solution and write

    F_j(X)=Σ_{|γ|=H} Y_γ^j X^γ,      j=0,...,r−1.

Equation (11) with zero right hand side, multiplied by 1+δ_i, for each δ, is precisely the vanishing coefficient of X^δ in ∂_{X_i}(F_0−Σ_{j<r}θ_{ij}F_j). Equation (12) with zero right hand side is precisely the vanishing coefficient of X^δ in Σ_i θ_{ij} ∂_{X_i}F_j. Here the coefficient 1+δ_i is exactly the derivative multiplier γ_i for γ=δ+e_i, because the base replica multiplicities in (2) are all one. Therefore this polynomial vector satisfies B_r(∂)F=0. The specialized certificates from Section 4 and the choice (8) imply F=0. Thus the linear system (11)–(12), possibly rectangular, has full column rank and a unique solution. Solve it exactly by rational Gaussian elimination. This yields the new state (9).

For r=1 initially the previous unshifted high coefficients at zero are all one, with no earlier shifts; the same equations apply. When a stage with r−1≥1 positive classes has finished, its completed state includes unshifted high coefficients at the completed population N' and shifted high coefficients at N'−e_j for j<r−1. Because N'_{r−1} is positive, store also the unshifted coefficients from the immediately preceding increment, at N'−e_{r−1}. Hence the initialized state for r active columns at N'_with_new_zero consists of exactly these unshifted and all r−1 needed shifts; no recomputation of a grid of populations is necessary. The coefficients are unchanged when introducing a column of population zero since its formal variable is set to zero. In fact (10)–(12) only use previous unshifted high coefficients; the current shifted entries are auxiliary unknowns and may be discarded after each increment. The more expansive state above makes the population boundary explicit but is not necessary. After the first increment of the new class, (10)–(12) apply as written. If earlier columns are absent because their target populations are zero, they were dropped at the outset; all certificates for the resulting active prefixes were prepared in Section 4. If the requested population is all zero, no increment or certificate is needed. This completes the initialization and boundary proof.

There are exactly N=Σ_j N_j increment steps, each solving a system whose number of rows and columns is a function only of M,d. It computes in particular all G_γ(N) for |γ|=H. This is the enlarged-basis constructive analogue of the classical method of moments, with its full-rank condition proved rather than assumed.

## 6. Recovering G_0 and removing the perturbation by exact interpolation

Choose row i=1 (M≥1). Multiplying the series for replica vector H e_1 by the polynomial L_1(z)^H gives the series for replica vector zero exactly. Write L_1(z)^H=Σ_{ν:|ν|≤H} c_ν z^ν. Thus

    G_0(N)=Σ_{ν≤N, |ν|≤H} c_ν G_{H e_1}(N−ν).          (13)

All c_ν are obtained by a finite multinomial expansion or multiplication of H linear factors, requiring a number of operations depending only on M,d. There are at most binom(H+d,d) shifts in (13), also a parameter-only constant. For each valid shift run the algorithm in Section 5 to compute its unshifted high coefficient, at the target N−ν. Negative-population vectors never need to be requested: their coefficients are zero. Dropping any zero-population columns as before is legitimate and already covered by the precomputation. Thus (13) uses FPT-many coefficient computations, each with at most N increment steps. This gives the exact coefficient G_0(N) for a good θ(t_*) without requiring any extraction of low moments from a partially known basis.

As a function of parameter t in (7), the desired coefficient G_0(N;t) is a polynomial in Q[t] of degree at most N. This follows either from the multinomial expansion in (3), in which every term has degree N in the θ entries, or directly from the generating function. In fact its coefficients are integers for the integer A and u_i^j chosen above. We can therefore recover the coefficient for the original degenerate 0/1 matrix exactly by evaluating at N+1 distinct positive integers t_* with Q(t_*)≠0 and interpolating the degree-at-most-N polynomial at t=0. There are at most deg Q exceptional integers, so by testing consecutive positive integers we obtain all samples with t_*≤N+1+deg Q. No asymptotic approximation, limiting numerics, or assumption about actual queueing demands is used. If N=0 the answer is known without interpolation.

For an explicit expression, for distinct chosen good integers t_0,...,t_N, Lagrange interpolation gives

    G_0(N;0)=Σ_{h=0}^N G_0(N;t_h) ∏_{j≠h} (−t_j)/(t_h−t_j).  (14)

Every step uses exact rational arithmetic; cancellation is harmless. Compared with the original method's approximate small perturbation for singular models, the present use of a parameter and interpolation is exact and combined with a separately proved rank guarantee.

## 7. Uniform bit complexity

Fix M,d. The constants H, deg Q, and all precomputation sizes and coefficient magnitudes depend only on M,d because A ranges over finitely many 0/1 matrices. The sample integers above have O(log(N+2)+log(deg Q+2)) bits, and the evaluated demand entries have magnitude at most B=(N+2)F(M,d) for some computable parameter-only F; they are nonnegative here. The actual high coefficients of nonnegative populations with total at most N at this evaluation are nonnegative integers, of bit length O(F'(M,d)(N+1)log(N+2)). Indeed make all z_j the single variable z in (2); the sum of coefficients of total degree q from the positive series is the coefficient of z^q in ∏_i(1−zΣ_j θ_{ij})^{−(1+γ_i)}, bounded by

    binom(q+M+H−1,M+H−1)(d B)^q

for |γ|=H. The same bound with H−1 applies to the low moments; zero or negative populations have coefficients 1 or 0 respectively. Each right hand side in (10)–(12) is a linear combination of a parameter-only number of these values with integer factors at most F''(M,d)(N+2), plus at most an exact division by N_r. It thus has polynomial bit length in N with absolute exponent.

The coefficient matrices in (11)–(12) have dimensions bounded entirely by M,d and entries of magnitude bounded by a parameter-only factor times N+2. A full-column-rank rectangular system with consistent right hand side can be solved by exact elimination, choosing pivots and obtaining the unique solution. Intermediate numerator and denominator bit lengths are polynomial in their input lengths by standard determinant bounds (or use fraction-free elimination). At the end of each step the coefficients are the actual integers of (2), whose lengths have just been bounded, so repeated arithmetic does not hide an exponential growth in the bit representations. Each step is f_1(M,d)(N+2)^{O(1)} bit operations with an absolute exponent; the total number of steps is N per shifted call. The polynomial expansion in (13) has parameter-only many terms, and its evaluated coefficients have bit length at most a parameter-only multiple of log(N+2). There are N+1 interpolation samples. In (14) each product numerator and denominator has bit length O((N+1)log(N+deg Q+2)); summing N+1 rationals with even a common denominator formed by their product has polynomial bit length in N with absolute exponent. Hence all post-processing is FPT in M,d with polynomial bit cost in N. More formally every multiplicative overhead depending on M,d can be absorbed into a computable function; no exponent of N depends on M or d.

For the original poset every order of S has M≤2k+1, d≤M(M+1)/2, and N≤n. There are at most (2k)! orders. Computing the cover graph, a maximal matching, allowed intervals and their multiplicities is polynomial in n, independent of k. The factorial multipliers in (4) and final exact sum have polynomial bit length (the final count is at most n!). Thus the total bit complexity is f(k)n^{O(1)}. This proves the stated theorem. The comparability graph version follows as observed because any cover of the comparability graph covers the cover graph, so its parameter is at least k.

## 8. Scope, antecedents, and priority

Direct primary source: E. Eiben, R. Ganian, K. Kangas and S. Ordyniak, *Counting Linear Extensions: Parameterizations by Treewidth*, Algorithmica 81, 1657–1683 (2019), DOI 10.1007/s00453-018-0496-4, §5, printed pp.1681–1682, https://link.springer.com/article/10.1007/s00453-018-0496-4. Its Theorem 1 is W[1]-intractability by cover-graph treewidth; its concluding §5 explicitly asks whether stronger parameterizations, including vertex cover number of both the cover graph and comparability graph, admit FPT exact counting. We answer those two vertex-cover parameterizations affirmatively. No implication to treedepth or treewidth follows. The general exponential-time progress of K. Oka, arXiv:2608.19505v2, *Counting Linear Extensions Faster than 2^n*, gives an unrestricted O*(1.791^n) result and uses a different core/antichain and deadline DP; it is not the parameterized FPT result here. Kangas–Koivisto–Salonen's 2018/2019 faster tree-decomposition XP algorithms and standard sparse-poset counting antecedents are distinct.

The simplex integral to queueing-normalizing-constant identity (3) is explicitly known in queueing literature; see G. Casale, *A note on integrating products of linear forms over the unit simplex*, arXiv:1704.05867v6 (14 December 2026), https://arxiv.org/html/1704.05867v6, Eqs.(1)–(3), and §2.1.3. The CE/PC method-of-moments approach is due to Casale; see *Exact analysis of performance models by the Method of Moments*, Performance Evaluation 68(6), 487–506 (2011), DOI10.1016/j.peva.2010.12.009, author full text https://www.doc.ic.ac.uk/~gcasale/content/pdfs/peva11mom.pdf, §4 Definition 2 and Appendix B on degenerate models, directly checked. His classical recurrence solves a fixed-dimensional system per population increment when nonsingular and explicitly notes that singular matrices need additional information; the appendix discusses approximate perturbations and hybrid exact treatment. Casale's generalized method of moments, *A generalized method of moments for closed queueing networks*, Performance Evaluation 68(2), 180–200 (2011), DOI 10.1016/j.peva.2010.08.026, is also an antecedent: the newer survey credits it with handling repeated entries, subject to its stated invertibility conditions. We claim neither the first method of moments nor the first repeated-entry treatment. G. Casale, arXiv:0902.3065v1, *The Multi-Branched Method of Moments for Queueing Networks*, §2.1.1, also states CE/PC and the classical conditional matrix recurrence. The result here does not assume the original generic/nonsingular cases, or claim a new queueing coefficient identity. The new proof combines the poset cover reduction, an enlarged homogeneous symbol with full column rank guaranteed by maximal-minor certificates, and exact parameter interpolation. Hilbert's Nullstellensatz and ordinary polynomial coefficient identities are used as standard algebra.

Current and historical scope screening at freeze: the exact primary DOI/author combinations and 1704.05867 were absent in live own-repo searches. Raw WRS (14,045 entries) and AIRR (5,021 entries) were scanned by exact primary DOI, ESA2016.39 DOI, Casale IDs, source title, and broad plain title terms linear extension, topological sort, order extension, poset, queueing, simplex integral/integration, Eiben, Ganian, Kangas, Ordyniak. The apparent related WRS-P008521-v1 actual PDF *First-hit insertion inequalities for linear extensions: elementary proofs, equality and sharp gaps* by He concerns Chan–Pak/Fishburn insertion inequalities, not an algorithm for vertex-cover parameterization. Other title matches concern different poset/queueing questions. Targeted author/source/parameter current (including last 90 days) and historical indexed searches, including AIProofWatch/WRS/Hexagon/certxiv terms, returned the named open source, standard counting algorithms and the recent general exponential-time result; no exact FPT vertex-cover result surfaced. 
