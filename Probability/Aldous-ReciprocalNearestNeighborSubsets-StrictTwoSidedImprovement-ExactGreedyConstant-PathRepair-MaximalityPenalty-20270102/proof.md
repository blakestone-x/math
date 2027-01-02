# Largest reciprocal-nearest-neighbor subsets in random weighted complete graphs: strict improvements to both elementary bounds

January 2, 2027. Complete mathematical proof; scope and audit receipts in Section 7.

## 1. Exact problem and result

David Aldous, *Three open problems*, July 17, 2025, actual author slides [A], pp. 6–7, asks for the size of the largest subset of the vertices of a complete graph \(G_{2n}\) with iid continuous edge lengths in which every vertex has a reciprocal nearest neighbor (RNN). His source records the exact probability that all vertices of a prescribed even-size set are paired in this way, and reports an unspecified first-moment upper bound and greedy lower bound. It explicitly expects a linear limiting constant but does not prove its existence. We retain that full limit problem as open here.

Use \(N=2n\) vertices, and let \(V_N\) be the maximum cardinality of a subset all of whose vertices have reciprocal nearest neighbors, with nearest neighbors computed **inside the subset**. Since the edge lengths are iid continuous, their ordering is uniform and ties occur with probability zero. All results are distribution-free for iid atomless edge lengths; in the proof replace them by independent exponential random variables of rate one. A feasible subset is necessarily even-sized, and its unique nearest-neighbor pairing is a perfect matching.

Let \(H(x)=-x\log x-(1-x)\log(1-x)\) and let \(a_*\in(0,1)\) be the unique positive solution of
\[
 H(a_*)=a_*\log2.
\]
It lies between 0.7 and 0.9. Put
\[
 g_*=\exp[-\pi/(3\sqrt3)],\qquad
 \delta_-=\frac{e^{-6}}{300},\qquad
 \delta_+=\frac{e^{-6}}{12800}.
\]

**Theorem.** The exact edge-order greedy algorithm described in §2 selects \(G_N\) vertices with
\[
                         G_N/N\ \longrightarrow_P\ g_* .
\tag{1}
\]
There is a deterministic algorithm depending only on the weighted graph (early component repair followed by the same greedy algorithm) whose feasible size \(G_N'\) satisfies
\[
                  \liminf_{N\to\infty}\frac{G_N'}N
                          \ \ge g_*+\delta_-\quad\hbox{in probability}.
\tag{2}
\]
On the other hand,
\[
                    \mathbb P(V_N/N\ge a_*-\delta_+)\ \longrightarrow 0 .
\tag{3}
\]
In fact the probability in (3) decays exponentially. Consequently
\[
 g_*+\delta_-\ \le\ \liminf_N \frac{\mathbb E V_N}{N}
 \le\limsup_N\frac{\mathbb E V_N}{N}\ \le a_*-\delta_+ .
\tag{4}
\]
The statistic has the general concentration
\[
             \mathbb P(|V_N-\mathbb EV_N|\ge t)
                     \le2\exp(-t^2/(2N)),\qquad t\ge0.
\tag{5}
\]
In particular the normalized maximum's unresolved mean-limit existence is the only obstacle to convergence in probability to a constant. We prove strict improvements to the particular elementary greedy and first-moment bounds, not their optimal constants, and **do not** assert that \(V_N/N\) has a limit. Aldous's unpublished notes and unspecified other greedy algorithms are not claimed to have weaker constants.

The constructive algorithm may choose a predetermined early quantile of the iid edge law; for exponential lengths this is \(1/N\). Its output is feasible even if the threshold is not supplied in exponential coordinates. Since \(V_N\) depends only on ordering, the distribution-free lower bound on \(V_N\) follows under every iid atomless length law. If the law is known, the exponential quantile transform implements the algorithm itself; alternatively one may use the first approximately \(N/2\) edges as the early list, with an asymptotically immaterial threshold adjustment.

## 2. Exact greedy process and its deterministic limiting terminal value

Process edges in increasing order by their exponential lengths. Maintain three vertex states: free, selected, or abandoned. Initially every vertex is free. If an arriving edge joins two free vertices, accept it as their selected pair (both vertices become selected). If it joins a selected vertex and a free vertex, abandon the free vertex. All other arriving edges have no effect. A selected vertex remains selected, and an abandoned vertex never returns.

The selected vertices always form an RNN subset. Indeed each accepted pair edge is earlier than every edge between its endpoints and any different previously selected pair: otherwise the free endpoint would have been abandoned at that earlier edge (or, before the earlier pair was selected, its free endpoints would have been paired together, contradicting their status). The same argument applies to every future selected pair, with the roles reversed. More explicitly, an edge between two different eventual selected pairs cannot precede either pair's own acceptance time. If both endpoints were still free when the cross-edge arrived they would have been accepted together; if exactly one was selected the free endpoint would have been abandoned. So that cross-edge is strictly later than both partner edges. This is exactly the feasibility condition.

Write \(F_N(t),S_N(t)\) for the numbers of free and selected vertices after processing edges of length at most \(t/N\), where \(t\) is the rescaled time. At any instant, every edge between two free vertices and every edge between a free and selected vertex is unexposed. This follows because a currently free vertex was always free; if the other vertex was free at the edge's arrival, they would both have been selected, and if it was selected, the current free vertex would have been abandoned. Given the history, these unexposed edge times have independent exponential residuals by memorylessness. One can formally reveal the independent edge-clock processes only through their first arrival and use their independent strong Markov property at each successive finite order statistic.

Consequently \((F_N,S_N)\) is the exact continuous-time Markov chain, on rescaled time, with nontrivial jumps and rates
\[
 (F,S)\mapsto(F-2,S+2)\quad\hbox{at rate } \binom F2/N,
 \qquad
 (F,S)\mapsto(F-1,S)\quad\hbox{at rate } FS/N.
\tag{6}
\]
No edge event involving only other states can change (6). In density variables the limiting autonomous ODE is
\[
                 f'=-f^2-fs,\quad s'=f^2,\qquad f(0)=1,\ s(0)=0.
\tag{7}
\]
For clarity this follows directly without a general density-dependent process theorem: the conditional drifts of \((F_N/N,S_N/N)\) differ from the polynomial vector field (7) by \(O(1/N)\) uniformly on the state simplex. On each fixed time interval its compensated coordinate martingales have jumps at most \(2/N\), predictable quadratic variations in expectation \(O(T/N)\), by (6). Doob's \(L^2\) bound and Gronwall's inequality for the Lipschitz polynomial field on this simplex give uniform convergence in probability on every compact time interval to (7). The same proof applies from any random initial state whose two densities converge in probability to deterministic values, provided (6) applies conditionally on its initial information. In all cases \(f+s\le1\) and \(f'\le-f^2\), so \(f(t)\to0\). At any finite time the future number of additionally selected vertices is at most the number currently free. Thus first choosing large fixed time and then taking the finite interval LLN proves convergence in probability of the terminal selected density, with no interchange of uncontrolled limits.

We compute this terminal value for general initial state \(f\ge0,s\ge0\) with \(f+s\le1\). For \(f>0\), put \(r=s/f\). Then (7) gives
\[
 r'=f(1+r+r^2),\qquad
 \frac{d\log f}{dr}=-\frac{1+r}{1+r+r^2}.
\]
The antiderivative is
\[
 \int \frac{1+r}{1+r+r^2}\,dr
       =\tfrac12\log(1+r+r^2)
          +\tfrac1{\sqrt3}\arctan\frac{2r+1}{\sqrt3}.
\]
The selected component increases and eventually has a positive limit if \(f>0\) (its derivative is initially positive), while the free component tends to zero. Thus \(r\to\infty\). Solving and taking this limit gives the terminal selected density
\[
 \mathcal G(f,s)
      =\sqrt{f^2+fs+s^2}
        \exp\left[-\frac1{\sqrt3}
          \left(\frac\pi2-\arctan\frac{2s+f}{\sqrt3 f}\right)\right].
\tag{8}
\]
For \(f=0\) define \(\mathcal G(0,s)=s\), agreeing by continuity. At \((1,0)\) the angle is \(\pi/6\), proving (1). This is the exact value for this specified greedy procedure, rather than an assertion of first discovery of a greedy lower bound.

We will also need its monotonicity when free vertices are converted to selected ones at fixed total \(z=f+s>0\). Write \(x=s/z\). Formula (8) becomes
\[
 \mathcal G(z(1-x),zx)
   =z\sqrt{1-x+x^2}\exp\left[-\frac1{\sqrt3}
       \left(\frac\pi2-\arctan\frac{1+x}{\sqrt3(1-x)}\right)\right].
\]
For \(0\le x<1\), direct differentiation yields
\[
 \frac{d}{dx}\log[\mathcal G(z(1-x),zx)/z]
      =\frac{-1+2x}{2(1-x+x^2)}
          +\frac1{2(1-x+x^2)}
      =\frac{x}{1-x+x^2}.
\tag{9}
\]
Thus the terminal value strictly increases when any positive amount of free mass is converted to selected mass holding the total fixed, except for the trivial zero-length increment. For \(x\ge1/3\) its derivative with respect to the selected mass \(s=zx\) is at least \(1/10\): indeed \(\mathcal G/z\ge(\sqrt3/2)e^{-\pi/(3\sqrt3)}>1/3\), and \(x/(1-x+x^2)\ge1/3\); the product exceeds \(1/9\). These loose rational bounds can be seen directly from elementary estimates \(\pi<4,\sqrt3>5/3\), giving \(e^{-\pi/(3\sqrt3)}> e^{-4/5}>2/5\) (the latter follows from convexity of the exponential, \(e^{4/5}\le 1/5+4e/5<5/2\), using \(e<11/4\)) and \(\sqrt3/2>5/6\), hence their product exceeds \(1/3\). The endpoint follows by continuity.

## 3. Strict improvement of the constructive lower bound

Reveal the early graph of all edges of exponential length at most \(1/N\), which is the independent graph \(G(N,p_N)\) with \(p_N=1-e^{-1/N}\). In each isolated six-vertex path component, with its vertices named in path order
\[
                     e\;-\;c\;-\;a\;-\;b\;-\;d\;-\;g,
\]
mark it as a repair gadget if the central edge \(ab\) has the smallest of its five lengths, the two middle side edges \(ca,bd\) both precede the two outer edges \(ec,dg\). Conditional on the component being exactly this path, the five edge lengths are independent with the same truncated continuous law, so the order condition has probability \(1!2!2!/5!=1/30\). It does not depend on which orientation of the path was chosen.

Under the ordinary greedy process through early time \(t=1\), this component selects \(a,b\); the next two middle edges abandon \(c,d\); the later outer edges have one abandoned endpoint and leave \(e,g\) free. Its early state has exactly two selected, two abandoned, two free. Since the component is isolated in the early graph this conclusion holds regardless of the processing order in other components.

Instead select the two outer pairs \(ec,dg\) and abandon \(a,b\). Both pairs are reciprocal nearest neighbors within the new selected set: the path has no other edge among those four vertices, so every cross-edge between the two pairs has length \(>1/N\), greater than both partner edges. Across different early components every edge exceeds the threshold as well, so this local modification preserves feasibility with every other selected pair. The modified component has four selected and two abandoned vertices, no free vertices. Its net effect is exactly \(+2\) selected and \(-2\) free relative to the previous greedy output, with no change in the selected-plus-free count.

Let \(J_N\) be the number of marked isolated components. Its expectation is exactly
\[
 \mathbb E J_N=\frac{(N)_6}{2}\,
        p_N^5(1-p_N)^{10+6(N-6)}\,\frac1{30},
\tag{10}
\]
where \((N)_6=N(N-1)\cdots(N-5)\). There are \((N)_6/2\) choices of unordered path (only its reversal gives the same edge set), five required edges, ten absent internal edges, and \(6(N-6)\) absent edges to other vertices. Hence
\[
                  \mathbb E J_N/N\ \longrightarrow\ \eta=e^{-6}/60.
\tag{11}
\]
In fact \(J_N/N\to\eta\) in probability. To verify this, express \(J_N\) as the sum of path component indicators. Two distinct paths with overlapping vertex sets cannot both be isolated components; their covariance is nonpositive (distinct paths on the same set likewise cannot both occur). For disjoint paths their joint probability is the product of marginal probabilities multiplied by \((1-p_N)^{-36}\), because their 36 cross-edges were required absent twice in the product and once jointly; all other conditions are independent, including the marked internal ordering. The multiplicative factor is \(e^{36/N}=1+O(1/N)\). Therefore the variance is bounded above by \(\mathbb EJ_N+O((\mathbb EJ_N)^2/N)=O(N)\), proving the claim by Chebyshev.

Run the greedy process to early time 1, apply every marked repair, and then continue greedily in edge order. The repair only changes states inside its isolated early component, no free vertices remain in it, and all edges from its newly selected vertices to any still-free vertex are unexposed. For ordinary greedy states every free-free and selected-free edge is unexposed as proved above. Thus the entire modified system again has property (6) after time 1; conditional on all early data, unrevealed clocks retain independent exponential residual times. Accepted pairs from the repaired components have all their cross-edges to other selected pairs larger than the threshold; after time 1 the same chronological argument proves all additional pairs compatible with them. Hence this is an exact feasible algorithm, not an optimistic relaxation of the RNN constraints.

Put \(f_1=f(1),s_1=s(1)\) from (7). The densities after repair converge in probability to
\[
                       f_1-2\eta,\quad s_1+2\eta.
\]
The free density remains positive: (7) implies \(f'\ge-f\) since \(f+s\le1\), so \(f_1\ge e^{-1}\), whereas \(2\eta=e^{-6}/30\) is smaller. Also \(s_1\ge\int_0^1e^{-2t}dt=(1-e^{-2})/2>1/3\). In particular \(s_1/(f_1+s_1)>1/3\). The conditional LLN and terminal argument of §2 therefore show
\[
               G_N'/N\longrightarrow_P
                 \mathcal G(f_1-2\eta,s_1+2\eta).
\tag{12}
\]
Throughout the conversion of free to selected mass, the derivative (9) is at least \(1/10\). By the autonomous dynamics, \(\mathcal G(f_1,s_1)=\mathcal G(1,0)=g_*\). Thus (12) is at least \(g_*+2\eta/10=g_*+e^{-6}/300\), proving (2). The true improvement is larger than this deliberately simple lower estimate; no optimization of the threshold or path repairs is claimed.

If only ranks are supplied and the length law is unknown, reveal the first \(\lfloor N/2\rfloor\) edges instead. The number of edges with exponential length \(\le1/N\) has mean \(N/2+O(1)\) and variance \(O(N)\); the two early edge lists differ by \(O_P(\sqrt N)=o_P(N)\) edges. Changing a single edge in the early graph can destroy or create at most two isolated marked six-vertex components, since all such components are vertex-disjoint and a changed edge meets at most two of them; it does not change the relative internal order of any other existing component. Thus the number of marked gadgets differs by \(o_P(N)\), while the greedy state densities differ by at most twice the number of extra edge events divided by \(N\). The remaining relative ordering is conditionally uniform, or equivalently independent exponential residual clocks after the stopping order statistic, by memorylessness. The same proof of the conditional Markov continuation applies. This gives the completely rank-only algorithm with the same limiting lower bound.

## 4. Exact successful-subset weights and a maximality penalty

Fix a set \(A\) of \(m=2k\) vertices and a perfect matching \(M\) on it. Write \(w_1,\ldots,w_k\) for its partner-edge exponential lengths. The matching realizes an RNN subset exactly when every cross-edge between distinct matched pairs \(i,j\) exceeds \(\max(w_i,w_j)\). There are four such independent edges for each pair of pairs. Consequently the matching-event joint density of its partner weights, before normalizing, equals
\[
 \exp\left(-\sum_i w_i-4\sum_{i<j}\max(w_i,w_j)\right)
             \prod_i dw_i,\qquad w_i>0.
\tag{13}
\]
For sorted partner weights \(0<w_{(1)}<\cdots<w_{(k)}\), the exponent becomes \(-\sum_{j=1}^k(4j-3)w_{(j)}\), with density factor \(k!\) from sorting. Put \(\Delta_j=w_{(j)}-w_{(j-1)}\), \(w_{(0)}=0\). This triangular change of variables has determinant one and makes the exponent \(-\sum_j\lambda_j\Delta_j\), where
\[
              \lambda_j=\sum_{\ell=j}^k(4\ell-3)
                       =(k-j+1)(2(k+j)-3).
\tag{14}
\]
In particular its integral for this matching is
\[
 k!\prod_{j=1}^k\lambda_j^{-1}
              =\prod_{j=1}^k[2(k+j)-3]^{-1}.
\]
Different matchings cannot realize the same successful labeled subset simultaneously because each vertex has a unique nearest neighbor. There are \((2k-1)!!\) matchings. Thus the success probability is exactly
\[
 p(k)=\frac{(2k-1)!!(2k-3)!!}{(4k-3)!!},
\tag{15}
\]
as already stated by Aldous [A], not a new formula. We have used (13)–(14) to derive an additional conditional law: given success (and its particular matching), the sorted spacings \(\Delta_j\) are independent exponentials of rates \(\lambda_j\). By symmetry the same statement holds just conditioned on success. In particular
\[
                   W=\sum_i w_i=\sum_{j=1}^k(k-j+1)\Delta_j
\tag{16}
\]
is the sum of independent exponential random variables of rates \(2(k+j)-3\). Its mean tends to \(\frac12\log2\) by a Riemann sum, although for the following penalty only a uniform tail bound is needed.

For \(k\ge2\), each of those rates is at least \(2k-1\ge(3/2)k\). Using the exponential moment at \(\theta=k/2\) in (16), each individual MGF is at most \(3/2\), so
\[
      \mathbb P(W>1\mid A\text{ successful})
       \le \exp[-k(1/2-\log(3/2))].
\tag{17}
\]
This uses the exact conditional law, not an iid partner-weight assumption.

Now fix all weights within a successful set \(A\), including its matching, and examine the independent edges involving outside vertices. Call an outside vertex eligible if every edge from it to every vertex in the matched pair \(i\) exceeds \(\max(w_i,1/N)\). For one outside vertex this has exact probability
\[
                q=\exp[-2\sum_{i=1}^k\max(w_i,1/N)].
\]
If \(W\le1\), since \(2k\le N\),
\[
                 q\ge \exp[-2W-2k/N]\ge q_0=e^{-3}.
\tag{18}
\]
Eligibility events for distinct outside vertices depend on disjoint edge sets, hence are conditionally independent. Let \(C\) be their count and \(\ell=N-2k\) the outside size. If \(A\) is an inclusion-maximal successful subset, no two eligible vertices can have their connecting edge of length at most \(1/N\): if such a pair exists it can be adjoined to \(A\), because its own edge is shorter than every edge to the old subset and every old partner edge remains shorter than the new cross-edges. All outside-pair edges are independent of the eligibility events and the internal data.

Suppose \(0.7\le m/N\le0.9\). Then \(\ell\ge N/10\), \(k\ge0.35 N\). Conditional on \(W\le1\), the binomial Chernoff lower-tail estimate gives
\[
              \mathbb P(C<q_0\ell/2)\le e^{-q_0\ell/8}
                                               \le e^{-q_0 N/80}.
\tag{19}
\]
For the remaining event, \(C\ge q_0N/20\), so, for all sufficiently large \(N\), \(C-1\ge C/2\). Conditioned also on the eligible vertex identities, independence of their pair clocks gives
\[
  \mathbb P(\text{no eligible-pair edge}\le1/N)
   =\exp[-C(C-1)/(2N)]
   \le \exp[-q_0^2 N/1600].
\tag{20}
\]
Both inequalities are uniform over all internal partner weights with \(W\le1\). Combining them with (17) proves
\[
 \mathbb P(A\text{ successful and inclusion-maximal})
       \le p(k)\,3 e^{-\gamma N},
 \qquad
 \gamma=e^{-6}/1600,
 \qquad 0.7\le 2k/N\le0.9,
\tag{21}
\]
for all sufficiently large \(N\). To check the chosen \(\gamma\), \(q_0/80>\gamma\), and \(0.35(1/2-\log(3/2))>\gamma\), for instance \(\log(3/2)<5/12\) by integrating the reciprocal or alternating logarithm series, so the latter exponent exceeds \(0.35/12>1/1600\). This is a genuine additional exponential penalty forced by maximality, and does not rely on approximating correlations between different candidate subsets.

## 5. Strict improvement of the first-moment upper bound

From the exact formula (15) it also follows directly that
\[
 \frac{p(k+1)}{p(k)}=\frac{(2k+1)(2k-1)}
                              {(4k+1)(4k-1)}<\frac14
 \quad(k\ge1),
\]
with \(p(1)=1\). Thus \(p(k)\le4\cdot 2^{-2k}\), uniformly. The standard entropy binomial bound \(\binom Nm\le e^{NH(m/N)}\) yields the classical first-moment exponent
\[
                         B(x)=H(x)-x\log2.
\]
Strict concavity and \(B(0)=0,B(1)<0,B'(0+)>0\) give a unique positive zero \(a_*\), with \(B>0\) just below it and \(B<0\) beyond it. The elementary endpoint checks \(B(0.7)>0>B(0.9)\) can be made using the exact equivalent powers: \(B(0.7)>0\) iff \(2^7 7^7 3^3<10^{10}\), and \(B(0.9)<0\) iff \(2^9 9^9>10^{10}\). Both hold by integer multiplication. Also for \(x\in[0.7,0.9]\),
\[
       B'(x)=\log((1-x)/(2x))<0,\qquad |B'(x)|\le \log18<3.
\]

Choose \(\delta_+=\gamma/8=e^{-6}/12800\). This lies sufficiently below \(a_*-0.7\): for example the exact ratio \(10^{10}/(2^7 7^7 3^3)>2\) gives \(B(0.7)>\log2/10>10^{-2}\), and the bound \(|B'|<3\) gives \(a_*-0.7>1/300\), far larger than \(\delta_+\). For \(x\in[a_*-\delta_+,0.9]\),
\[
                    B(x)\le 3\delta_+=3\gamma/8<\gamma/2 .
\]
If \(V_N\) is at least \((a_*-\delta_+)N\), some successful inclusion-maximal subset has at least that size (in particular any maximum subset does). For those sizes up to \(0.9N\), apply (21) and the above entropy bound, sum over the at most \(N\) possible even sizes:
\[
 \mathbb P(\exists\text{ such maximal subset, size}\le0.9N)
              \le 12N\exp(-\gamma N/2).
\]
For sizes above \(0.9N\), the ordinary success probability alone suffices, since \(B\) is strictly decreasing there and \(B(0.9)<0\). Their probability is at most \(4N e^{NB(0.9)}\). This proves (3) with exponential decay. Compared to the positive zero \(a_*\) that results from the raw first moment, the gap \(\delta_+>0\) is strict. The tiny displayed numerical size reflects the loose uniform constants chosen to keep all estimates explicit; neither this penalty nor the lower procedure is optimized.

## 6. Concentration, expectation and boundary of the result

Regard the independent random inputs as \(N\) blocks: block \(i\) contains the lengths of all edges from vertex \(i\) to larger-index vertices. Changing one block can alter only edges incident to \(i\). From any feasible subset in the original graph, delete the vertex \(i\) and its reciprocal partner if \(i\) is present. Deleting a whole pair preserves the reciprocal nearest-neighbor property on all remaining pairs (nearest-neighbor comparisons only lose competitors). The remaining subset is therefore still feasible in the changed graph, since none of its internal edge lengths changed. If \(i\) was absent the original subset itself remains feasible. Hence the optimal size changes by at most two, in either direction. McDiarmid's bounded-difference inequality for these independent blocks gives (5), exactly with exponent \(-2t^2/(4N)\).

The upper and lower probability estimates imply (4) by boundedness \(0\le V_N/N\le1\); (2) refers to the feasible algorithm and hence lower-bounds \(V_N\). Equation (5) in particular gives \((V_N-\mathbb EV_N)/N\to0\) in probability, and even almost surely along any coupled sequence of these graphs by Borel–Cantelli applied to each fixed proportional deviation. But we have not proved the sequence \(\mathbb EV_N/N\) converges; that central part of Aldous's question remains open in this work. No inference of limit existence from concentration is made.

## 7. Sources, exact prior and verification

[A] David Aldous, *Three open problems*, July 17, 2025, actual author slides https://stat-www.berkeley.edu/~aldous/Talks/talk_coinflip.pdf , pp. 6–7, lines 74–129 of the PDF text: iid edge lengths, RNN definition, exact \(p(k)\) in (15), first-moment and greedy starting bounds, and explicit absence of a limit-existence argument. The double-factorial formula and generic two starting methods are credited, not claimed as new. His brief slides do not specify the exact greedy procedure or upper/lower numerical constants in the unpublished companion notes. Our bounds are proved against the specified chronological greedy and raw subset first moment, not against every potentially unpublished improved bound.

Related ordinary induced matchings in Erdős–Rényi graphs (e.g. *The largest hole in sparse random graphs*, RSA (2022), DOI10.1002/rsa.21078, and arXiv2610.40369 *Half-Optimal Induced Matchings in Random Graphs: Online and Low-Degree Algorithms*) require all cross-edges absent in a fixed-threshold graph; the present RNN feasibility depends on comparisons against each pair's own length, and these are not the same optimization. No first greedy algorithm, first-moment technique, exponential spacing law in general, or bounded-differences inequality is claimed.

Current direct and native dual gate 17:18 UTC: live AIRR 5,408 title/abstract records and live WRS 14,045 title records, two independently normalized statement-only queries (reciprocal nearest neighbor, iid random complete weighted graph, maximum subset/greedy/limit; mutual nearest, induced matching, weighted random graph). Closest native ARR-6TF maximal induced matchings in connected graphs and WRS-P012668 induced matchings in central graphs, P012380 nearest-neighbor correlation, P002873 reciprocal-lattice resonance are distinct. Direct current/Hexagon searches returned the exact Aldous slides and literature on unweighted induced matchings, no exact strict two-sided improvement for this specified model. Own broad path aliases for reciprocal/mutual nearest neighbors and RNN surfaced only the distinct Aldous nearest-unvisited-vertex walk and uniform nearest-neighbor coverage projects; director own current gate main 46425cb confirmed no exact matching own work across complete Combinatorics, Discrete Mathematics, Graph Theory, Optimization, Probability, Statistics and Theoretical Computer Science subtrees. No priority or external-review claim.


Independent cold audits: discovery and combinatorics independently reconstructed and accepted the full 26,046-byte mathematical draft; the director independently accepted the same proof, including memorylessness, ODE terminal invariant, isolated-path repair, exponential spacings, maximality penalty, and bounded-difference concentration. Final changes are audit and source wording only. No external review or priority guarantee.
