# Research checkpoint · 26 December 2026

## Choice of problem

I compared three possible translations. For greedy independent sets, descending priority paths control locality, but the variance still couples intersecting paths. See [local limits](https://arxiv.org/abs/1907.07216) and [triangle-free variance](https://arxiv.org/abs/2609.14826). For restart problems, renewal formulas remove most history but leave optimization over the restart law. For nonbacktracking walks the obstruction is unusually concentrated. A single lost neighbor changes first hitting, obstructs a symmetric variational principle on vertices and complicates spectral analysis. These difficulties have a common place to look for a correction, namely the incident edges at one vertex.

I selected the last direction after comparing the repository queue, recent work on [ordinary Kemeny times](../Kemeny-Sharp-Asymptotic-Maximum-Stability-Connected-Graphs-0959/README.md) and the open questions in the [literature record](PRIOR.md). The ordinary endpoint already has stronger prior results. The aim became computing the unresolved resistance constant and transferring that computation to walks with varying memory.

## What survived review

All claims concern connected simple graphs of minimum degree at least two other than cycles. Full statements, conventions and proofs appear in the [paper](paper.pdf).

1. **Electrical extremum.** With endpoint weights $1/2-1/d_i$, any two vertices have resistance at most $2n/11$. The coefficient is sharp asymptotically. A shortest cycle through the terminals of a block controls how many edges can cross between its two arms. Charging half of each bridge at each end pays for degree changes. Every other nontrivial block loses at least $1/1000$ per vertex in the augmented two-terminal bound.
2. **Global extremum.** Removing the voltage intervals seen near dense clusters avoids false monotonicity under contraction. The remaining mass optimization has an explicit sum of squares. The result gives $n^3/297+O(n^2)$ separately for the arc constant, the degree-stationary first hit and the projected trace. A quadratic deficit allows only boundedly many connector vertices outside the four-clique units. The general quantitative statement uses $\eta=1+(n^3/297-K)_+/n^2$.
3. **Error of projection.** At zero forgetting, tree marginals $p_e$ of the resistance network, with shorts forced, satisfy

$$
\sum_e p_e(1-p_e)\ \ge\ \frac13+\sum_i(1/2-1/d_i).
$$

   The remainders control the number of branch vertices and subdivided links. On each run of shorts the inward current advances by $2/(2m)$ per edge. Together these give $\max(K_{\rm hit}-K_{\rm tr})=n/2-\Theta(\sqrt n)$. Two vertex definitions agree exactly when $p_{ij}=1/d_i+1/d_j-1/m$ on every edge.
4. **Partial forgetting and spectrum.** For forgetting probability $s$, the [three rates](README.md) give the common coefficient $C(s/(2-s))/54$. Two changes occur near $s=0.121800414$ and $0.477202517$. The uniform $O(n^2)$ error extends to the reciprocal singular and real-part gaps of the arc generator. A self-adjoint Schur complement produces a positive real mode of the inverse. Reversal symmetry and one-dimensional control along corridors exclude nonreal modes at the cubic scale.
5. **Inverse design.** The resistance law can be inverted for a whole class of endpoint-weighted networks. A flow minimum gives stationary hitting for any set of targets. At integer budget, normalized resistance reductions have a binary optimum. The same assertion for actual probabilities of excluding a reversal is false. Section 8 gives the explicit $16/15$-step improvement from splitting a unit budget.

## Failed approaches and useful cautions

* A long undecorated path has zero resistance per interior vertex at full memory. Treating each edge as a unit resistor predicts the wrong extremizer. A chain of four-cycles already gives cubic order, but does not give the sharp coefficient.
* Contracting a dense group and recomputing degrees can decrease the resistance of neighboring edges. Clip the potential on the **two-neighborhood** before replacing the group. Clipping only inside it misses edges whose endpoint degree changes.
* Uniform half-flow around a cycle is too expensive in the small blocks. At the winning four-clique the split is $5/11,3/11,3/11$. The edge between the middle vertices carries zero current but changes their degrees. Deleting that edge changes the answer.
* Tree probabilities must be counted on the original edges. Replacing an entire subdivided link by one edge loses the variance of which segment is missing. Loops in the suppressed core and the one-vertex core require their own accounting.
* A hub of triangle-ended arms gives an upper bound $\sqrt{10n/3}+O(1)$ on the best possible gap deficit. The balanced binary branching construction improves this to $\sqrt{8n/3}+O(\log n)$. Neither supplies a matching lower coefficient.
* A large trace alone cannot supply a real eigenvalue for a general nonsymmetric matrix. The block symmetry and the bound for nonreal modes are essential in the spectral transfer.

## Confidence, limitations and next question

[Verification record](VERIFY.md) · [Source comparison](PRIOR.md) · [Lean scope](lean/README.md). The supplied unbounded proofs are proposals. Internal reviewers found no remaining contradiction under the stated assumptions. The finite computations and 17 component results in Lean leave most graph and operator arguments for mathematical review. The status of priority beyond the sources checked remains provisional, especially for the unavailable manuscripts.

**Best next question.** Does $(n/2-\max\mathcal G)/\sqrt n$ have a limit, and does it equal $\sqrt{8/3}$? The proof forces $\Theta(\sqrt n)$ subdivided links and total degree $\Theta(n)$ at this scale. A sharp argument would need to price the branching structure and the attachment at the end of each long run together. The present proof estimates those costs separately. Dense small cores could change the total-degree factor in the run estimate.

Other directions are the exact finite maximizers, the competition in $1/n$ windows around both transitions, and efficient choice of memory sites for several target sets. No external submission or correspondence is part of this checkpoint.
