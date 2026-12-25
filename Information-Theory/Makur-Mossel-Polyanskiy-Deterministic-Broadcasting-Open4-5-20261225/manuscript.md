# Deterministic polynomial-time logarithmic-width broadcasting DAGs at every known subcritical fixed indegree

**Candidate manuscript for independent mathematical review.** 25 December 2026. No external referee acceptance, formal proof verification, or established priority is claimed.

## Abstract

Makur, Mossel and Polyanskiy (2019/2020, §VI, open problems 4 and 5) asked for deterministic polynomial-time construction of logarithmic-width broadcasting DAGs, first for sufficiently large indegree at any fixed noise below one half, and then for every fixed indegree at their majority and alternating-AND--OR subcritical thresholds. We answer both questions. Our graphs have indegree exactly the chosen \(d\), outdegree at most \(2d\) (also at the root), and widths \(\Theta(\log k)\). They are generated deterministically, consistently for all depths, in polynomial time in the requested depth. The construction works on a rational closed interval around any fixed subcritical noise value, eliminating any assumption of oracle access to arbitrary real probabilities. The key is exact conditional expectation over a regular configuration-model matching, applied to the weighted probability of a bad transition rather than requiring a worst-case expander property. Because the widths are logarithmic, the complete layer-state distributions and coefficient dynamic programs for all partial matchings are polynomial-size in depth. We also give a separate direct deterministic exponential-in-width algorithm for the original lossless expander subproblem, which already answers their problem 4 in the original framework.

## 1. Source model and results

The primary source is Makur--Mossel--Polyanskiy, *Broadcasting on Random Directed Acyclic Graphs* [1], arXiv:1811.03946, §II-B Theorem 3 and Proposition 2 (printed manuscript p.9), and §VI concluding open problems 4--5 (p.24). Their published paper gives a random-DAG threshold for fixed processing gates, existence of deterministic logarithmic-width DAGs, and a quasi-polynomial-time deterministic or randomized polylogarithmic-time construction of suitably large-degree expander-based DAGs. The two named algorithmic questions ask, respectively, for deterministic polynomial construction for sufficiently large \(d\) at any fixed permissible noise, and efficient construction at arbitrary fixed \(d\ge3\) below the majority threshold or \(d=2\) below the alternating-AND--OR threshold. Our running time is polynomial in the **depth**, precisely the parameter in their Proposition 2, not polylogarithmic time or polynomial time in the width alone.

The model is a fixed, layered directed acyclic multigraph, with a single unbiased source bit \(X_0\). Each non-source vertex has \(d\) incoming edges from the preceding layer; the bits traverse independent binary symmetric channels of crossover probability \(\delta\). The vertex applies a prescribed Boolean function to the \(d\) noisy received bits. Parallel edges are allowed, with independent channels; this is part of the exact source model (e.g. their configuration model after Proposition 8 and discussion of parent multisets in Lemma 1). A reconstruction scheme succeeds if the probability of error when decoding \(X_0\) from arbitrarily deep layers is bounded strictly below \(1/2\).

Define
\[
 \delta_{\mathrm{maj}}(d)=\frac12-
 \frac{2^{d-2}}{\lceil d/2\rceil\binom{d}{\lfloor d/2\rfloor}},
 \quad d\ge3,\qquad
 \delta_{\mathrm{ao}}=\frac{3-\sqrt7}{4}.
\tag{1}
\]
These are exactly [1, equations (11) and (15)]. For odd \(d\) take ordinary majority. For even \(d\) take majority with a deterministic tie rule: on a tie output the first incoming bit (a fixed port order). This rule is monotone, and on iid Bernoulli inputs its average is exactly the source's fair-random-tie majority. For \(d=2\) take OR on odd layers and AND on even layers.

**Theorem 1 (deterministic construction).** Fix either \(d\ge3\) and \(0<\delta_0<\delta_{\rm maj}(d)\), or \(d=2\) and \(0<\delta_0<\delta_{\rm ao}\). There is a rational interval \([a,b]\) with \(0<a<\delta_0<b<1/2\) and a single deterministic infinite layered DAG with the following properties.

1. Every non-source vertex has indegree \(d\), every vertex has outdegree at most \(2d\), and the layer widths satisfy \(L_k=\Theta(\log(k+1))\) as \(k\to\infty\).
2. All gates are the prescribed monotone gates above. Uniformly for \(\delta\in[a,b]\), the source bit can be decoded from every sufficiently deep layer with error at most \(1/2-\kappa\) for some \(\kappa>0\) independent of depth and \(\delta\). At the block boundaries used below the deterministic decoder is a fixed threshold of the fraction of ones. In the alternating case, an intermediate layer admits a decoder by data processing from the next block boundary.
3. There is a deterministic algorithm, depending only on fixed rational data and \(d\), that outputs all edges of this same DAG through any requested depth \(r\) in time polynomial in \(r\) (including bit complexity and explicit graph output). The polynomial's exponent may depend on \(d\) and the fixed interval and margins. No noncomputable-real oracle, random search, or horizon-dependent change of earlier layers is required.

As \(\delta_{\rm maj}(d)\to1/2\) along odd \(d\to\infty\), this answers open problem 4. Its full parameter statement answers open problem 5 as well, even with bounded outdegree. It does not answer the optimal-gate impossibility conjectures in open problems 1--3, and makes no claim at the critical thresholds.

We prove Theorem 1 in Sections 2--6. Section 7 gives a separate exact derandomization of the original lossless-expander graph construction.

## 2. A strict invariant gap in the scalar density recursion

For a Boolean gate \(f\) let \(g_\delta(x)\) denote its expected output when incoming source bits are independent \({\rm Bernoulli}(x)\) and each passes through BSC\((\delta)\). The received bits have common parameter \(p=\delta+(1-2\delta)x\).

### Majority case

On independent identically distributed bits, the even-\(d\) deterministic tie rule has the same expectation as a fair coin on a tie, because under the iid law the marginal first bit conditional on exactly \(d/2\) ones is fair. Its input-output map is the same as majority of the odd number \(d-1\) of independent bits: deleting a uniformly random input leaves the majority unchanged in nonties and breaks a tie fairly. The maps, including the odd-\(d\) case, are monotone polynomial functions of \(x\) and \(\delta\), symmetric around \(1/2\).

Differentiating the ordinary odd-majority binomial tail at \(p=1/2\) gives \(d\binom{d-1}{(d-1)/2}2^{-(d-1)}\). In the even case replace \(d\) by \(d-1\). Equivalently, in both cases,
\[
 g_\delta'(1/2)
 =(1-2\delta)\lceil d/2\rceil
              \binom{d}{\lfloor d/2\rfloor}2^{-(d-1)}.
\]
This is greater than one precisely for \(\delta<\delta_{\mathrm{maj}}(d)\). Since \(g_\delta(1/2)=1/2\), for the given \(\delta_0\) there are rational \(0<l<1/2<u<1\), chosen sufficiently close to \(1/2\), such that
\[
 g_{\delta_0}(l)<l,\qquad g_{\delta_0}(u)>u.
\]

### Alternating OR then AND case

Write \(g_{0,\delta}(x)=(\delta+(1-2\delta)x)^2\) for AND and \(g_{1,\delta}(x)=1-(1-\delta-(1-2\delta)x)^2\) for OR. The two-step map is \(T_\delta=g_{0,\delta}\circ g_{1,\delta}\). Let \(C(x)=1-x\). Then \(g_{1,\delta}=C\circ g_{0,\delta}\circ C\) and
\[
 T_\delta=F_\delta\circ F_\delta,\qquad
 F_\delta(x)=g_{0,\delta}(1-x)=(1-\delta-(1-2\delta)x)^2 .
\]
The decreasing map \(F_\delta\) has a unique fixed point \(t\in(0,1)\) for \(0<\delta<1/2\). Its positive square root satisfies
\[
 (1-2\delta)(\sqrt t)^2+\sqrt t=1-\delta,
 \quad
 2(1-2\delta)\sqrt t=\sqrt{1+4(1-2\delta)(1-\delta)}-1.
\]
Therefore \(T'_\delta(t)=4(1-2\delta)^2 t>1\) precisely when
\((1-2\delta)(1-\delta)>3/4\), that is, \(\delta<(3-\sqrt7)/4\). For \(\delta_0\) in this range choose rational \(0<l<t<u<1\) sufficiently close to \(t\) so that \(T_{\delta_0}(l)<l\) and \(T_{\delta_0}(u)>u\).

In the sequel let \(\mathcal T_\delta=g_\delta\) for majority (one-layer block) and \(\mathcal T_\delta=T_\delta\) for AND--OR (two-layer block, OR followed by AND). In either case \(\mathcal T_\delta\) is continuous and increasing in its input; both variables' dependence is polynomial. Shrink a rational closed neighborhood \([a,b]\) of \(\delta_0\) and choose rational \(\eta>0\) small enough such that for all \(\delta\in[a,b]\),
\[
 \mathcal T_\delta(l)\le l-2\eta,\qquad
 \mathcal T_\delta(u)\ge u+2\eta.
\tag{2}
\]
Thus for any deterministic input configuration of density at most \(l\) or at least \(u\), the ideal independent-input output density after one block lies on the corresponding good side with margin \(2\eta\). All constants \(a,b,l,u,\eta\) are fixed rational numbers. Their existence follows from the strict inequalities just proved. They can also be selected by a finite rational search with exact polynomial interval bounds if the noise parameter is rational and supplied with a strict subcritical margin. For arbitrary real fixed \(\delta_0\), we only assert existence of one such rational interval and the corresponding finite algorithm; no computation of an arbitrary real's exact representation is needed.

## 3. Concentration for one random regular layer and for a two-layer block

The elementary configuration model used in [1] will be our finite random choices. Between layers of width \(n\) and \(n\), give each source vertex \(d\) distinguishable outgoing stubs, each destination vertex \(d\) distinguishable incoming ports, and match the \(dn\) stubs uniformly by a permutation. Between width \(n\) and width \(2n\), use two independent such matchings, one to each output group of \(n\) vertices. This achieves indegree \(d\) and outdegree \(d\) or \(2d\).

Consider fixed source bits \(x\in\{0,1\}^n\), of density \(s\), one output group of size \(n\), and any one of our fixed gates. Let \(Y\) be the number of output ones. A single destination receives a uniform ordered sample of \(d\) distinct left stubs. It can be coupled to \(d\) iid uniform left-stub draws by resampling if the iid sequence has a collision. The collision probability is at most \(\binom d2/(dn)=(d-1)/(2n)\). (On the no-collision event the iid sample is uniform without replacement.) Since left vertex bits are repeated exactly \(d\) times in this stub population, the iid source bits would have parameter \(s\). Adding identical independent BSC noise and the same gate yields
\[
 |\mathbb E[Y/n\mid x]-g_\delta(s)|\le (d-1)/(2n),
\tag{3}
\]
where \(g_\delta\) is the one-layer scalar map of that gate.

For a fixed noise realization and source state, transposing two images in the stub matching can affect at most two output vertices, and hence changes \(Y\) by at most 2. Expose the random permutation sequentially. Given a partial assignment, completions with two different choices for the next image admit a probability-preserving transposition bijection; this bounds the range of the conditional expected final value by 2. The differences of the corresponding Doob martingale have absolute value at most 2, even averaging over unexposed independent BSCs. After the permutation is exposed, expose the \(dn\) independent BSC Bernoulli flip indicators one at a time; changing one can change at most a single output bit, so these martingale differences have absolute value at most 1. The Azuma--Hoeffding inequality therefore gives
\[
 \mathbb P\bigl(|Y-\mathbb E Y|\ge t\mid x\bigr)
       \le 2\exp(-t^2/(10dn)).
\tag{4}
\]
This bound is uniform in the deterministic input state and in the noise level. It does not assume independent output bits before the graph is fixed.

For arbitrary fixed tolerance \(\epsilon>0\), use (3) and (4) at \(t=\epsilon n/2\), once \(n\) is large enough. If the layer doubles, apply the bound to both output groups and note that the average density of the groups differs by at most \(\epsilon\) whenever each group's density differs by at most \(\epsilon\). Consequently there are fixed \(c>0\), \(D<\infty\) (depending on the tolerance and degree) such that a random regular layer satisfies
\[
 \mathbb P(|s_{\rm out}-g_\delta(s_{\rm in})|>\epsilon\mid x)
 \le D e^{-cn}
\tag{5}
\]
for either permitted layer-size transition, uniformly in all source states and \(\delta\in[a,b]\).

In a two-layer AND--OR block choose the first transition \(n\to n\) with OR, and the second \(n\to n\) or \(n\to2n\) with AND. Choose the regular matchings independently. The second scalar map is Lipschitz with constant at most 2 on \([0,1]\), uniformly in \(\delta\in[0,1/2]\). Applying (5) to the first layer, and applying it to the second conditionally on the entire intermediate state, shows that the two-step deviation from \(\mathcal T_\delta(s_{\rm in})\) is at most \(\epsilon+2\epsilon\) except on the union of the two exceptional events of (5). Choose \(\epsilon\le\eta/3\); for a one-layer majority block choose \(\epsilon\le\eta\). With (2) this proves, after adjusting constants, the following uniform estimate:
\[
 \begin{split}
 \mathbb P(s_{\rm out}>l\mid x,\ s_{\rm in}\le l)&\le A e^{-c n},\\
 \mathbb P(s_{\rm out}<u\mid x,\ s_{\rm in}\ge u)&\le A e^{-c n}.
 \end{split}
\tag{6}
\]
The conditioning on the density in (6) is redundant once the deterministic input vector is fixed; it specifies which vectors are being considered. The constant \(n\) is the block input width, and (6) holds for all sufficiently large \(n\), the one- or two-layer model as applicable, and every \(\delta\in[a,b]\).

## 4. Exact transition computations conditional on partial matchings

We describe exact finite rational computations. The key observation is that, conditional on a deterministic input vector, all unassigned **left stubs** of bit value one are interchangeable when calculating output laws. Distinguishable vertices and stubs are nevertheless retained throughout the construction; only their values are interchangeable for this computation.

Fix a particular input state \(x\in\{0,1\}^n\), output target state \(y\in\{0,1\}^n\), a rational \(\delta\), and any partially assigned configuration-model matching. For each output vertex \(v\) the bits on already matched incoming ports are known before noise, because the input state is fixed. Let \(F_v\) be its set of unassigned incoming ports. Let \(R=\sum_v |F_v|\) be the number of free ports and \(K\) the number of remaining left stubs whose source bit is one, so \(0\le K\le R\).

Under a uniform random completion of the partial matching, the remaining one-valued stubs are placed on a uniformly random \(K\)-subset of the \(R\) free ports. For each bit assignment \(s\in\{0,1\}^{F_v}\), define \(\omega_v(s;y_v,\delta)\) to be the probability that the prescribed gate outputs \(y_v\) when its completely specified input bit vector (including those assigned in \(s\)) passes through independent BSCs. This is evaluated exactly by enumerating the \(2^d\) possible noise-flip patterns; weights are products of powers of \(\delta\) and \(1-\delta\). Therefore
\[
 \mathbb P(y\mid x,\ \text{partial matching},\delta)
 =
 \frac{[z^K]\displaystyle\prod_v
       \left(\sum_{s\in\{0,1\}^{F_v}}\omega_v(s;y_v,\delta)z^{|s|}\right)}
      {\binom RK}.
\tag{7}
\]
The coefficient counts all assignments of the \(K\) one-valued stubs to free slots with their appropriate output-state probabilities. Conditional on every such assignment, noises of different vertices are independent, so probabilities multiply. All assignments with that total are equally likely, proving (7). The formula also covers \(R=K=0\) when the graph is fixed.

The numerator can be computed by ordinary univariate coefficient dynamic programming up to degree \(K\), using at most polynomially many arithmetic operations in \(n,d\) once \(d\) is fixed (each vertex has at most \(2^d\) local assignments). For a doubling layer the two copy-matchings are independent conditional on their respective prefixes; apply (7) to each output group and multiply. For a two-layer block, condition separately on all partial matchings in the two layers. They remain independent; sum products of the two transition probabilities over the intermediate bit vectors. The intermediate width is \(n\); output width is at most \(2n\). Thus, for any input distribution supplied exactly as a table of \(2^n\) rational entries, the probability of any specified event depending on the input and final output bit vectors can be computed exactly in \(2^{O(n)}\operatorname{poly}(n)\) arithmetic operations for this constant-size one- or two-layer block. This includes the bad transitions of (6), with the implicit input-good condition included in the event itself.

For a completely fixed graph, the next layer shape law is even simpler: the output bits are conditionally independent given the full input bit vector; enumerate their configurations with the product probability. The full input-state law at every subsequent layer is obtained by summing over the previous state using a \(2^{L_k}\)-entry table. Since the graph we shall construct has width \(O(\log k)\), this forward computation is polynomial in requested depth, even though exponential in width. In particular we can recompute the current distributions exactly from any specified finite initial state at any rational noise value before deciding the graph's next block.

We emphasize that (7) concerns a **probability under random matching completion** conditional on fixed partial edges, not an iid approximation to the remaining graph. It is exact for shared input vertices, parallel edges and the even-\(d\) tie rule's labelled first port.

## 5. Deterministic algorithm robust over a rational noise interval

Choose \(N\) to be a sufficiently large power of four. Begin with a finite binary expansion tree of depth \(\log_2N\), with the root at layer zero. Each child has \(d\) parallel input edges from its parent; use the same prescribed gates as above. This prefix gives width \(N\) at its last layer, all degrees bounded as required, and even depth so that the next alternating block starts with OR. Conditional on every edge transmitting its input correctly, all bits in this layer equal the root. The only role of this finite prefix is to create a positive-probability initialization event; it need not have high success probability.

For block indices \(j=1,2,\ldots\), take the input width
\[
 n_j=N\,2^{\lceil\log_2(\lceil\log_2(j+1)\rceil)\rceil}.
\tag{8}
\]
This expression means \(N\) times the least integral power of two at least \(\lceil\log_2(j+1)\rceil\), computed exactly by integer bit lengths. Then \(n_1=N\), successive widths are nondecreasing and either stay constant or double, and
\[
 N\log_2(j+1)\le n_j\le4N\log_2(j+1).
\]
For majority, each block is one layer from \(n_j\) to \(n_{j+1}\). For AND--OR, it consists of two layers \(n_j\to n_j\to n_{j+1}\), respectively OR and AND. All edges are given by the configuration-model copies of Section 3, eventually fixed deterministically. This ensures bounded indegree/outdegree. Only a finite prefix precedes this schedule, so widths are \(\Theta(\log(k+1))\) in actual layer index \(k\).

Let \(E_j\) be the total number of edges **after initialization** through the end of block \(j\). It is a deterministic integer specified by the widths and degree, with \(E_j=O_d(Nj\log(j+1))\). For a fixed prior graph and a completed candidate block, consider two separate evolutions, one started at the all-zero initialization layer and the other at the all-one initialization layer. For each \(\delta\) let \(p_{j,0}(\delta)\) and \(p_{j,1}(\delta)\) be the probabilities of the following respective events under the corresponding evolution:
\[
 \begin{array}{ll}
 \text{0-process:} &\ s_{\rm in}\le l,\quad s_{\rm out}>l,\\
 \text{1-process:} &\ s_{\rm in}\ge u,\quad s_{\rm out}<u.
 \end{array}
\tag{9}
\]
The source state here is the beginning of block \(j\); the output state is the end of that block. These are unconditional marginal probabilities of a bad crossing, not probabilities conditioned on survival through all earlier blocks. This choice is sufficient because first failure from an initially good state must be one of the events in (9).

For each fixed prior graph, the input-state law of either artificial evolution is known exactly at any rational \(\delta\) by the forward computation of Section 4. If block \(j\) is generated randomly as in Section 3, first condition on that input state. Uniform estimate (6) gives, regardless of the previously selected graph,
\[
 \mathbb E_{\rm block}p_{j,h}(\delta)\le A e^{-c n_j},
 \qquad h=0,1,\quad\delta\in[a,b].
\tag{10}
\]

We will minimize a finite sum over noise values and then control the entire interval. Put \(e_j=1/(100(j+1)^2)\). Choose a rational grid \(\mathcal G_j\) of \([a,b]\) containing both endpoints, with gaps no greater than \(e_j/(2\max(1,E_j))\). For instance divide \([a,b]\) evenly into the ceiling of \(2(b-a)\max(1,E_j)/e_j\) equal intervals, taking at least one. Then
\[
 |\mathcal G_j|=O_d(N(j+1)^4),
\tag{11}
\]
where we used \(\log(j+1)\le C(j+1)\); the bit lengths of grid values are \(O_{a,b,d,N}(\log(j+1))\).

For one block define its nonnegative objective
\[
 \Phi_j=\sum_{\delta\in\mathcal G_j}\bigl(p_{j,0}(\delta)+p_{j,1}(\delta)\bigr).
\]
Before choosing the block edges, (10) implies
\[
 \mathbb E_{\rm block}\Phi_j\le 2|\mathcal G_j| A e^{-c n_j}\le e_j
\tag{12}
\]
if \(N\) is sufficiently large, independently of \(j\). To check the last assertion, \(n_j\ge N\log_2(j+1)\) makes the earlier bound at most \(C_d A N (j+1)^{4-cN/\log 2}\). Divide by \(e_j\); for \(N\) large the exponent \(6-cN/\log 2\) is negative and its largest value over \(j\ge1\) is at \(j+1=2\), where the resulting upper bound tends to zero as \(N\to\infty\). Choose a sufficiently large power of four also meeting the minimum width in (6). All such constants can be hard-coded. If desired the concentration estimates in (3)--(6) give explicit rational minorants for \(c\) and explicit rational majorants for \(A\), so a finite search using conservative rational estimates for the exponential bounds can select \(N\).

Compute the two input-state distributions at each grid point. For each not-yet-fixed matching, expose its left stubs in deterministic order, and for each stub try every available right port. For each choice compute the conditional expectation of \(\Phi_j\) given the prior fixed graph, all block edges fixed so far and that proposed choice, where all remaining matchings are uniformly completed. Section 4 computes exactly each crossing probability in this conditional expectation: multiply the known input-state probabilities by the conditional block transition probabilities and sum those for which (9) holds. Thus the objective is exactly computable by rational arithmetic. The average conditional expectation over the available port choices equals the current conditional expectation by the law of total expectation. Choose a port minimizing it, with lexicographic tie breaking, so it never increases. Repeating through all matchings in the one- or two-layer block gives a completed graph for which
\[
 \Phi_j\le e_j.
\tag{13}
\]
No random choices remain in the output DAG.

Now a fixed graph, and either artificial evolution from its deterministic initialized state, can be coupled at noise levels \(\delta,\delta'\) by giving each edge one independent uniform \([0,1]\) variable and flipping the transmitted bit if that variable is below the specified noise probability. If none of the flip decisions before the block ends differs between the two levels, the entire bit history agrees, since all gates are deterministic. A union bound over the relevant \(E_j\) edges implies
\[
 |p_{j,h}(\delta)-p_{j,h}(\delta')|\le E_j|\delta-\delta'|,\qquad h=0,1.
\tag{14}
\]
Every \(\delta\in[a,b]\) is within \(e_j/(2\max(1,E_j))\) of a grid point. Since all summands of \(\Phi_j\) are nonnegative, (13)--(14) give, on the completed block,
\[
 p_{j,h}(\delta)\le 2e_j,\qquad
 \text{all }\delta\in[a,b],\quad h=0,1 .
\tag{15}
\]
Here (15) is a bound on the marginal crossing probability in that fixed entire previous graph plus block. The chosen block may depend on all earlier edges, but not on later layers or on any unknown true noise value inside the interval. Reinitialize the computation for the next block using the permanently fixed prefix. As \(j\to\infty\), this defines one consistent infinite deterministic graph; a request for more depth never changes earlier layers.

### Bit complexity and output

The entire algorithm above has polynomial running time in depth. For clarity, \(d,N,a,b,l,u\) and all chosen margins are fixed constants. Through any block \(j\), maximum width is \(O(N\log(j+1))\). Thus the number of bit states at any layer, and any constant-fold product of such numbers (input/intermediate/output), is at most a fixed power of \(j+1\). The number of grid points is polynomial by (11). For each grid point, recomputing the artificial input laws from the initialization state across all fixed prior layers takes at most \(j\) times polynomial work per layer. Each block has \(O(d n_{j+1})\) matching decisions, each tries at most that many possible ports. The coefficient computations (7) over one or two layers, and sums over configurations, therefore take polynomially many rational arithmetic operations.

To check exact arithmetic cost, a rational grid point is \(p/q\) with \(O(\log(j+1))\)-bit integers. For all fixed graph portions through block \(j\), conditional probabilities of each noise pattern have denominator \(q^{E_j}\), so the state probabilities from deterministic initialization can be represented with that common (or corresponding earlier) denominator. Its bit length is \(O(E_j\log(j+1))\). For a partially completed matching, use if desired the common denominator \(R!\) for its choices—every binomial denominator in (7) divides \(R!\)—of bit length \(O(d n_{j+1}\log(d n_{j+1}))\). Independent copies and the at most two layers of a block require only a constant number of such factors; their products with \(q^{E_j}\) still have polynomial bit length. All local coefficient numerators and state probabilities can be accumulated with these known denominators. Combining the objectives across polynomially many rational grid points can use the product of their respective denominators, which has polynomial bit length also; no unbounded-precision real evaluation is required. Binary-integer arithmetic and exact comparison consequently have polynomial bit complexity. Width schedule and grids are determined by integer operations. Constructing the first \(r\) layers requires polynomially many such blocks and can output every edge explicitly (\(O_{d,N}(r\log(r+1))\) edges). If the requested horizon stops midway through a two-layer block, complete that block deterministically and output its requested prefix. This proves the asserted consistent polynomial-depth complexity.

The constants and exponent are not optimized; in particular the program is an existence-level efficient deterministic construction, not a claim of an immediately practical low-overhead network design.

## 6. Reconstruction uniformly on the interval

The artificial 0-process starts in a good state of density 0 and the artificial 1-process starts with density 1. If the 0-process is outside its good region at some later block boundary, the **first** departure from the good region must have involved a crossing of type (9) at some earlier or equal block. The corresponding assertion holds for the 1-process. Therefore (15) and a union bound over finitely many blocks, followed if desired by a countable union, give
\[
 \mathbb P_\delta(\text{0-process ever leaves its good region})
  \le \sum_{j\ge1}2e_j=:s_*<1/20,
\qquad
 \mathbb P_\delta(\text{1-process ever leaves its good region})
  \le s_*<1/20.
\tag{16}
\]
This holds uniformly in \(\delta\in[a,b]\); the estimate \(\sum_{j\ge1}(j+1)^{-2}<1\) is enough. Thus a deterministic density threshold strictly between \(l\) and \(u\), applied at any block boundary, yields output 0 with probability at least \(1-s_*\) in the artificial 0-process and output 1 with probability at least \(1-s_*\) in the artificial 1-process.

To transfer to the experiment with only one source bit, use the standard monotone coupling of BSCs from [1]: on each edge, with probability \(1-2\delta\) transmit the input, otherwise replace it by a shared independent fair bit. Couple the root-0 and root-1 experiments with the same such edge randomizations. Each edge update is monotone in its input, and every prescribed gate is monotone (including deterministic tie-to-first). The root-1 layer state is consequently coordinatewise at least the root-0 layer state, for all layers in the coupling. Let \(\mathcal E\) be the event that **all** edges in the finite initialization prefix use their transmit-input alternative, not the random replacement. This event has probability \((1-2\delta)^{E_{\rm init}}\ge(1-2b)^{E_{\rm init}}>0\), independently of all later edge noise. On this event the initial layer states equal the all-one and all-zero states respectively, so their conditional subsequent laws are exactly the two artificial evolutions used in Section 5. In particular (16) is applicable after conditioning on \(\mathcal E\).

Let \(D_k\) be the deterministic indicator that the density at a block boundary exceeds a fixed threshold in \((l,u)\). Under the coupling its value \(D_k^+\) for root 1 is at least its value \(D_k^-\) for root 0, even outside \(\mathcal E\). Conditional on \(\mathcal E\), (16) implies \(\mathbb E(D_k^+-D_k^-\mid\mathcal E)\ge1-2s_*\). Hence
\[
 \mathbb P(D_k=1\mid X_0=1)-\mathbb P(D_k=1\mid X_0=0)
 \ge (1-2s_*)(1-2b)^{E_{\rm init}}>0.
\tag{17}
\]
For an unbiased source the threshold decoder error is exactly one half minus half the left side of (17). Uniform gap \(\kappa=\tfrac12(1-2s_*)(1-2b)^{E_{\rm init}}\) proves the claimed reconstruction at every block boundary.

For majority each post-initialization layer is such a boundary. For alternating OR--AND, the intermediate odd layer is followed by a good even boundary. The intermediate-layer observation can simulate the fixed next-layer graph with independent fresh noise at the actual \(\delta\), then apply the known boundary decoder, producing the same conditional error. The best deterministic decoder at this intermediate layer is at least as accurate as that randomized decoder (or invoke Blackwell/data processing). Thus all sufficiently deep layers admit reconstruction; the explicit constant threshold for alternating gates is at the even block boundaries, matching the source's achievability convention. No assumption about hidden graph knowledge is needed; the graph and gates are fixed and public in this model.

This proves Theorem 1. The subcritical solutions of both algorithmic problems therefore follow, including for the d=2 threshold by the explicit two-layer analysis.

## 7. Separate direct solution for the source's lossless expander subproblem

For completeness, a second, shorter route addresses precisely the original expander-based construction of [1, Proposition 2]. It is independent of the state-distribution algorithm, and gives a deterministic \(2^{O(n)}\operatorname{poly}(n)\)-time algorithm at fixed degree to produce its required regular lossless bipartite expanders of width \(n\). This improves the source's \(n^{O(n)}\) brute-force graph enumeration.

Choose \(d=s^5\) for a sufficiently large odd integer \(s\), so \(\alpha=d^{-6/5}=s^{-6}\), \(\epsilon=2d^{-1/5}=2/s\). Take \(n\) a multiple of \(s^6\), so \(k=\alpha n\) is integral. The expansion test required by [1, equation (18)] is
\[
 |\Gamma(S)|\ge(1-\epsilon)d|S|
       \quad\text{for every }S\subseteq U,\ |S|=\alpha n.
\tag{18}
\]
Use its exact random configuration model: one uniform perfect matching of \(dn\) left and right stubs grouped into \(n\) vertices on each side.

We first verify directly that the expected number of failing sets \(S\) is strictly less than one for large enough fixed \(s\) and sufficiently large \(n\), without assuming independence among set-failure events. Fix \(S\); its \(dk=dn\alpha\) stub images form a uniform sample without replacement from all \(dn\) right stubs. A fixed right vertex has \(d\) stubs, and the probability none is sampled is at most \((1-\alpha)^d\): multiply the successive avoidance factors in the equivalent experiment of sampling the vertex's \(d\) stubs against the complement of a uniformly random size-\(dk\) set. Thus
\[
 \mathbb E|\Gamma(S)|\ge n[1-(1-\alpha)^d]
      \ge n(z-z^2/2),\qquad z=d\alpha=1/s .
\]
The second inequality follows by the first two union-bound/inclusion-exclusion terms (or Bernoulli expansion) and \(\binom d2\alpha^2\le z^2/2\). The desired threshold \((1-\epsilon)dk=n(z-2z^2)\) is below this expectation by at least \(3nz^2/2\). Expose the sample of \(dk=nz\) right stubs sequentially; substituting any one selected stub by another can change the number of distinct right vertices met by at most one. Conditional expected final occupancies given two alternative next draws differ by at most one by the usual transposition coupling of uniform remaining samples. Azuma--Hoeffding therefore gives
\[
 \mathbb P(S\text{ fails (18)})\le
       \exp[-(3nz^2/2)^2/(2nz)]
       =\exp[-9nz^3/8].
\]
Hence the bad-set expected count is at most
\[
 \binom n{\alpha n}e^{-9nz^3/8}
 \le \exp\{n[H(\alpha)-9z^3/8]\}<1
\tag{19}
\]
for all sufficiently large \(s\), since \(H(\alpha)=O(z^6\log(1/z))=o(z^3)\). Here \(H\) is binary entropy with natural logarithms. The integrality of the target threshold is also ensured by the chosen multiples, though the same calculation could use integer ceilings.

Now suppose some matching edges are already fixed and fix \(S\). Let \(R\) be the number of unmatched right stubs and \(K\) the number of unmatched left stubs belonging to \(S\). Let \(U_S\) be the set of right vertices already touched by images of \(S\), and \(r_v\le d\) the number of unmatched right stubs in vertex \(v\). The number \(Y_S\) of additional distinct right vertices touched by completing the matching is described by the polynomial
\[
 P_S(z,y)=\prod_{v=1}^n \left(\sum_{h=0}^{r_v}
       \binom{r_v}{h}\,z^h\,y^{1_{\{h>0,\ v\notin U_S\}}}\right).
\tag{20}
\]
The coefficient \([z^K y^t]P_S\) counts \(K\)-subsets of the available right stubs that create \(t\) new neighbors. This subset is uniformly random under uniform matching completion, so divide by \(\binom RK\) and sum over \(t\) with \(|U_S|+t<(1-\epsilon)dk\) to obtain exactly the conditional probability that \(S\) fails (18). The coefficients are computed by bivariate dynamic programming of polynomial size (\(z\)-degree at most \(R\le dn\), \(y\)-degree at most \(n\)); all coefficients and denominators have polynomial bit length. Summing over the at most \(2^n\) tested sets \(S\) yields the conditional expected integer count of bad sets exactly. All binomial denominators divide \(R!\), so even this exponential number of rational sums can accumulate via a common polynomial-bit denominator.

Expose matching edges one by one and choose an available port minimizing this conditional expected bad-set count. Its value never increases; (19) makes it less than one initially and hence the final actual integer count is zero. The number of edges and candidate choices is polynomial in \(n\) at fixed \(d\), so the total runtime is \(2^{O(n)}\operatorname{poly}(n)\). This constructs the precise expanders required by the source, with no appeal to checking only randomly sampled small sets.

For any fixed noise \(0<\delta<1/2\), take the odd fifth-power degree \(d\) sufficiently large to meet both (19) and [1, equation (19)] (the latter holds for all sufficiently large odd \(d\)). Choose their base width \(N\) a sufficiently large multiple of \(s^6\). Its successive powers-of-two widths retain the divisibility. One may use their layer-size schedule (20) with an integer \(M\ge2\) not exceeding \(\exp(N/(4d^{12/5}))\); the source's summability estimate (91) is unchanged or improved by taking the stage endpoint smaller. The source's reconstruction theorem then applies to these exact expanders, or use its Lemma 1 one-step estimate and finite all-correct initialization plus monotone coupling as in Section 6. Each needed expander has width \(O(\log r)\) for depth \(r\) and there are only \(O(\log\log r)\) distinct widths. Our \(2^{O(n)}\operatorname{poly}(n)\) construction therefore gives a deterministic polynomial-depth algorithm for their original expander-based family. Explicit repeated-layer edge output takes an additional polynomial factor. This alone resolves open problem 4 within the precise original construction; the distribution-weighted algorithm of Sections 2--6 is the further step resolving the smaller-degree open problem 5.

## 8. Prior, scope and references

We directly viewed [1], arXiv:1811.03946 manuscript, §II-B Theorem 3 and Proposition 2, their (11), (15), (18)--(20), and §VI concluding problems 4--5. The paper's exact source definition allows parallel independent BSC edges in the regular construction. The critical fixed gate maps and thresholds are classical/established; we are resolving the algorithmic construction questions, not claiming first discovery of those thresholds. The method of conditional expectations, configuration models, ordinary coefficient dynamic programming, and concentration inequalities are also classical. The distinct result is their combination in an exact transition-law conditional expectation construction at logarithmic width, yielding a consistent deterministic polynomial-depth graph at every parameter of open problems 4 and 5; the separate exact lossless-expander search is an independent resolution of problem 4. Existing explicit expander theory is adjacent but is not needed as a black-box new existence theorem here.

Prior screen on 25 December 2026: direct WRS full-text catalog of 12,635 versions gave zero result for '1811 03946', 'makur mossel polyanskiy broadcasting', 'broadcasting random directed acyclic graphs' and 'random dag majority processing'. Direct Hexagon search for '1811.03946', 'broadcasting random directed acyclic graphs', 'broadcasting DAG' and 'Makur' returned zero works. Direct Evidence Press structured index of 454 releases had no '1811.03946', 'broadcasting on random directed acyclic graphs' or 'broadcasting DAG'; broader author-name matches concerned other information-theory topics. Internal GitHub search returned zero for the source authors and title. Ordinary literature search returned the primary paper, coauthor Makur's thesis and adjacent known broadcast results, not an exact deterministic polynomial-depth construction solving these two source questions. These negative searches do not establish priority.

No conclusion is asserted for reconstruction above the specified thresholds, exact threshold equality, or optimality over arbitrary Boolean processing choices. No claim of efficiency polynomial in the logarithm of the depth, optimal exponents, simple (nonparallel) graph construction, or physical implementation is made. The theorem is a finite-algorithm mathematical construction in the primary source's multigraph model.

[1] A. Makur, E. Mossel and Y. Polyanskiy, *Broadcasting on Random Directed Acyclic Graphs*, IEEE Transactions on Information Theory, doi:10.1109/TIT.2019.2935772; arXiv:1811.03946 (original 2018, later journal version). https://arxiv.org/abs/1811.03946.

[2] A. Makur, *Information Contraction and Decomposition*, doctoral dissertation, Massachusetts Institute of Technology, 2019, chapter 5 (parallel exposition of the broadcasting questions).

[3] K. Azuma, *Weighted sums of certain dependent random variables*, Tohoku Mathematical Journal 19 (1967), 357--367 (classical bounded-difference martingale concentration).

[4] W. Hoeffding, *Probability inequalities for sums of bounded random variables*, Journal of the American Statistical Association 58 (1963), 13--30.
