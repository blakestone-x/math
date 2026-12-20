# Every triangle-free 5-regular graph satisfies the Boyer comparisons

**Theorem.** Let \(G\) be a finite simple triangle-free 5-regular graph with \(n>0\) vertices. Then \(G\) has a nonempty ordinary fort of size at most \(.467n\). Therefore Boyer's ordinary path comparison holds at every rank, and so does the endpoint-rooted path comparison for any suppressed vertex. Four-cycles, disconnectedness, and arbitrary maximum-cut path components are allowed. This does not cover 5-regular graphs with triangles or arbitrary irregular minimum-degree-five graphs.

## 1. Make the smaller side of a maximum cut as small as possible

Choose a maximum cut \(A\sqcup B\), with \(|B|\le|A|\) and \(|B|\) as small as possible among all maximum cuts. Every vertex has at least three cross-neighbors, since otherwise switching it alone improves the cut; each side thus induces maximum degree at most two. The components of \(G[B]\) are paths and cycles, allowing singletons and edges.

For any \(x\in A\) of cross-degree \(c\in\{3,4,5\}\), let \(r_x\) be the number of its neighbors of internal \(B\)-degree two. Triangle-freeness implies that those \(r_x\) neighbors are pairwise nonadjacent. They each have cross-degree three and individual switching loss one. Switching \(x\) together with those neighbors loses \(2c-5+r_x-2r_x=2c-5-r_x\) cut edges. This cannot be negative; if it is zero and \(r_x\ge2\), the switch would decrease \(|B|\) by \(r_x-1\), contradicting the tie-break. Consequently \(r_x\le1,2,4\) for \(c=3,4,5\) respectively.

## 2. Deletions from the initial fort and local restoration

In each \(B\)-path on at least three vertices choose a maximum independent set of its interior vertices, and on each \(B\)-cycle choose a maximum independent set of vertices. Write \(C\) for their union and \(D\) for the other vertices of internal \(B\)-degree two. Let \(E\) be the endpoints of \(B\)-paths with at least three vertices, let \(F\) be the vertices of isolated edges, and let \(I\) be the isolated vertices of \(G[B]\). This partitions \(B\) into five types \(C,D,E,F,I\), of cross-degrees \(3,3,4,4,5\) respectively. The chosen maximum independent sets satisfy
\[
 |D|+|E|\le3|C|,\qquad |E|\le2|C|,\qquad |D|+|E|/2\le2|C|.
\]
These inequalities hold per component: for a path of order \(l\ge3\), the \(C,D\) sizes are \(\lceil(l-2)/2\rceil,\lfloor(l-2)/2\rfloor\), the endpoint count is two, and \(|C|\ge1\); for cycles the sizes are \(\lfloor l/2\rfloor,\lceil l/2\rceil,0\).

Start with \(W=B\) and independently remove every vertex of \(C\) from \(W\) with probability \(p=.77\), each whole isolated edge with probability \(q=.10\), and each isolated vertex with probability \(u=.078\). Keep all of \(D,E\). Restore enough \(B\) vertices from initial removals to guarantee that each \(A\) vertex sees at least two in \(W\). Restoring a chosen vertex of a nonedge type costs one; restoring an endpoint of a removed isolated edge restores the whole edge at cost two. No vertex of \(A\) is ever whitened. These restorations preserve the fort conditions: any still-removed vertex of \(C\) has two retained neighbors in its own component, because \(C\) is independent, and removed isolated edges or isolated vertices see zero whites. Since \(|A|\ge |B|\) and there are cross-neighbors, repairs make \(W\) nonempty. A fort here means that no exterior vertex has exactly one neighbor in \(W\), which prevents any seed avoiding \(W\) from forcing its first vertex.

For \(x\in A\) write \((a,d,e,f,g)\) for its counts of \(C,D,E,F,I\) neighbors. The \(f\) sampled edge-block variables for this vertex are distinct because a common \(A\)-neighbor of both endpoints of a \(B\)-edge would make a triangle. Thus all sampled variables for this vertex are independent, with probabilities \(p,q,u\) according to the type. Let \(h_1=a+g\), the number of movable cost-one neighbors, and \(K=p^a q^f u^g\). Relative to the initial selection, the expected restoration cost \(R\) is bounded as follows.
- If \(d+e\ge2\), \(R=0\).
- If \(d+e=1\), only removal of all movable neighbors requires a repair. Thus \(R=K\,[1+\mathbf1_{\{h_1=0\}}]\).
- If \(d+e=0\), if all neighbors were removed, restore the cheapest two at cost \(2\) for \(h_1\ge2\), \(3\) for \(h_1=1\), \(4\) otherwise; this is multiplied by \(K\). If exactly one neighbor was retained, add the following three expected costs for its types \(C,F,I\): respectively \(K a(1-p)/p\), \(K f(1-q)/q\), \(K g(1-u)/u\), each multiplied by \(1\) if a movable cost-one neighbor remains among the removed vertices and \(2\) otherwise. The first and third multiplier test \(h_1\ge2\); the second tests \(h_1\ge1\).
These are upper bounds independent of the repair order: one may execute the choices based on initial removals, and the actual cost of restoring a union is no larger than the sum of those planned costs.

## 3. Rational certificate

For the above profile put
\[
 \beta=(a+d)/3+(e+f)/4+g/5,\quad
 \chi=d/3+e/4-a,\quad
 \psi=e/4-2a/3,\quad
 \xi=d/3+e/8-2a/3.
\]
Let \(L=(1-p)a/3+d/3+e/4+(1-q)f/4+(1-u)g/5+R\). The supplied certificate checks exactly every nonnegative integer profile with \(a+d+e+f+g=c\), \(c=3,4,5\), and \(a+d\le1,2,4\) respectively. All 195 profiles satisfy
\[
 L\le .467(1+\beta)+.322(\beta-1)+.063\chi+.004\psi+.063\xi.
\]
The smallest margin is \(7/3750\), at \((a,d,e,f,g)=(1,0,0,2,0)\). Summed over \(A\), \(\sum\beta=|B|\) and the three correction sums are nonpositive by the component inequalities. Therefore the initial expected whites plus the restoration cost is at most \(.467n\), proving the fort bound.

For \(k>.468n\), the fort's \(k\)-vertex seed avoiders number at least \(\binom{n-k}{k}\) and fail even without suppression. This is at least the ordinary path benchmark and equals the endpoint-rooted path failure benchmark. The verified theorem of batch 4155 supplies the remaining ranks. The result uses no graph census. Primary sources checked include Boyer et al. arXiv:1801.08910, Curtis et al. arXiv:2208.12899, and German arXiv:2605.10836v2; the four-cycle exclusion of repo 4080 does not give this triangle-free class with arbitrary four-cycles. Targeted searches did not locate the above all-ranks result. No claim of formalization or external peer review.


Compare the earlier [bipartite case](../bipartite-minimum-degree-five-4055/theorem.md) and [four-cycle restriction](../minimum-five-local-four-cycle-4080/theorem.md). Here neither bipartiteness nor exclusion of four-cycles is required. Run `node check.cjs` for the exact repair certificate. Independent internal audits replayed all 195 profiles by two distinct methods and reconstructed the maximum-cut switch and fort argument.
