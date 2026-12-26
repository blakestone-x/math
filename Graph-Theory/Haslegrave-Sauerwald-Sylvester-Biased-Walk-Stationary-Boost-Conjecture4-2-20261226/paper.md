# Stationary boosting for biased random walks: all-graph conjecture and sharp exponent/phase diagram

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 631be19d591749c5b668bd866bbb9ab6ddea22bec9009ea427c90da8a7d62dd3. Priority remains provisional; no external peer review or complete Lean verification claimed. We give a constructive stationary reversible policy proving the amended Azar–Broder–Karlin–Linial–Phillips conjecture (Haslegrave–Sauerwald–Sylvester Conjecture 4.2). In fact, for every fixed bias parameter, we identify the optimal uniform power exponent over all finite connected simple undirected graphs. There is a stronger logarithmic/positive-constant phase at bias \(1/2\) and above. Layered simple graphs prove sharpness including that boundary. No complete formal verification or external acceptance claim.

## 1. Primary question and prior

John Haslegrave, Thomas Sauerwald and John Sylvester, *Time Dependent Biased Random Walks*, ACM Transactions on Algorithms 18 (2022), 10.1145/3498848, arXiv:2006.02475v2, https://arxiv.org/pdf/2006.02475, §4.1, Conjecture 4.2, asks whether in every graph a stationary probability \(p\) at any chosen vertex can be boosted to \(p^{1-\epsilon+\delta}\) with \(\delta\to0\) as \(p\to0\). The same formulation appears in §6. The original stronger bound without \(\delta\), Azar, Broder, Karlin, Linial and Phillips, *Biased random walks*, Combinatorica 16 (1996), Conjecture 1, https://www.cs.tau.ac.il/~azar/walk.pdf, is false on \(K_2\), already explicitly noted in the 2022 source. Theorem 4.3 of the 2022 paper gives the bound \(p^{1-\epsilon}/(16t_{\rm mix})\), and §4.2 gives a different, degree-sensitive power bound. These earlier results are credited.

At each step the walk follows a uniformly random incident edge with probability \(1-\epsilon\), and with probability \(\epsilon\) the controller may select the neighbor. A fixed strategy can be a stochastic matrix supported on the original edges; the source §4.2 Proposition 4.5 explicitly constructs such matrices to simulate edge-weighted walks. We also prove that a deterministic stationary neighbor-choice strategy can do at least as well for the single-vertex objective. The source's time-dependent event boosting (Theorem 3.1 and Lemma 3.5) is a distinct finite-horizon problem; its sharp scalar inequality in Remark 3.6 is not an upper bound on the stationary boosting considered here.

The use of reversible edge-weighted walks is also prior. In particular, the 2022 source Eq. (14) and Proposition 4.5 use weights exponentially decaying in graph distance. The later *Time-Biased Random Walks and Robustness of Expanders*, arXiv:2412.13109, https://arxiv.org/pdf/2412.13109, p.7 and Lemma 4.2, again use distance-decaying edge weights to boost stationary mass towards an unvisited set; their §5 Theorem 5.1 concerns upper bounds on finite-trajectory event boosting, not the uniform stationary conjecture. The direct primary comparison found neither the maximum-potential equation below nor the exact graph-uniform exponent or boundary phase. Direct targeted searches for the conjecture, authors, source ID, and current results found no matching resolution; repository commit search for Haslegrave returned no hits on current main e580c253770866b52268d06dc1fb9fb2a1b75636. This is a provisional negative screen, not proof of priority. The original Azar et al. paper includes a regular-tree calculation (§2); the tree-layer mechanism for a stationary lower example is therefore credited. The present simple-graph construction realizes every positive rational expansion ratio without loops or multiple edges, and matches an arbitrary-graph upper bound on the worst exponent.

Throughout, \(G=(V,E)\) is a finite connected simple undirected graph with at least two vertices, \(P\) its ordinary simple-walk matrix, and \(\pi\) its stationary distribution. We first work with any finite irreducible reversible Markov chain \(P\) in which the controller may choose an arbitrary state in the support of the current row; the graph statement follows. The graph may be bipartite: stationarity, not convergence from every start, is the objective. Fix a target \(o\), and let \(p=\pi(o)>0\). Let \(q_*(G,o,\epsilon)\) denote the maximum stationary mass at \(o\) over stationary controller policies. We use natural logarithms.

## 2. Main results

For \(0<\epsilon<1\), put

\[
\theta=\frac{\epsilon}{1-\epsilon},\qquad
C_\epsilon=(1-\epsilon)[1-(1-\epsilon)^{1/\epsilon}]^\epsilon>0.
\]

Then, uniformly all finite connected undirected graphs and target vertices,

\[
q_*\ge C_\epsilon p^{1-\epsilon}.
\tag{1}
\]

In fact, for a fixed \(\epsilon\) this gives the source's Conjecture 4.2 with \(\delta=\log C_\epsilon/\log p\to0\). The constant is bounded away from zero when \(\epsilon\) stays in any compact subinterval of \([0,1)\), including as \(\epsilon\downarrow0\). If \(\epsilon\to1\), the stronger positive-constant bound below applies instead. Thus even the interpretation where \(\epsilon\) varies with the graph can use a single positive numerical constant: for \(\epsilon\le3/4\) use (1), and for \(\epsilon>3/4\) use the bound greater than \(1/3\) in (4) below. For \(\epsilon=0\) there is no bias and \(q_*=p\); for \(\epsilon=1\) a controller can bounce on any edge incident to the target to get mass \(1/2\) on that cycle. The latter endpoint need not have an irreducible controlled chain so is not included in the irreducible uniqueness statements.

A sharper result for fixed \(0<\epsilon<1/2\) is

\[
r_*=\sup_{0<a<1/2}\frac{\log((1-a)/a)}
 {\log((a+\theta)/a)},\qquad
\alpha_*(\epsilon)=1-\frac1{r_*}.
\tag{2}
\]

Here \(1<r_*<1/\epsilon\), and the supremum is attained at an interior \(a\). For every \(r>r_*\) there is \(c_{\epsilon,r}>0\), independent of the graph, such that

\[
q_*\ge c_{\epsilon,r}p^{1-1/r}.
\tag{3}
\]

The exponent \(\alpha_*\) is sharp in this precise worst-case sense:

\[
\limsup_{p(G,o)\to0}\frac{\log q_*(G,o,\epsilon)}{\log p(G,o)}
=\alpha_*(\epsilon).
\tag{S}
\]

The limsup is over all finite connected simple undirected graphs and targets, meaning the infimum over positive thresholds \(p_0\) of the supremum over \(0<p\le p_0\). We do not claim that (3) holds with its constant at the endpoint \(r=r_*\).

For \(1/2<\epsilon<1\), a stronger uniform result is

\[
q_*\ge\frac{2\epsilon-1}{2\epsilon}.
\tag{4}
\]

This is the best possible graph-uniform asymptotic constant as \(p\to0\), namely the liminf over all such graphs and targets equals the right side.

At the boundary \(\epsilon=1/2\), there is a universal \(c>0\) such that for sufficiently small \(p\),

\[
q_*\ge c\frac{\log\log(1/p)}{\log(1/p)}.
\tag{5}
\]

Explicit connected simple graphs below have \(p\to0\) and \(q_*\le C\log\log(1/p)/\log(1/p)\). Thus the vanishing order at the boundary is sharp. These phase statements concern the best stationary occupation of one vertex, not cover time, mixing time, or hitting from an arbitrary starting state.

## 3. Maximum potential and reversible stationary policy

Define \(h_o=1\) and solve, for \(x\ne o\),

\[
h_x=(1-\epsilon)\sum_yP_{xy}\max(h_x,h_y).
\tag{6}
\]

This has a unique solution in \([0,1]^V\) with the prescribed root. Indeed the right-hand side (with root fixed to 1) is a contraction in sup norm of constant \(1-\epsilon<1\), since the maximum of two arguments is 1-Lipschitz in their joint sup norm. It maps the cube into itself. Starting with \(h=1_o\), iteration converges, is nondecreasing by monotonicity, and along any positive-probability path to the root yields positive values at each site after finitely many iterations. Hence every \(h_x>0\). For \(x\ne o\) we have \(h_x\le1-\epsilon<1\).

Use the original reversible edge-flow \(c_{xy}=\pi_xP_{xy}=\pi_yP_{yx}\) and define symmetric conductances

\[
w_{xy}=c_{xy}\max(h_x,h_y).
\tag{7}
\]

This includes diagonal entries for a general reversible Markov chain, though the graph examples are simple with no loops. At the root its row sum equals \(\pi_o=p\). At every nonroot its row sum, by (6), equals \(\pi_x h_x/(1-\epsilon)\). The induced reversible chain \(P'\) has transition probabilities

\[
P'_{xy}=
\begin{cases}
P_{oy},&x=o,\\
(1-\epsilon)P_{xy}\max(h_x,h_y)/h_x,&x\ne o.
\end{cases}
\]

Every row sums to one, and \(P'_{xy}\ge(1-\epsilon)P_{xy}\). Therefore \(P'=(1-\epsilon)P+\epsilon B\), with stochastic \(B\) supported on original transitions. This is an admissible stationary controller, choosing from the distribution \(B\) when offered control. Its stationary root mass is exactly

\[
q_h=\frac{p}{p+(1-\epsilon)^{-1}\sum_{x\ne o}\pi_x h_x}.
\tag{8}
\]

The chain is irreducible, since the original irreducible transitions all have positive lower bounds. No mixing-time estimate has entered the construction. It remains to bound an \(L^1(\pi)\) norm of \(h\).

## 4. Power inequality and Conjecture 4.2

Write \(a_x=\sum_{y:h_y>h_x}P_{xy}\), and \(b_x=\sum_{y:h_y<h_x}P_{xy}\). These obey \(a_x+b_x\le1\). Since \(h_x>0\), (6) implies, at every nonroot,

\[
(a_x+\theta)h_x=\sum_{y:h_y>h_x}P_{xy}h_y.
\tag{9}
\]

In particular \(a_x>0\). For every \(r\ge1\), conditional Jensen's inequality on the larger-potential neighbors yields

\[
h_x^r\le\frac{a_x^{r-1}}{(a_x+\theta)^r}
             \sum_{y:h_y>h_x}P_{xy}h_y^r.
\tag{10}
\]

Put \(r=1/\epsilon>1\). The scalar function \(a^{1-\epsilon}/(a+\theta)\) is increasing on \((0,1]\): its logarithmic derivative has the sign of \((1-\epsilon)\theta-\epsilon a=\epsilon(1-a)\). Its maximum is \(1/(1+\theta)=1-\epsilon\). Consequently the coefficient in (10) is at most \(c=(1-\epsilon)^{1/\epsilon}<1\). Summing (10) over nonroot with weights \(\pi_x\) and exchanging the endpoints by reversibility,

\[
\sum_{x\ne o}\pi_x h_x^r
\le c\sum_y\pi_y h_y^r b_y
\le c\sum_y\pi_y h_y^r.
\]

Every strict-lower-potential neighbor of any \(y\) is nonroot, because the root has maximum potential 1. Thus the first inequality in fact sums every strict-lower neighbor exactly. We obtain

\[
\sum_y\pi_y h_y^r\le \frac{p}{1-c},
\quad
\sum_y\pi_y h_y\le\left(\frac p{1-c}\right)^\epsilon.
\tag{11}
\]

The second inequality is Hölder/Jensen on the probability measure \(\pi\). In (8), its denominator is no greater than \((1-\epsilon)^{-1}\sum_y\pi_y h_y\). Inserting (11) proves (1), constructively and with the finite constant displayed.

The source asks only for the asymptotic exponent \(1-\epsilon+o(1)\). The proof gives an explicit graph-independent factor and no assumption on degrees, relaxation, mixing, volume growth, diameter, or periodicity. The stronger phase for large \(\epsilon\) also supplies a uniform positive multiplicative factor when parameters vary, as asserted in §2. For the limit of \(C_\epsilon\) at zero, note \((1-\epsilon)^{1/\epsilon}\to e^{-1}\) and \((1-e^{-1}+o(1))^\epsilon\to1\).

## 5. Optimal graph-uniform exponent via up/down flux

The preceding bound discards the restriction \(b_x\le1-a_x\), which is decisive for sharpness. Instead multiply (10) by \(\pi_x(a_x+\theta)^r/a_x^{r-1}\) and sum over nonroot. Reversibility gives exactly

\[
\sum_{x\ne o}\pi_x h_x^r\frac{(a_x+\theta)^r}{a_x^{r-1}}
\le\sum_y\pi_y h_y^r b_y
\le p+\sum_{x\ne o}\pi_x h_x^r(1-a_x).
\]

Define

\[
D_r(a)=\frac{(a+\theta)^r}{a^{r-1}}-(1-a),\qquad 0<a\le1.
\]

We have the stronger exact bound

\[
\sum_{x\ne o}\pi_x h_x^rD_r(a_x)\le p.
\tag{12}
\]

For \(r>1\), \(D_r(a)\to+\infty\) as \(a\downarrow0\), and it is continuous on \((0,1]\). At \(a\ge1/2\) it is strictly positive because \((a+\theta)^r/a^{r-1}>a\ge1-a\). For \(0<a<1/2\), its positivity is equivalent to

\[
r>\frac{\log((1-a)/a)}{\log((a+\theta)/a)}.
\]

Hence for \(r>r_*\) the minimum \(d_{\epsilon,r}=\inf_{0<a\le1}D_r(a)\) is strictly positive. From (12),

\[
\sum_x\pi_x h_x^r\le p(1+1/d_{\epsilon,r}),
\]

and (8) and Hölder yield (3) with

\[
c_{\epsilon,r}=(1-\epsilon)(1+1/d_{\epsilon,r})^{-1/r}.
\]

The ratio inside the supremum in (2) tends to 1 at \(a\downarrow0\) and to 0 at \(a\uparrow1/2\). If \(\theta<1\), take \(a<(1-\theta)/2\); then \(1-a>a+\theta\) and the ratio is greater than 1. Therefore \(r_*>1\), is finite, and is attained in the interior. Also \(r_*<1/\epsilon\): the scalar inequality from §4 implies \(D_{1/\epsilon}(a)>0\) uniformly, and since the ratio attains its maximum in the interior it is strictly smaller than \(1/\epsilon\). This proves that the worst stationary exponent \(1-1/r_*\) is strictly smaller than the old conjectural exponent \(1-\epsilon\) for each fixed \(0<\epsilon<1/2\).

For any \(r>r_*\), dividing (3) by the negative \(\log p\) in logarithms gives the upper bound on the limsup in (S). Let \(r\downarrow r_*\). The matching lower bound is established using only simple graphs in §7.

## 6. Boundary and positive-bias phase

When \(\theta>1\) (equivalently \(\epsilon>1/2\)), take \(r=1\) directly in (12). Then \(D_1(a)=2a+\theta-1\ge\theta-1\), and

\[
\sum_{x\ne o}\pi_xh_x\le\frac p{\theta-1}.
\]

Equation (8) gives

\[
q_h\ge\frac1{1+1/((1-\epsilon)(\theta-1))}
=\frac{2\epsilon-1}{2\epsilon}.
\]

This remains strictly below \(1/2\), consistent with no self-loops. Sharpness is proved below.

At \(\theta=1\) take \(r=1+\delta\), with \(0<\delta\le1\). The inequality \(e^z\ge1+z\) yields

\[
\begin{aligned}
D_{1+\delta}(a)
&=(1+a)\exp\{\delta\log((1+a)/a)\}-(1-a)\\
&\ge 2a+\delta\log(1/a).
\end{aligned}
\]

The latter function has minimum at \(a=\delta/2\) on \((0,1]\), with value \(d_\delta=\delta(1+\log(2/\delta))\). Thus \(q_h\ge (1/2)(1+1/d_\delta)^{-1/(1+\delta)}p^{\delta/(1+\delta)}\). For \(p\) sufficiently small choose \(\delta=1/\log(1/p)\). Then \(d_\delta\le1\), \(p^{\delta/(1+\delta)}\ge e^{-1}\), and \((1+1/d_\delta)^{-1/(1+\delta)}\ge d_\delta/2\). This proves (5), for example with \(c=1/(4e)\) once \(\log(1/p)\) is sufficiently large. The lower bound is not asserted to have the best leading constant.

## 7. Matching simple-graph examples

Let integers \(A>B\ge1\), \(L\ge1\), \(R=A/B>1\). Take a singleton root \(o\) and \(L+1\) pairwise disjoint levels \(V_0,\ldots,V_L\) with

\[
|V_i|=A^iB^{L-i}.
\]

Connect the root to every vertex of \(V_0\). For each \(i<L\), independently partition \(V_i\) into blocks of size \(B\) and \(V_{i+1}\) into blocks of size \(A\), match blocks bijectively, and join every matched block by a complete bipartite simple graph \(K_{B,A}\). This is possible because \(|V_i|/B=|V_{i+1}|/A\) is an integer. No additional edges are used. Every vertex has a path to the root by repeatedly taking a previous-level neighbor; the graph is connected and has no loops or multiple edges. Edges between distinct level pairs cannot coincide. The intermediate levels have total degree \(A+B\) per vertex, level 0 has degree \(A+1\), and the last level has degree \(B\). The root's degree is \(|V_0|\). For the ordinary SRW,

\[
p=\frac{|V_0|}{2(|V_0|+A\sum_{i=0}^{L-1}|V_i|)}
=\frac1{2(1+A\sum_{i=0}^{L-1}R^i)}.
\tag{13}
\]

For fixed \(A,B\), this is \(\asymp_{A,B}R^{-L}\) as \(L\to\infty\).

Under any admissible stationary policy, at a vertex of an intermediate level the inward step probability is at most

\[
d=\epsilon+(1-\epsilon)\frac{B}{A+B},
\]

and the outward step probability is at least \(u=(1-\epsilon)A/(A+B)=1-d\). At level 0 the analogous maximum inward probability is \(d_0=\epsilon+(1-\epsilon)/(A+1)\) with minimum outward probability \(u_0=1-d_0\). At \(V_L\) all steps go inward and at the root all go outward. Choosing the preceding level whenever control is offered attains these bounds at every vertex, irrespective of the chosen specific preceding-level neighbor.

Let \(s_i\) denote the stationary aggregate mass of \(V_i\), and \(q\) the root mass. Across the cut separating the root and the first \(i+1\) levels from the rest, stationary outward flow equals inward flow. There are no jumps skipping a level. Thus stationarity implies

\[
s_0\ge q/d_0,\quad
s_1\ge (u_0/d)s_0\ (L\ge2),\quad
s_{i+1}\ge(u/d)s_i\ (1\le i<L-1),\quad
s_L\ge u\,s_{L-1}\ (L\ge2).
\]

For \(L=1\), the only level-to-level relation is \(s_1\ge u_0s_0\). All these inequalities are equalities for the all-inward policy, which is irreducible for \(\epsilon<1\). Summation of all masses proves that it is optimal jointly among randomized or deterministic stationary policies. For \(L\ge2\), define

\[
z=\frac{u}{d}=\frac{(1-\epsilon)A}{B+\epsilon A}
=\frac{1-a}{a+\theta},\qquad a=\frac B{A+B}.
\]

The exact optimum is

\[
q_*^{-1}=1+\frac1{d_0}
+\frac{u_0}{d_0d}\sum_{j=0}^{L-2}z^j
+\frac{u_0u}{d_0d}z^{L-2}.
\tag{14}
\]

This derivation does not assume the controlled vertex process is reversible or that the layer projection for an arbitrary policy is Markov; the stationary flow inequalities alone suffice. Equality comes from the fixed inward policy, whose layer projection does have the specified transition probabilities.

### 7.1 Sharp exponent below half

If \(0<\epsilon<1/2\), choose \(A/B\) large enough that \(z>1\), equivalent to \(a<(1-\theta)/2\). At fixed such \(A,B\), (14) gives \(q_*\asymp_{A,B,\epsilon} z^{-L}\), and (13) gives \(p\asymp_{A,B}R^{-L}\). Therefore

\[
\lim_{L\to\infty}\frac{\log q_*}{\log p}
=\frac{\log z}{\log R}
=1-\frac{\log((a+\theta)/a)}{\log((1-a)/a)}.
\tag{15}
\]

As \(A/B\) ranges through rationals larger than one, \(a=B/(A+B)\) is dense in \((0,1/2)\). Choose it arbitrarily close to the interior maximizing \(a\) for (2); there \(z>1\), and the ratio in (15) tends to \(\alpha_*\). Together with §5 this proves (S). Equivalently a diagonal sequence of finite simple graphs realizes the sharp logarithmic exponent. No uniform pure power bound with a strictly smaller exponent than \(\alpha_*\) is possible. The potential-inspired upper construction and the adversarial graph family thus match at the exponent level.

### 7.2 Sharp boundary order

At \(\epsilon=1/2\), choose \(B=1\), \(A=m\), \(L=m\), \(m\to\infty\). Then

\[
d=d_0=\frac{m+2}{2(m+1)},\quad
u=u_0=\frac{m}{2(m+1)},\quad
z=\frac m{m+2}.
\]

The sum in (14) is at least \((m-1)z^{m-2}\), with \(z^{m-2}\to e^{-2}>0\); its coefficient stays bounded away from zero. Consequently \(q_*=O(1/m)\). Equation (13) gives \(\log(1/p)=(m+O(1))\log m\); hence \(\log\log(1/p)/\log(1/p)\asymp1/m\). This matches (5) in order.

### 7.3 Sharp positive constant above half

Fix \(1/2<\epsilon<1\) and again \(B=1,A=m,L=m\). Now \(d=d_0\to\epsilon\), \(u=u_0\to1-\epsilon\), and \(z\to(1-\epsilon)/\epsilon<1\). The last term of (14) tends to zero and the finite geometric sum converges to \(1/(1-(1-\epsilon)/\epsilon)=\epsilon/(2\epsilon-1)\). Thus

\[
\begin{aligned}
q_*^{-1}
&\longrightarrow 1+\frac1\epsilon+
\frac{1-\epsilon}{\epsilon^2}\frac{\epsilon}{2\epsilon-1}\\
&=1+\frac1{2\epsilon-1},
\end{aligned}
\]

so \(q_*\to(2\epsilon-1)/(2\epsilon)\) while \(p\to0\) by (13). This proves sharpness of (4).

## 8. Deterministic stationary control and edge cases

For completeness, any stationary randomized policy constructed above admits a deterministic stationary neighbor-choice replacement with at least as large a target mass. Let \(K=(1-\epsilon)P+\epsilon B\) be the randomized transition kernel, \(0<\epsilon<1\). For every \(x\ne o\) define \(H(x)=E_x^K T_o\) for the first hitting time, and \(H(o)=0\). These are finite because the baseline matrix is irreducible and the finite \(K\) dominates \((1-\epsilon)P\). At each \(x\), including the root, choose a supported neighbor minimizing \(H(y)\). The resulting deterministic kernel \(L\) satisfies \(LH(x)\le KH(x)\). At nonroot, \(H(x)=1+KH(x)\ge1+LH(x)\). Stopping the nonnegative supermartingale \(H(X_{t\wedge T_o})+(t\wedge T_o)\) under \(L\), then using monotone convergence, proves \(E_x^L T_o\le H(x)\). At the root, the first return time under \(L\) has expectation

\[
E_o^L T_o^+\le1+LH(o)\le1+KH(o)=E_o^K T_o^+.
\]

Here \(LH(o)\) means \(\sum_y L_{oy}H(y)\), not the value \(H(o)\), and the same convention is used for \(K\). Kac's formula gives \(q_L(o)\ge q_K(o)\). This also follows from the source and Azar et al.'s optimal-hitting-time deterministic policy principle, but the direct proof is included to avoid ambiguity.

The trivial one-vertex chain has stationary probability 1 and does not affect the assertion as \(p\to0\); a simple graph with one vertex has no neighbor-step convention unless one adds holding, so our graph theorem explicitly assumes at least two vertices. Connected bipartite graphs have unique stationary distributions even if periodic. At \(\epsilon=1\), deterministic control toward a root edge followed by two-cycle bouncing gives limiting occupation \(1/2\) in the loopless graph convention, while \(0<\epsilon<1\) supplies the irreducible phase discussed above.

## 9. Audit checklist and scope

* Check contraction and positivity of (6); verify the row-sum identities and nonnegative residual stochastic controller in (7)–(8).
* Check conditional Jensen even when \(a_x\) is tiny, scalar maximization in §4, exact weighted exchange of upward/downward edges in (12), and strict positivity of \(D_r\) for \(r>r_*\).
* Verify the limiting ratio \(r_*<1/\epsilon\), and that the logarithmic direction of inequalities uses \(\log p<0\).
* Check every layer cardinality is integral, adjacency blocks are simple and connected to root, source mass (13), stationary flow inequalities, geometric sum (14), and the boundary sequences \(A=L=m\).
* Check deterministic replacement via hitting time finite and Kac, including the actual root first-return formula.
* Credit prior exact source Theorem 4.3, earlier Azar et al. tree calculation, source distance-weighted strategy, recent 2412.13109 Lemma 4.2 and time-dependent upper bounds. No claim about sharp finite-horizon trajectory boosting, arbitrary nonreversible base walks, or original unamended Conjecture 1 (known false). The exact exponent/phase here is for graph-uniform optimal stationary single-vertex mass.

Independent claim-only mathematical reconstruction, cold exact proof review and primary-source checks passed. Both receipts accompany this manuscript. Priority remains provisional.
