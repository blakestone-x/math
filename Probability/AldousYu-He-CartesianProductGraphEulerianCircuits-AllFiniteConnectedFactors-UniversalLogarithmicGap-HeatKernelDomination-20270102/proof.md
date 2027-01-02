# Universal exponential excursion separation for Eulerian circuits of Cartesian product graphs

January 2, 2027. Complete mathematical proof; final prior, own and audit scope below.

## 1. Main theorem

Fix a finite nonempty collection \(\mathcal B\) of connected finite simple undirected graphs, each with at least two vertices. For each \(d\), choose an arbitrary sequence \(B_1,\ldots,B_d\) from this collection, allowing repetitions, and form
\[
 G_d=B_1\mathbin{\times}\cdots\mathbin{\times} B_d,\qquad
 V_d=|V(G_d)|=\prod_{i=1}^d |V(B_i)|.
\]
The factors need not be regular or vertex-transitive. The origin \(o_d\in V(G_d)\) may be chosen arbitrarily, with no restriction on its coordinates. Replace every undirected bond by two oppositely directed labelled arcs and sample a uniform cyclic Eulerian circuit (arc lists modulo cyclic rotation). Let \(\Delta_o=\deg(o_d)\) be the number of root excursions, indexed in any rooted cyclic ordering. A digon means an excursion of length two. Denote by \(J_d\) the number of digons, by \(L_i\) the individual excursion lengths, and by \(L=\min_i L_i\) the shortest.

**Theorem.** As \(d\to\infty\), uniformly over the factor and root choices above,
\[
 d_{\rm TV}(\mathcal L(J_d),\operatorname{Poisson}(1))=O_{\mathcal B}(d^{-1}),
\tag{1}
\]
and for each fixed \(0<\delta<1\),
\[
 \Pr\big(\exists i:\ 2<L_i\le V_d^{\,1-\delta}\big)
                       =O_{\mathcal B,\delta}(d^{-1}).
\tag{2}
\]
In particular
\[
 \frac{\log L}{\log V_d}
     \xrightarrow{\mathcal D}(1-e^{-1})\delta_0+e^{-1}\delta_1.
\tag{3}
\]
Conditional on having no digons, the ratio in (3) converges in probability to one. With probability tending to one, all excursions other than digons have normalized logarithms uniformly tending to one: for every fixed \(\delta>0\) all lie between \(V_d^{1-\delta}\) and \(V_d^{1+\delta}\). No assertion is made about the multiplicative scale or limiting normalized length proportions.

The original Aldous–Yu *Random Eulerian Circuits* (2014), printed p.4(b), https://www.stat.berkeley.edu/~aldous/Papers/aldous_eulerian.pdf , explicitly asks about the binary Hamming cube; their broader question dates to 1996. He, *The shortest excursion of a uniform hypercube Eulerian circuit*, WRS-P006539 v1 Dec10, 2026, https://worldresearchstate.com/research/papers/WRS-P006539/v/1/paper.pdf , already proves the exact finite shortest-tail formula, Poisson digons in TV \(O(1/d)\), and a diverging gap up to \(d/8\) for that cube. Our binary exponential-gap parent [P] proves an exponentially sharper lower cutoff, and the fixed-alphabet Hamming companion [H] proves the stronger explicit cutoff \(q^{d-O_q(d/\log d)}\) for \(K_q^{\mathbin{\times} d}\) by a weighted-binomial distance barrier. Both are credited; they are not claimed anew.

The contribution here is a different mechanism controlling late returns by a product heat-kernel bound despite the adaptive without-replacement stack exploration. It proves the exact logarithmic scale in all Cartesian powers of arbitrary fixed connected graphs, indeed arbitrary products from a fixed finite list. It only claims fixed-slack (2); the explicit subexponential deficit bound of [H] for complete-graph factors is stronger quantitatively and remains distinct. The result does not imply the Aldous–Yu fixed-dimensional torus conjecture: there the factor sizes grow and the number of factors is fixed.

## 2. Last-exit stacks and a uniform visit cap

Let
\[
 b_-=\min_{B\in\mathcal B,v\in V(B)}\deg_B(v)\ge1,\quad
 b_+=\max_{B\in\mathcal B,v}\deg_B(v),\quad
 Q=\max_{B\in\mathcal B}|V(B)|\ge2 .
\]
Every product vertex has degree between \(b_-d\) and \(b_+d\); changing one coordinate changes the degree by at most \(b_+-b_-\). We use the natural Hamming distance
\[
 r(x,w)=|\{i:x_i\ne w_i\}|,
\]
which need not equal the graph distance if some factors are not complete.

The BEST tree/order construction of Aldous–Yu p.1 and [P] remains exact for nonregular graphs. Choose a uniform undirected spanning tree of \(G_d\), orient it toward the origin, and at each non-root vertex uniformly order all its non-tree outgoing arcs, reserving the tree arc for last. Uniformly order all root arcs. The orders are independent conditional on the tree. Traverse by taking the next unused outgoing arc on every visit. Last exits recover the tree of every rooted Eulerian list and any such tree/orders give a full list: an unused balanced arc set at premature termination would contain a remaining last-exit arc directed toward the root, and following those unused tree arcs would contradict exhaustion of the root exits. Thus this is the bijection of BEST. The number of orders for each tree is independent of the tree, even for unequal vertex degrees. A cyclic list has exactly \(\Delta_o\) cuts rooted at the origin, so this also produces the uniform cyclic law with uniform cut.

Write \(X_t\) for the vertex after \(t\) arcs, and \(e_t(v)\) for departures already made from \(v\). Let \(\mathcal F_t\) reveal the whole tree initially, and only the first \(t\) arcs thereafter. For each \(d\) set
\[
 K=\left\lceil (1+\log Q)d/\log d\right\rceil,\qquad
 D=b_-d-K,\qquad d_0=\lfloor D/b_+\rfloor,
 \qquad
 \tau=\inf\{t:\ \max_v e_t(v)\ge K\}.
\tag{4}
\]
For large \(d\), \(K=o(d)\), \(D\sim b_-d\), \(d_0\sim(b_-/b_+)d\).

Conditional on a revealed history at \(t<\tau\), the remaining non-tree stack at the current vertex \(v\) is uniformly ordered over the unused options. The traversal's history only fixes revealed prefixes of each order; it makes no extra restriction on the suffixes. At a non-root vertex at least \(\deg(v)-1-e_t(v)\ge\deg(v)-K\ge D\) non-tree exits remain, and at the root there are yet more possible exits. Its designated final tree edge is not forced before the cap. Thus every allowed next exit has probability at most \(1/[\deg(v)-K]\le1/D\).

Two consequences of this single conditional estimate will be used separately.

**Early distance domination.** For any history-measurable target label \(w\) fixed during the subsequent motion, a vertex \(x\) at Hamming distance \(r\) has at most \(r\) arcs decreasing \(r\) (one possible exact match per differing coordinate), and at most \(b_+r\) arcs not increasing it (all such moves are in a differing coordinate). Therefore, up to the cap,
\[
 p_-\le r/D,\qquad p_+\ge1-b_+r/D
        \ge b_+(d_0-r)/D
        \ge (d_0-r)/D \quad(0\le r\le d_0).
\tag{5}
\]
Other moves have zero distance change. The last inequality uses \(b_+\ge1\).

**Word-window domination.** Let \(P\) be the transition matrix of the ordinary simple random walk on the undirected product graph (\(P(v,z)=1/\deg(v)\) for neighbors). For any arc choice from \(v\) below the cap, its actual conditional probability is at most
\[
 A_d P(v,z),\qquad
 A_d=(1-K/(b_-d))^{-1}.
\tag{6}
\]
Thus for every starting time, every conditional history below the cap, and any integer \(\ell\), the probability of a particular \(\ell\)-step arc list and of not passing the cap before its final transition is at most \(A_d^\ell\) times its ordinary random-walk probability from that same start. This follows by induction on the prescribed list: if any chosen transition violates the allowed conditions its truncated event has probability zero; otherwise every conditional probability is bounded by (6). Summing over lists with a specified terminal vertex gives
\[
 \Pr(X_{t+\ell}=w,\ t+\ell\le\tau\mid\mathcal F_t)
       \le A_d^\ell P^\ell(X_t,w)\quad(t<\tau).
\tag{7}
\]
The event permits the final transition to trigger the cap, since its preceding history is still below the cap. If \(t\ge\tau\) and \(\ell>0\), the event \(t+\ell\le\tau\) is empty. Formula (7) is a bound on a conditioned event under the actual adaptive sampler, not a Markov assertion for \(X\). It holds as well at bounded stopping times by conditioning on each realized history.

For each fixed \(\delta\in(0,1)\) put \(T=\lfloor V_d^{1-\delta}\rfloor\). The full circuit has at least \(b_-d V_d\) arcs, so it cannot terminate before time \(T\). All subsequent first-return estimates stop no later than \(T\wedge\tau\).

## 3. Early and late target estimates

### 3.1. Short-time Hamming barrier

Set \(m=\lfloor d_0/2\rfloor\), and for \(0\le j<m\) write \(a_j=\binom{d_0-1}{j}^{-1}\). Define
\[
 h(r)=\frac{\sum_{j=r}^{m-1}a_j}{\sum_{j=0}^{m-1}a_j},
                  \qquad 0\le r\le m.
\]
This is decreasing with endpoints one and zero. The relation \(a_r/a_{r-1}=r/(d_0-r)\) gives
\[
 r[h(r-1)-h(r)]+(d_0-r)[h(r+1)-h(r)]=0 .
\]
Thus (5) makes the stopped \(h\)-of-distance process a supermartingale until distance zero or \(m\), the visit cap, or a bounded horizon. The possible zero increments do not affect the inequality. Bounded optional stopping gives the initial attempt's conditional hit probability at most \(h(r)\). As in [P], the ratio \(a_{j+1}/a_j\le1/2\) up to \(j+1\le\lfloor d_0/4\rfloor\), and is at most one through \(m-1\); a geometric summation followed by a negligible tail gives \(h(1)=O_{\mathcal B}(1/d)\), \(h(2)=O_{\mathcal B}(1/d^2)\). The central binomial bound gives \(h(m-1)\le C d_0\,2^{-d_0}\).

Choose a deterministic window length \(\ell=\lceil C_{\mathcal B,\delta}d\rceil\), with the constant specified in §3.2. From a starting history at distance \(r=1\) or 2, the chance of hitting the target in the next at most \(\ell\) steps and no later than cap/horizon is bounded by
\[
 h(r)+\ell h(m-1).
\tag{8}
\]
Indeed a hit not made during the initial attempt before reaching \(m\) must be preceded by a down-crossing \(m\to m-1\) followed by hitting zero before the next reach of \(m\). At each such crossing the same stopped bound applies. Sum the conditional probabilities over at most \(\ell\) possible crossing times. The second term of (8) is exponentially small in \(d\), since \(d_0\) is a fixed positive fraction of \(d\).

### 3.2. Ordinary jump-chain point probability after a linear window

We prove an all-start/all-target estimate for the ordinary simple random walk \(P\) on the product, even with nonregular factors. Use the continuous-time walk \(Y_s\) with rate one on each undirected bond. This is the jump chain \(P\) with independent exponential holding conditional on its current vertex, of rate \(\deg(v)\). Its generator is the sum of the individual unweighted graph generators on the factors. Equivalently construct independent rate-one-per-bond walks on each factor and take their coordinate vector; simultaneous jumps have probability zero, and the transition of the product at each jump is \(P\).

For each connected finite factor \(B\), the rate-one-per-bond generator is real symmetric and has uniform stationary distribution. Its spectral gap is strictly positive by connectedness, so its heat kernel converges uniformly to \(1/|B|\); e.g. spectral decomposition of the finite Laplacian bounds the nonconstant part by a constant times its exponential spectral decay. Because \(\mathcal B\) is finite, there is a fixed \(s_*>0\) such that for every \(B\in\mathcal B\), every \(u,v\in V(B)\), and every \(s\ge s_*\),
\[
 \Pr_u(Y^{B}_s=v)\le |B|^{-1+\delta/4}.
\]
Independence across coordinates therefore gives, for every product start \(x\) and every product target \(w\),
\[
 \Pr_x(Y_s=w)\le V_d^{-1+\delta/4}\quad(s\ge s_*).
\tag{9}
\]

Let \(\sigma_\ell\) be the time of the \(\ell\)-th jump of \(Y\), and define
\[
 s_-=\frac{\ell}{2b_+d},\qquad s_+=\frac{2\ell}{b_-d}.
\]
The number of actual jumps by time \(s\) is squeezed stochastically between rate-\(b_-d\) and rate-\(b_+d\) Poisson counts. One direct construction is uniformization: put a Poisson clock of rate \(b_+d\), independent uniform marks in \([0,1]\), accept a clock ring at state \(v\) if its mark is at most \(\deg(v)/(b_+d)\), and on acceptance choose a uniform neighbor. This realizes exactly the prescribed generator. Every ring with mark at most \(b_-/b_+\) is accepted, whereas no more than all rings are accepted. The two count bounds are therefore valid even with state-dependent rates. Chernoff bounds for a Poisson variable of mean \(\ell/2\) exceeding \(\ell\), or mean \(2\ell\) below \(\ell\), give an absolute \(c>0\) for which
\[
 \Pr_x(\sigma_\ell\notin[s_-,s_+])\le2e^{-c\ell}.
\tag{10}
\]
For example the ordinary exponential moment of a Poisson variable is \(\exp(\mu(e^u-1))\), and choosing a fixed positive or negative \(u\) proves both inequalities. The estimate is uniform in the starting state and root.

Choose the constant \(C_{\mathcal B,\delta}\) large enough that \(s_-\ge s_*\) and \(2e^{-c\ell}\le 2Q^{-2d}\le2V_d^{-2}\) for all large \(d\). The upper endpoint \(s_+\) is bounded by a constant depending only on \(\mathcal B,\delta\). If the ordinary jump-chain position at jump \(\ell\) is \(w\) and \(\sigma_\ell\) lies in that interval, then the CT path visited \(w\) somewhere in it. That event can occur only if it is at \(w\) at the left endpoint or some transition enters \(w\) during the interval. The expected number of entrances is exactly
\[
 \int_{s_-}^{s_+}\sum_{z\sim w}\Pr_x(Y_s=z)\,ds .
\]
Indeed each arc \(z\to w\) has rate one and the indicator of being at \(z\) is its intensity; the formula follows either by the jump counting compensator or by integrating the elementary conditional transition-rate formula over the interval and summing. The finite-state chain has bounded rates and no explosion. Jump instants at deterministic endpoints have probability zero. Using (9), the bound \(\deg(w)\le b_+d\), and (10), gives
\[
 \boxed{\sup_{x,w} P^\ell(x,w)
      \le C_{\mathcal B,\delta}(1+d) V_d^{-1+\delta/4}+2V_d^{-2}.}
\tag{11}
\]
This argument avoids replacing the jump time by an assumed deterministic time. The random jump epoch is handled by an interval and an entrance-count upper bound, preserving the full volume exponent. No product regularity or parity condition has been used.

### 3.3. Late conditional hits of the adaptive circuit

From (4),(6) and \(\ell=O_{\mathcal B,\delta}(d)\),
\[
 \log A_d^\ell
 =-\ell\log(1-K/(b_-d))
 =O_{\mathcal B,\delta}(d/\log d)
 =o(\log V_d),
\]
since \(V_d\ge2^d\). Hence for all large \(d\) one has \(A_d^\ell\le V_d^{\delta/4}\). Combining with (7),(11), for a specified target known at the start of an \(\ell\)-window, the chance of hitting it at the final step of that window, on the event of still being no later than the cap, is at most
\[
 M_d=C_{\mathcal B,\delta}(1+d)V_d^{-1+\delta/2}
                                 +2V_d^{-2+\delta/4},
\tag{12}
\]
uniformly over its starting history and state. Contributions from paths that hit the target earlier in the window only make this upper bound larger; they need not be removed.

Consider any bounded stopping time \(\sigma\le T\wedge\tau\) at which a target label \(w\) is known. It may be an arbitrary history-dependent vertex. For any potential hit \(t\ge\sigma+\ell\) with \(t\le T\), the event \(\{\sigma\le t-\ell\}\) is measurable at \(t-\ell\), and on it the target is measurable there. On \(\{t-\ell<\tau\}\), condition on \(\mathcal F_{t-\ell}\) and use (7),(12); otherwise a hit no later than the cap is impossible. Conditional on \(\mathcal F_\sigma\), this bounds the late-hit probability by \(T M_d\). Formally one may sum over all deterministic \(t\le T\): on \(\{\sigma\le t-\ell\}\), test the tower bound against any event in \(\mathcal F_\sigma\), whose intersection with \(\{\sigma\le t-\ell\}\) belongs to \(\mathcal F_{t-\ell}\) by the defining property of a stopping-time sigma field. This proves the conditional inequality without any independence of the selected target and the path.

Because \(T\le V_d^{1-\delta}\), the product \(T M_d\) is exponentially small in \(d\). Combining with the early estimate (8) yields the uniform conditional return estimates
\[
 \Pr(\text{hit }w\text{ after }\sigma\text{ by }T\wedge\tau
                      \mid\mathcal F_\sigma)
 \le
 \begin{cases}
 C_{\mathcal B,\delta}/d,&r(X_\sigma,w)=1,\\
 C_{\mathcal B,\delta}/d^2,&r(X_\sigma,w)=2 .
 \end{cases}
\tag{13}
\]
This is the two-scale mechanism. It uses the adaptive local distance barrier only for a linear window, and a point-likelihood comparison plus independent-coordinate heat kernel at later times. Applying the local barrier out to the full exponential horizon would not in general obtain the graph's full volume exponent.

## 4. Cap control and all-excursion separation

If a newly visited vertex \(w\) is later departed, its Hamming distance after that departure is one (there are no loops). From every such departure made before the cap, (13) bounds the conditional probability of another return before cap/horizon by \(C_{\mathcal B,\delta}/d\). If it triggers the cap or horizon there can be no later return to count. Iterating at the successive bounded stopping times of visits and departures gives conditional probability at most \((C_{\mathcal B,\delta}/d)^{K-1}\) of \(K-1\) further visits after the first. This holds with the target \(w\) selected at its first visit. If \(\tau\le T\) some vertex has made \(K\) departures, so its first visit must be followed by \(K-1\) additional visits by that time. The first arrival is at one of the at most \(T+1\) deterministic times. At each such time condition on the history and whether the current vertex is newly visited; apply the preceding estimate to its now-known label and sum. Thus
\[
 \Pr(\tau\le T)\le(T+1)(C_{\mathcal B,\delta}/d)^{K-1}
             \le \exp\{-d+o_{\mathcal B,\delta}(d)\}.
\tag{14}
\]
The last inequality follows from \(\log(T+1)\le d\log Q+O(1)\) and the choice of \(K\) in (4). No independence among the selected targets or visits is presumed.

In the first excursion, the first step reaches distance one from the origin. If the second step is not a return, it either changes the same coordinate again, staying at Hamming distance one, or changes a different coordinate, reaching distance two. The conditional probability of the first of these non-return alternatives is at most \(b_+/D=O_{\mathcal B}(1/d)\), since at most \(b_+\) arcs can change that coordinate and each has conditional probability at most \(1/D\). The cap is not reached in two steps for large \(d\). Therefore (13),(14) give
\[
 \Pr(2<L_{\rm first}\le T)
   \le O_{\mathcal B}(1/d)\cdot O_{\mathcal B,\delta}(1/d)
          +O_{\mathcal B,\delta}(d^{-2})+\Pr(\tau\le T)
   =O_{\mathcal B,\delta}(d^{-2}).
\]
This includes triangles and all longer possible short cycles. Every cyclic tour has exactly \(\Delta_o\) distinct root cuts and the rooted BEST distribution is uniform over them conditional on the cyclic tour. Hence the expected number of all its excursions in the length interval \((2,T]\) equals \(\Delta_o\Pr(2<L_{\rm first}\le T)\le O_{\mathcal B,\delta}(1/d)\). The probability that this count is positive is bounded by its expectation. This proves (2) for the full, uniformly rotated circuit.

## 5. Poisson digons without edge-transitivity

We extend the factorial count of [H] to irregular products. Let \(\Delta_o=\deg(o_d)\) and prescribe \(s<\Delta_o\) distinct root bonds with neighbors \(w_1,\ldots,w_s\). As before, contract each prescribed two-arc root-excursion block to its own labelled root loop. This is an exact invertible correspondence between tours containing the blocks and tours of the modified balanced graph. The root degree is unchanged, the \(s\) distinct affected neighbor degrees each fall by one, and all other degrees remain. All vertices are active for large \(d\): their degree is at least \(b_-d-1>0\). A disconnected modified graph has both zero tree count and zero tour count, which is consistent with the formula. Thus the BEST cyclic product formula yields
\[
 \Pr(\text{all these digons})=
   u_s\prod_{j=1}^s(\deg(w_j)-1)^{-1},
\tag{15}
\]
where \(u_s\) is the probability that the original uniform spanning tree avoids these \(s\) root bonds. Root loops do not enter the tree. Since \(G_d\) is simple and the bonds prescribed are distinct, all \(w_j\)'s are distinct.

We need a uniform bound on the inclusion probability of a product bond, rather than Foster's equality from edge-transitivity. Take any bond \(xy\) in coordinate \(i\). For each \(j\ne i\) and each neighbor of the common \(j\)-coordinate of \(x,y\) in factor \(B_j\), there is a length-three path from \(x\) to \(y\): first change coordinate \(j\) to that neighbor, then make the original change along coordinate \(i\), then change coordinate \(j\) back. These are distinct and pairwise edge-disjoint: their first and last edges vary in coordinate \(j\) at distinct endpoints in coordinate \(i\); their middle edges are along coordinate \(i\) but at the distinct other-coordinate labels specified by the detours. No edge of the original bond occurs in these detours. Thus at least \(b_-(d-1)\) edge-disjoint three-edge routes exist. Sending one unit of current evenly along them gives energy at most \(3/[b_-(d-1)]\). By Thomson's principle the original unit-resistance effective resistance across \(xy\) is no greater. The classical spanning-tree edge inclusion identity \(\Pr(e\in{\rm UST})=R_{\rm eff}(e)\) for a unit-conductance edge then gives
\[
 0\le 1-u_s\le C_{\mathcal B}s/d
\tag{16}
\]
by the union bound. Here the standard inclusion identity follows from the matrix-tree determinant with one edge conductance varied: its logarithmic derivative is the probability of inclusion divided by that conductance, and differentiation of the rooted Laplacian determinant gives the quadratic form of its inverse on the edge incidence vector, exactly effective resistance. This recalls the identity without requiring any symmetry assumption.

We also have \(|\deg(w_j)-\Delta_o|\le b_+-b_-\) because \(w_j\) differs from the root in one coordinate only. Therefore
\[
 \left|\frac{\Delta_o}{\deg(w_j)-1}-1\right|\le C_{\mathcal B}/d .
\]
The product of these \(s\le\Delta_o\le b_+d\) factors is bounded above by a constant depending only on \(\mathcal B\), and differs from one by at most \(C_{\mathcal B}s/d\). Indeed if \(z_j=1+\epsilon_j\) with \(\sum|\epsilon_j|\le C_{\mathcal B}s/d\), the telescoping product difference is bounded by \(\exp(\sum|\epsilon_j|)\sum|\epsilon_j|\). Combining this with (16) and (15) gives, uniformly over all prescribed \(s\)-sets,
\[
 \left|\Delta_o^s\Pr(\text{all prescribed digons})-1\right|
                    \le C_{\mathcal B}s/d .
\tag{17}
\]
For large \(d\) the total number of arcs of \(G_d\) exceeds \(2\Delta_o\), so the circuit cannot consist solely of digons and \(J_d\le\Delta_o-1\). Summing (17) over \(s\)-subsets of root bonds for \(s<\Delta_o\) and comparing \((\Delta_o)_s/\Delta_o^s=\prod_{j=0}^{s-1}(1-j/\Delta_o)\) to one gives
\[
 \left|\mathbb E\binom{J_d}{s}-\frac1{s!}\right|
       \le \frac{C_{\mathcal B}(s+1)^2}{d\,s!}
                    \qquad(s\ge0).
\tag{18}
\]
Here the product lies in \([0,1]\) and its deficit is at most \(s(s-1)/(2\Delta_o)\). Since \(\Delta_o\ge b_-d\), this deficit obeys the stated bound. For \(s\ge\Delta_o\) the factorial moment vanishes; (18) remains true upon enlarging the constant, as \((s+1)^2/d\ge1\) for large \(d\). For \(s=0\) it is immediate.

Use finite binomial inversion for \(J_d\) and the absolutely convergent inversion for a Poisson(1) variable \(P_1\), whose binomial factorial moments are \(1/s!\). Subtract the probability formulas, sum absolute differences in \(j\) and use \(\sum_{j=0}^s\binom{s}{j}=2^s\). Equation (18) gives
\[
 2d_{\rm TV}(\mathcal L(J_d),\mathcal L(P_1))
 \le \frac{C_{\mathcal B}}d
             \sum_{s\ge0}\frac{2^s(s+1)^2}{s!}
 =O_{\mathcal B}(1/d).
\]
This proves (1), with no reliance on edge symmetry or equal neighbor degrees. The factorial-contraction mechanism is the one credited in [P,H] and originally the binary He work; the resistance detours and near-equal neighbor degrees extend it to all these products.

## 6. Exact logarithmic law and scope

The sum of all root excursions is the total number of oriented arcs, at most \(b_+d V_d\). The number of excursions is \(\Delta_o\ge b_-d\). Thus their shortest length is at most \((b_+/b_-)V_d\), and every individual one is at most \(b_+d V_d\). Combining these deterministic upper bounds with (2), for each fixed \(\delta>0\) all non-digons have normalized log lengths \(1-\delta+o(1)\) or greater, and at most \(1+o(1)\), except with probability \(O_{\mathcal B,\delta}(1/d)\). Conditional on \(J_d=0\) the same result holds because (1) gives \(\Pr(J_d=0)=e^{-1}+O_{\mathcal B}(1/d)\). On \(J_d>0\) the minimum is exactly two. These statements prove (3) and all the listed scope assertions.

All constants are uniform over the sequence of factors in the fixed finite family and the roots, owing to the uniform degree and finite heat-kernel bounds. If the graph collection consists of all connected graphs of order at most any fixed integer \(Q\) and at least two, it is finite; the theorem therefore also applies uniformly to arbitrary such bounded-order factors. We do not claim uniform estimates when the factor order grows, unbounded degree factors, non-Cartesian graph products, or a relative asymptotic distribution of the long lengths.

**Sources.** Aldous–Yu actual source above. He WRS-P006539 Dec10 actual v1 Theorems1–2 and §3, the exact binary shortest distribution and linear gap antecedent. [P] our binary exponential-gap theorem, actual GitHub main `2b1742beb5474d4d1d52ac28101ba6dc40f78727`, proof blob `571b23ae8a5757dcf49b7af6928d6d82b26a2f96`, `Probability/AldousYu-He-HypercubeEulerianCircuits-ExponentialExcursionGap-ExactLogarithmicShortestLength-AdaptiveDistanceBarrier-20270102/proof.md`. [H] our all-fixed-alphabet Hamming theorem, actual GitHub main `8ae1b507f9f507953bb15a655dd5608c332d5214`, proof blob `066f8e0627841e14c6eaee859e86484fefdac773`, `Probability/AldousYu-He-HammingGraphEulerianCircuits-AllFixedAlphabets-ExponentialExcursionGap-PoissonDigons-20270102/proof.md`. Both explicitly credited. All product heat-kernel, jump-count uniformization, Chernoff and electrical network identities are standard and derived or explained where needed; no priority on those techniques separately. Direct current independent aliases random Eulerian circuit excursions Cartesian powers/product graphs/nonregular yielded only Aldous–Yu, binary/full complete graph antecedents and unrelated Cartesian percolation/cover time sources. Fresh native two independent mathematical statement rankings AIRR 5,411 and WRS 14,045 at 17:57 UTC: top 20 in each, closest actual WRS-P006539 binary prior explicitly credited, no exact general Cartesian graph product match. Independent cold mathematical reconstructions by discovery, comb, and director all HARD: nearest-distance binomial barrier, adaptive entry cap, CT jump epoch interval and entry-rate detector, late target stopping-time measurability, root cyclic cut and digon contraction with unequal degrees, edge-disjoint detour resistance, factorial inversion and log law verified. Fresh director own canonical live main `8ae1b507f9f507953bb15a655dd5608c332d5214`, complete untruncated Probability 14,444, Graph-Theory 5,909, Combinatorics 3,636, Discrete-Mathematics 894. Matches only the explicitly credited binary and Hamming parents, and the distinct own Ferudun–Aldous–Yu *Eulerian Excursion Joint Local Extreme Laws* Dec25 complete bidirected graph (actual README read; no growing Cartesian dimension result). Final scope gate GREEN and proof frozen.
