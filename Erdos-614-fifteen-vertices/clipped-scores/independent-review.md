# Review of clipping tournament scores at paired prefixes

13 December 2026 · Independent internal mathematical review

**Pass.** I found no blocking mathematical error in the proposed improvement for Erdős #614 at $k=13$ or in the separate common-center triangle inequality. The new multiplier is exactly $47/25$. The linear limsup interval stays $[2/5,11/20]$. The numerical improvement does not use the colored-triangle inequality.

## Path and incidence accounting

Complementation on a fifteen-set interchanges the maximum-degree requirement with exclusion of minimum degree two. A non-induced forbidden subgraph suffices. I checked the previous walk argument's dependencies. The crude all-order bound uses the independent walk lower bound and the older arc estimate. The estimate on endpoint pairs, then the variance estimate, precede the new saving. The forbidden configurations are tested on original labels. A projected ten-cycle cannot repeat a label since splitting its closed trail there would give a circuit of length at most five. A shared internal label in two six-edge complements forces equal prefixes or suffixes by the girth bound and uniqueness of lifts. Disjoint interiors would give fifteen vertices from lengths $4,6,6$.

For a heavy unordered pair of multiplicity $m$, the total pre-omission charge $4\binom m2/(m-1)=2m$ counts both orders in $S$. A dirty cycle costs at most ten such units and five excess units. The four candidate arcs per heavy position are disjoint across nonconsecutive positions. An outgoing edge uses the ordered arc $(u,x,a,b,c)$ whose two possible extensions correspond to light positions. The arc therefore recovers the unique clean cycle and ordered branches, proving both the local and global bounds on outdegrees. There are four oriented edges per type-two cycle and two missing edges per type-one cycle.

The two reversals have different effects. The incoming edge at the branch $(x,a,b,c,p,y)$ maps to an incoming edge at $(c,b,a,x,u,v)$ in the graph of $(c,v)$. The inverse is the same construction, so the opposite side has the indicated list of **indegrees**. The missing three steps are unique. Two common neighbors of two branches would change $v$ and consequently both $z_j$ by disjointness at fixed endpoints. This gives complements disagreeing at both ends even if the auxiliary ten-cycles fail cleanliness. Reversing the whole five-edge branch instead exchanges its in- and outdegrees. The replacement of $G$ by $\Phi$ is valid in the global sum.

## Clipping and the concave lower bound

For any right subset $R$, the ordered neighbor-pair count bounds the squared norm of $(i_R-1)_+$ by $|R|(|R|-1)$. At an ordinary start the squared norm of $\min(1,\sqrt Y)$ is at most $t^2$. Thus after division by $t$ the high-indegree part costs at most $|R|$ plus $\sum\sqrt Y/t$. The other right vertices cost their exact rescaled degree at most one apiece. Enlarge nonnegative right-side sums before reversing. An exceptional start has total incoming count equal to total outgoing count since the start is fixed across each whole ordered-pair graph. Restoring those terms costs $O(nd^{-1/3}L^4/t)=O(B/t^2)$. The square-root error is bounded by $\sqrt{SE/t^3}\le S/(2t)+E/(2t^2)$.

On the half-line $x\le y=a-x$ the mixed region $x\le1\le y$ gives $2\Phi=y\sqrt x-1$. For $a\le7/5$ the gap above the proposed minorant there is nonnegative by $(\sqrt y-1)(1+\sqrt y-x)\ge0$ after doubling. For larger $a$ the rising curve meets the horizontal line first at the smaller positive root of $z^3-az+c=0$, with $x=z^2$. The root switches at $3/2$ and $3$, and $c$ switches formula at $2$. The derivative at the first meeting is nonnegative. The curve stays at or above the constant from the first meeting to the transition at $x=a-1$ or $x=1$. The remaining central section is nondecreasing to the midpoint or constant. This proves concavity of the reflected minorant and the required pointwise order.

I integrated the two formulas independently. At $a=7/5$, replacing its square root by $7/6$ leaves a positive margin $12649/359550$. On the three finite pieces I substituted the parametrizations in the integrated expression directly and used exact rational Sturm root counts instead of the proposed coefficient shifts. The resulting numerators of degrees $5,9,5$ are positive at their left endpoints and have zero roots on the three stated closed intervals. At $a=3+u$ I obtained $3u^2/34+173u/2397+179/7990$. Hence the integral bound holds with $\beta=7/17$ and $\rho=100/47$.

## Partial tournaments, summation and error directions

Reversing an edge from indegree $u$ to indegree $v\le u$ spreads the scores to $u+1,v-1$. Strict concavity decreases the sum. Strict approximation by subtraction of a positive multiple of the square gives the weak result. At $1/2\le a=m/t\le100$ the mesh uses $(m-1)/t$ and the total variation error is uniformly bounded. Replacing the resulting linear expression by $\beta m(a-\rho)$ costs $O(1+a)=O(a^2)$ there. Completion raises the symmetric sum by at most $f/t+a^{3/2}\sqrt f\le\beta f+a^3/(2\beta)$ for sufficiently large $t$. This is uniform on the bounded range. For $a<1/2$, the direct lower bound $-ma/2$ suffices. For $a>100$ the small-score count follows from $\binom h2-f\le ht$. The additional $a\sqrt{2f}$ cost is at most $\beta f/2+a^2/\beta$, and $f/t\le\beta f/2$. This avoids summing a cubic error over unbounded $a$.

Multiplication of the local estimate by $t/(2\beta)$ costs $tf/2$ and $O(m^2/t)$. Since $\sum m^2=2(E+F)+S=O(B)$, the resulting global inequality is
$$
 E\le(\rho t/2+O(1))S+tC_1+O(B/t).
$$
The term $tJ=O(B/t^2)$ fits. Substitution in the excess estimate gives multiplier $3\rho t/8+O(1)$ on $\Delta$. Writing that positive upper multiplier as $A$ and solving for the excess gives
$$
 2\mathcal L\le\frac{3A}{2(1+A)}B+O(B/t^2)
 =\left(\frac32-\frac4{\rho t}\right)B+O(B/t^2).
$$
Here division by $1+A$ reduces the $O(B/t)$ error by one power of $t$, and $nd^3=O(B/t^3)$. Thus $4/\rho=47/25$. In the walk estimate $N\ge n$ can be used on the combined correction since its leading coefficient is $11/2>0$. Expanding the fifth power at $D=(n/2)^{1/5}$ gives the mean-degree correction $11/10-(47/125)D^{-1/3}+O(D^{-2/3})$. Multiplication by $n/2$ gives the claimed negative term and remainder $O(n^{13/15})$. The short-cycle deletion cost $O(n^{4/5})$ fits. The degree-peeling threshold is paid by the leading term, and the remaining explicit correction increases on nonnegative integers.

## Common-center theorem

The labels $y,c,a$ determine the four-edge arc $y,p,c,b,a$ by uniqueness of each two-edge segment. Two complements using $ax$ and differing at $y$ force every complement to use $ax$. This precludes a different color. A reverse edge would require two complements differing at $a$, also impossible. Each ordered heavy branch therefore contributes a distinct directed edge with a unique color.

The embedding of $j\to k$ uses the clean half $(z_k,y_k,p_k,c,p_j,y_j)$, hence gives $y_j\to y_k$ of color $z_k$. Two predecessors of a given head form a transitive triangle exactly when adjacent. Each missing edge destroys at most $m_{cv}-2$ possible such triangles. For the injection into the left side, fixed $c,a,x$ determine $b$ by girth. Each terminal label determines its full branch at $(x,a,b,c)$ by the unique two-edge suffix. Two different sinks reusing the same two terminal labels in this color class would yield two common neighbors at the reversed prefix. This is excluded by the quadrilateral argument. The stated two-sided bound on the transitive triangle count follows.

## Independent computations

The complete author checker reproduced the recorded output byte for byte. I also ran separate tests.

* I enumerated all 25,435 quadrilateral-free five-by-five binary matrices up to row permutation. At $t=3/2,9/4,13/4$ I grouped by the sorted positive parts of $i-1$, retained the least right-side price, and used rearrangement to test the maximum over permutations of the outgoing list. All 188,874 comparisons passed with outward integer square-root bounds. This checks the stronger inequality obtained by subtracting one clipped weight per row and discarding negative summands.
* At scales $5/4,7/3,5/2,7/2,4,9,10,15$, all 228,599 nondecreasing score lists through order 14 satisfying the total and prefix conditions passed 1,828,792 comparisons. I used rational square-root bounds and squarefree radical coefficients for exact cancellation, finding 2,895 equalities. I also checked that coincident interval keys in the author's smaller score tables always have equal symbolic values.
* I reconstructed all 729 instances with four initial branches and the 27 analogous instances with three. To check admissibility independently I compressed maximal chains of degree-two vertices and enumerated subsets of the resulting edges. Any internal vertex of a selected chain forces the full chain in a minimum-degree-two subgraph. No instance had a forbidden fifteen-vertex selection. I then enumerated five-edge paths, reconstructed ordered-pair orientations and checked the uniqueness, reversal and injection properties. The four-branch cases gave 23,328 directed common-center edges, 1,944 pairs of predecessors and 1,296 transitive triangles. The three-branch cases gave 486, 18 and 12 respectively. Missing adjacencies really occur.

These tests support the mathematical argument. They do not provide formal verification, establish priority or improve the linear coefficient.
