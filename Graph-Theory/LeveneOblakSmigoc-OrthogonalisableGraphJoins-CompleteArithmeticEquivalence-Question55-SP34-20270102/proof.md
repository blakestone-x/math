# Exact component-count classification for orthogonalisable joins of graphs

Blake Stone, January 2, 2027.

## Abstract

We resolve Question 5.5 of Levene, Oblak and Šmigoc, *Orthogonalisability of joins of graphs*, Linear Algebra and its Applications 723 (2025), 162–181. For positive component counts \(k\le\ell\), put
\[
 \psi=\lceil\ell/k\rceil,\qquad r=\ell-(\psi-1)k,\qquad d=\psi k-\ell=k-r.
\]
Their necessary arithmetic tests in Theorem 1.1(iv) guarantee a symmetric orthogonal matrix with the exact join support for every pair of graphs of those component sizes **if and only if \(r=1\) or \(d<\psi\)**. In every affirmative case the first three arithmetic constraints alone suffice; in every other case we give an explicit counterexample which possesses no singleton component in either graph. The proof is a capacity-preserving reduction to equal totals and a small universal binary incidence problem. For \(d<\psi\) a cyclic filling solves the core; for \(r=1\) a single exceptional right component is handled by a partition of the left incidence units. In the negative case, padded component sizes force both endpoint eigenvalues in every right component, revealing too many singletons in the interior and exhausting all available incidence rows. We also classify exactly when all four conditions in the original Theorem 1.1 are equivalent: this occurs if and only if \(d<\psi\).

## 1. Exact original question and result

All graphs are finite simple undirected nonempty graphs. For a graph G on n vertices write \(\mathcal S(G)\) for the set of real symmetric n×n matrices with
\[
 A_{ij}\ne0\iff ij\in E(G)\qquad(i\ne j);
\]
the diagonal is unrestricted. Let q(G) be the minimum number of distinct eigenvalues among these matrices. If G has an edge, then q(G)=2 is equivalent to the existence of a symmetric orthogonal matrix of its exact support. Indeed, a symmetric matrix with two eigenvalues is transformed by an affine scalar function to one with eigenvalues −1 and 1, preserving off-diagonal support; conversely a non-diagonal symmetric orthogonal matrix has both eigenvalues. The join \(G\vee H\) includes every edge between G and H in addition to edges within each, and it has an edge when both graphs are nonempty.

For positive integer vectors \(m=(m_1,\ldots,m_k)\), \(n=(n_1,\ldots,n_\ell)\), let
\[
 |m|=\sum_i m_i,\quad |n|=\sum_j n_j,\quad
 m_t^*=\#\{i:m_i\ge t\},\quad n_t^*=\#\{j:n_j\ge t\},
 \quad\iota(n)=\#\{j:n_j=1\}.
\]
A graph is sized by such a vector if its connected components have those orders in some enumeration.

Assume throughout \(1\le k\le\ell\). Put \(\psi=\lceil\ell/k\rceil\). The original paper [L] Theorem 1.1(ii) states the following property of m,n:
\[
 \mathcal O(m,n):\quad q(G\vee H)=2
 \text{ for every pair of graphs of component sizes }m,n.
\]
Its condition (iv) is precisely the conjunction of
\[
 \begin{split}
 |n|-n_2^*-n_3^*&\le |m|\le |n|+m_{\psi+1}^*+m_{\psi+2}^*,\\
 m_i&\ge\psi\quad(1\le i\le k),                                     
 \end{split}                                                        \tag{1}
\]
and, only for k<ℓ (so ψ≥2),
\[
 \iota(n)\le\max\left\{(\psi-1)k,
                 \frac{\psi}{\psi-1}(\ell-k)\right\}.       \tag{2}
\]
The paper proves that \(\mathcal O(m,n)\) implies (1)–(2), and that \(\mathcal O(m,n)\) is equivalent to q(G∨H)=2 for the specific two unions of paths of those orders (condition (iii)). Question 5.5 (arXiv v2 printed p.16) asks for which pairs \((k,\ell)\) the original conditions (ii) and (iv) are equivalent for all m,n of those lengths. The author's known affirmative cases k dividing ℓ or ℓ+1 and (k,ℓ)=(3,4), and their negative case (5,7), are explicitly credited.

**Theorem 1 (complete answer).** Define \(r=\ell-(\psi-1)k\) and \(d=\psi k-\ell\); thus \(1\le r\le k\), \(0\le d\le k-1\), and d=k−r. If
\[
             r=1\quad\text{or}\quad d<\psi,                \tag{3}
\]
then (1) alone implies \(\mathcal O(m,n)\), with no need to check (2). If r≥2 and d≥ψ, then
\[
 m=(\psi,\ldots,\psi)\in\mathbb N^k,
 \qquad n=(d+3,3,\ldots,3)\in\mathbb N^\ell                 \tag{4}
\]
satisfy all original arithmetic tests (1)–(2), but the join of the two corresponding unions of paths has q>2. In particular (ii) and (iv) are equivalent for every m,n **exactly** when (3) holds.

The cases k=1, ℓ=k, and k dividing ℓ+1 are included: for k=1 always r=1,d=0; for ℓ=k one has ψ=1,d=0; for ℓ≡−1 (mod k) and k>1 one has d=1<ψ. If ψ≥k, all pairs of those component counts are affirmative since d≤k−1<ψ. The additional row r=1, including but not limited to the original (3,4), is entirely affirmative. The theorem is about universality over component patterns, not a statement that every m,n in a negative pair of component counts fails.

**Corollary 2.** In the original Theorem 1.1, all four conditions (i)–(iv) are equivalent for all m,n of lengths k,ℓ exactly when d<ψ. Thus (3) and d<ψ distinguish the exact two relevant equivalence regions.

## 2. Imported graph-to-binary-incidence criterion

We use the exact criterion of [L] Theorem 2.1, Remark 2.3(b) and Remark 3.2, rather than re-proving graph inverse-eigenvalue realization. A pair of size vectors has property \(\mathcal O(m,n)\) if and only if there exist
\[
 \delta\in\{0,1,2\}^k,\quad\epsilon\in\{0,1,2\}^\ell,
 \qquad m'=m-\delta>0,\quad n'=n-\epsilon>0
\]
and two 0–1 matrices V,W with the same positive number of rows, k and ℓ columns respectively, such that
\[
 V^\top\mathbf 1=m',\qquad W^\top\mathbf1=n',\qquad
 V\mathbf1=W\mathbf1,\qquad (V^\top W)_{ij}>0
 \quad(1\le i\le k,1\le j\le\ell).                        \tag{5}
\]
A zero row in both matrices can be discarded. The components of δ,ε are the multiplicities assigned to the two endpoint eigenvalues: every number 0,1,2 is the sum of two binary entries in the first and last rows. The internal rows obey (5), while these endpoint rows are excluded from its equal-row-sum and cross-positivity tests. This is exactly the original compatibility definition, not a relaxation. The equivalence for every graph size pattern follows because any compatible binary multiplicity matrices realize an orthogonal join; for the unions of paths simple spectra force their multiplicity matrices to be binary, so the implication there is reversible. The source proves those graph statements.

It is useful to call (5) the interior incidence condition for m',n'. The row sums imply \(|m'|=|n'|\). For brevity we describe a row by its two subsets \(I\subseteq[k], J\subseteq[\ell]\), both of equal cardinality, rather than writing the corresponding binary row vectors. Cross-positivity means every pair i,j occurs together in at least one row. The two simple operations below are elementary consequences of this criterion.

1. Every left column of V contains at least ψ ones. Indeed, fix i. The W rows in which V has a 1 in column i must together cover all ℓ right columns. Each such row has at most k ones, since its row sum equals that of V. If V column i has t ones then ℓ≤kt, proving t≥ψ. This is the special instance of [L] Lemma 2.6 needed below.
2. If (5) holds for a pair of equal-total positive vectors a,b and \(u\ge0,v\ge0\) are integer vectors of lengths k,ℓ with equal total, it holds for a+u,b+v. Take a multiset containing u_i copies of left coordinate i and one containing v_j copies of right coordinate j; pair their entries arbitrarily. Append one row \((\{i\},\{j\})\) per matched pair. This preserves row-sum equality and all prior positive intersections, and increases the column sums exactly. This is [L] Lemma 2.4, with the constructive proof included.

## 3. Reduction from all arithmetic sizes to an equal-total core

Suppose (1) holds. We first choose endpoint decrements so that the reduced size vectors have the same total, retaining m'_i≥ψ and n'_j≥1.

If |m|≥|n|, put ε=0. By (1),
\[
 |m|-|n|\le m^*_{\psi+1}+m^*_{\psi+2}
     =\sum_i\min\{2,m_i-\psi\}.
\]
Here each m_i−ψ is nonnegative. We may choose integers δ_i between 0 and \(\min(2,m_i-\psi)\) with sum |m|−|n| simply by allocating the required total greedily among these integer capacities. Then m'_i≥ψ and |m'|=|n'| as desired.

If |n|≥|m|, put δ=0. Again (1) gives
\[
 |n|-|m|\le n_2^*+n_3^*=\sum_j\min\{2,n_j-1\}.
\]
Choose nonnegative integer ε_j up to the indicated capacities with sum |n|−|m|. This gives n'_j≥1 and the same reduced total as m'. If |m|=|n| either construction chooses all decrements zero. These operations use only (1).

Write S=|m'|=|n'|. As m'_i≥ψ, we have S≥ψk. Let a=(ψ,...,ψ) of length k, and choose **any** positive integer vector b≤n' with \(|b|=\psi k\). Such a b exists: start from the ℓ-vector of ones, whose total ℓ is at most ψk, and allocate ψk−ℓ=d more units among capacities n'_j−1. The capacity sum equals S−ℓ≥d. In particular
\[
 |a|=|b|=\psi k,\qquad |m'-a|=|n'-b|=S-\psi k.             \tag{6}
\]
By operation 2 of Section 2, it is enough to show (5) for **every** positive b of length ℓ and total ψk with left vector a. Indeed if the core has (5), extend it by singleton rows for the equal residual totals in (6); then restore the endpoints using the original δ,ε. We now solve this universal core exactly.

## 4. The two affirmative core constructions

### 4.1. The range d<ψ

Let a=(ψ,...,ψ) and b have positive coordinates and total ψk. Every right column has size at most
\[
                b_j\le 1+(\psi k-\ell)=d+1\le\psi.       \tag{7}
\]
Use ψ rows for V, with every entry 1. To construct W, take a cyclic sequence of the ψ row numbers \(1,2,\ldots,\psi,1,2,\ldots\), stopping after the first ψk entries. Partition this sequence consecutively into ℓ blocks of lengths b_1,...,b_ℓ. For each column j of W, place ones in the row positions of its block. The positions in one block are all distinct by (7). As the full sequence consists of k cycles, each row has exactly k ones in W, the same as V. The column sums of W are b and those of V are a. Every right column has at least one 1; every left column is present in every row. Hence VᵀW is strictly positive. This gives (5).

This construction includes ψ=1: because ℓ≥k and ceil(ℓ/k)=1, necessarily ℓ=k and d=0, so b consists entirely of ones. It also covers k=1 for every ℓ, where ψ=ℓ and d=0.

### 4.2. The range r=1

If d<ψ the previous construction suffices, so here it is enough to consider k≥2 and ψ≥2. We have
\[
                \ell=(\psi-1)k+1,\qquad d=k-1\ge1.        \tag{8}
\]
Let H={j:b_j>1}, h=|H|. Since the total excess of b over one per column is d=k−1>0, H is nonempty. Choose j_0∈H attaining b_{j_0}=B:=max_j b_j.

Construct the first ψ−1 rows with V full in all k left columns. On the W side, take the set of all indices j≠j_0, each exactly once. It has ℓ−1=(ψ−1)k entries. Partition this set arbitrarily into ψ−1 groups of k distinct indices, one group for each row of W. Thus all such rows have equal size k. Every right column j≠j_0 has now appeared once, while j_0 has not appeared.

Make B additional rows. Put a 1 in column j_0 of W in each of these B rows. For each j≠j_0 place b_j−1 additional ones in distinct rows among these B rows. This is possible since 0≤b_j−1≤B−1. Choices for different columns are independent, because their indices are distinct. Thus the column sums of W are exactly b and every new row has positive size. The total of the row sizes on these B rows is
\[
       B+\sum_{j\ne j_0}(b_j-1)
          =\psi k-(\ell-1)=k.                             \tag{9}
\]
Consequently each individual row size is at most k. Partition the k left coordinates into B disjoint subsets of exactly those positive sizes (this is possible by (9)). On the new V rows, use the indicator of its corresponding subset. Each left column appears on all ψ−1 original rows and in exactly one new row; its column sum is ψ. Each original row and each new row has equal left/right row sums. For every j≠j_0, at least one original W row contains j and V there is full. For j=j_0, every new W row contains j_0 and each left column occurs in exactly one new V row. Thus every left/right pair intersects. This proves (5).

The proof does not require bounds on the largest right column beyond its actual b_j, nor divisibility relations between b_j and k. In particular the maximally concentrated core b=(k,1,...,1) is allowed. By Section 3 both constructions prove the affirmative part of Theorem 1 for all m,n satisfying (1).

## 5. Explicit counterexamples for every remaining count pair

Assume r≥2 and d≥ψ. This implies k<ℓ (otherwise d=0), ψ≥2, and k≥ψ+2≥4. Define m,n by (4). The left total is ψk and left entries equal ψ. On the right
\[
 |n|=(d+3)+3(\ell-1)=d+3\ell=\psi k+2\ell.
\]
All right entries are at least 3, so n_2^*=n_3^*=ℓ and \(\iota(n)=0\). Therefore \\(|n|-n_2^*-n_3^*=\psi k=|m|\\), so the lower inequality of (1) is equality. Also \(|m|\le|n|+m_{\psi+1}^*+m_{\psi+2}^*\), since |n|>|m| and both starred left terms vanish. Thus all the original arithmetic tests, including (2), hold.

Suppose the path-union join of sizes m,n had q=2. By the imported equivalence of Section 2, there would exist δ,ε and V,W obeying (5). Operation 1 forces every column sum m'_i≥ψ. But m_i=ψ, so δ=0. Equal interior totals now imply
\[
 |\epsilon|=|n|-|m|=2\ell.
\]
Every ε coordinate is at most 2, so all ε_j=2. The forced reduced vectors are therefore
\[
           m'=a=(\psi,\ldots,\psi),\qquad
           n'=(d+1,1,\ldots,1).                            \tag{10}
\]

The ℓ−1 right columns of size 1 each occur in exactly one W row. For any such column, strict positivity of all left/right intersections forces its unique row in V to be full. Its W row thus has size k by the equal-row-sum condition. Each full V row can account for at most k singleton W columns. Therefore the number of full rows required is at least
\[
 \left\lceil\frac{\ell-1}{k}\right\rceil
  =\left\lceil\frac{(\psi-1)k+r-1}{k}\right\rceil
  =\psi,                                                  \tag{11}
\]
because 1≤r−1≤k−1. These ψ full rows already exhaust the entire column-sum budget ψ in every column of V. All remaining rows must be zero on the left, and hence zero on the right. After discarding zero rows, W can have only ψ rows. But its first column must have d+1>ψ ones by (10), impossible in a binary matrix. This contradiction verifies that the explicit path-union join has q>2.

This is a general endpoint-padding obstruction: before subtracting the forced endpoint contributions, there are no singleton right components at all. It is why the original singleton inequality (2), no matter how it is used along with (1), cannot exclude these witnesses. It proves precisely the remaining negative region in Theorem 1.

## 6. Exact equivalence of all four original conditions

The original condition (i) consists of (1) together with
\[
 \sum_{j=1}^{\psi}n_j^*\ge\psi k+
       \max\{0,|n|-|m|-n_{\psi+1}^*-n_{\psi+2}^*\}.        \tag{12}
\]
The left side is \(C(n)=\sum_j\min(n_j,\psi)\). We show (1) implies (12) whenever d<ψ.

Use the endpoint reductions m',n' from Section 3 and a core b≤n' of total ψk. In the range d<ψ, (7) gives C(b)=ψk, so C(n')≥ψk. If |m|≥|n|, the maximum in (12) is zero, and C(n)=C(n')≥ψk. If |n|≥|m|, put E=|n|−|m|=|ε|. Across all decrements from n to n', the amount which can be removed above the cap ψ without reducing C is at most
\[
         \sum_j\min\{2,(n_j-\psi)_+\}
           =n_{\psi+1}^*+n_{\psi+2}^*.
\]
Indeed each individual decrement is of size at most 2, and decreases the capped mass exactly once it crosses its cap. Consequently
\[
 C(n)-C(n')\ge\max\{0,E-n_{\psi+1}^*-n_{\psi+2}^*\}.
\]
This yields (12). Since (iv) includes (1), the original implications (i) ⇒ (ii) ⇔ (iii) ⇒ (iv) now imply equivalence of all four.

If d≥ψ and r≥2, Theorem 1 already disproves equivalence of (ii) and (iv). If d≥ψ and r=1, then k=d+1>ψ. Choose m=(ψ,...,ψ), n=(k,1,...,1) with ℓ=(ψ−1)k+1. These have equal totals ψk and satisfy (1). By the r=1 affirmative construction they have property \(\mathcal O(m,n)\), so they satisfy (ii) and the necessary (iv). But
\[
             C(n)=\psi+\ell-1=\psi+(\psi-1)k<\psi k,
\]
which violates (12) even with the maximum term zero. Thus (ii) does not imply (i) in this region, proving Corollary 2. For d=0, including the degenerate count equalities already handled, the affirmative proof applies.

## 7. Consequences in component-count arithmetic

Both regions can be written using only k,ℓ with one ceiling and one remainder. For each fixed k≥2, every sufficiently large ℓ is affirmative, since ψ≥k suffices (in fact the exact inequality is d<ψ). The negative region is finite for fixed k and consists precisely of the pairs
\[
   \ell=(\psi-1)k+r,\quad
   2\le r\le k-\psi,\quad 2\le\psi\le k-2.
\]
Conversely each listed pair obeys r≥2 and d=k−r≥ψ, so (4) is a witness. For a fixed k≥4 the negative pairs number
\[
           \sum_{\psi=2}^{k-2}(k-\psi-1)
             =\frac{(k-3)(k-2)}2.                         \tag{13}
\]
For k≤3 the number is zero. The smallest negative pair is already (k,ℓ)=(4,6), with m=(2,2,2,2) and n=(5,3,3,3,3,3), a path-union join of total order 28. This is smallest in component-count order (first k then ℓ), not a claim of smallest total vertex order among all potential nonorthogonalisable joins. The previously recorded (5,7) is included but not claimed new as an individual pair.

## 8. Exact sources, dependencies and scope

[L] Rupert H. Levene, Polona Oblak and Helena Šmigoc, *Orthogonalisability of joins of graphs*, Linear Algebra and its Applications 723 (2025), 162–181. Published primary https://dirros.openscience.si/Dokument.php?id=33404&lang=eng and publisher https://www.sciencedirect.com/science/article/pii/S0024379525002459 ; arXiv:2503.20582v2 (11 Jun 2025), actual https://arxiv.org/pdf/2503.20582v2 . Theorem 1.1 printed p.2 defines all four conditions, Theorem 2.1 and Remark 2.3(b) p.4 give the precise binary incidence/endpoint test used here, Remark 3.2 p.6 identifies universally join-orthogonalisable pairs, Lemma 2.4 p.4 and Lemma 2.6 p.5 are the two elementary incidence operations. Their Corollary 5.1, Example 5.4 and Proposition 4.1 establish the previously known component-count cases. Question 5.5 printed p.16 asks the exact equivalence classified in Theorem 1. No first graph-to-multiplicity-matrix theorem is claimed.

The underlying sufficient binary-multiplicity theorem and converse for path unions are from the same authors' earlier orthogonal symmetric matrix work, as credited in [L], particularly Levene–Oblak–Šmigoc, *Orthogonal symmetric matrices and joins of graphs*, Linear Algebra Appl. 652 (2022), DOI 10.1016/j.laa.2022.07.007. The current NLA catalog SP-34 https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-34/README.md (December 30 2026 check) records the exact Q5.5 arithmetic conditions and prior cases. It motivates the present investigation, but the original published question and precise compatibility theorem were read directly.

The new proof is purely combinatorial once the explicitly imported graph criterion is available: it gives an exact complete arithmetic equivalence classification, with constructive binary matrices in the affirmative cases and a forced-capacity contradiction for explicit path-union witnesses in every negative count pair. We do not claim characterization of individual size vectors for component counts in the negative region, which remains a separate question. We also do not claim a general characterization of orthogonalisable graphs.

The standalone exact integer diagnostic `OrthogonalisableJoins-ExactCoreAndIndependentSmallCensus-SP34-20270102.js` (3,266 bytes) explicitly constructs and verifies the positive row sets for 30,272 integer partition cores, checks 913 padded negative count pairs, and uses a separate exhaustive search over actual binary rows for 27 small core instances. All PASS. The latter enumerates all left row multisets modulo row order, and all feasible right row subsets with the required cardinality and full left cover. It does not assume the new threshold within the exhaustive feasibility function. These are finite regression checks, not a substitute for the general proof.

Independent combinatorics reviewer cold HARD on the complete 19,934-byte mathematical manuscript, including all-four equivalence and triangular count. Current WRS 14,045 and AIRR 5,340 full-record targeted scans found zero matching classification; actual original source and current targeted literature checked by the prior-art lane (scoped GREEN). The Director's fresh own full canonical path gate at aa6c40ce48a2c137ee6265f64e41d6e8144df8ae found zero matching LeveneOblak/Orthogonalisable/SP34/OrthogonalGraphJoin aliases. The Director and prior-art reviewer also independently reconstructed the complete mathematical manuscript (19,934 bytes), including the literal source criterion, endpoint capacities, both affirmative row constructions, the forced padded obstruction and all-four equivalence. All three cold mathematical audits agree. Standalone exact console output: `PASS {positive_partition_cores: 30272, negative_count_pairs: 913, independent_exhaustive_small: 27}`. The source is fully credited; no independent human peer-review or Lean formalization claim.
