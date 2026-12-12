# Nine edges are necessary and sufficient at cutoff 97

December 12, 2026 · Supplement to the [dimension-eight cutoff](README.md)

**Proposition.** An admissible family of five-dimensional binary subspaces at cutoff 97 with transversal number at least three has at least nine edges, in any ambient dimension. The [nine-edge construction](../five/README.md) attains this in dimension eight. Thus the least number of edges for transversal number three at this cutoff is nine.

Suppose instead that at most eight members suffice. Repeat members as needed to obtain eight labeled edges. This does not affect unions, the local intersection property, or the transversal number. Any three labels have a common point by the two- and three-edge bounds in Section 1 of the [cutoff proof](README.md). No point belongs to five labels, since then a second point would cover all the remaining labels.

Let $x_{ij}$ denote the assertion that labels $i,j$ meet in dimension two. All pairs meet in dimension at least two, since a single common nonzero point in the pair intersection would meet all other edges by the triple property. Write $y_F$ for the assertion that the four labels in $F$ have a common point. We have three rules.

1. **Complementary quartets.** At most one of $y_F,y_{F^c}$ can hold, or two points cover all the labels.
2. **Empty quartets.** If $y_F$ is false, at least three of the six pairs inside $F$ satisfy $x_{ij}$.
3. **Triple extensions.** If a triple contains a pair satisfying $x_{ij}$, exactly one of its five extending quartets satisfies $y_F$.

For rule 2, an empty quartet has four distinct members. Use the four independent omission witnesses of Section 1 of the cutoff proof and let $U$ be their span. Each pair has intersection dimension two within $U$, and the loss from 110 in counting the union is at most 12 since the union has at least 98 points. A pair of dimension four would cost 12 outside $U$ by itself. With any other pair of dimension at least three the loss would then be at least 16 by the forest bound. Thus if any pair has dimension four the rule holds.

Otherwise suppose four pairs of dimension three exist. They contribute sixteen outside incidences in total. The only way a point can contribute more incidences to these four selected pairs than its loss is if it lies on a triangle of the four pairs. Such a point contributes three incidences for loss two. There is at most one triangle in a four-edge graph on four vertices. Its triple intersection meets $U$ in dimension one and has total dimension at most two, because it is contained in a three-dimensional pair intersection meeting $U$ in dimension two. Hence it accounts for at most two outside points. The loss is at least $16-2=14$, impossible. This proves rule 2.

For rule 3, the pair intersection has three nonzero points. Each of the other six labels meets it, and each point can be in at most two further labels. Equality is necessary throughout. Each remaining label meets the pair intersection in exactly one point and has exactly one partner meeting it in the same point.

By rules 1 and 2, at least one pair satisfies $x_{ij}$. Relabel that pair as $0,1$. By rule 3 the three meeting quartets through this pair can be taken as $0123$, $0145$, $0167$, since the remaining six labels are partitioned into three pairs.

## Finite exclusion

The [short checker](minimum.py) tests these three necessary rules using only integer bit sets. It starts with the four true variables just described and propagates the following implications.

- A meeting quartet excludes its complement.
- Four false pair variables inside a quartet force the quartet to meet. If the quartet is empty and three pair variables are false, the remaining three must be true.
- If a triple has two meeting extensions or none possible, all its pair variables are false. If one of its pair variables is true, one meeting extension excludes the others, and four excluded extensions force the fifth.

Whenever no more implications apply, the checker branches on both values of an unassigned variable. A conflicting assignment is discarded. Any complete surviving assignment would cause an explicit error. The search closes every branch in 1,353 nodes, proving the proposition. Run `python3 -B minimum.py` with Python 3.10 or later. [Recorded output](minimum-checks.txt).

This exclusion concerns the minimum number of edges. It leaves open the classification of all nine-edge equality cases.
