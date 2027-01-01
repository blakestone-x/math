# Near-full diagonal resilience, structure and a rare-event counting law for Vu's stubborn sign matrices

Blake Stone — January 1, 2027

## Abstract

Vu's stubborn-matrix conjecture asserts that with high probability every sign replacement of the diagonal of an independent random sign matrix is nonsingular. We obtain quantitative partial progress using Hu–Song–Wu's September 2026 breakthrough on ordinary iid singularity. With high probability, simultaneously for every diagonal assignment, singular completions have corank at most two, every nonzero left or right kernel vector has all but \((1+o(1))\log_2 n\) coordinates nonzero, and there are at most \(n^{1+o(1)}\) bad assignments. In particular any prescribed set of all but \((1+\delta)\log_2 n\) diagonal entries can be changed arbitrarily while the remaining diagonal entries are prescribed, with probability tending to one. We also give the exact rare macroscopic count law: for every fixed \(0<\theta\le1/4\), the probability that at least a fraction \(\theta\) of the \(2^n\) diagonal assignments are singular equals \((8+o(1))n^2 2^{-n}\), while for \(\theta>1/4\) it is \(o(n^22^{-n})\). The conditional fraction of bad assignments on the determining rare event tends to \(1/4\). These conclusions concern the shared off-diagonal randomness, not independent matrices for the \(2^n\) choices. They do not prove eventual absence of every bad assignment, and the full stubborn conjecture remains open here.

## 1. Definitions and statement

Let \(O=(O_{ij})_{i\ne j}\) consist of independent uniform signs. For \(d\in\{-1,1\}^n\), let \(M_O(d)\) have these fixed off-diagonal entries and diagonal \(d\). Define the set and count of bad assignments
\[
 {\cal B}(O)=\{d:\det M_O(d)=0\},\qquad Z(O)=|{\cal B}(O)|.
\]
For an independently uniform initial diagonal, this is precisely the set of matrices considered by Vu [V, Conjecture 11.6, printed p.17], as switching any subset of its diagonal produces all \(2^n\) possible assignments. Vu's conjecture is \(\Pr(Z=0)\to1\).

Define the partial-duplicate event \(E\) as follows. Some pair of distinct rows is equal or opposite on all columns outside the pair of its own indices, or some pair of distinct columns is equal or opposite on all rows outside its own indices. This event depends only on the shared off-diagonal data \(O\).

**Theorem 1 (typical residual structure).** For every fixed \(\delta>0\), with probability \(1-o(1)\) over \(O\),
\[
             Z(O)\le n^{1+\delta},\qquad E\text{ does not occur}. \tag{1}
\]
On this same event, every nonzero right or left null vector of every bad completion has at most \((1+\delta)\log_2 n\) zero coordinates. Every corank-one bad completion has at most \(2(1+\delta)\log_2 n\) bad Hamming neighbors. With probability \(1-o(1)\), all completions have corank at most two; for every fixed \(\delta>0\) the number of corank-two completions is \(O_\delta(n^\delta\log n)\) with probability \(1-o(1)\).

For every fixed \(\delta>0\), any set of \(t\ge(1+2\delta)\log_2 n\) coordinates admits assignments of their diagonal signs for which *every* assignment of the remaining coordinates is nonsingular. More precisely, with probability \(1-o(1)\), simultaneously for every such coordinate set, the fraction of its \(2^t\) assignments for which this robustness fails is at most \(n^{-\delta}\). Also for any prescribed such subset of coordinates and any values on it specified independently of \(O\), the probability that arbitrary choices of all the remaining diagonal entries create a singular completion tends to zero.

The latter conclusion does not claim simultaneous safety for all specified fixed-coordinate values; that would already imply the full conjecture. It uniformly bounds their unsafe fraction and, separately, guarantees a prespecified assignment on a prespecified set is safe with high probability.

**Theorem 2 (rare macroscopic count law).** As \(n\to\infty\),
\[
 \Pr(E)=(8+o(1))n^2\,2^{-n},
 \qquad \frac{Z}{2^n}\ \Big|\ E\ \longrightarrow\frac14
                       \quad\hbox{in probability}.             \tag{2}
\]
For every fixed \(0<\theta\le1/4\),
\[
       \Pr(Z\ge\theta\,2^n)=(8+o(1))n^2\,2^{-n};              \tag{3}
\]
for every fixed \(\theta>1/4\), this probability is \(o(n^2\,2^{-n})\). The boundary \(\theta=1/4\) is included because the partial-duplicate event supplies at least precisely that fraction for every realization, not just asymptotically in a conditional distribution.

All these results concern the independent nonsymmetric sign model of Vu's question. No claim is made for the symmetric model or arbitrary adversarial entry sets.

## 2. The sharp iid singularity estimate as an input

Hu–Song–Wu [HSW], arXiv:2609.39463v2 (October 16, 2026), Theorem 1.1 and Corollary 1.2, prove that an \(n\times n\) iid sign matrix \(A\) has
\[
 \Pr(A\hbox{ singular})
      = 2n(n-1)2^{-n}+O_\eta(n^{1+\eta}2^{-n})
                                                   \quad(0<\eta<1). \tag{4}
\]
This is their sharp ordinary singularity asymptotic with a polynomial error, and it is a substantive existing theorem used as a black box. Let \(D\) be the union of elementary singularity events: an equal or opposite pair of rows or an equal or opposite pair of columns in \(A\). For sign entries zero rows and columns are impossible. There are \(4\binom n2\) elementary events, each with probability \(2^{-n}\); their sum is the main term of (4).

For completeness, distinct elementary events have intersection probability \(O(2^{-2n+8})\): incompatible opposite and equal requirements on the same pair cannot both hold; two different row-pair constraints impose two independent sign equalities in each of the \(n\) independent columns (the graph of two distinct pair edges is a forest), and the column analogue is identical. For a row-pair and a column-pair event, impose the row constraint on columns outside the selected column pair and the column constraint on rows outside the selected row pair. These are independent constraints on disjoint off-cross entries, of total count \(2n-4\). Thus the same displayed bound holds. Bonferroni yields
\[
 \Pr(D)=2n(n-1)2^{-n}+O(n^4 2^{-2n+8}).
\]
Since \(D\) implies singularity, subtracting this lower bound from (4) gives
\[
        \Pr(A\hbox{ singular},D^c)
                   \le C_\eta n^{1+\eta}2^{-n}.               \tag{5}
\]
No sharper iid estimate is claimed or proved here. The point is to exploit (5) in the correlated diagonal-assignment problem.

For each \(O\), let \(Y(O)\) count those bad assignments for which the completed matrix has no elementary duplicate. Averaging a uniform independent diagonal over the \(2^n\) assignments gives exactly the iid distribution. Therefore (5) implies
\[
                     \mathbb E Y\le C_\eta n^{1+\eta}.        \tag{6}
\]
This is an expectation of the correlated count and uses no independence of different assignments.

## 3. Exact elementary off-diagonal event and macroscopic tail

For each row pair \(\{i,j\}\) and sign \(s\in\{-1,1\}\) write \(E_{ij,s}^{\rm row}\) for the condition \(O_{ik}=s O_{jk}\) for all \(k\notin\{i,j\}\). It has probability \(2^{-(n-2)}\). The column conditions are defined analogously and have the same probability. There are \(4\binom n2\) such events. Their union is \(E\).

We give the joint estimate for this off-diagonal version, which has a different leading coefficient from the ordinary iid event. For two distinct row-pair events, restrict their equalities to the columns outside the union of their row pairs, at least \(n-4\) columns. In each such column the distinct pair edges impose two independent constraints, since two distinct edges do not form a cycle. If the row pairs are the same and the signs differ, the events are impossible for \(n>2\). The analogous column argument holds. For a row-pair and a column-pair event, restrict the row constraints to columns outside the union of both index pairs, and the column constraints to rows outside that union. Each has at least \(n-4\) comparisons and they use disjoint entries, so the joint probability is at most \(2^{-2(n-4)}\). In particular all pair intersections are \(O(2^{-2n+8})\). There are \(O(n^4)\) pairs of events. It follows that
\[
 \Pr(E)=4\binom n2\,2^{-(n-2)}+O(n^4 2^{-2n+8})
                   =(8+o(1))n^22^{-n}.                       \tag{7}
\]
Furthermore the probability of two or more distinct elementary off-diagonal events is \(O(n^4 2^{-2n+8})=o(\Pr(E))\).

An elementary off-diagonal row event has a particularly simple exact relation to assignments. In the notation above, to make the full rows \(i,j\) satisfy row \(i=s\) row \(j\), one must set
\[
                  d_i=s O_{ji},\qquad d_j=s O_{ij}.
\]
These two requirements determine the two diagonal signs uniquely. All other diagonal signs are arbitrary, so the event yields exactly \(2^{n-2}\) bad completions with that row relation. The same reasoning holds for a column event. Conversely a full elementary duplication can occur only on its partial counterpart in \(E\). Consequently on \(E^c\) all bad assignments are counted by \(Y\), so \(Z=Y\); and on the event that exactly one partial duplication occurs,
\[
                              Z=2^{n-2}+Y.                   \tag{8}
\]
On all of \(E\), \(Z\ge2^{n-2}\) whether further events occur or not.

For any fixed \(u>0\), Markov's inequality and (6) give
\[
 \Pr(Y\ge u\,2^n)\le (C_\eta/u)n^{1+\eta}2^{-n}
                               =o(n^2 2^{-n}),               \tag{9}
\]
since \(\eta<1\). Dividing by (7) shows \(Y/2^n\to0\) in probability conditional on \(E\). Conditional on \(E\), exactly one partial event occurs with probability tending to one, so (8) proves the conditional convergence (2).

For \(0<\theta\le1/4\), \(E\subseteq\{Z\ge\theta2^n\}\). On \(E^c\) the latter event requires \(Y\ge\theta2^n\), of probability \(o(\Pr(E))\) by (9). This proves (3). For \(\theta>1/4\), on \(E^c\) the same reasoning applies, and on exactly one partial event the tail requires \(Y\ge(\theta-1/4)2^n\). This has probability \(o(n^22^{-n})\) by (9); the probability of at least two partial events is also negligible at this scale. Thus the remaining assertion of Theorem 2 follows. All limits have been taken at a fixed threshold \(\theta\); no uniform error as \(\theta\) approaches a phase boundary is asserted.

## 4. Typical small residual count and all-completion kernel structure

By (6) and Markov's inequality, choosing \(0<\eta<\min(\delta,1)\) gives
\[
 \Pr(Y> n^{1+\delta})\le C_\eta n^{\eta-\delta}\to0.
\]
By (7), \(E^c\) has probability tending to one. Since \(Z=Y\) there, (1) follows.

Fix a realization satisfying (1). If \(d\in{\cal B}(O)\) and a nonzero vector \(v\) satisfies \(M_O(d)v=0\), let \(J=\{j:v_j=0\}\). Changing the diagonal on any subset of \(J\) leaves its product with \(v\) unchanged, so all \(2^{|J|}\) assignments of those coordinates, with the other coordinates fixed, remain bad. It follows that \(2^{|J|}\le Z\le n^{1+\delta}\), hence \(|J|\le(1+\delta)\log_2 n\). The identical argument for \(M_O(d)^{\mathsf T}\) proves the left-kernel assertion. Neither a choice of a single kernel vector nor an averaging over diagonal assignments is needed; the conclusion is simultaneous.

If \(M=M_O(d)\) has rank \(n-1\), then its classical adjugate is a nonzero rank-one matrix \(v u^{\mathsf T}\) up to an overall scalar, with \(v,u\) nonzero right and left null vectors. Multilinearity in the \((j,j)\)-entry gives the exact one-flip determinant
\[
     \det(M-2d_j e_je_j^{\mathsf T})
                 =\det M-2d_j\operatorname{adj}(M)_{jj}
                 =-2d_j\operatorname{adj}(M)_{jj}.
\]
Thus this neighbor is bad exactly when \(v_j u_j=0\), which occurs on at most \(2(1+\delta)\log_2 n\) indices by the two kernel-support bounds. This gives the claimed Hamming-degree bound for corank-one assignments.

If \(M_O(d)\) has corank at least three, changing any at most two diagonal entries is a rank-at-most-two perturbation, and therefore leaves the rank at most \(n-1\). This would supply at least \(1+n+\binom n2\) distinct bad assignments. For any fixed \(0<\delta<1\) this exceeds \(n^{1+\delta}\) for all large \(n\), contradicting (1). Hence with high probability no completion has corank three or more.

To bound the residual number of corank-two assignments, note that each has *all* \(n\) one-flip neighbors bad by the same rank inequality. A subset of \(Z\) vertices of a hypercube induces at most \(\tfrac12 Z\log_2 Z\) edges (interpret this as zero when \(Z=0\)). Here is the elementary induction: split by the last bit into sets of sizes \(a\le b\). Cross edges form a matching and number at most \(a\). The induction gives total at most \(a+\tfrac12 a\log_2 a+\tfrac12 b\log_2 b\). The desired bound follows from the binary entropy inequality \(h_2(p)\ge2p\) for \(p=a/(a+b)\in[0,1/2]\), which follows by concavity and its endpoint values \(h_2(0)=0,h_2(1/2)=1\). This proves the induction, including empty parts by continuity. Summing induced degrees, if \(C_2\) denotes the number of corank-two bad assignments, \(n C_2\le Z\log_2 Z\). Under (1) this is
\[
                   C_2\le(1+\delta)n^\delta\log_2 n .
\]
Together with the independent high-probability exclusion of higher corank, this proves the remaining kernel and Hamming-graph parts of Theorem 1. In this precise sense the number of corank-two assignments is \(n^{o(1)}\) with high probability (for every positive exponent the corresponding bound holds with probability tending to one).

## 5. Robust almost-complete diagonal freedom

For any coordinate subset \(I\subseteq[n]\) of size \(t\), the set of its sign patterns that can be extended to a bad full assignment is the projection of \({\cal B}(O)\) onto those coordinates. Its cardinality is at most \(Z\), without any assumption about which \(I\) was chosen. Thus on (1), uniformly for every \(I\) with \(t\ge(1+2\delta)\log_2 n\),
\[
  2^{-t}|\{d_I:\exists d\in{\cal B}(O)\text{ extending }d_I\}|
              \le 2^{-t} Z\le n^{-\delta}.                   \tag{10}
\]
In particular some signs can be fixed there to guarantee nonsingularity under every sign replacement on the remaining \(n-t\) coordinates. This conclusion is uniform even for coordinate sets chosen after seeing \(O\). It does not give an efficient algorithm to find the safe signs.

For the prespecified signs version, the probability of a bad extension on a fixed coordinate subset \(I\) is the same for each prescribed sign pattern on \(I\). Indeed multiplying any chosen rows by \(-1\) maps off-diagonal data bijectively to independent uniform signs again, preserves singularity, and maps diagonal patterns by coordinatewise sign multiplication. It also preserves the event \(E\) and the count \(Z\), since it permutes full assignments. Therefore the probability of failure for an arbitrary fixed prescribed \(d_I\) equals the expected unsafe fraction over all \(2^t\) patterns. Apply (10) on (1), and bound that fraction by one on the exceptional event. This tends to zero. The same argument applies to a prescribed subset and signs drawn independently of \(O\), conditioning on that choice. Taking \(\delta\) arbitrarily small gives the order of \(n-(1+\delta')\log_2 n\) free diagonal signs for any fixed \(\delta'>0\), by relabeling \(2\delta=\delta'\).

A related exact reading of (6) is that counting bad assignments *after excluding the rare off-diagonal elementary event* has expectation \(O_\eta(n^{1+\eta})\). The unconditional expectation of \(Z\) itself is \(2^n\Pr(A\hbox{ singular})=(2+o(1))n^2\), by the ordinary iid theorem. The leading expectation is accounted for by the rare macroscopic event, whose size fraction is \(1/4\) and whose probability has leading coefficient \(8\); the high-probability bound (1) separates it from the remaining assignments. This reasoning is valid despite the very strong correlation across all the diagonal replacements.

## 6. Source scope and remaining problem

[V] Van H. Vu, *Recent progress in combinatorial random matrix theory*, Probability Surveys 18 (2021), 179–200, arXiv:2005.02797, https://arxiv.org/pdf/2005.02797 . Actual printed p.17 defines stubbornness and states Conjecture 11.6 (local resilience) for switching any diagonal entries. The NLA catalogue MD-10 records this question as open (December 30, 2026).

[HSW] Xuanang Hu, Zeyan Song, Xinglong Wu, *Sharp singularity asymptotics for discrete random matrices*, arXiv:2609.39463v2 (October 16, 2026), https://arxiv.org/pdf/2609.39463v2 . Actual Theorem 1.1 and Corollary 1.2, p.2, give the iid result (4); their polynomial-factor error is used explicitly in (5)–(6). The paper does not state the stubborn-diagonal results (a direct body search for stubbornness, resilience or diagonal replacements returned no relevant occurrence). All underlying iid singularity progress from this source is prior; the new contribution is the exact shared-completion rare-event law and simultaneous structure/near-full resilience consequences. We make no new proof claim for the ordinary singularity conjecture.

Current exact searches for Vu's stubborn matrices, shared diagonal completions and the new HSW theorem returned the original conjecture and its adjacent general rank-resilience and iid singularity work but no matching completion count law. Raw WRS14,045 and AIRR5,021 searches for the exact two source IDs, stubbornness and diagonal-completion terms found only unrelated grid-sign and determinantal-polynomial/quantum topics. This is a bounded source comparison.

Most importantly, (1) allows a polynomial number of singular diagonal choices and does not imply that even one such choice must occur or must fail to occur. The elementary partial-duplicate event itself has probability tending to zero, but the unconditional probability of at least one non-elementary bad assignment remains unresolved by this argument. Thus the claim \(\Pr(Z=0)\to1\) in [V] remains open here.