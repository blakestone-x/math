# The regular-or-biregular conjectures of Sam Spiro: all powers, and all nonnegative symmetric weighted graphs

Candidate theorem; independent mathematical and priority audit required.

## Source and scope

Sam Spiro, Polynomial Relations Between Matrices of Graphs, arXiv:1706.03298v2, direct https://arxiv.org/pdf/1706.03298#page=11, printed p11 Conjecture 5.7 (connected graph, adjacency A and normalized Laplacian ℒ, A^r=f(ℒ) for some polynomial f and positive integer r implies regular or biregular). Conjecture 5.9 on same page says if D^{1/2}1 is an eigenvector of A² then graph is regular or biregular. Proposition 5.8 already establishes odd r, Proposition 5.10 explicitly reduces Conj5.7 to Conj5.9. Both conjectures reiterated on the author's research problem list https://mathweb.ucsd.edu/~sspiro/Research/Problems2Solve.pdf#page=3 §3.1 as Conjectures 3.1/3.2. Prior Lemma5.1 handles A rather than A². We prove the stronger statement for A² and all positive powers, and extend the equivalence to symmetric nonnegative weighted graphs. No claim new odd-power argument, PF theorem, source reduction, or elementary converse.

Exact current public repo source ID 1706.03298 and broad title searches zero. Exact Left to Solve issue and PR query zero. Conventional current title/conjecture queries found original primary and author problem list, no matching proof; direct MathDB problem https://mathdb.com/p/336330/regular-or-biregular-conjecture-for-powers-of-the-adjacency shows zero posted solutions but no recent refresh report. Indexed exact ID specialist prior query (certXiv, TrureTuring, Hexagon, WRS, AIProofWatch, aiXiv) no matching result. Full registry coverage not certified; no first-priority guarantee.

## Theorem

Let A be any finite real symmetric entrywise nonnegative matrix with connected support graph on n≥2 vertices. Diagonal entries may be zero as in source simple graphs; permitting nonnegative diagonal weights is also harmless. Set d_i=Σ_j A_{ij}>0, D=diag(d_i), v=(√d_i)_i, ℒ=I−D^{−1/2}AD^{−1/2}. Then the following are equivalent:
1. v is an eigenvector of A².
2. v is an eigenvector of A.
3. v is an eigenvector of A^r for some positive integer r (equivalently every positive integer r).
4. A^r=f(ℒ) for some positive integer r and real polynomial f (equivalently for every r).
5. A is weighted-regular (all d_i equal), or the support is bipartite with constant weighted degree on each side.

When 5 holds, A=c(I−ℒ) with c equal to the common degree in the regular case or geometric mean of the two weighted degrees in the bipartite case. Hence f(x)=c^r(1−x)^r works for every r.

For the trivial one-vertex unweighted graph, regularity is automatic, and standard zero-degree normalized-Laplacian convention makes the original implication trivial. The weighted theorem as stated assumes positive degrees; no disconnected claim unless applied componentwise.

## Proof

The support graph is understood to have an edge whenever A_{ij}>0, a positive diagonal treated as a loop for period considerations. Irreducibility of A follows from connectedness. Perron–Frobenius theorem for a finite nonnegative irreducible matrix gives simple top eigenvalue ρ>0 and positive eigenvector. By symmetry all eigenvalues are real. If the support is nonbipartite (including a loop), then A is primitive and |λ|<ρ for any eigenvalue λ≠ρ. If the support is bipartite, its sign reversal across the two parts gives eigenvalue −ρ; these are the only eigenvalues of modulus ρ and each is simple. These are standard PF facts, or directly: equality in the triangle inequality |Au|≤A|u| for an eigenvector of absolute eigenvalue ρ forces sign agreement across all positive entries for +ρ and sign alternation for −ρ. Connectedness makes ±ρ simple, and sign alternation exists precisely in bipartite support.

Assume first that A²v=ηv, with v strictly positive. Let w>0 be the Perron eigenvector of A. Then w^T A²v=(A²w)^T v=ρ² w^Tv=ηw^Tv; since w^Tv>0, η=ρ².

### Nonbipartite case

The top eigenspace of A² is the one-dimensional Perron eigenspace of A; hence Av=ρv. If m=min_i d_i and M=max_i d_i, at a vertex i of minimum degree,
ρ√m = Σ_j A_{ij}√d_j ≤ m√M.
At a vertex of maximum degree,
ρ√M = Σ_j A_{ij}√d_j ≥ M√m.
Consequently ρ=√(mM), and both inequalities must be equalities. At every minimum-degree vertex all its positive-weight neighbors have degree M; at every maximum-degree vertex all its positive-weight neighbors have degree m. This follows by equality of the sum bounds termwise, since all positive weights strictly positive and all square roots bounded between √m and √M. If m=M the graph is regular. If m<M then the union of minimum- and maximum-degree vertices has no edges to its complement and is nonempty, hence equals all vertices by connectedness. Moreover all edges cross between its two distinct degree classes, giving bipartite support, a contradiction. Therefore the nonbipartite graph is weighted-regular.

### Bipartite case (the missing even-power case)

Write sides L and R. In block form A=[[0,C],[C^T,0]], so A² has blocks CC^T on L and C^TC on R. Each block is irreducible because every same-side pair is joined by a path of even length in a connected bipartite graph, and this corresponds to some power of the block with positive entry. The positive vectors v_L and v_R are eigenvectors of the corresponding blocks with eigenvalue ρ² as above, so are their unique positive Perron directions. The vector C v_R is positive and satisfies
(CC^T)C v_R=C(C^TC)v_R=ρ² C v_R.
By simplicity there is a>0 with C v_R=a v_L. Similarly C^T v_L=b v_R for b>0. Multiplication gives ab=ρ², although the numerical values of a,b are initially unnecessary.

Write l=min_{i∈L}d_i, Lmax=max_{i∈L}d_i, r=min_{j∈R}d_j and Rmax=max_{j∈R}d_j, all positive. At the minimum-degree vertex on L, sum against √d_j≤√Rmax to obtain a≤√(l Rmax). At its maximum-degree vertex, sum against √d_j≥√r to obtain a≥√(Lmax r). On R, the analogous inequalities are b≤√(r Lmax) and b≥√(Rmax l). Thus
√(Lmax r) ≤ a ≤ √(l Rmax) ≤ b ≤ √(r Lmax).
The endpoints agree, therefore all inequalities are equalities and a=b=ρ. In particular, for every minimum-degree vertex on L, its entire support-neighborhood consists of maximum-degree vertices on R (equality in the upper estimate). For every maximum-degree vertex on R, its entire support-neighborhood consists of minimum-degree vertices on L (equality in the lower estimate). The union of these two nonempty extremal sets is closed under taking positive-weight neighbors. Connectedness forces this union to be all vertices. Hence L has constant degree l and R constant degree Rmax. This proves the missing Conjecture5.9 and also upgrades A²v eigenvector to Av eigenvector.

### Finish the equivalences

The preceding argument gives 1⇒5, and the displayed matrix identity under 5 follows entrywise since d_i d_j=c² wherever A_{ij}>0 (in a biregular graph no within-side edges, in regular graph any allowed diagonal too). Thus 5⇒4 for every positive integer r. By definition ℒv=0; 4 therefore gives A^r v=f(0)v, i.e. 3. If A^r v=ηv for any positive integer r, taking scalar product with w>0 as before gives η=ρ^r. Spectral decomposition of real symmetric A shows v belongs to the eigenspace of A^r for ρ^r, which is contained in the eigenspace of A² for ρ² (odd r injective on real eigenvalues, even r only ±ρ). This proves 3⇒1 directly, including all even powers. Also 2⇒1 and 5⇒2 via A=c(I−ℒ), so the equivalence holds.

This establishes both source connected-simple-graph conjectures and their weighted extension.

## Optional simpler perspective on the bipartite argument

For any positive vector of the form v=√d, if Av is proportional to v with a separate positive ratio on each side, then the four endpoint inequalities alone force those ratios equal and both side degree distributions constant. Thus no coefficient formula for the PF vectors of the two blocks is needed. This is an exact finite argument; no asymptotics or numerical tests.

No public edits or formal validation claimed. Independent audit requested.