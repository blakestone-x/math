# Optimal linear-size quantum-cut sparsifiers for spectrally conditioned graphs

## Every ordinary spectral sparsifier transfers simultaneously to all token levels, with a condition-number-dependent loss

Blake Stone — January 1, 2027

### Abstract

The 2026 work of Basu, Brakensiek, Kothari and Putterman proves near-linear (up to polylogarithmic factors) quantum-cut sparsifiers for all graphs, and leaves optimal linear size as an open direction. We show that every ordinary weighted spectral sparsifier is automatically a simultaneous quantum-cut sparsifier whenever the original graph has bounded ratio of maximum weighted degree to ordinary spectral gap. More precisely, an ordinary δ-sparsifier incurs quantum-cut relative error at most 24 log(3) δ Δ/γ, where Δ is the maximum weighted degree and γ>0 is the graph Laplacian gap. Thus the classical Batson–Spielman–Srivastava theorem supplies O(n ε^{-2}(Δ/γ)^2) reweighted edges, in particular optimal O_κ(n/ε²) size for every graph with Δ/γ≤κ, including all ordinary regular spectral expander families and the complete graph. The key input, directly credited and reconstructed in the relevant token representation, is Gil Alon's October 2026 first-row eigenvalue bound using the Hermon–Kozma–Salez dynamical comparison principle. Our additional argument bounds the diagonal cut and off-diagonal hard-core hopping errors separately on the smallest Boolean slice supporting each harmonic summand. All levels are then covered by the equivariant incidence maps. A simple four-vertex example shows that ordinary Loewner ordering alone does not lift monotonically to quantum-cut operators; the quantitative conditioned comparison is essential. We do not resolve the unrestricted arbitrary-graph linear-size question.

## 1. Exact theorem

Let G have n≥2 vertices, nonnegative undirected weights w_{ab}=w_{ba}, w_{aa}=0. Parallel edges if present may be combined into their total weight. Write A_G for the weighted adjacency matrix, d_a=Σ_b w_{ab}, D_G=diag(d_a), and L_G=D_G−A_G for the ordinary graph Laplacian. Assume G connected and use
\[
 \gamma=\lambda_2(L_G)>0,\qquad
 \Delta=\max_a d_a,\qquad \kappa=\Delta/\gamma.
\tag{1}
\]
Thus the ordinary spectral condition number λ_max(L_G)/γ is comparable to κ, since Δ≤λ_max(L_G)≤2Δ. In particular κ≥1/2.

For each k∈{0,...,n}, let V_k be the Hilbert space with orthonormal basis indexed by k-element subsets S⊆[n]. Each transposition (ab) gives a unitary self-adjoint permutation T_{ab}^{(k)} on V_k. The weighted token-graph Laplacian is
\[
 \mathcal L_G^{(k)}=\sum_{a<b}w_{ab}(I-T_{ab}^{(k)}).
\tag{2}
\]
It is the Laplacian of the graph of k-subsets with a move swapping an occupied and an unoccupied vertex along an original edge of the given weight. For k=0,n it is zero and k=1 gives L_G. The direct sum over k, acting on the standard computational qubit basis, is exactly the quantum-cut Hamiltonian using the two-qubit local matrix (|01⟩−|10⟩)(⟨01|−⟨10|), as in [1]. We use this normalization, without an extra factor 1/2.

A weighted graph H on the same vertices is an ordinary δ-sparsifier of G if H uses only edges of G with nonnegative possibly changed weights and
\[
  (1-\delta)L_G\preceq L_H\preceq(1+\delta)L_G.
\tag{3}
\]
It is an ε-quantum-cut sparsifier if the corresponding inequalities with \(\mathcal L_G^{(k)},\mathcal L_H^{(k)}\) hold for every k simultaneously. This is equivalently the two-sided Loewner comparison of the full direct-sum Hamiltonians.

**Theorem 1 (quantitative transfer).** Let H be any ordinary δ-sparsifier of a connected weighted graph G as in (3). For every k,
\[
 -24\log(3)\,\delta\kappa\,\mathcal L_G^{(k)}
 \preceq \mathcal L_H^{(k)}-\mathcal L_G^{(k)}
 \preceq 24\log(3)\,\delta\kappa\,\mathcal L_G^{(k)}.
\tag{4}
\]
The assertion is simultaneous, not a probabilistic union bound over levels. It applies to all scalar or complex functions on the token spaces. Its proof does not require any regularity of H's degrees or geometry.

**Corollary 2 (linear-size optimal class).** For any ε∈(0,1), G admits an ε-quantum-cut sparsifier using at most
\[
 O\left(\min\left\{|E(G)|,\frac{n\kappa^2}{\varepsilon^2}\right\}\right)
\tag{5}
\]
reweighted edges. In particular for fixed κ the upper bound is O_κ(n/ε²), with no factor logarithmic in n. For a connected d-regular unweighted graph with normalized spectral gap bounded below by β>0, κ=d/γ≤1/β, so this is O_β(n/ε²) for all regular spectral expanders, not only dense expanders. The same result applies to weighted graphs with Δ/γ bounded. For disconnected G, componentwise application gives the sum of the bounds (5) over its nontrivial connected components (isolated vertices require no edges).

For the complete graph the classical lower bound at k=1 already forces Ω(min(n²,n/ε²)) edges for 0<ε≤1/2; we give an elementary proof in §5. Hence the size order on that graph is sharp even for variable ε. For general graphs with growing κ, (5) may be worse than the polylogarithmic unrestricted upper bound of [1]; the full optimal linear-size question remains open.

### Exact source context

Basu–Brakensiek–Kothari–Putterman [1, arXiv:2606.09728v2, October 7, 2026] prove the near-linear quantum-cut sparsifier, Theorem 1.2 and §§7–8. Their §1.4 discusses the complete graph and expander graphs, using harmonic/invariant subspaces, the scalar Johnson eigenvalues on the complete graph, and the general comparison theorem of Alon–Kozma (2020). Their argument pays logarithmic factors in graph size. The newly listed NLA problem RA-53 [2] asks explicitly for O_ε(n) terms, the same on all token levels, for arbitrary graphs. Our result addresses the connected spectral-condition class but not all graphs.

Gil Alon [3, arXiv:2610.22151v1, October 15, 2026], Theorem 1.7 and §5.6, proves that on every Specht module indexed by a partition with first row n−j, j≤n/2, the minimum interchange Laplacian eigenvalue is at least jγ/(6 log 3). This is unconditional, not predicated on his separate 2/3 conjecture or Olive­ira's mixing conjecture. It uses the very recent Hermon–Kozma–Salez [4] comparison principle. The lower bound on the standard token harmonic summands is used below, and we also reconstruct that special case directly from [4] and the classical octopus inequality. Our novel step is the transfer of an arbitrary classical sparsifier through a norm estimate in the minimal harmonic slices, which eliminates the dimension-dependent matrix concentration and leverage-score losses in this conditioned class.

## 2. Harmonic incidence spaces and minimal slices

Define the incidence up map U_k:V_k→V_{k+1} and its adjoint down map D_{k+1}:V_{k+1}→V_k by
\[
 (U_k f)(S)=\sum_{a\in S} f(S\setminus\{a\}),
 \qquad
 (D_{k+1}g)(R)=\sum_{b\notin R} g(R\cup\{b\}).
\]
Here |S|=k+1, |R|=k. Set D_0=0 and U_{-1}=0. Both incidence maps intertwine the permutation action of S_n, hence intertwine every operator (2), for arbitrary weights. A direct count gives
\[
 D_{k+1}U_k-U_{k-1}D_k=(n-2k)I_{V_k}.
\tag{6}
\]
Indeed for a k-subset R the first composition counts (n−k) copies of f(R) and one copy for each neighbor differing by a swap; the second counts k copies of f(R) and the same neighbors. In particular U_k is injective when k<n/2, by taking the quadratic form of (6) and using adjointness.

Write W_j=ker D_j in V_j, with W_0=V_0 the constants. For j≤n/2 these are the harmonic degree-j spaces. We need the following explicit orthogonal decomposition, where U^a means the composition of a successive up maps from the indicated starting level:
\[
 V_k=\bigoplus_{j=0}^k U^{k-j}W_j,
                   \qquad k\le\lfloor n/2\rfloor .
\tag{7}
\]
Every summand is invariant under the whole permutation group, so in particular under both graph Laplacians under comparison. Here invariance means that each permutation, acting on the level, maps the summand to itself; we do not assert that a particular weighted graph Laplacian commutes with every permutation of vertices.

For completeness, if h∈W_j, identity (6) implies by induction
\[
             D U^a h=a(n-2j-a+1)U^{a-1}h,
                \qquad 1\le a\le n-2j.
\tag{8}
\]
The step follows by writing D U^a from (6) at level j+a−1 and applying the induction hypothesis to its D U^{a−1}. Thus the norm square of U^a h is a positive factor depending only on n,j,a times ||h||², by repeated adjointness. The decomposition (7) follows inductively from V_k=W_k⊕im U_{k−1}, with U injective in its relevant range. Orthogonality between the raised lower-level summands is preserved because D U acts by a scalar on each by (8). Equivalently one can apply repeated down maps to a pair of differing harmonic degrees, which annihilates the higher-degree primitive vector. After scalar normalization U^{k−j}:W_j→U^{k−j}W_j is a unitary isomorphism, intertwining all operators (2). For k>n/2 the subset complement unitary intertwines level k and level n−k. Thus to prove any simultaneous Loewner comparison it suffices to prove it on W_j at their initial slices j≤n/2.

Classically W_j carries the Specht module [n−j,j] (with j=0 the trivial one); this is the standard harmonic decomposition used in [1]. We can avoid importing this identification in the proof: the needed lower spectral bound for W_j is reconstructed in the following section. On W_0 every operator (2) is zero.

The complete graph K_n, with unit weights, has exact scalar eigenvalue on W_j:
\[
                   \mathcal L_{K_n}^{(j)}|_{W_j}=j(n-j+1)I .
\tag{9}
\]
Indeed its token adjacency is U_{j−1}D_j−jI by counting the j ways to remove one element and put it back, and the one way for each differing subset. Its token degree is j(n−j). On W_j, D_j=0, so (9) follows. The same scalar acts on all copies given by (7). These are the known Johnson-scheme eigenvalues.

## 3. The recent linear-in-degree lower bound, specialized and reconstructed

We need the following consequence of Alon [3, Theorem 1.7]:
\[
 \mathcal L_G^{(j)}|_{W_j}\succeq
                \frac{j\gamma}{6\log3}I\qquad
                 (1\le j\le n/2).
\tag{10}
\]
As noted W_j is the two-row Specht module. To verify the exact hypotheses and normalization without representation-theoretic black boxes, we prove (10) directly in the token space using the same mechanism as [3, Lemmas 5.3–5.6 and Theorem 1.7]. This is an elementary reconstruction of the credited recent lower bound, not a claim that (10) is new.

### 3.1. Hard-core tensor compression

Identify a basis vector associated with the subset S={s_1,...,s_j} with the unit vector
\[
 e_S^{\rm sym}=(j!)^{-1/2}\sum_{\pi\in S_j}
     e_{s_{\pi(1)}}\otimes\cdots\otimes e_{s_{\pi(j)}}
\tag{11}
\]
in the tensor power (C^n)^{⊗j}. Distinct subsets give orthogonal vectors because their ordered tuple supports are disjoint; let I_j be this isometry. If B is an n×n matrix, write dΓ_j(B)=Σ_{r=1}^j B^{(r)} for the sum of its actions in individual tensor coordinates. Then ||dΓ_j(B)||≤j||B|| by the norm triangle inequality. For the adjacency matrix A of any loopless graph, the compressed matrix I_j^* dΓ_j(A) I_j is exactly the adjacency of its token graph: an occupation move from S to T differing by replacing a with b has matrix coefficient A_{ab} by matching permutations of the other j−1 vertices, and all other coefficients including the diagonal are zero. This is unchanged for arbitrary symmetric signed adjacency matrices. Moves producing a repeated vertex lie outside the subspace and disappear under compression.

The compressed dΓ_j(D_G) is diagonal with coordinate Σ_{a∈S}d_a. Subtracting the ordinary token adjacency gives
\[
 \mathcal L_G^{(j)}=
 I_j^* d\Gamma_j(L_G) I_j
       -\operatorname{diag}\left(2\sum_{a<b\in S}w_{ab}\right)_S .
\tag{12}
\]
These identities include the hard-core exclusion correction exactly; ordinary spectral lifting of the first term cannot by itself prove relative quantum-cut lifting because the last term is subtracted.

Now let f∈W_j and F=I_j f. The sum of F over any one tensor coordinate, with all other coordinates fixed, is zero. If the remaining tuple has repeated entries, every summand is zero. If they are distinct, the sum is precisely (j!)^{-1/2}D_j f evaluated at their (j−1)-subset, which vanishes by definition of W_j. Thus F is orthogonal to the constant vector in every tensor coordinate separately, i.e. belongs to (1^⊥)^{⊗j}. The ordinary spectral gap then gives
\[
 \langle F,d\Gamma_j(L_G)F\rangle\ge j\gamma\|F\|^2.
\]
For any graph define c_j=max_{|S|=j} 2Σ_{a<b∈S}w_{ab}. Formula (12) yields
\[
 \mathcal L_G^{(j)}|_{W_j}\succeq(j\gamma-c_j)I .
\tag{13}
\]
By the ordinary Rayleigh bound the weight crossing a j-subset is at least γ j(1−j/n), since the centered indicator has squared norm j(1−j/n). Hence the internal edge double weight, its total degree minus the cut, satisfies
\[
                  c_j\le j\Delta-j\gamma(1-j/n).
\tag{14}
\]
These are precisely the token-case counterparts of Alon's Lemmas 5.3–5.4.

### 3.2. Heat-kernel graph comparison

For t≥0 let P_t=e^{-t L_G} and define G_t as the graph with off-diagonal weights P_t(a,b). The matrix P_t is symmetric stochastic and entrywise nonnegative: for a>Δ, use the nonnegative series e^{-at}Σ_m (t^m/m!)(aI−L_G)^m; also P_t1=1. Its graph Laplacian is I−P_t, maximum degree at most one, and ordinary gap γ_t=1−e^{-tγ}.

The recent dynamical comparison theorem [4, Proposition 3] states that for every level and every t≥0,
\[
                  \mathcal L_{G_t}^{(j)}\preceq t\mathcal L_G^{(j)}.
\tag{15}
\]
We verify the adaptation and its key constant, based on the classical published octopus inequality [5]. For a symmetric stochastic matrix P, put \(\mathcal H(P)=\frac12\sum_{a,b}P(a,b)(I-T_{ab})\) on any unitary permutation representation (T_{aa}=I). For fixed o, the octopus inequality with weights P(o,i), i≠o, is
\[
 (1-P(o,o))\sum_i P(o,i)(I-T_{oi})
       \succeq\frac12\sum_{i,j\ne o}
                 P(o,i)P(o,j)(I-T_{ij}).
\]
It holds on the regular representation by Caputo–Liggett–Richthammer, and hence on every unitary representation as an orthogonal direct sum of irreducibles; in particular the token spaces. Adding the terms with i=o or j=o on the right and rearranging gives
\[
 \sum_i P(o,i)(I-T_{oi})
       \succeq\tfrac12\sum_{i,j}P(o,i)P(o,j)(I-T_{ij}).
\]
Summing over o and using P^T=P proves \(\mathcal H(P^2)\preceq2\mathcal H(P)\). This includes the degenerate all-zero outgoing case automatically: both sides of that star inequality vanish.

For a>Δ, P=I−L_G/a is symmetric stochastic with \(\mathcal H(P)=\mathcal L_G/a\). Fix s=at, set Q=(1−s/2^m)I+(s/2^m)P for sufficiently large integer m, and iterate the preceding square inequality m times:
\[
 \mathcal H(Q^{2^m})\preceq2^m\mathcal H(Q)
     =s\mathcal H(P)=t\mathcal L_G.
\]
Taking the limit Q^{2^m}→e^{-s(I−P)}=e^{-tL_G} gives (15) by continuity. This reproduces [4, Eqs. (40)–(47)] in the present normalization and for arbitrary weighted undirected G. Thus (15) and (10) do not rely on an unverified new analytic conjecture.

Choose t=(log 9)/γ. Then γ_t=8/9 and Δ_t≤1. Since j≤n/2, (14) for G_t gives c_j(G_t)≤j(1−(8/9)/2)=5j/9. By (13), \(\mathcal L_{G_t}^{(j)}|_{W_j}\succeq (j/3)I\). Inequality (15) implies \(\mathcal L_G^{(j)}|_{W_j}\succeq j/(3t)=j\gamma/(6\log3)\), exactly (10). This is also [3, Theorem 1.7]'s explicit constant, here derived without needing the conjecture about other partitions.

## 4. Classical spectral error controls the two token terms

Assume (3) and put E=L_H−L_G. For every scalar vector v,
\[
 -\delta\langle v,L_Gv\rangle
       \le\langle v,Ev\rangle
       \le\delta\langle v,L_Gv\rangle .
\]
Thus ||E||≤δ||L_G||≤2δΔ, since L_G is PSD with maximal row absolute sum 2Δ. Evaluating at each coordinate unit vector yields |d_a(H)−d_a(G)|≤δd_a(G)≤δΔ. The symmetric adjacency difference is
\[
 A_H-A_G=(D_H-D_G)-E,qquad
              \|A_H-A_G\|\le3\delta\Delta.
\tag{16}
\]

For the j-token Laplacian, its diagonal is the cut weight on a j-subset S: c_G(S)=1_S^TL_G1_S. Ordinary spectral approximation gives, for every j-subset,
\[
 |c_H(S)-c_G(S)|
       \le\delta c_G(S)
       \le \delta\sum_{a\in S}d_a(G)
       \le\delta j\Delta.
\tag{17}
\]
This is the relative cut error, not the looser bound obtained merely from the operator norm and the indicator size. The off-diagonal token adjacency difference is the compression of dΓ_j(A_H−A_G) by (11). Its operator norm is at most j||A_H−A_G||≤3δjΔ by (16). Combining with (17) gives the uniform absolute operator bound on the entire j-slice:
\[
              \|\mathcal L_H^{(j)}-\mathcal L_G^{(j)}\|
                                \le4\delta j\Delta.
\tag{18}
\]
This bound by itself depends on j and would not suffice to compare small harmonic components when working in a much larger slice. The key is to compare degree j at its *initial* slice j and then use (7).

Both operators preserve W_j by equivariance. The norm bound (18) holds on that subspace; the lower bound (10) there gives, for every f∈W_j,
\[
 \big|\langle f,(\mathcal L_H^{(j)}-\mathcal L_G^{(j)})f\rangle\big|
  \le4\delta j\Delta\|f\|^2
  \le 24\log(3)\,\delta\kappa\,
                        \langle f,\mathcal L_G^{(j)}f\rangle .
\]
On W_0 this is tautological because both vanish. Via (7)–(8) the comparison holds on every copy of each W_j in every level k≤n/2, with exactly the same coefficient; the orthogonal sum thus satisfies it. Complementing subsets covers k>n/2. This proves (4) and hence Theorem 1.

To prove Corollary 2 choose δ=ε/(24 log(3) κ), which lies in (0,1) because κ≥1/2. Apply the ordinary Batson–Spielman–Srivastava spectral sparsification theorem [6] to L_G at error δ, obtaining at most O(n δ^{-2}) nonnegative reweighted edges. By (4) this one graph H is an ε-quantum-cut sparsifier of G. Retain G itself instead if it has fewer edges. For a disconnected graph, each component acts on its own tensor factor, so the componentwise full quantum-cut comparison extends by tensoring with identity, then summing the PSD comparisons; this is equivalently the token level comparison after restricting to each assignment of occupation numbers to components. There is no issue with the zero gap of the disconnected whole.

More generally if G is the weighted sum of subgraphs G_i (possibly with overlapping vertex sets or edges), each connected and of κ_i bounded as above, applying (5) on each vertex set and summing the embedded comparisons gives a single ε-quantum-cut sparsifier supported on at most the sum of their edge budgets. This corollary assumes such a decomposition is already available; it does not provide an arbitrary-graph decomposition with linear total vertex count.

## 5. Optimality on the complete graph and why monotonicity is false

### 5.1. Classical-size lower bound

Suppose H is any ε-quantum-cut sparsifier of K_n with 0<ε≤1/2 and m positive edge weights. At k=1 its n−1 nonzero Laplacian eigenvalues λ_i lie in [(1−ε)n,(1+ε)n]. Let W be the total edge weight of H; Σ_i λ_i=2W and W≥(1−ε)n(n−1)/2. The trace-square identity and Cauchy–Schwarz give
\[
 \sum_i\lambda_i^2
       =\sum_a d_a(H)^2+2\sum_{e\in H}w_e^2
       \ge \frac{4W^2}{n}+\frac{2W^2}{m}.
\]
Subtracting (n−1) times the squared eigenvalue mean \(\bar\lambda=2W/(n-1)\) gives
\[
 \sum_i(\lambda_i-\bar\lambda)^2
       \ge\frac{2W^2}{m}-\frac{4W^2}{n(n-1)}.
\]
Numbers in an interval of length 2εn have variance at most ε²n²: subtract the midpoint and average squares, noting the sample mean minimizes that sum. Thus the left side is at most (n−1)ε²n². Rearrangement using the lower bound for W gives
\[
 \frac1m\le \frac{2\varepsilon^2}{(1-\varepsilon)^2(n-1)}
                    +\frac2{n(n-1)} .
\]
Since ε≤1/2, this proves m=Ω(min(n/ε²,n²)) with a universal constant, as asserted. The complete graph has κ=(n−1)/n≤1, so the upper bound (5) matches.

### 5.2. Ordinary order is not quantum order

The following four-vertex calculation explains why we require a quantitative two-sided comparison rather than assert that Loewner order is preserved by the map (2). Put v=(1,1,−1,−1)^T and signed weights a_{ij}=−v_iv_j for i≠j. The signed graph Laplacian is $vv^T\succeq0$, because Σ v_i=0 makes its ith diagonal sum equal v_i². Take G=K_4 with unit weights and H with edge weights 1+θ a_{ij}, for any 0<θ<1, so all weights of H are nonnegative. Then $L_H-L_G=\theta vv^T\succeq0$.

However on the 4-qubit state f=((|01⟩−|10⟩)/√2)_{12}⊗((|01⟩−|10⟩)/√2)_{34}, which belongs to V_2 and has norm one, each of the 12 and 34 swaps has expectation −1. Each of the four cross-pair swaps has expectation 1/2: the reduced state on two qubits from different singlet pairs is I_4/4 and the swap has trace 2. Therefore
\[
 \left\langle f,\sum_{i<j}a_{ij}(I-T_{ij})f\right\rangle
       =-2-2+4(1-1/2)=-2.
\]
Hence \(\mathcal L_H^{(2)}-\mathcal L_G^{(2)}\) is not PSD. This does not contradict (4), which permits relative error in both directions controlled by the original graph condition. The simple obstruction to monotone lifting is a direct calculation; no novelty is claimed for the general fact that a graph-Laplacian order need not extend to all representations.

## 6. References and exact prior scope

[1] Arpon Basu, Joshua Brakensiek, Pravesh K. Kothari and Aaron Putterman, *Quantum Cut Sparsifiers*, arXiv:2606.09728v2 (October 7, 2026; first posted June 2026), https://arxiv.org/pdf/2606.09728v2. Actual Abstract, Theorem 1.2, §1.4, §§7–8 give the near-linear upper theorem, Johnson/harmonic and Alon–Kozma comparison mechanism, including complete graphs and general expanders. Their main bound retains polylogarithmic factors in the number of original vertices. We do not claim a first reduction to harmonic invariant subspaces, a first token/quantum-cut equivalence, or a first near-linear general theorem.

[2] *Open Problems in Numerical Linear Algebra*, RA-53, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-53/README.md (December 30, 2026 check). It states the O_ε(n) simultaneous token-graph bound for arbitrary nonnegatively weighted graphs; our theorem addresses the stated special class and leaves the unrestricted question open.

[3] Gil Alon, *Spectral comparison on Specht modules and mixing of the interchange process*, arXiv:2610.22151v1, October 15, 2026, https://arxiv.org/pdf/2610.22151v1. Actual Theorem 1.7 and §5.6 pp.19–20 give the linear lower bound jγ/(6 log 3) for first-row deficit j≤n/2 on arbitrary nonnegative weighted graphs. This is the direct new spectral tool yielding our conditioned sparsifier implication. We credit its statement and reconstruct its specific two-row argument in Section 3; no dependence on the paper's Conjectures 1.5 or 1.6 enters.

[4] Jonathan Hermon, Gady Kozma and Justin Salez, *Universality of cutoff for the Exclusion Process*, arXiv:2609.31187v2, https://arxiv.org/pdf/2609.31187v2. Actual Proposition 3, §2.3 printed pp.11–12 Eqs. (40)–(47) gives the exact heat-kernel dynamical comparison on the interchange and exclusion processes, and derives it from the octopus inequality and the Euler semigroup limit. Its use in [3] and in the special-case reconstruction above is explicitly credited.

[5] Pietro Caputo, Thomas M. Liggett and Thomas Richthammer, *Proof of Aldous' spectral gap conjecture*, J. Amer. Math. Soc. 23 (2010), 831–851, https://arxiv.org/abs/0906.1238. Classical proved octopus inequality, used only in that established form. No new proof of Aldous's spectral gap conjecture or of the octopus inequality is claimed.

[6] Joshua Batson, Daniel A. Spielman and Nikhil Srivastava, *Twice-Ramanujan Sparsifiers*, SIAM J. Comput. 41 (2012), 1704–1721, https://arxiv.org/abs/0808.0163. Established ordinary graph sparsifier bound O(n/δ²), after scalar reweighting to the symmetric relative window if necessary.

Current direct source searches for optimal linear size quantum-cut/token/Kikuchi sparsifiers on complete graphs and dense or regular expanders returned primarily [1], its adjacent hypergraph and quantum-Hamiltonian context, and the genuinely recent spectral comparison [3–4], with no exact classical-to-all-slices error transfer or linear conditioned-class theorem found. Fresh raw WRS 14,045 and AIRR 5,212 records exact source and semantic terms yielded no matches. Own untruncated current category trees (Algebra, Combinatorics, Linear-Algebra, Mathematical-Physics, Matrix-Theory, Numerical-Analysis, Probability, Theoretical-Computer-Science) searched by QuantumCut, TokenGraph sparsification, Kikuchi, Basu author combinations and RA-53 returned no corresponding work. The actual primary PDFs [1], [3] and [4] were inspected directly. This is a scoped prior check, not a priority guarantee. Independent internal cold audits by both the root and prior-review lanes reconstructed the incidence decomposition, hard-core tensor comparison, exact credited octopus heat argument, BSS transfer, lower example and normalization. No external peer review or machine verification is claimed.
