# A one-gap seam test with no symbol-permutation search

Let $u,v$ have common positive length $L$, and $x,y$ common positive length $R$, over the same alphabet $\Sigma$. Concatenate $u\,\pi(x)$ and $v\,\pi(y)$ with one symbol permutation $\pi$ applied to the entire right half. Indices below start at zero. Assume the straight substitution alignment on each half is geodesic (for the one-gap statement alone it suffices that no one-gap shortcut lies wholly in either half).

For the directed comparison from the first word to the second, set
\[
 S(u,v)=\max_{0\le a<L}\left(\sum_{i=a}^{L-2}[u_i=v_{i+1}]-\sum_{i=a}^{L-1}[u_i=v_i]\right),
\qquad
 P(x,y)=\max_{0\le b<R}\left(\sum_{j=0}^{b-1}[x_j=y_{j+1}]-\sum_{j=0}^{b}[x_j=y_j]\right).
\]
Empty sums are zero. On any interval $[a,c]$ of equal-length words $U,V$, the alignment comparing $U_a,\ldots,U_{c-1}$ with $V_{a+1},\ldots,V_c$ substitutes the mismatches on those pairs and uses two gap operations. If $M$ is its number of shifted matches and $D$ is the number of diagonal matches in $[a,c]$, the straight alignment costs $c-a+1-D$ and this alignment costs $c-a+2-M$. It is strictly shorter precisely if $M-D\ge2$.

On an interval starting on the left and ending on the right, the shifted matches break into a suffix contribution, the single seam comparison $[u_{L-1}=\pi(y_0)]$, and a prefix contribution. The diagonal matches split without a seam term. The choices of the start and end vary independently, so the largest crossing value of $M-D$ is **exactly**
\[
S(u,v)+P(x,y)+[u_{L-1}=\pi(y_0)].
\]
The opposite direction uses $S(v,u)+P(y,x)+[v_{L-1}=\pi(x_0)]$. Every alignment with a single insertion and deletion is one of these directed shifts on an interval, apart from non-improving adjacent cancelling gaps. The test therefore detects every strictly improving one-gap alignment, not every possible edit shortcut.

For a proposed bijection between the rows of two half-codes, impose this test for all **ordered** pairs. If any $S+P\ge2$, reject the bijection independently of $\pi$. Each pair with $S+P=1$ forbids the single assignment $\pi(y_0)=u_{L-1}$. Pairs with $S+P\le0$ impose no restriction. Thus, absent an unconditional rejection, a relative relabeling avoiding every one-gap shortcut exists if and only if the bipartite graph of still-allowed assignments has a perfect matching (equivalently, satisfies Hall's condition). A surviving matching is necessary, not sufficient, for Hamming distance to equal full Levenshtein distance. For four letters the checker represents all 24 possible matchings by bits and intersects their masks incrementally; it does not assume any symmetry of the code.
