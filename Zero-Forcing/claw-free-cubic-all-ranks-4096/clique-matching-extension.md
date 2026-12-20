# Boyer's path comparison for disjoint cliques joined by a matching

**Theorem.** Let \(G\) be a finite simple graph of minimum degree at least three obtained from disjoint cliques of order at least three by joining different cliques by a matching. This matching need not cover every vertex, and clique orders need not be equal. Every ordinary zero-forcing coefficient is at most the corresponding path coefficient. The same holds with an arbitrary suppressed actor, compared to the endpoint-suppressed path. Disconnected graphs are allowed.

We compare failed sets to the larger rooted path target \(B_k=\binom{n-k}{k}\). Zero rank and \(2k>n\) are immediate; a singleton stalls by minimum degree. If some clique has two vertices not incident to the external matching, they are true twins and form a two-vertex fort. Seeds avoiding it give \(\binom{n-2}{k}\ge B_k\) for \(k\ge2\). Otherwise each clique has at most one unmatched vertex, and triangles have none by minimum degree. Contract cliques to a loopless multigraph on \(m\) vertices with minimum degree at least three. A shortest cycle of length \(g\) (two parallel edges allowed) gives a fort of size \(2g\) by taking both endpoints of each cycle matching edge: visited cliques contain two white vertices and other cliques see none. The fort comparison covers \(k\ge2g\).

## A low-rank count independent of the clique sizes

Complete the external matching artificially by pairing unmatched vertices, leaving one vertex unused if necessary. There are \(M=\lfloor n/2\rfloor\) pairs. Choose \(k\) pairs and one endpoint of each. From these \(A_k=2^k\binom Mk\) choices forbid the following triples:
- In a fully matched clique, forbid some fixed triple. At least one vertex then stays white.
- In a clique of order four with unmatched vertex \(u\), forbid every triple including \(u\). If \(u\) is selected this leaves at least two whites.
- In larger cliques with unmatched \(u\), fix two disjoint pairs among the other vertices and forbid the two triples consisting of \(u\) and a whole such pair. Again \(u\) selected forces two whites.

If \(u\) is not selected it is itself white. Every selected matched vertex has a white external mate as well as a white in its clique; any selected unmatched vertex already has two whites in its clique. Hence all surviving candidates stall. There are at most \(\lfloor3n/4\rfloor\) forbidden triples. Each can cost at most \(2^{k-3}\binom{M-3}{k-3}\) candidates, including when it is impossible to choose because it uses an artificial pair twice. Ignore the loss for \(k<3\).

## Exact bounds and the large-order comparison

The quotient girth gives the same breadth-first bounds as in the [claw-free cubic argument](theorem.md): the quotient order is at least \(3\cdot2^j-2\) for \(g=2j+1\), and \(2(2^j-1)\) for \(g=2j\), by growing respectively from a vertex or the endpoints of an edge. The bound holds for minimum degree at least three, and \(n\ge3m\). For \(6\le n<120\), check.cjs uses these bounds and the union bound above to verify all 4,992 admissible \((n,g,k)\) comparisons for \(k<2g\), \(2k\le n\). Only \(n=7\) needs a slightly better count of triples: the cliques must have sizes 3 and 4 and contribute at most four triples. Orders below six do not arise here, since a loopless quotient of minimum degree three has at least two vertices.

For \(n\ge120\) and \(k<2g\) the same size bounds give \(k/n\le1/5\) and \(x=k(k-1)/n\le3\). For \(g\le6\) use \(k\le11\); for \(g=7,8\) use the breadth-first lower bounds and check the two integers directly. Advancing \(g\) by two increases either upper numerator \(2g-1\) or \((2g-1)(2g-2)\) by less than a factor of two while the corresponding lower bound for \(n\) more than doubles. The union-bound loss as a fraction of \(A_k\) is at most
\[
 \frac{(3n/4)k(k-1)(k-2)}{(n-1)(n-3)(n-5)}
 \le .82(k/n)x \le .164x .
\]
The denominator is conservative for even \(n\); the \(.82\) guard uses \(n\ge120\). On the other hand, \(A_{i+1}/A_i=(2M-2i)/(i+1)\) and \(B_{i+1}/B_i=(n-2i)(n-2i-1)/[(n-i)(i+1)]\). Their ratio is at least \((n-i)/(n-2i)\) for either parity of \(n\); its logarithm is at least \(i/n\). Hence \(A_k/B_k\ge e^{x/2}\). On \(0\le x\le3\), \(1-e^{-x/2}\ge x/4\) by concavity and \(e^{3/2}>4\). Removing the forbidden candidates still leaves at least \(B_k\), as required.

**Scope.** The theorem includes the clique-inserted graph (the line graph of the once-subdivided graph) of any loopless multigraph of minimum degree at least three, and also permits unmatched clique ports. See [Dong–Yan](https://arxiv.org/abs/1507.08022) for clique insertion terminology and [Boyer et al.](https://arxiv.org/abs/1801.08910) for the zero-forcing question. In the claw-free cubic application, shared-edge triangles already give a twin fort and the remaining case is disjoint triangles joined by a perfect matching. Extra graph edges not belonging to the stated structure are not part of the claim. The structural argument and finite integer bounds were independently checked. Run node clique-matching-check.cjs. No external review or priority claim.
