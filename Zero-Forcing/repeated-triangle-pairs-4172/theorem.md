# 5-regular Boyer comparison allowing repeated triangle pairs

Let \(G\) be 5-regular of positive order \(n\); choose a maximum cut \(A,B\) in which \(|B|\le |A|\) is as small as possible. An actor means a vertex of \(A\). A repeated pair of an actor is a whole isolated edge of \(G[B]\) adjacent to it at both endpoints. Let \(b_3\) count cross-degree-three actors with a repeated pair, and \(b_5\) count actors with two repeated pairs (necessarily cross degree four or five; the subscript is only a label). Then
\[
\min\{|F|:F\text{ is a nonempty fort}\}
\le .46757n+.158b_3+.00740b_5.
\]
Consequently under \(.158b_3+.00740b_5\le .00043n\), Boyer's comparison holds at all ranks, both ordinary and with any one arbitrary suppressed root, by the low band and fort argument of [4155](../uniform-degree-five-468-band-4155/theorem.md). In particular this allows triangles, including actors seeing whole isolated edges of \(B\), as long as cross-degree-three actors do not do this and each other actor sees at most one such edge. If no degree-three actors repeat, more than 5% of vertices may even witness two repeated pairs. This is not the unrestricted 5-regular case.

## Partition and linear inequalities

Every actor has cross degree \(c=3,4,5\), because otherwise flipping it improves the cut. The same holds on \(B\), so \(G[B]\) consists of paths, cycles, and isolates. As in 4160, let \(C\) contain a maximum independent set among the interior vertices of each long path and among the vertices of each cycle. Let \(D\) be the other internal degree-two vertices; \(E\) the endpoints of long paths (order at least 3); \(F\) the vertices of isolated edges; \(I\) the isolated vertices. Their cross degrees are 3,3,4,4,5 respectively. For each component, if \(\#C=m\), then \(\#D+\#E\le3m,\ \#E\le2m,\ \#D+\#E/2\le2m\), by the alternating independent sets. Let an actor have respective neighbor counts \((a,d,e,f,g)\), and put
\[
\beta=(a+d)/3+(e+f)/4+g/5,\quad
\chi=d/3+e/4-a,\quad
\psi=e/4-2a/3,\quad
\xi=d/3+e/8-2a/3.
\]
Thus \(\sum_A\beta=|B|\) and \(\sum_A\chi,\sum_A\psi,\sum_A\xi\le0\).

For one actor, switching it together with all its \(C\)-neighbors costs \(2c-5-a\) cut edges, as \(C\) is independent and every such neighbor has cross degree 3. Therefore \(a\le2c-5\); if equality holds and \(a\ge2\), the same-size cut reduces \(|B|\) by \(a-1\), a contradiction. This yields \(a\le1,2,4\) at \(c=3,4,5\).

For any independent set \(X\) of actors of positive demand \(h_x=(2a_x-2c_x+5)_+\), switching \(X\) together with its combined \(C\)-neighborhood costs \(|N_C(X)|-\sum_X h_x\) cut edges. Indeed each switched cross edge is subtracted twice from the summed isolated-switch losses, and there are no switched same-side edges. Therefore \(\sum_X h_x\le|C|\). Assign independent continuous priorities on the positive-demand actor subgraph and take the strict local minima. Each actor enters with probability at least \(1/(6-c)\), since its internal degree is \(5-c\). Take expectations to obtain a further nonpositive-sum profile feature
\[
\eta=h_x/(6-c)-a/3 .
\]

## Random deletion and exact repair

Start the candidate white set at \(B\). Independently omit a \(C\)-vertex with probability .8790, an isolated \(B\)-edge as a whole with probability .1138, and an isolated \(B\)-vertex with probability .0688. Every \(D,E\) vertex stays. Repair each actor to at least two white neighbors, planning that actor's repair from the initial deletion state, then restoring the union of all planned items. Repairs cannot invalidate other actor repairs. A still-omitted \(C\)-vertex has two white \(B\)-neighbors because its two internal neighbors are outside \(C\); an omitted isolated edge or vertex has zero white neighbors, since all of \(A\) remains outside. This proves the fort property. The fort is nonempty because every actor ends with at least two white neighbors.

Precisely, if \(r\) is the number of repeated pairs at an actor, the independent random items seen from \(A\) are: \(a\) single-neighbor cost-one \(C\) items, \(g\) single-neighbor cost-one isolated-vertex items, \(f-2r\) single-neighbor cost-two isolated-edge items, \(r\) double-neighbor cost-two isolated-edge items. For each mask, let \(s\) be the number of neighbors initially removed, \(u\) the number of omitted cost-one items, and \(j=(2-c+s)_+\). The repair cost is bounded by \(j+(j-u)_+\), improved to at most 2 if any double-neighbor item was omitted. This formula is valid: when no omitted double item exists add cheapest omitted singles; when a double item exists either permissible cost-one items already cover the deficit or restoring that one double costs at most two. Let \(R\) be the exact expectation of the displayed bound. The contribution from this actor to the expected fort size is bounded above by
\[
L=(.121a+d)/3+(e+.8862f)/4+.9312g/5+R .
\]

The supplied rational checker enumerates all 281 profiles \(c,a,d,e,f,g,r\) with \(a\) as bounded above, \(a+d+e+f+g=c\), and \(0\le 2r\le f\). In all profiles the following right side exceeds \(L\) by at least .00066, except when \(c=3,r=1\) (deficit at most .157) or \(r=2\) (deficit at most .00674):
\[
.4679(1+\beta)+.315(\beta-1)+.0397\chi+.0126\psi+.0863\xi+.0698\eta.
\]
Therefore summing yields an expected size at most
\(.4679n-.00066|A|+.15766 b_3+.00740 b_5\),
which implies the claimed fort bound using \(|A|\ge n/2\). No restriction on repeat multiplicity elsewhere in the graph or on 4-cycles is needed.

The argument builds on the 4160 profile method for triangle-free 5-regular graphs and on the simultaneous-switch inequality. Targeted primary-source check (Boyer et al. arXiv:1801.08910; Curtis et al. arXiv:2208.12899; German arXiv:2605.10836) did not locate this local max-cut criterion. The checker verifies numerical inequalities exactly; no external peer review, no claim for arbitrary 5-regular graphs.

**Verification.** A cold internal audit replayed all 281 profiles, checked the double-pair restoration and Hall constraint, and checked the high-band and low-band junction. No external peer review.
