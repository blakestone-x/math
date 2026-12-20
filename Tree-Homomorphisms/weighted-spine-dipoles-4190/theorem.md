# Even-path domination by balanced dipoles on a weighted spine

**Theorem.** Let \(m\ge3\) be odd and \(H\) a tree with \(E\) edges. Choose a leaf-to-leaf spine \(v_0,\ldots,v_L\), \(L\ge m\), and number its edges \(1,\ldots,L\). For every off-spine branch at an internal spine vertex \(v_i\), its size \(b\) is its edge count including the attachment edge. Give each vertex of the branch except \(v_i\) its original charge \(\deg_H-2\), and give \(v_i\) a charge contribution \(+1\) from this branch. The contribution sums to zero. Write \(q\) for its charge in the source bipartition class of \(v_i\) (the other class has \(-q\)).

For each branch specify a probability of assigning it to each of the two adjacent spine edges. On spine edge \(i\) let \(J_i\) be the total expected \(q\) from branches assigned from \(v_{i-1}\), minus that from \(v_i\). Write \(w_i\) for one plus the total expected sizes of branches assigned to it, so \(\sum_iw_i=E\). Assume
\[
 J_1\le J_2\le\cdots\le J_L,\qquad
 E/m\ge 1+(J_L-J_1)/2 .
\]
If \(L\) is odd, set \(C=\max_{1\le r<m}(w_r+w_{L+1-r})/2\); if \(L\) is even, assume \(L\ge2m\) and set \(C=2\max_i w_i\). If \(E/m\ge C\), then \(t(H,G)^m\ge t(P_{m+1},G)^E\) for every nonempty finite host graph \(G\).

The basic case is \(J_i=0\) for every spine edge: opposite rooted dipoles cancel across the edge to which their branches are assigned. Individual bags need not have zero charge, and the odd-spine bound controls an averaged end window rather than all spine weights.

## Proof

Use Behague–Crudele–Noel–Simbaqueba's [Lemma 2.6](https://arxiv.org/html/2305.16542v2), the Kopparty–Rossman LP sufficient certificate. For a distribution of homomorphisms \(H\to P_{m+1}\), let \(M_j\) be the expected number of source edges mapped to the \(j\)-th target edge (\(j=0,\ldots,m-1\)), \(V_c\) the expected number of vertices at color \(c\), and \(S_c\) the expected original degree-minus-two charge there. Exact incidence gives \(2V_c=\sum_{j:e_j\ni c}M_j-S_c\). It suffices that \(M_j=E/m\) at all edges, \(S_c\ge0\) at interiors, and \(S_c\ge-E/m\) at the two endpoints. Then every \(V_c\le E/m\).

Fix any spine map into the target. Assign branches randomly with the prescribed probabilities and map every vertex of a branch to the appropriate endpoint of the target image of its assigned spine edge, respecting the source bipartition and the color of its attachment. This always makes a valid homomorphism. The off-spine subtree on \(b\) vertices has sum of original degrees \(2(b-1)+1\). Its charge is therefore \(-1\), offset by its \(+1\) contribution at the attachment. Internal spine charges consist precisely of these individual contributions. The expected charge over the two source ends of spine edge \(i\), before aggregating coincident colors, is \(+J_i\) at \(v_{i-1}\) and \(-J_i\) at \(v_i\). Consequently each internal spine vertex has residual expected charge \(J_{i+1}-J_i\ge0\). The two leaves retain their original charge \(-1\), and their residuals are \(-1+J_1,-1-J_L\). Pushing these charges to target colors gives the actual expected charge. The edge-load vector is obtained by assigning weight \(w_i\) to the target image of spine edge \(i\) and summing. Independence of choices is optional; only their marginal probabilities are used.

For each \(j\), construct a probability distribution whose off-pad edge loads are at most \(C\) and whose charges already meet the endpoint and interior inequalities. For odd \(L\), start with the monotone walk from 0 to \(m\), inserting all \(L-m\) extra steps as backtracking on \(e_j\) when that edge is first reached. Take this spine map with probability \(1/2\); with probability \(1/2\), take the reflection \(c\mapsto m-c\) of the walk padded at \(e_{m-1-j}\). This keeps the pad \(e_j\) in both cases and swaps the target endpoint of each spine leaf. For off-pad \(e_i\) with \(i<j\), the source edge indices in the two cases are \(i+1,L-i\), respectively. For \(i>j\) the two indices are \(L-m+i+1,m-i\). Their averaged weights are within the bound \(C\). Each target endpoint receives half the sum of the two spine-leaf residuals, namely \(-1-(J_L-J_1)/2\), and any additional charge there is nonnegative.

For even \(L\), start with \(0\to m\to0\) and put the \(L-2m\) extra steps on the outward traversal of \(e_j\). Again mix this half-and-half with the reflected walk padded at \(e_{m-1-j}\). Each off-pad edge is used twice in either walk, so its expected load is at most \(C\). The two leaves go together to 0 or together to \(m\), and their resulting expected endpoint charges have the same bound as above. All padding lengths are even and nonnegative. Appending the branch assignments preserves all these expected loads and charge properties. Let \(u^{(j)}\) denote the resulting edge-load vector.

It remains to take a convex mixture of these finitely many distributions. To see that the uniform load vector belongs to the convex hull of the \(u^{(j)}\), let \(a\) be any real cost vector and choose \(j\) minimizing \(a_j\). Then
\[
 a\cdot u^{(j)}
 = Ea_j+\sum_{i\ne j}(a_i-a_j)u^{(j)}_i
 \le Ea_j+C\sum_i(a_i-a_j)
 \le (E/m)\sum_i a_i .
\]
If the uniform vector did not belong to the hull, finite-dimensional strict separation would exhibit a cost vector with strictly larger cost for **every** \(u^{(j)}\) than for the uniform vector, a contradiction. Thus the convex mixture exists. Its charge bounds are preserved, and the LP certificate proves the claim. All statements also apply to real probabilities; rational input yields a rational mixture by a finite linear program.

## Example near twice the target size, with no long undecorated segment

Take \(L=2m+1\), \(Q=\lceil m^{1/4}\rceil\), and sufficiently large odd \(m\) so \(Q\ge4\). For each \(r\) in \([2,m-1]\) satisfying \(r\equiv0\pmod Q\), put one extra leaf at each end of spine edge \(r\). For each \(r\) in the same range satisfying \(r\equiv2\pmod Q\), do this instead at the reflected edge \(L+1-r\). The decorated spine edges are pairwise nonadjacent, and none is a terminal edge. For each isolated pair assign both unit branches to its common edge. Their two \(q=1\) charges cancel, and the decorated edge has \(w=3\); all others have \(w=1\). No reflected pair of edges is simultaneously decorated, so the odd-spine bound is \(C=2\). This proves domination with \(E=2m+O(m^{3/4})\).

There are \(O(m^{3/4})\) leaves, all true pendant chain lengths are 1 or \(O(m^{1/4})\) (only the two end chains can be longer than 1), and the longest degree-two segment is \(O(m^{1/4})\). Thus the many-leaf and long-segment mechanisms of batch 4105, the two long-chain criteria 4128/4136, and the pendant-reach criterion 4147 do not establish this linear-size family. The isolated unit-hair endpoint bags are individually nonneutral on either parity, so they cannot be absorbed as the charge-neutral bags of 4151; in any event that theorem's displayed size bound is already at least \(112m\) for every admissible choice. The example does not show that the universal threshold is at most twice the target size.

For an arbitrary standard caterpillar described relative to this spine, let \(h_i\) count unit hairs at \(v_i\). Taking \(J_i=0\) is equivalent to existence of numbers \(x_0,\ldots,x_{L-1}\ge0\) with \(x_0=x_{L-1}=0\) and \(h_i=x_{i-1}+x_i\) for \(1\le i<L\): \(x_i\) hairs from each side are assigned in expectation to the edge from \(v_i\) to \(v_{i+1}\). It is an exact alternating-prefix test, with integer \(x_i\) whenever the \(h_i\) are integers. The theorem itself also accommodates branches with negative \(q\) and nonzero monotone current.

## Prior art and scope

[Behague et al.](https://doi.org/10.1002/rsa.70026) supply the domination question and LP framework. Batch 4105 uses sweeps and padding on degree-two segments; 4151 permits individually charge-neutral bags. The new step is charge transfer and cancellation across adjacent decorated spine vertices, with a cost-separation argument allowing the unpadded load vector to depend on the selected pad. A targeted search of the original paper and caterpillar/path homomorphism-domination literature returned the original conjecture and LP references, not this criterion. This is an all-host special source-family theorem, not a universal linear bound, external peer review, or a claim of absolute priority.


## Unrestricted branches in the common padding window

One can set aside an arbitrary additional collection of branches and omit them entirely from the currents \(J_i\) and weights \(w_i\) used to compute \(C\), provided each of their anchors \(v_r\) is within
\[
       m-1\le r\le L-m+1 \quad(L\text{ odd}),\qquad
       m-1\le r\le L-2m+1 \quad(L\text{ even}).
\]
Use the actual total \(E\), including those branches, in both size hypotheses. There is no bound on the size, number, or individual \(q\) of the set-aside branches.

In the walks already defined, let \(s=L-m\) for odd \(L\), \(s=L-2m\) for even \(L\). The forward walk padded at \(e_j\) has every vertex of source indices \(j,\ldots,j+s+1\) at one of the two colors of \(e_j\); the reflected walk has this property for indices \(m-1-j,\ldots,m-1-j+s+1\). The stated common window \([m-1,s+1]\) is contained in both intervals for every \(j\). Map each set-aside branch entirely to \(e_j\) according to its anchor color in each walk. Its two \(q,-q\) contributions cancel under half-and-half averaging: the walks start at colors 0 and \(m\) respectively, hence, since \(m\) is odd, the same source vertex is mapped to opposite target parities and therefore opposite endpoints of \(e_j\). This inserts only pad-edge load and does not affect off-pad bounds or any expected charge. The load vector still sums to the full \(E\), so the cost proof is unchanged. For instance one may attach unpaired hairs or arbitrarily large rooted trees to the central few vertices of the sparse two-times-size family above, without changing its cap \(C=2\).


**Independent internal audit.** A separate referee checked the branch-charge and reflected-load formulas, the convex feasibility argument and the central padding windows in both spine parities. The checker reproduces the stated finite tests. No external peer review.
