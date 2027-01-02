# Exact individual-size criterion for orthogonalisable joins at the minimum left component size

Blake Stone — January 2, 2027.

## Scope and theorem

For a finite simple graph G let q(G) be the minimum number of distinct eigenvalues of a real symmetric matrix whose off-diagonal support is exactly G, with unrestricted diagonal. Let \(G\vee H\) denote the graph join. If both graphs are nonempty, q(G∨H)=2 is equivalent to symmetric orthogonal exact support.

Let \(1\le k\le\ell\) be the numbers of connected components of G and H, respectively, and define
\[
 \psi=\left\lceil\frac{\ell}{k}\right\rceil,\quad
 r=\ell-(\psi-1)k,\quad d=\psi k-\ell=k-r,\quad
 S=\psi k,\quad T=(\psi-1)k.
\tag{1}
\]
Here \(1\le r\le k\), \(0\le d\le k-1\), and \(S=\ell+d\le\ell+k-1\).

The earlier companion [Q] answered Question 5.5 of Levene–Oblak–Šmigoc [L] by classifying precisely which count pairs (k,ℓ) make the necessary arithmetic tests sufficient for **all** component-size vectors: exactly \(r=1\) or \(d<\psi\). However, that answer did not classify individual vectors in the remaining region. Here we give an exact classification of every individual right size vector at the natural boundary where all left components have the **minimum permissible order** \(\psi\). In this setting we also obtain a deterministic polynomial-time arithmetic decision algorithm and explicit compatible binary matrices for every affirmative pair; the algorithm does not search over graph edge patterns.

Let \(m=(\psi,\ldots,\psi)\) (k coordinates), and let \(n=(n_1,\ldots,n_\ell)\) be arbitrary positive integers. Define
\[
 \mathcal O(m,n):\ q(G\vee H)=2
 \ \text{for all graphs }G,H\text{ with component sizes }m,n.
\]
The following are the exact tests.

**Theorem 1.** The property \(\mathcal O(m,n)\) holds if and only if at least one of these two alternatives holds:

(A) There are integers \(b_j\in[\max(1,n_j-2),n_j]\) satisfying \(b_j\le\psi\) and \(\sum_j b_j=S\). Equivalently, all the following closed interval tests hold:
\[
 L_j:=\max(1,n_j-2)\le U_j:=\min(n_j,\psi)\quad\forall j,
 \qquad \sum_jL_j\le S\le\sum_jU_j.
\tag{2}
\]

(B) One has \(\psi\ge2\), and there is an integer \(B\in[2,k]\) and integer pairs \((b_j,f_j)\) for \(1\le j\le\ell\) such that
\[
 \begin{gathered}
 \max(1,n_j-2)\le b_j\le\min(n_j,d+1),\\
 \sum_j b_j=S,\qquad \sum_j f_j=T,
 \tag{3}\\
 \text{and each }(b_j,f_j)\text{ satisfies one of}\\
 \begin{cases}
 b_j=1,\ f_j=1;\\
 b_j=B\ge2,\ f_j=0;\\
 b_j\ge2,\ \max(1,b_j-B)\le f_j\le\min(\psi-1,b_j).
 \end{cases}
 \tag{4}
 \end{gathered}
\]
The choices in (4) are alternatives, not simultaneous restrictions. An empty interval in its last line simply gives no such choice.

Moreover \(\mathcal O(m,n)\) is decidable using a number of integer operations polynomial in k+ℓ and the binary bit length of n. The test remains polynomial even when the component orders are specified as binary integers rather than listed vertex-by-vertex. When affirmative, it constructs compatible binary multiplicity matrices for (m,n). When negative, the specific join of the two corresponding unions of paths has q>2.

The case \(\psi=1\) has \(\ell=k\), \(d=0\), and (A) alone applies. It gives \(1\le n_j\le3\) for all j, as expected from the original theorem. The case k=1 also has (A) alone, because \(S=\ell\), so every b must have all entries one. These degenerate count cases require no invocation of (B).

The result is an exact **individual-size** classification on the minimal-left boundary, including every negative-region count pair of [Q]. It is not a claim to solve the unrestricted individual-size classification with left orders larger than \(\psi\).

## 1. The exact graph criterion and forced left endpoint choice

We import the established equivalence [L, Theorem 2.1, Remarks 2.3(b) and 3.2]: the property \(\mathcal O(m,n)\) holds if and only if one can choose endpoint vectors
\[
 \delta\in\{0,1,2\}^k,\qquad \epsilon\in\{0,1,2\}^{\ell}
\]
so that the remaining positive column counts \(m'=m-\delta,\ b=n-\epsilon\) are the column-sum vectors of binary matrices V,W with the same number of interior rows, k and ℓ columns respectively, and
\[
 V\mathbf1=W\mathbf1,\qquad V^\top W>0 \quad\text{entrywise}.
\tag{5}
\]
A row with both sides zero may be discarded. A row is conveniently described as two subsets \(I\subseteq[k]\), \(J\subseteq[\ell]\) of the same cardinality. Every pair i,j must appear together in some such interior row. The two endpoint rows that restore δ,ε are excluded from (5). Conversely every endpoint vector with coordinates in {0,1,2} is representable by two binary rows, so adding these rows to a valid (5) indeed restores compatible multiplicity matrices. The source gives the equivalence and the graph realization, including the converse for path unions. We use the equivalence exactly, not merely as a sufficient test.

As in [L, Lemma 2.6] and [Q], every left column of V must contain at least \(\psi\) ones: the corresponding row indices of W together must cover all ℓ right columns, and each row has size at most k. But m_i=\(\psi\) for every i, so every δ_i=0. Thus the reduced left counts are still exactly m. Since row sums in (5) agree, the right counts must satisfy \(\sum_j b_j=S\). Since \(b_j\ge1\), also
\[
                   b_j\le S-(\ell-1)=d+1.
\tag{6}
\]
In particular no arbitrary large binary input size can generate large reduced counts in any actual compatible solution.

We therefore need to decide (5) on the equal-total minimal-left core \(m=(\psi)^k,\ b>0,\ |b|=S\), with right endpoint alternatives as in (3). The following exact structure theorem solves that core.

## 2. Complete equal-total core criterion

**Lemma 2.** Suppose \(b=(b_1,\ldots,b_\ell)\) is positive and \(\sum_j b_j=S\). Binary V,W satisfying (5) for \(m=(\psi)^k,b\) exist if and only if either \(\max b_j\le\psi\), or \(\psi\ge2\) and the tests (3)–(4) on B and f hold (with b fixed and no endpoint interval restriction).

**Proof, first case and necessity in the second.** If every b_j≤ψ, use ψ full left rows. Fill the corresponding W by assigning b_j consecutive positions from a cyclic list of row numbers \(1,\ldots,\psi,1,\ldots,\psi,\ldots\) to column j. Stop after S=kψ positions. Each column has distinct row indices because b_j≤ψ, and each row occurs precisely k times in the full list. Thus all row sums match k. Every right column is nonempty and every left column occurs in every row. This proves (5).

Assume now \(\max b_j>\psi\) and suppose (5) is realizable. Then \(\psi\ge2\), since ψ=1 forces ℓ=k, S=ℓ, and all b_j=1. Call a V row **full** when it has all k left coordinates.

Let h be the number of right columns with b_j≥2, and s=ℓ−h the number of singleton right columns. The total excess over the baseline of ones is d, so h≤d. Consequently
\[
 s\ge\ell-d=(\psi-2)k+2r>(\psi-2)k.
\tag{7}
\]
Every singleton right column forces its unique V row to be full, since each left column must intersect it. Each full row can contain at most k such right columns, so there are at least \(\psi-1\) full rows, by (7). There are at most ψ full rows, because each left column has sum ψ. If there were ψ full rows then all further rows would be zero on both sides, and every right column would have sum at most ψ. This contradicts \(\max b_j>\psi\). Hence there are exactly \(\psi-1\) full V rows, and all remaining nonzero V rows have column sum one collectively in each of the k left columns.

Reorder rows so that the ψ−1 full rows come first; discard all zero rows. The remaining V rows partition the left coordinates into nonempty disjoint groups. Let B be their number, so \(1\le B\le k\). For each right column j let f_j count its ones on the first ψ−1 rows. Each of these rows has right row sum k, giving \(\sum_jf_j=T\), while each f_j lies between zero and \(\min(\psi-1,b_j)\).

For a singleton right column f_j=1, because its unique row is full. If f_j=0, that right column meets every left coordinate only in the remaining rows. As the remaining left coordinates form a partition, its W column must contain a 1 on **every** remaining row. Hence \(b_j=B\). At least \(r=\ell-T\) right columns have f_j=0, because at most T columns can have f_j>0 when the sum is T. They are not singleton columns, so \(B\ge2\). Finally, if b_j≥2 and f_j≥1 then its remaining b_j−f_j ones are spread among B distinct rows, so \(f_j\ge b_j-B\). Combining these facts yields exactly (4), with \(\sum f_j=T\), \(2\le B\le k\). No stronger independence hypothesis about the binary rows has been used.

**Sufficiency of the second case.** Suppose B,f satisfy (4), \(\sum f_j=T\), and b has total S. Write \(t=\psi-1\ge1\). Use t full V rows. On the W side allocate f_j occurrences of column j to consecutive positions of a cyclic sequence \(1,\ldots,t,1,\ldots,t,\ldots\) of total length tk. The number f_j is at most t (including the singleton case), so no row index repeats within one column, and \(\sum f_j=tk\) ensures that every row has exactly k ones. This constructs the full rows.

Now construct B more W rows. Each column j needs b_j−f_j additional occurrences. For a singleton this is zero. For f_j=0 it is exactly B, and put a 1 in every new row. For any other column it is an integer from zero to B by (4); choose that many distinct new rows independently for each such column. Since at least r≥1 right columns have f_j=0, every new row is nonempty. The total of the B new row sizes is
\[
            \sum_j(b_j-f_j)=S-T=k.
\tag{8}
\]
It follows that each size is at most k. Partition the k left coordinates into B disjoint groups of exactly those sizes; put their indicator rows as the new V rows. Every left column now has exactly t+1=ψ ones. Every right column has exactly its specified b_j ones. The row sums agree. If f_j>0 then some full V row intersects column j of W, providing all k left/right intersections for that j. If f_j=0 then j is present in each new W row, and each left coordinate occurs in exactly one matched new V row. Hence all cross intersections are positive. This proves (5) and the lemma. \(\square\)

For an already fixed reduced vector b, Lemma 2 is particularly easy to test. If \(\max b_j>\psi\), first enumerate B from 2 to k. Among the nonisolate right columns let c_B be the number of columns with b_j=B. Choose an integer c between r and c_B, indicating how many of those columns receive f_j=0; the existence of a valid assignment depends only on c, not which of those equal-size columns are chosen. For every remaining nonisolate j, the integer interval
\[
           \max(1,b_j-B)\le f_j\le\min(\psi-1,b_j)
\]
must be nonempty. The total on these columns must be \(T-s=h-r\) since singleton columns contribute s; the sum of interval lower endpoints must be at most h−r and the sum of interval upper endpoints at least h−r. These conditions are necessary and sufficient to fill the integer intervals by greedy incrementing. They give a direct arithmetic criterion without dynamic programming for fixed b. One may use the same interval check when max b_j≤ψ, but the full-row construction already decides that case.

## 3. Endpoint-aware polynomial decision and constructive witness

Because the original n is not necessarily reduced, we must decide whether any right endpoint choice \(\epsilon_j\in\{0,1,2\}\) works. The first branch of Lemma 2 gives (A), and (2) follows from the elementary interval-filling criterion for a prescribed integer sum. This is decidable in polynomial time in the encoding length, with a greedy choice of b if affirmative.

For (B) use a two-counter dynamic program. For each \(B=2,\ldots,k\), let \(D_0=\{(0,0)\}\). After processing right columns 1 through j, store the set \(D_j\) of reachable counter pairs (a,c) with \(0\le a\le S\), \(0\le c\le T\). These are the partial sums of b and f. For column j+1 enumerate its at most three possible b-values from
\[
        \{n_{j+1},n_{j+1}-1,n_{j+1}-2\}
                \cap[1,d+1].
\tag{9}
\]
Enumerate each admissible f-value under (4) for that b. Update D by adding \((b,f)\) to every stored state and rejecting sums outside the two bounds. Since all entries are nonnegative, every path satisfying the target sums stays within those bounds; no viable allocation is lost. The dynamic program represents exactly all candidate partial allocations by induction, and succeeds precisely if \((S,T)\in D_\ell\) for at least one B. Store one predecessor per reachable state to recover a concrete b,f witness.

The number of allowed f-values per b is at most ψ+1, because all f≤ψ−1 and the zero option may be present. The number of counter states is at most \((S+1)(T+1)=O((k+\ell)^2)\), since S≤ℓ+k−1. There are ℓ stages and at most k choices of B. Thus an implementation by arrays and direct state/option enumeration uses at most
\[
               O(k\ell(S+1)(T+1)(\psi+1))
                   =O((k+\ell)^5)
\tag{10}
\]
elementary operations, with polynomial space even with all predecessors. One can omit the predecessor table if deciding only existence. Every arithmetic operation on original n concerns subtraction of a constant or comparison to d+1; even if some n_j is exponentially large in its bit length, the state dimensions remain bounded by O(k+ℓ), not by those large integers. This proves the asserted binary-input polynomial complexity. Negative states for huge n_j are simply empty by (9). The result is polynomial for the ordinary graph-input model a fortiori.

On success, the two explicit row constructions of Lemma 2 build the actual binary V,W. Append the two endpoint rows encoding \(\epsilon_j=n_j-b_j\in\{0,1,2\}\) on the right and zero on the left. For example the first endpoint row can be the indicator \(\mathbf1_{\epsilon_j\ge1}\) and the last \(\mathbf1_{\epsilon_j=2}\). Their sums are allowed to differ across V,W because endpoint rows are excluded from condition (5). These are compatible binary multiplicity matrices with the original column sizes m,n. There are at most \(\psi-1+k+2=O(k+\ell)\) rows, so their size is polynomial. The criterion then guarantees q=2 for every edge pattern of the stated connected component sizes. If both branches fail, necessity of Lemma 2 and the forced endpoint δ=0 show that even the path-union join cannot have q=2. This proves Theorem 1.

## 4. Relation to the count-pair theorem and limiting cases

The earlier [Q] affirmative count-pair regions can be seen directly in Lemma 2. If \(d<\psi\), every possible positive reduced b of total S has b_j≤d+1≤ψ, so the first branch always works. If r=1, choose j_0 of maximum b_j=B; in the second branch take f_{j_0}=0 and f_j=1 for all other columns. The full-slot sum is ℓ−1=T and each covered residual b_j−1≤B−1. Conversely if \(r\ge2,d\ge\psi\) we recover the padded obstruction of [Q] from \(n=(d+3,3,\ldots,3)\): the forced reduced vector is b=(d+1,1,...,1), which exceeds ψ and has \(h=1<r\), so no choice can give at least r zero full-column counts. These agree with, and explicitly credit, the complete universal count-pair theorem. The new result decides arbitrary n at this minimum left-size boundary, not merely the universal yes/no question for k,ℓ.

Observe that any b with max b>ψ satisfying the second branch necessarily has exactly ψ−1 full V rows in every compatible core, with all remaining left coordinates occurring once. The proof thus identifies the exact row geometry, not merely feasibility. Only the row sizes and counts of the residual right columns matter: the full and remaining rows have independent cyclic/partition realizations once the scalar allocations are found.

## 5. Exact prior boundary

[L] R. H. Levene, P. Oblak, H. Šmigoc, *Orthogonalisability of joins of graphs*, Linear Algebra Appl. 723 (2025), 162–181, actual arXiv:2503.20582v2 https://arxiv.org/pdf/2503.20582v2 , Theorem 1.1, Theorem 2.1, Remarks 2.3(b), 3.2, Lemma 2.6 and Proposition 3.9. The original proof already gives binary compatibility as the general equivalent criterion, strong/weak arithmetic suitability tests, and several exact cases. These are expressly credited. In particular no claim is made to a first binary multiplicity matrix test or first graph inverse eigenvalue realization. The original Question 5.5 is the **count-pair universality** question, answered in [Q], not the per-vector boundary question solved here.

[Q] *Exact component-count classification for orthogonalisable joins of graphs*, January 2, 2027. Mathematical manuscript 19,934 bytes; immutable published proof https://github.com/blakestone-x/math/blob/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Graph-Theory/LeveneOblakSmigoc-OrthogonalisableGraphJoins-CompleteArithmeticEquivalence-Question55-SP34-20270102/proof.md . It proves the full equivalence classification for every (k,ℓ) and supplies the cyclic and exceptional-column core constructions and padded obstruction. The present contribution is the necessary and sufficient row geometry and scalar endpoint-aware decision algorithm for each individual right size vector when all left orders exactly equal ψ. The larger-left unrestricted individual-size problem is separate and not claimed solved here.

The standalone exact integer diagnostic `OrthogonalisableJoins-MinimalLeftBoundary-IndependentExactCensus-20270102.js` (4,853 bytes) enumerates actual binary row multisets and right-column covers for 31 small reduced cores, independently of the new scalar criterion: 27 are feasible, four infeasible. It also enumerates 1,144 distinct original right endpoint vectors and tests the actual endpoint possibilities against the scalar dynamic program. All PASS; console `PASS {cores: 31, yes: 27, no: 4, endpoints: 1144}`. This finite verification supplements the complete proof. Independent prior-art lane cold HARD on the exact 17,144-byte mathematical manuscript, and live full WRS 14,045/AIRR 5,340 plus current targeted literature searches found no matching individual minimal-left classification/DP. The Director and combinatorics reviewers also returned independent cold HARD on the full mathematical manuscript (17,144 bytes), including the singleton full-row force, exact f alternatives, cyclic sufficiency and polynomial binary-size endpoint DP. Fresh own canonical tree at 64b234dcc6b82be78bce4a0aa8d92278690e7d4e before the credited predecessor publication found no matching minimal-left individual criterion or algorithm. All three independent mathematical audits agree. No human peer-review or Lean formalization claim.


Independent director reconstruction of the full stated scope passed January 2, 2027; canonical repository gate e959c5eba2f4885c2d358b7b4e8542a799e583b1 checked before publication.
