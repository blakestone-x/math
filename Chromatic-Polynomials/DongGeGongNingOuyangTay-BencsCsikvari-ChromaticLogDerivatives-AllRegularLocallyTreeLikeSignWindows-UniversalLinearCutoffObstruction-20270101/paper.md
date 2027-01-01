# Every derivative order has a macroscopic sign-reversal window on locally tree-like regular graphs

## 1. Source and scoped theorem

For a nonempty finite simple graph \(G\) of order \(n\), write \(P(G,x)\) for its chromatic polynomial, and
\[
 L_G(x)=\log[(-1)^nP(G,x)]\quad(x<0).
\]
Whitney's broken-circuit theorem makes this function real and smooth. Dong, Ge, Gong, Ning, Ouyang and Tay [1, actual arXiv PDF p.17, Conjecture 2] asked whether \(L_G^{(k)}(x)<0\) for every integer \(k\ge2\) and negative real \(x\). Their Conjecture 3 asks for a stronger upper comparison to the complete graph. Ning and Yang [2, v2 Theorem 1.5] show the derivative inequality in the region \(x\le-3.01k\Delta(G)\). Zhang and Dong [3, v2 Corollary 6] disprove it at order two for all sufficiently high-girth \(d\)-regular graphs, each fixed \(d\ge4\), using Bencs–Csikvári's exact thermodynamic Tutte limit [4]. In addition, our own prior manuscript [5] already disproves the original assertion separately at every order \(k\ge2\), with degree-three equal-arm theta graphs. There is no first counterexample or first sharp degree-threshold claim here.

The distinction is a **macroscopic interval-wise sign reversal on every locally tree-like regular sequence**, in particular all sufficiently high-girth cubic regular graphs, an exact formula for the free-energy sign regions at every derivative order, and a necessary universal linear cutoff constant.

**Theorem 1.** Fix integers \(d\ge3,\ k\ge2\), and let
\[
 a_d=d-2,\qquad
 b_{d,k}=\frac{1}{(d/(d-2))^{1/k}-1}.                                    \tag{1}
\]
Then \(b_{d,k}>a_d\). Let \(G_i\) be any sequence of finite simple \(d\)-regular graphs, of orders \(n_i\to\infty\), in which the number of cycles of length at most \(R\) is \(o(n_i)\) for each fixed \(R\).

For every fixed interval \((u,v)\) with \(a_d<u<v<b_{d,k}\), there is a constant \(c=c(d,k,u,v)>0\) such that for every sufficiently large \(i\), some \(t\in(u,v)\) satisfies
\[
 L_{G_i}^{(k)}(-t)\ge c n_i.                                               \tag{2}
\]
If \(k\) is even, the same holds for every \(0<u<v<a_d\). These statements also hold uniformly over all \(d\)-regular graphs of sufficiently large girth (with a bound depending on \(d,k,u,v\)). The conclusions for a fixed finite list of derivative orders and intervals hold simultaneously for all sufficiently large indices, although the points may differ.

For comparison, on every nonempty graph of maximum degree at most two, \(L_G^{(k)}(x)<0\) for all \(x<0\) and integers \(k\ge1\). Thus even the regular large-girth class reaches the sharp degree-three boundary of the earlier theta counterexamples.

Define the farthest sign violation under a degree bound by
\[
 M_{d,k}=\sup\{t>0:\ \exists G\ \text{finite simple nonempty},\
            \Delta(G)\le d,\ L_G^{(k)}(-t)>0\}.
\]
Then
\[
 b_{d,k}\le M_{d,k}\le 3.01 kd,\qquad
 \lim_{d\to\infty}\ \inf_{k\ge2}\frac{b_{d,k}}{kd}
 =\lim_{d\to\infty}\ \sup_{k\ge2}\frac{b_{d,k}}{kd}=\tfrac12.             \tag{3}
\]
In particular any universal sufficient constant \(C\) in the region \(t\ge Ck\Delta(G)\) must satisfy \(C\ge1/2\). This proves necessity of the scale \(k\Delta\), not an exact optimal coefficient for arbitrary graphs.

## 2. The exact high-girth limit and weak derivative transfer

Set \(Q_G(t)=(-1)^nP(G,-t)\) and \(F_G(t)=\log Q_G(t)\) for \(t>0\). Then
\[
 L_G^{(k)}(-t)=(-1)^kF_G^{(k)}(t).                                       \tag{4}
\]
Let \(c_i\) count the connected components of \(G_i\). We have \(c_i/n_i\to0\): each component of size at most \(R\) contains at least one cycle of length at most \(R\), since \(d\ge3\), and hence the number of such components is \(o(n_i)\). Larger components number at most \(n_i/(R+1)\). Let \(i\to\infty\) and then \(R\to\infty\).

The standard Tutte–chromatic identity is
\[
 Q_G(t)=t^{c(G)}T_G(1+t,0).                                              \tag{5}
\]
Bencs–Csikvári [4, Theorem 1.3, exact arXiv PDF p.2] establish for \(z\ge1,\ 0\le y\le1\) and precisely the fixed-cycle-density hypothesis above that
\[
 T_{G_i}(z,y)^{1/n_i}\longrightarrow
 \begin{cases}
 (d-1)\left(\dfrac{(d-1)^2}{(d-1)^2-z}\right)^{d/2-1}, &z\le d-1,\\
 z\left(1+\dfrac1{z-1}\right)^{d/2-1}, &z>d-1 .
 \end{cases}                                                            \tag{6}
\]
Their theorem includes both the growing-girth case and the weaker cycle-density case, and applies to \(d\ge2\) (our use has \(d\ge3\)). This formula is the essential imported result, not a new proof.

Write \(r=d-1\), \(h=(d-2)/2>0\). Taking logarithms in (5),(6) yields for every \(t>0\)
\[
 \frac{F_{G_i}(t)}{n_i}\longrightarrow f_d(t)=
 \begin{cases}
 \log r+h\log(r^2)-h\log(r^2-1-t),&0<t\le a_d,\\
 (h+1)\log(t+1)-h\log t,&t>a_d .
 \end{cases}                                                           \tag{7}
\]
The convergence is locally uniform, with no assumption on complex zeros. Indeed by Whitney's theorem the polynomial \(Q_G(t)=\sum_{j=1}^n A_j(G)t^j\) has nonnegative power coefficients and positive leading coefficient. Thus \(tF_G'(t)\) is a mean of \(j\) with probabilities proportional to \(A_j(G)t^j\), which gives
\[
 0<F_G'(t)/n\le 1/t.
\]
This supplies a common Lipschitz bound on every compact interval inside \((0,\infty)\); pointwise convergence and a finite mesh imply locally uniform convergence. In particular the continuous limit (7) need not be differentiated pointwise through this convergence.

For each smooth test function \(\phi\) of compact support inside \((0,\infty)\), integrating by parts \(k\) times gives exactly
\[
 \frac1{n_i}\int L_{G_i}^{(k)}(-t)\phi(t)\,dt
 =\frac1{n_i}\int F_{G_i}(t)\phi^{(k)}(t)\,dt
 \longrightarrow\int f_d(t)\phi^{(k)}(t)\,dt .                           \tag{8}
\]
On support wholly inside either smooth branch of (7) this last integral equals \(\int(-1)^k f_d^{(k)}(t)\phi(t)\,dt\). This is a weak derivative transfer, not an assertion of pointwise higher-derivative convergence.

## 3. Exact sign regions and linear-scale violations

On the left branch \(0<t<a_d\),
\[
 (-1)^k f_d^{(k)}(t)=
             \frac{(-1)^k h(k-1)!}{(r^2-1-t)^k},                         \tag{9}
\]
so the sign is strictly positive for even \(k\) and strictly negative for odd \(k\).

On the right branch \(t>a_d\),
\[
 (-1)^k f_d^{(k)}(t)
       =(k-1)!\left[\frac{h}{t^k}-\frac{h+1}{(t+1)^k}\right].             \tag{10}
\]
It is strictly positive if and only if \((1+1/t)^k>(h+1)/h=d/(d-2)\), equivalently \(t<b_{d,k}\), zero at \(b_{d,k}\), and negative beyond. This formula is independent of the parity of \(k\). The positive interval is nonempty: for \(k\ge2\),
\[
 \left(1+\frac1{d-2}\right)^k\ge
 \left(\frac{d-1}{d-2}\right)^2
 =\frac d{d-2}+\frac1{(d-2)^2}>\frac d{d-2}.
\]

Choose a nonnegative smooth function \(\phi\), supported compactly inside any interval \((u,v)\) in the asserted positive regions, with integral one. By (9) or (10), the limiting integral in (8) is \(2c>0\) for some \(c>0\) depending only on this fixed choice. Eventually the left integral in (8), before division by \(n_i\), is at least \(c n_i\). It is a nonnegative weighted average supported in \((u,v)\), so at some \(t\in(u,v)\) we have (2). Finite simultaneous assertions follow by taking the maximum of the separate eventual indices.

If no finite girth threshold sufficed, take a \(d\)-regular graph violating (2) at each successively larger girth \(i\). Such a sequence has order at least \(i\), since it contains a cycle, and vanishing normalized fixed-cycle counts. This contradicts the conclusion just proved. Thus the threshold is uniform over the whole sufficiently high-girth regular class. Finite connected regular graphs of arbitrarily large girth exist for every \(d\ge3\) by Erdős–Sachs (as used in [3, §1]); a connected component of a finite regular graph retains both degree and the required girth.

For completeness, because a nonempty graph of maximum degree two is a disjoint union of paths (including isolated vertices) and cycles, the complementary strict sign follows from elementary formulas. For a path on \(m\ge1\) vertices \(Q(t)=t(t+1)^{m-1}\), so the expression (4) equals \(-(k-1)![t^{-k}+(m-1)(t+1)^{-k}]<0\). For a cycle on \(m\ge3\) vertices the exact polynomial gives
\[
 Q(t)=(t+1)^m-(t+1),\quad
 F(t)=m\log(t+1)-\sum_{j=1}^\infty (t+1)^{-(m-1)j}/j .
\]
The series and its first \(k\) termwise derivatives converge uniformly on compact subsets of \(t>0\), because differentiation introduces at most polynomial growth in \(j\) times a common strictly decreasing geometric factor. For every \(a>0\) we have
\[
 (-1)^k\frac{d^k}{dt^k}(t+1)^{-a}
       =a(a+1)\cdots(a+k-1)(t+1)^{-a-k}>0.
\]
Thus every term in the negative series contributes strictly negatively to (4), as does the logarithm term. The chromatic polynomial multiplies over components, so the log and its derivatives add, proving strict negativity. The empty graph is excluded since its log is identically zero.

The higher-order upper comparison with the complete graph in [1, Conjecture 3] fails at every point supplied by (2): \(Q_{K_n}(t)=\prod_{j=0}^{n-1}(t+j)\) and \(L_{K_n}^{(k)}(-t)=-(k-1)!\sum_{j=0}^{n-1}(t+j)^{-k}<0\). Prior [5] already had such counterexamples; our conclusion strengthens the family and scale, not priority. We do not address the separate lower inequality involving a proper chordal spanning subgraph.

## 4. Necessary universal cutoff scale

For each fixed \(d,k\), intervals just below \(b_{d,k}\) contain sign violations in suitable regular graphs, so \(M_{d,k}\ge b_{d,k}\). The upper bound \(M_{d,k}\le3.01kd\) is the cited theorem [2]. For fixed \(d\), as \(k\to\infty\), the elementary expansion \(1/(e^y-1)=1/y-1/2+O(y)\) gives
\[
 b_{d,k}=\frac{k}{\log(d/(d-2))}-\frac12+O_d(k^{-1}).                     \tag{11}
\]
For the uniform conclusion in (3), put \(\ell_d=\log(d/(d-2))\sim2/d\) and \(y=\ell_d/k\). Then
\[
 \frac{b_{d,k}}{kd}=\frac{1}{d\ell_d}\frac{y}{e^y-1}\longrightarrow\tfrac12
\]
uniformly over \(k\ge2\), since \(y\to0\) uniformly. Thus a proposed universal sufficient \(C<1/2\) fails: fix \(k=2\), then choose a sufficiently large fixed \(d\) so \(b_{d,2}>2Cd\), choose a compact interval inside \((a_d,b_{d,2})\) above \(2Cd\), and then let its required girth grow. No growing-parameter uniform extension of [4] is needed. For fixed degree \(d\), (11) also gives a necessary scale linear in \(k\), by applying the theorem separately for each order; the witnessing graph and girth may depend on the order. In this way the sufficient scale \(k\Delta\) of Ning–Yang is optimal up to a universal numerical factor.

## References

[1] F. Dong, J. Ge, H. Gong, B. Ning, Z. Ouyang and E. G. Tay, *Proving a conjecture on chromatic polynomials by counting the number of acyclic orientations*, J. Graph Theory 96 (2021), 343–360, https://doi.org/10.1002/jgt.22617; actual arXiv PDF https://arxiv.org/pdf/1803.08658, p.17, Conjectures 2 and 3.

[2] B. Ning and Y. Yang, *On derivatives and higher-order derivatives of chromatic polynomials*, arXiv:2604.13221v2, https://arxiv.org/html/2604.13221v2, April 20, 2026, Theorem 1.5: sufficient \(3.01k\Delta\) region, improved from Yang's earlier \(6.66k\Delta\).

[3] M. Zhang and F. Dong, *Non-log-concave tau-polynomials of regular graphs*, arXiv:2611.11056v2, https://arxiv.org/html/2611.11056v2, November 11, 2026, Theorem 3 and Corollary 6: already disprove the unrestricted derivative conjecture at order two for every sufficiently high-girth regular graph of each fixed degree \(d\ge4\), via the exact high-girth formula.

[4] F. Bencs and P. Csikvári, *Evaluations of Tutte polynomials of regular graphs*, J. Combin. Theory Ser. B 157 (2022), 500–523, https://doi.org/10.1016/j.jctb.2022.08.003; actual arXiv PDF https://arxiv.org/pdf/2105.06798, Theorem 1.3 p.2.

[5] Own earlier work, [Chromatic log-derivative conjectures: every order](https://github.com/blakestone-x/math/tree/eb5c31656669bfc3b37b270164eb635f4e40481a/Chromatic-Polynomials/Chromatic-Log-Derivative-Conjectures-Every-Order-2316), which proves every fixed \(k\ge2\) has degree-three theta-graph counterexamples, including arbitrary girth and fixed-order limits. This exact conceptual antecedent is credited without a first sharp degree-threshold claim.

**Scope.** The present conclusion is about every locally tree-like regular sequence, robust interval-wise linear positive derivative witnesses with exact free-energy sign regions, and the necessary universal cutoff scale and coefficient \(1/2\). The thermodynamic limit and the earlier counterexamples are essential antecedents. No first derivative disproof, no first degree-three existence result, no tau-polynomial result, no pointwise convergence of derivatives, and no sharp universal numerical coefficient for arbitrary graphs are claimed.

**Independent audit and source reconciliation.** Two independent cold reviews reconstructed the derivative distribution test, parity, exact cutoff branches, and maximum-degree-two comparison without gaps. The prior-art review checked the complete earlier own section [5], recent primary sources [2–4], and WRS (14,045 records) / AIRR (5,265 records) title/semantic aliases. The earlier own paper already establishes cubic high-girth counterexamples of every fixed derivative order; Zhang–Dong already establishes the regular degree-at-least-four order-two case. The incremental claims here are the universal locally tree-like regular-sequence assertion at every order, interval-wise linear witnesses, and rigorous necessary cutoff coefficient (1/2), not a rediscovery of those prior results.
