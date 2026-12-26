# Exact cost of triangle-ended trees and a better fixed prefix

## Identity

Start with a tree whose $t$ leaves are replaced by separate triangles. Permit arbitrary subdivisions and branch degrees. Write $N=2(n+t-1)$ and $P(d)=(d-2)(d-3)/(6d)$. Let $\mu_e$ be the stationary mass on either side of a bridge. Then
$$\mathcal D=\frac{2t}{3}+\frac13+\frac{6t-1}{N}-\frac{13t}{N^2}
+\sum_{v\text{ nontriangle branch}}P(d_v)+\sum_{e\text{ bridge}}2\mu_e(1-\mu_e).$$
The constant part also equals $2t/3+4/3-(2(n-2t)-1)/N-13t/N^2$.

For a degree-two triangle target, take the flows in units of $1/N$. From the attachment vertex let $x$ be the current sent directly to the target. The other outgoing current inside the triangle is $N-4-x$ and the current on the final short toward the target is $N-2-x$. The original energy is minimized at $x_0=(N-4)/2$. The target contribution multiplied by $N^2$ is the minimum, over $z=x-x_0$, of
$$\tfrac23z^2+2(z-1)^2.$$
The minimizing $z=3/4$ gives $1/2$. Each attachment contributes $2(1-9/N)^2/3$ by symmetry. Thus an entire triangle contributes $5/6+12/N-55/N^2$ to the deficit.

At a vertex off the triangles all incident edges are bridges. Its exact deficit contribution is
$$-w_v+(d_v-2)/N+d_v/N^2+\sum_{e\ni v}\mu_e(1-\mu_e).$$
The missing bridge incidence at each triangle attachment has product $(7/N)(1-7/N)$. Off the triangles the degree sum is $N-7t$, and $\sum(d_v-2)=t-2$. Using $-w_v=P(d_v)-(d_v-2)/6$ and subtracting the missing incidences from the full bridge sum proves the formula.

## Uniform asymptotics

Let $t=\lfloor\sqrt{3n/2}\rfloor$. Give the root fixed degree $k\ge2$ and distribute leaves as evenly as possible among the children. Split each child subtree recursively by halving its leaf count as evenly as possible. Distribute the $M=n-4t+k-1$ internal pendant-path vertices as evenly as possible, in any order.

An arm with $m$ internal vertices contributes the bridge sum
$$\sum_{i=0}^m 2\frac{7+2i}{N}\left(1-\frac{7+2i}{N}\right).$$
The linear part summed over all arms is $2(\sum m^2+8M+7t)/N=n/t-1+O(1/t)$. The quadratic part to subtract is $8\sum m^3/(3N^2)+O(1/t)=4/9+O(1/t)$. Thus the arms contribute $n/t-13/9+O(1/t)$. This computation is unchanged for any fixed prefix with $M=n-4t+O(1)$.

Set $H=\lfloor\log_2(t/k)\rfloor$, $x=t/(k2^H)$ and $u=t-k2^H$. At levels $1,\ldots,H$ all nodes are nonroot branch vertices. There are $u$ additional branches at level $H+1$, each with two leaves. For any nonroot binary branch with $m$ descendant leaves its mass is $m/t+O(m/t^2)$ because each leaf path has $n/t+O(1)$ vertices and the remaining vertices and incidences are $O(m)$. Therefore the sum of branch masses is $H+2u/t+O((1+H)/t)$. At each full level with $j=k2^{i-1}$ branches the ideal masses differ from $1/j$ by at most $1/t$, so the sum of their squares is $1/j+O(j/t^2)$. The actual square sum over all levels including the additional branches is $2/k+O(1/t)$. The error estimates are uniform through transitions in $H$.

Consequently
$$\mathcal D-\sqrt{8n/3}-\log_2 n=C_k+F(x)+o(1),$$
$$C_k=\log_2(3/2)-10/9-2\log_2 k-4/k+P(k),\qquad F(x)=4(1-1/x)-2\log_2 x.$$
Here $F(1)=F(2)=0$, so the asserted power-of-two subsequences also hold with integer rounding of $n$ or $t$. On the real interval $[2,16]$ the derivative $1/6-2/(k\ln 2)+3/k^2$ is negative, and on $[17,\infty)$ positive, by $2/3<\ln2<7/10$. The remaining comparison $C_{17}>C_{16}$ is equivalent to $17^{1632}<2^{6673}$, verified by integer arithmetic. Since $F$ is unchanged by dyadic changes of $k$, collapsing the first three nonroot levels into a root of degree 16 saves $113/48+o(1)$ over the ordinary binary tree.

## Additional improvement for all large orders

Start from the degree-16 construction. It has 32 nearly equal grandchild subtrees. Keep all 32 and regroup them under a root of degree 11. Give ten of the new children three children each and give the remaining one two children. This releases five vertices to redistribute to the shortest pendant paths. The arm asymptotics and the cost below that modified level are unchanged up to $o(1)$. The first-level masses converge to ten copies of $3/32$ and one of $2/32$. The additional saving over degree 16 is
$$P(16)-P(11)-10P(4)+2\left(\frac{94}{32^2}-\frac1{16}\right)=\frac{85}{2816}.$$
Thus an upper bound on the bounded remainder is $C_{16}-85/2816+F(x)+o(1)$ with the same dyadic phase. The total saving over the original balanced binary construction is $113/48+85/2816+o(1)$. These are comparisons of constructions, and do not establish an oscillation for the optimum over all graphs.

## Reproducible verification

Running `python3 prefix_forest.py` with SymPy verifies the identity from direct arc transition and grounded systems on seven graphs of orders 6 through 19, including unequal arm lengths and nonbinary branches. It also checks the integer inequality above. A separate exact dynamic program in that file shows the 11-way construction minimizes the prefix cost over fixed prefixes with 32 equal outputs. For $a$ outputs, define $B_1=0$. For $2\le j<a$ let
$$B_j=2j(a-j)/a^2+\min_{2\le m\le j}(P(m+1)+L(j,m)),$$
where $L(j,1)=B_j$ and $L(j,m)=\min_{1\le i\le j-m+1}(B_i+L(j-i,m-1))$. Then $V_a=\min_m(P(m)+L(a,m))$ with $2\le m\le a$ is the desired minimum, by partitioning terminals among each branch's children. Prefix subdivisions with at least one output on each side only add positive cost. The exact result is $V_{32}=31601/8448$. More generally $C_a$ in the uniform expansion can use $V_a$ in place of $P(a)$, allowing any fixed prefix with $a$ outputs. This yields a lower envelope of constructive upper bounds across the dyadic phase. No claim is made here of global optimality.
