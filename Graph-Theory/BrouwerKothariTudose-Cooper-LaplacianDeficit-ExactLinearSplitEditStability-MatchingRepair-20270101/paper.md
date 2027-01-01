# Quantitative split-graph stability of Brouwer's Laplacian inequality

## 1. Main theorem

For a simple graph \(G\) on \(n\ge2\) vertices with \(m\) edges, let
\[
 S_k(G)=\sum_{i=1}^k\lambda_i(L_G),\qquad
 D_k(G)=m+\binom{k+1}{2}-S_k(G),\quad 1\le k\le n-1,
\]
where the Laplacian eigenvalues are listed in decreasing order. Kothari and Tudose [1, Theorem 3.1] proved the 2006 conjecture of Brouwer, namely \(D_k(G)\ge0\). The equality classification into threshold graphs with the corresponding clique number is subsequent work [2,3]. We prove a new quantitative stability theorem toward **split graphs**, without claiming the original inequality or its equality classification as new.

A split graph has a vertex partition \(U\sqcup W\) with a complete induced subgraph on \(U\) and an edgeless induced subgraph on \(W\); edges across the cut are arbitrary. Define the split edit distance \(\operatorname{ed}_{\rm sp}(G)\) as the smallest number of edge additions or deletions needed to obtain a split graph on its existing vertex set.

**Theorem 1.** Every simple graph \(G\) and every \(1\le k\le n-1\) admit a split partition \(U\sqcup W\) such that
\[
 \boxed{\quad \#\{\text{missing edges inside }U\}+
             \#\{\text{present edges inside }W\}
                         \le4096 D_k(G).\quad}               \tag{1}
\]
Writing \(r=|U|\), the same partition satisfies
\[
               \frac{(k-r)(k-r+1)}2\le4097D_k(G),             \tag{2}
\]
and in particular
\[
                    |r-k|\le1+\sqrt{8194D_k(G)}.
\]
All constants are absolute; no large-\(n\), sparse, dense, connected, or eigenvalue separation hypothesis is needed. The bound (1) is linear in the actual spectral deficit with no dimension-dependent additive loss.

Equivalently,
\[
            \operatorname{ed}_{\rm sp}(G)\le4096\min_k D_k(G).
\]
Conversely, every \(G\) satisfies
\[
             \min_{1\le k<n}D_k(G)\le
                          \operatorname{ed}_{\rm sp}(G)+n,   \tag{3}
\]
so that for an arbitrary sequence of graphs \(G_n\), vanishing normalized minimum Brouwer deficit \(\min_kD_k(G_n)/n^2\to0\) is equivalent to \(o(n^2)\) edit distance from the split class. If a split graph is produced by (1), the cut \(k\) is also close to its chosen clique size by (2).

The class in this quantitative assertion cannot be changed to threshold graphs with the same asymptotic conclusion: there is an explicit family of split graphs at distance \(\Omega(n^2)\) from every threshold graph but with \(D_k=O(n)\) at the indicated cut \(k\); see §5. Hence the stability scale here is genuinely distinct from the exact equality classification.

We use the sharp projection routing inequality of Kothari–Tudose [1, Lemma 5.5] directly, with full attribution. The new mechanism combines its deficit with a geometric classification of the only unpaid wrong pairs in a leverage-score partition: they must form a matching, and moving one endpoint of each such pair cannot create an uncharged new violation. This is what removes a residual additive \(O(n)\) or \(O(\log n)\) loss. A preliminary edit criterion of Cooper [4] for a hypothetical Brouwer-violating graph is distinct and credited below.

## 2. The exact projection deficit and a squared residual inequality

Fix \(G,k\), and take the orthogonal projection \(P\) onto \(k\) eigenvectors for the \(k\) largest eigenvalues of \(L_G\), inside \(1^\perp\). Such a choice is possible even in a zero eigenspace since \(L_G1=0\), \(k<n\), and \(1^\perp\) is invariant. Then \(P^2=P=P^T\), \(P1=0\) and \(\operatorname{tr}P=k\). Write
\[
 p_{ij}=P_{ij},\quad d_i=P_{ii},\quad
 a_{ij}=d_i+d_j-2p_{ij}=\|P(e_i-e_j)\|^2,\quad
 b_{ij}=|d_i-d_j|,\quad c_{ij}=\min(a_{ij},2-a_{ij}) .
\]
Here \(d_i\) are projection diagonal entries, not the degrees of the graph. We have \(0\le d_i\le1\), \(0\le a_{ij}\le2\), and \(0\le b_{ij},c_{ij}\le1\), since \(0\le P\le I\). All subsequent pair sums are over unordered distinct pairs \(i<j\).

The Laplacian is a sum of the edge rank-one matrices \((e_i-e_j)(e_i-e_j)^T\). Hence
\[
 S_k(G)=\operatorname{tr}(PL_G)=\sum_{ij\in E(G)}a_{ij}.
\]
Put
\[
 w_{ij}=
 \begin{cases}
  (1-a_{ij})_+,&ij\in E(G),\\
  (a_{ij}-1)_+,&ij\notin E(G).
 \end{cases}                                                \tag{4}
\]
This is the exact lost contribution when the graph fails to select the sign-maximizing edge choice of the projection expression \(a_{ij}-1\). At \(a_{ij}=1\) either choice costs zero. Then
\[
 \sum_{ij\in E(G)}(a_{ij}-1)=
                      \sum_{i<j}(a_{ij}-1)_+-\sum_{i<j}w_{ij}. \tag{5}
\]

The projection identity of [1, Lemma 5.2] gives
\[
                \sum_{i<j}(a_{ij}^2-b_{ij}^2)=2k(k+1).
                                                                  \tag{6}
\]
For clarity, it follows by expanding \(\sum_{i,j}a_{ij}^2\) as
\(2n\sum_i d_i^2+2k^2+4k\), using \(P1=0\), \(\sum_{ij}p_{ij}^2=\operatorname{tr}P=k\), and subtracting \(\sum_{ij}(d_i-d_j)^2=2n\sum_i d_i^2-2k^2\), then dividing by two. Diagonal terms vanish. The pointwise identity
\[
                      (a_{ij}-1)_+=(a_{ij}^2-c_{ij}^2)/4
\]
holds exactly for \(0\le a_{ij}\le2\), checking separately \(a\le1\) and \(a\ge1\). Consequently (5),(6) give the **exact deficit decomposition**
\[
               D_k(G)=
                     \frac14\sum_{i<j}(c_{ij}^2-b_{ij}^2)
                           +\sum_{i<j}w_{ij}.                \tag{7}
\]

We now invoke the stronger routing inequality of [1, actual arXiv:2606.12197v1, Lemma 5.5]. With \(C=I-11^T/n\) and \(M\) the symmetric matrix whose diagonal is zero and whose off-diagonal entries are \(M_{ij}=a_{ij}-1\), the lemma states, for \(v=CM1\) and every real vector \(x\),
\[
                |\langle x,v\rangle|
                         \le\sum_{i<j}(1-|M_{ij}|)|x_i-x_j|.  \tag{8}
\]
This is exactly their statement, with \(1-|M_{ij}|=c_{ij}\). It holds for every centered orthogonal projection. The proof in [1] derives its cut inequalities from the Grone–Merris–Bai theorem for split graphs and is not reproduced as a new theorem here.

From the definition of \(M\), \(M1=nd+(k-n+1)1\), where \(d=(d_i)\). Thus \(v=nCd\), \(v_i-v_j=n(d_i-d_j)\), and \(\|v\|^2=n\sum_{i<j}b_{ij}^2\), using centering. Taking \(x=v\) in (8) and dividing by \(n\) yields
\[
                     \sum_{i<j}c_{ij}b_{ij}\ge\sum_{i<j}b_{ij}^2.        \tag{9}
\]
In the case \(v=0\) both sides of (9) are zero, so no division by a possible vanishing norm occurs. Subtracting twice (9) from the square expansion gives
\[
 \begin{split}
 \sum_{i<j}(c_{ij}-b_{ij})^2
   &\le\sum_{i<j}(c_{ij}^2-b_{ij}^2)\\
   &=4\left(D_k(G)-\sum_{i<j}w_{ij}\right).
 \end{split}                                                     \tag{10}
\]
In particular the right-hand side is nonnegative, \(\sum w_{ij}\le D_k(G)\), and \(D_k(G)\ge0\), consistently with [1]. We will charge each unordered pair the nonnegative penalty
\[
                  \ell_{ij}=(c_{ij}-b_{ij})^2+w_{ij}.
\]
Equations (7)–(10) imply
\[
                  \boxed{\ \sum_{i<j}\ell_{ij}\le4D_k(G).\ }    \tag{11}
\]
Indeed (10) plus \(\sum w\) is at most \(4D_k-3\sum w\le4D_k\).  No pointwise assertion \(c_{ij}\ge b_{ij}\) is made; (9)–(11) are the needed summed estimates.

We also use elementary local identities for projections. Positive semidefiniteness of \(P\) and \(I-P\) gives
\[
 |p_{ij}|^2\le d_i d_j,\qquad
 |p_{ij}|^2\le(1-d_i)(1-d_j),\qquad
 \sum_{j\ne i}|p_{ij}|^2=d_i(1-d_i)\le\frac14.              \tag{12}
\]
The last identity follows from \(P^2=P\). Furthermore, putting \(t_i=\min(d_i,1-d_i)\), for every \(i\ne j\)
\[
                c_{ij}-b_{ij}\ge
                            2\min(t_i,t_j)-2|p_{ij}|.         \tag{13}
\]
If \(a_{ij}\le1\), its left side equals
\(a_{ij}-|d_i-d_j|=2\min(d_i,d_j)-2p_{ij}\), which is at least the right side. If \(a_{ij}\ge1\), it equals
\(2-a_{ij}-|d_i-d_j|=2(1-\max(d_i,d_j))+2p_{ij}\), giving the same bound. This uses no assumption on the sign of the residual.

## 3. Matching correction and the linear split-edit bound

Start with the natural projection-diagonal partition
\[
                U_0=\{i:d_i\ge1/2\},\qquad W_0=\{i:d_i<1/2\}.
\]
A wrong internal pair is either a missing graph edge inside \(U_0\) or a present graph edge inside \(W_0\). No constraint is imposed on pairs across the cut. Set a fixed number
\[
                                  \epsilon=1/32.
\]
Call a wrong internal pair *unpaid* if \(\ell_{ij}<\epsilon^2\). All other wrong pairs already cost at least \(\epsilon^2\) in the total pair budget (11). We first prove that the unpaid pairs have a rigid local geometry.

### 3.1. Unpaid wrong pairs are a matching

Let \(ij\) be an unpaid missing edge inside \(U_0\). Thus \(d_i,d_j\ge1/2\) and \(b_{ij}\le1/2\). If \(a_{ij}\ge1\), the missing-edge cost (4) gives \(a_{ij}-1<\epsilon^2\); then
\(c_{ij}=2-a_{ij}>1-\epsilon^2\), so \(c_{ij}-b_{ij}>1/2-\epsilon^2>\epsilon\), contradicting the residual bound \(|c_{ij}-b_{ij}|<\epsilon\). This includes \(a_{ij}=1\) itself. Hence \(a_{ij}<1\). Now
\[
  c_{ij}-b_{ij}=2\min(d_i,d_j)-2p_{ij}<\epsilon
          \quad\Longrightarrow\quad
                         p_{ij}>\frac12-\frac{\epsilon}{2}. \tag{14}
\]
From the complementary positive semidefinite bound in (12), and since each \(1-d_i\le1/2\), we get separately
\[
 1-d_i\ge2|p_{ij}|^2>
                2(1/2-\epsilon/2)^2
                   =\frac12-\epsilon+\frac{\epsilon^2}{2},
\]
and identically for \(j\). Thus both \(d_i,d_j\) lie in \([1/2,1/2+\epsilon]\).

For an unpaid present edge inside \(W_0\), \(d_i,d_j<1/2\) and again \(b_{ij}\le1/2\). If \(a_{ij}\le1\), the present-edge cost (4) forces \(1-a_{ij}<\epsilon^2\), giving \(c_{ij}=a_{ij}>1-\epsilon^2\) and the same contradiction. Thus \(a_{ij}>1\), and
\[
 c_{ij}-b_{ij}=2(1-\max(d_i,d_j))+2p_{ij}<\epsilon
      \quad\Longrightarrow\quad
                    p_{ij}<-\frac12+\frac{\epsilon}{2}.       \tag{15}
\]
Use the first positive semidefinite bound in (12) and \(d_i,d_j\le1/2\). It gives both \(d_i,d_j\ge1/2-\epsilon\), by the same calculation as before with \(d_i\) in place of \(1-d_i\).

Together, every unpaid wrong internal pair satisfies
\[
 |p_{ij}|>\frac12-\frac{\epsilon}{2},
 \qquad d_i,d_j\in[1/2-\epsilon,\,1/2+\epsilon].                \tag{16}
\]
The row squared sum in (12) now implies that no vertex can belong to two unpaid pairs: already two entries of absolute value \(>1/2-\epsilon/2\) would have squared sum \(>2(1/2-\epsilon/2)^2>1/4\). More generally, for an endpoint \(i\) of an unpaid pair \(ij\), every other incident off-diagonal entry is small:
\[
 |p_{il}|^2\le\frac14-|p_{ij}|^2
             <\frac{\epsilon}{2}-\frac{\epsilon^2}{4}
             \le\frac{\epsilon}{2},\qquad l\ne i,j .
\]
With the chosen \(\epsilon\) this gives
\[
                          |p_{il}|\le \frac18.               \tag{17}
\]
Thus the unpaid wrong internal pairs form a matching, with each endpoint almost exactly at the partition boundary and with small interactions away from its matching partner.

### 3.2. Repair every unpaid pair by one endpoint move

For each unpaid pair, move arbitrarily one of its two endpoints to the opposite side of the partition. The choices are independent because the unpaid pairs form a matching. Call the new partition \(U\sqcup W\). Each unpaid pair is now across the cut and therefore correctly unconstrained. We show that every remaining wrong internal pair costs at least \(\epsilon^2\) in (11).

If neither endpoint moved, a wrong internal pair was already wrong in the starting partition, and it cannot have been unpaid (one endpoint of every such pair moved). It therefore has \(\ell_{ij}\ge\epsilon^2\). If an endpoint \(i\) moved and the pair is its own unpaid matching pair, it is across the cut and is not wrong. Otherwise (16),(17) apply: \(|d_i-1/2|\le\epsilon\), \(|p_{ij}|\le1/8\).

First suppose \(d_j\in[1/5,4/5]\). Then \(t_i,t_j\ge1/5\) in the notation of (13), which yields
\[
                 c_{ij}-b_{ij}
                   \ge2(1/5-1/8)=3/20>\epsilon.
\]
This contradicts the residual condition needed for a penalty less than \(\epsilon^2\). It also covers the case where \(j\) moved as an endpoint of a different unpaid pair.

If \(d_j>4/5\), the vertex \(j\) did not move (all moved vertices satisfy (16)), so it is still in the proposed clique side \(U\). A wrong internal pair with \(i\) must be a missing edge inside \(U\). But
\[
       a_{ij}=d_i+d_j-2p_{ij}
             > \frac12-\frac1{32}+\frac45-\frac14
             =1+\frac3{160},
\]
so its missing-edge cost is \(w_{ij}>3/160>\epsilon^2\).
If \(d_j<1/5\), the unmoved \(j\) lies in the proposed independent side \(W\). A wrong internal pair is a present edge inside \(W\), but
\[
       a_{ij}<\frac12+\frac1{32}+\frac15+\frac14
                              =1-\frac3{160},
\]
giving \(w_{ij}>3/160>\epsilon^2\). These cases include every vertex \(j\), and prove the desired claim.

Consequently the number of remaining wrong internal pairs is at most
\[
             \epsilon^{-2}\sum_{i<j}\ell_{ij}
                     \le4096 D_k(G)
\]
by (11). Adding exactly the missing clique edges and removing exactly the existing independent-side edges gives a split graph on the original vertex set, with all cross edges unchanged. This proves (1). The construction is purely combinatorial once an optimizing centered projection is selected; it does not require strict eigenvalue gaps or even a unique projection.

In particular, the linear bound is valid when the deficit is smaller than a constant: as the edit count is an integer, \(D_k<1/4096\) implies that \(G\) itself is split. This concerns the split class, not the full known exact threshold equality classification.

## 4. Clique-size control and the reverse bound

Let \(S\) be the split graph obtained from \(G\) by the preceding edits, and let \(E\) denote their number, so \(E\le4096D_k(G)\). Adding one edge increases \(m\) by one and adds the positive semidefinite rank-one matrix \((e_i-e_j)(e_i-e_j)^T\) of trace two to \(L_G\). By the Ky Fan variational principle the sum of its \(k\) largest eigenvalues increases by a number in \([0,2]\). Thus under one addition the deficit changes by at most one in absolute value, and the same is true under one deletion. Along \(E\) edits we obtain
\[
                           D_k(S)\le D_k(G)+E\le4097D_k(G).     \tag{18}
\]

For a split graph with clique size \(r\) and \(q\) cut edges, the Grone–Merris–Bai estimate used by Kothari–Tudose [1, §4, Eq. in proof of Lemma 3.2] reads
\[
                     S_k(S)\le kr+q.                          \tag{19}
\]
For clarity, the GMB inequality is
\(S_k(S)\le\sum_v\min(k,\deg_S(v))\); on the clique each term is at most \(k\), and on the independent set their sum is at most the sum \(q\) of those vertices' degrees. This reasoning also handles \(r=0\) or \(r=n\). This is the prior splitting inequality, not a new spectral estimate. Since \(S\) has \(q+\binom r2\) edges, (19) gives
\[
 \begin{split}
 D_k(S)&\ge q+\binom r2+\binom{k+1}2-kr-q\\
       &=\frac{(k-r)(k-r+1)}2 .
 \end{split}
\]
Together with (18), this proves (2). If \(x=k-r\) is an integer, \(x(x+1)\ge(|x|-1)^2\) for \(|x|\ge1\), so the displayed absolute difference bound follows. In fact when \(D_k=0\) we recover a split partition with \(r\in\{k,k+1\}\), though we make no first claim for equality.

For the reverse bound (3), consider any split \(S\) with clique \(U\) of size \(r\ge2\). Use the projection onto the \(r-1\) dimensional space of vectors supported on \(U\) with coordinate sum zero. Its diagonal equals \(1-1/r\) on \(U\), zero on its complement, and off-diagonal entries on distinct clique vertices are \(-1/r\). Each edge inside \(U\) contributes two to the projected Laplacian trace, and each cut edge contributes \(1-1/r\). The rank-\(r-1\) variational principle therefore gives
\[
 S_{r-1}(S)\ge r(r-1)+(1-1/r)q .
\]
As \(m_S=\binom r2+q\),
\[
                     D_{r-1}(S)\le q/r\le n-r\le n.         \tag{20}
\]
If \(r=0\), the graph is edgeless and \(D_1=1\le n\). If \(r=1\), it is a star possibly with isolated vertices or is edgeless: for a star with at least one edge the top Laplacian eigenvalue equals its number of edges plus one (directly, or from its elementary spectrum), so \(D_1=0\). Thus every split graph has minimum deficit at most \(n\) on the specified index range. Transform \(G\) into a closest split graph with \(\operatorname{ed}_{\rm sp}(G)\) edits, and take the index at which that split graph has deficit at most \(n\). The same one-edge Lipschitz bound for that fixed index gives (3).

Equations (1),(3) show, in particular, that normalized distance from split graphs and the normalized minimum deficit vanish together at scale \(n^2\). This statement includes dense graph sequences, not merely sparse graphs for which \(o(n^2)\) edits are automatic.

## 5. Why this does not assert stability toward threshold graphs

For \(n=4t\) divide the vertices into four groups \(A_1,A_2,B_1,B_2\) of size \(t\). Put all edges inside \(A=A_1\cup A_2\), no edges inside \(B=B_1\cup B_2\), all cross edges between \(A_i\) and \(B_i\), and no cross edges between \(A_i\) and \(B_j\) for \(i\ne j\). The graph is split with clique size \(r=2t\), and \(q=2t^2\). Equation (20) shows
\(D_{2t-1}\le q/r=t=O(n)\).

But for every ordered choice of one vertex from each of the four groups, the induced graph on those four vertices is the path
\[
                         b_1-a_1-a_2-b_2 .
\]
There are exactly \(t^4=\Omega(n^4)\) such distinct induced four-vertex paths. A threshold graph contains no induced four-vertex path (e.g. by its characterization as graphs obtained by recursively adjoining an isolated or a dominating vertex; the last adjoined vertex in any induced subgraph always supplies one of these types, which the path lacks). Thus to turn our graph into any threshold graph one must edit an edge among the four vertices of every one of these paths. A fixed edited unordered pair belongs to at most \(t^2\) such paths: it must use two distinct prescribed groups, after which the remaining vertices have at most \(t^2\) choices. Therefore at least \(t^2=\Omega(n^2)\) edits are necessary. This shows that a deficit as small as \(O(n)\) does not imply \(o(n^2)\) threshold edit distance, although exact equality is known to force threshold structure. The distinction between split and threshold graph stability at nonzero deficit is essential.

## 6. Source scope and attribution

[1] Pravesh K. Kothari and Stefan Tudose, *On Brouwer's Laplacian conjecture*, arXiv:2606.12197v1, June 10, 2026; actual full text https://arxiv.org/html/2606.12197v1 . The original conjecture, Theorem 3.1, centered split graph nuclear norm Lemma 3.2, projection identity Lemma 5.2, exact routing inequality Lemma 5.5, and projection maximization Lemma 5.6 are directly used or credited. In particular (8) is their prior key lemma, on which our new deficit analysis explicitly depends. The Grone–Merris conjecture was proved by H. Bai, *The Grone–Merris conjecture*, Trans. Amer. Math. Soc. 363 (2011), 4463–4474; the split estimate (19) is directly in [1, §4].

[2] *Characterizing the equality case in Brouwer's inequality for Laplacian eigenvalues*, arXiv:2607.17293, July 2026, https://arxiv.org/abs/2607.17293 . The exact threshold equality theorem is antecedent, not claimed anew. The present quantitative split estimate addresses a positive-deficit neighborhood and asks only for split edits, which is necessary for the asymptotic equivalence of §5.

[3] *On Full Brouwer's Laplacian Conjecture*, arXiv:2607.03388, July 2026, https://arxiv.org/abs/2607.03388 . Independent recent exact equality result, likewise credited. The original equality conjecture of W.-J. Li and J.-M. Guo, *On the full Brouwer's Laplacian spectrum conjecture*, Discrete Math. 345 (2022), 113078, https://doi.org/10.1016/j.disc.2022.113078 , is not newly resolved here.

[4] Cooper, *Constraints on Brouwer's Laplacian Spectrum Conjecture*, arXiv:2003.03447, https://arxiv.org/abs/2003.03447 . Earlier bounds related a hypothetical counterexample to the edit distance from split graphs. These are distinct from the present uniform edit estimate linear in the now-nonnegative actual deficit, after the conjecture has been proved. We do not claim the first connection between split edit distance and the Brouwer inequality.

The new theorem is the nonasymptotic linear split-edit stability at each spectral index, including the matching repair and clique-size localization, the reverse bound, and the asymptotic characterization at scale \(n^2\). It is not a new proof of Brouwer's conjecture, nor a claim of near-equality structure in a stronger class than split graphs. Initial focused source search directly located [1]–[4], and the full raw WRS 14,045 and AIRR 5,280 records at 20:35 UTC returned no matching ordinary graph split-deficit quantitative theorem (distinct signed, magnetic, quaternionic, simplicial, and distance-matrix variants were found). Three independent cold proofs reconstructed the exact 21,104-byte mathematical draft: the deficit/routing identity, unpaid matching repair, projection cutoffs, reverse split estimate and threshold obstruction were all checked with no mathematical gap found. Fresh recursive own-repository tree at 206687d1a4d037945d0537e1b709ea63279851c2 (20:54 UTC, January 1, 2027) was checked for Brouwer, Laplacian split/deficit/stability, Kothari–Tudose and Cooper–Laplacian aliases, with no matching paths. The theorem is scoped to ordinary graphs and its explicit quantitative conclusion.

