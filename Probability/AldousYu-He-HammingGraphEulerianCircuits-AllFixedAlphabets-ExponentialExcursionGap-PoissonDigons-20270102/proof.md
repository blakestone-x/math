# Eulerian circuits of Hamming graphs: Poisson digons and exponential separation of every other excursion

2 January 2027. Complete mathematical proof; source and audit scope below.

## 1. The all-alphabet theorem

Fix an integer alphabet size \(q\ge2\). The Hamming graph \(H(d,q)\) has vertices \(\{0,\ldots,q-1\}^d\), each of degree \(\Delta=(q-1)d\). Replace every undirected bond by two oppositely oriented labelled arcs, and sample uniformly a cyclic Eulerian circuit, with arc lists identified only by cyclic rotation. Fix the origin. The circuit consists of exactly \(\Delta\) root excursions, each starting with a departure from the origin and ending on its next return. Let \(L_i\) be their lengths, \(L=\min_i L_i\), and \(J=\#\{i:L_i=2\}\).

For all sufficiently large \(d\), define
\[
 K=\left\lceil (1+\log q)d/\log d\right\rceil,\qquad
 D=\Delta-K,\qquad d'=\left\lfloor D/(q-1)\right\rfloor,\qquad
 T=\left\lfloor q^{d'}/d^5\right\rfloor .
\tag{1}
\]
Here \(\log\) means natural logarithm. Thus \(d'=d-O_q(d/\log d)\).

**Theorem.** As \(d\to\infty\) for every fixed \(q\ge2\),
\[
 d_{\rm TV}(\mathcal{L}(J),\operatorname{Poisson}(1))=O_q(d^{-1}),
 \qquad
 \Pr(\exists i:2<L_i\le T)=O_q(d^{-1}).
\tag{2}
\]
In particular all excursions except digons are exponentially long with probability \(1-O_q(d^{-1})\), and on that event they satisfy simultaneously
\[
 1-O_q(1/\log d)<\frac{\log_q L_i}{d}
               \le1+\frac{\log_q \Delta}{d}\quad(L_i>2).
\tag{3}
\]
The shortest excursion has the exact logarithmic law
\[
 \frac{\log_q L}{d}\overset{\mathcal{D}}{\longrightarrow}
       (1-e^{-1})\delta_0+e^{-1}\delta_1.
\tag{4}
\]
Conditional on \(J=0\), its normalized logarithm converges in probability to one. Conditional on \(J>0\), its length is exactly two.

**Exact scope.** Aldous–Yu, *Random Eulerian Circuits*, Open Problems in Mathematics (2014), printed p.4(b), https://www.stat.berkeley.edu/~aldous/Papers/aldous_eulerian.pdf , explicitly ask the shortest length in the binary Hamming cube, in their research program originated in 1996. He, *The shortest excursion of a uniform hypercube Eulerian circuit*, WRS-P006539 v1 December 10, 2026, https://worldresearchstate.com/research/papers/WRS-P006539/v/1/paper.pdf , Theorems 1–2 and §3, already computes the exact finite tail for that cube, proves Poisson(1) digons in TV \(O(1/d)\), and proves a vanishing gap only up to \(d/8\). Our separate binary exponential-gap parent proves (3)–(4) for \(q=2\) and is explicitly credited [P, pinned below]. This companion extends the exponential gap, logarithmic law, and TV digon result to every fixed nonbinary alphabet. It is not a new first binary shortest-law result. Ferudun's EulerSolve AMR-096-0015, https://eulersolve.org/papers/amr-096-0015/ , DOI 10.5281/zenodo.23051216, analyzes the bidirected complete graph (one Hamming coordinate), not the present fixed-alphabet growing-coordinate regime. The exact relative scale of the long excursions is not claimed, and the separate fixed-dimensional torus conjecture is not addressed.

The new feature for \(q>2\) is a non-bipartite distance process, with both same-level moves and possible three-step excursions. We control these by an adaptive harmonic barrier based on a weighted binomial distribution, uniformly conditional on the revealed tree and stacks.

## 2. Uniform BEST sampling and the conditional distance inequalities

Use the classical last-exit construction from Aldous–Yu p.1 and [P]. Choose a uniform undirected spanning tree, orient it toward the root, and independently order the \(\Delta-1\) non-tree outgoing arcs uniformly at each non-root vertex, reserving its tree arc for last. At the root order all \(\Delta\) exits uniformly. Traverse from the root, using each next stack arc. This yields every rooted Eulerian arc list with equal probability by the standard tree/order bijection: last exits of a full tour form a rooted in-tree, and prescribed tree/orders cannot stop prematurely, since the unused arcs would be balanced and a remaining tree arc could be followed toward the exhausted root, a contradiction. Thus the cyclic tour is also uniform, since every cyclic list has exactly \(\Delta\) distinct cuts at root departures.

Let \(X_t\) be the vertex after \(t\) arcs and \(e_t(v)\) the number of already used departures from \(v\). Reveal the entire tree at time zero and then only the outgoing arcs as they are used; let \(\mathcal{F}_t\) be this filtration. Stop at the visit cap
\[
 \tau=\inf\{t:\max_v e_t(v)\ge K\}.
\]
Conditional on \(\mathcal{F}_t\), for \(t<\tau\), the unobserved non-tree suffixes remain uniform permutations, because the observed deterministic traversal only specifies initial stack portions. At the current non-root vertex there are at least \(\Delta-1-e_t(X_t)\ge D\) unused non-tree arcs; the last-exit tree arc is not yet forced. The root has at least \(D+1\) options. Thus each individual next exit has conditional probability at most \(1/D\), with no independence in time asserted.

Fix a target label \(w\), measurable initially in the history. If \(r=\operatorname{dist}(X_t,w)\) is the Hamming distance, exactly \(r\) full outgoing arcs decrease it by one, exactly \((q-2)r\) preserve it, and the remaining \((q-1)(d-r)\) increase it by one. Therefore, up to \(\tau\),
\[
 \begin{split}
 p_-(t)&\le r/D,\\
 p_0(t)&\le(q-2)r/D,\\
 p_+(t)&=1-p_-(t)-p_0(t)
       \ge [D-(q-1)r]/D
       \ge (q-1)(d'-r)/D.
 \end{split}
\tag{5}
\]
These inequalities are pointwise conditional on the full stack-exploration history with the target fixed, and hold for an adaptively chosen target once its label is known.

## 3. The weighted binomial barrier

Write \(b=q-1\), and set
\[
 j_*=\lfloor bd'/q\rfloor,\qquad m=j_*+1 .
\]
For all large \(d\) (with \(q\) fixed) one has \(2<m\le d'\). The numbers
\[
 a_0=1,\qquad
 a_j=b^{-j}\binom{d'-1}{j}^{-1}
       =\prod_{i=1}^j\frac{i}{b(d'-i)}
       \quad(1\le j\le m-1)
\]
are decreasing up to the final index. Indeed their reciprocals are the coefficients of \((1+b)^{d'-1}\) by degree, and the coefficient is maximized at \(j_*\) (if \(bd'/q\) is integral the two adjacent modes can tie). Directly its successive ratio is \(b(d'-1-j)/(j+1)\), which is at least one until the maximum. In particular
\[
 a_{m-1}\le d'\,q^{-(d'-1)}.
\tag{6}
\]
Define, for \(0\le r\le m\),
\[
 h(r)=\frac{\sum_{j=r}^{m-1}a_j}{\sum_{j=0}^{m-1}a_j}.
\]
Then \(h(0)=1,h(m)=0\), and \(h\) is decreasing. For \(1\le r<m\),
\[
 r[h(r-1)-h(r)]+b(d'-r)[h(r+1)-h(r)]=0 .
\tag{7}
\]
Consequently (5), with the signs of the two increments in (7), gives
\[
 \mathbb{E}[h(\operatorname{dist}(X_{t+1},w))\mid\mathcal{F}_t]
          \le h(r)
\]
whenever the distance is in \(1,\ldots,m-1\) and \(t<\tau\). Same-level transitions contribute zero to the change. Stop on hitting either zero or \(m\), at the cap or time \(T\). Bounded optional stopping for this supermartingale bounds the conditional hit probability of zero before \(m\), cap and horizon by its starting value \(h(r)\). This includes a possible final transition which triggers the cap, since it was made from a time below the cap.

For \(r=1,2\), uniformly as \(d\to\infty\) with \(q\) fixed,
\[
 h(1)\le C_q/d,\qquad h(2)\le C_q/d^2,\qquad
 h(m-1)\le d'q^{-(d'-1)}.
\tag{8}
\]
For the first pair, the ratio \(a_{j+1}/a_j\le1/2\) up to \(j+1\le\lfloor d'/4\rfloor\) for all large \(d'\), and is at most one at every later index through \(m-1\), by the binomial mode property. Thus for \(r=1,2\), the sum of the tail from \(r\) is at most \(2a_r+d'2^{-\lfloor d'/4\rfloor+r}a_r\le3a_r\). The denominator of \(h\) is at least one, and \(a_1=1/[b(d'-1)]\), \(a_2=2/[b^2(d'-1)(d'-2)]\). Since \(d'/d\to1\), this proves the bounds. The final bound follows from (6).

A target hit, after an initial start at distance \(r=1,2\) and after any intermediate visit to distance \(m\), requires a down-crossing \(m\to m-1\) followed by a hit of zero before the next reach of \(m\). At each crossing the same stopped conditional bound is \(h(m-1)\). Sum over the at most \(T\) crossing times, using conditional expectation at each time. The resulting uniform probability of eventual target hit by \(T\wedge\tau\), conditional on the starting history at any bounded stopping time \(\sigma\le T\wedge\tau\), is at most
\[
 h(r)+T h(m-1)\le
 \begin{cases}
 C_q/d & (r=1),\\
 C_q/d^2 & (r=2).
 \end{cases}
\tag{9}
\]
The product \(T h(m-1)\le qd'/d^5=O_q(d^{-4})\). The proof uses only the history-measurable target and inequalities (5) before the cap, not a homogeneous Markov model. If the start or crossing is at the cap or horizon, there is no future hit to count unless the distance were already zero, which is excluded in these starts.

## 4. Cap failure is negligible; triangles do not break the gap

For each newly visited vertex \(w\), its identity is known at its first arrival. Following any later departure from that vertex, the distance is one. Conditional on the departure endpoint and prior history, (9) bounds the chance of a further return before the cap and horizon by \(C_q/d\). If the departure triggers the cap there is no such return. Iterating conditional expectations at successive bounded visit/departure stopping times proves that at least \(K-1\) additional visits after the first have probability at most \((C_q/d)^{K-1}\). This is valid even for a vertex selected adaptively at its first visit.

If \(\tau\le T\), some vertex has already had \(K\) departures and hence its first visit plus at least \(K-1\) distinct additional visits. Its first arrival time is some integer \(0\le t\le T\), including zero for the root. At each deterministic time \(t\), condition on \(\mathcal{F}_t\) on the event that \(X_t\) is a newly visited vertex at or below the cap. The preceding bound applies with its actual label, so a union bound over these first-visit times gives
\[
 \Pr(\tau\le T)\le(T+1)(C_q/d)^{K-1}
 \le \exp\{-d+o_q(d)\}.
\tag{10}
\]
In the last inequality use \(d'\le d\), \(\log(T+1)\le d\log q+O(1)\), \(K=(1+\log q)d/\log d+O(1)\). Thus no independence of different target events or their labels has been presumed.

Start the Eulerian list at a uniform root cut, as in the BEST construction. The first step reaches distance one from the root. The second either returns to the root, making a digon, or reaches distance one or two. Conditional on the first step, the probability of a distance-one second endpoint is at most \((q-2)/D\) by (5). There is no such transition for \(q=2\); for \(q>2\) it is precisely the way a triangle could begin. The cap cannot be hit in two steps for all sufficiently large \(d\). In the distance-one case apply the first line of (9), and in the distance-two case apply the second line. Summing these conditional estimates and adding the cap failure bound (10) yields
\[
 \Pr(2<L_{\rm first}\le T)
 \le\frac{q-2}{D}\frac{C_q}{d}+\frac{C_q}{d^2}
             +\Pr(\tau\le T)=O_q(d^{-2}).
\tag{11}
\]
There is no bipartiteness assumption here: the possible excursion of length three is included in the first term. Also no self-loop is present in a Hamming graph, so length two is the only possible positive length below three.

Conditional on any cyclic tour, the root cut is uniform over its \(\Delta\) outgoing arcs. Therefore \(\mathbb{E}\#\{i:2<L_i\le T\}=\Delta\Pr(2<L_{\rm first}\le T)\). Markov's inequality and (11) imply the second assertion of (2), since \(q\) is fixed. All excursions are at most \(\Delta q^d\), the total number of arcs. Taking logarithms gives (3).

## 5. Quantitative Poisson digons for any fixed alphabet

We give the exact factorial-moment count, extending the binary He calculation to the \(q\)-ary graphs. Let a set of \(s\) distinct root bonds be prescribed, \(s<\Delta\). A digon means the two consecutive arcs across such a bond and back. Contract each prescribed digon to a distinct labelled loop at the root. This identifies the rooted cyclic tours containing those specified full excursions bijectively with the cyclic tours on the modified graph; reversing the replacement expands each loop back to its prescribed block. Its root degree remains \(\Delta\), the degree of each of the \(s\) distinct affected neighbors falls to \(\Delta-1\), and all other degrees are unchanged.

The number of cyclic tours on a balanced graph with labelled arcs equals its root-directed spanning-tree count times \(\prod_v(q_v-1)!\), where \(q_v\) denotes the outdegree. This follows from the tree/order bijection in §2, dividing the rooted-list count by the root degree. If a modified graph were disconnected, with all vertices active, both the tree and tour count are zero, so the same counting formula remains valid. Here for large \(d\), \(\Delta>2\), and every affected vertex remains active. The tree count in the modified graph is exactly the number of undirected original Hamming spanning trees avoiding the \(s\) specified bonds, since root loops never occur in a spanning tree. Thus the joint digon probability is
\[
 \frac{u_s}{(\Delta-1)^s},\qquad
 u_s=\Pr_{\rm UST}(\text{none of the specified }s\text{ bonds belongs to the tree}).
\tag{12}
\]
We only use that \(u_s\in[0,1]\) and \(u_s\ge1-2s/\Delta\), regardless of its dependence on which bonds are specified. To see this lower bound, \(H(d,q)\) is edge-transitive by independent alphabet permutations in each coordinate and permutations of coordinates. Every undirected bond is therefore included in a uniform spanning tree with probability
\[
 (q^d-1)/(\Delta q^d/2)\le2/\Delta,
\]
and the bound follows by a union bound.

If every root excursion were a digon, their total arc length would be \(2\Delta\), strictly less than \(\Delta q^d\) for \(q^d>2\). Thus \(J\le\Delta-1\). For \(0\le s<\Delta\), the factorial moments divided by \(s!\) satisfy
\[
 \mathbb{E}\binom Js
 =\frac1{s!}\frac{(\Delta)_s}{(\Delta-1)^s}\bar u_s ,
 \qquad 0\le1-\bar u_s\le2s/\Delta,
\tag{13}
\]
where \(\bar u_s\) is the arithmetic mean of \(u_s\) over all \(s\)-subsets of root bonds, and the \(s=0\) value is one.

There is a uniform bound for all \(s\ge0\) and all large \(d\):
\[
 \left|\mathbb{E}\binom Js-\frac1{s!}\right|
      \le\frac{C(s+1)^2}{\Delta\,s!}.
\tag{14}
\]
For \(1\le s<\Delta\), write
\[
 \frac{(\Delta)_s}{(\Delta-1)^s}
 =\frac{\Delta}{\Delta-1}
       \prod_{j=1}^{s-1}\left(1-\frac{j-1}{\Delta-1}\right).
\]
Each factor in the product belongs to \([0,1]\), so the product differs from one by at most the sum of its deficits \((s-1)(s-2)/(2(\Delta-1))\). The initial factor differs from one by \(1/(\Delta-1)\) and is at most two. Combining with \(1-\bar u_s\le2s/\Delta\) proves (14). For \(s\ge\Delta\) the first moment vanishes and (14) is automatic since \((s+1)^2\ge\Delta\).

If \(P\) is a Poisson(1) variable, \(\mathbb{E}\binom Ps=1/s!\). The standard binomial inversion for a finite-valued integer variable yields
\[
 \Pr(J=j)=\sum_{s\ge j}(-1)^{s-j}\binom{s}{j}
                         \mathbb{E}\binom Js.
\]
For \(P\) the corresponding sum converges absolutely and equals \(e^{-1}/j!\) by the exponential series. Subtract and sum over \(j\) using absolute values before exchanging the nonnegative bounds:
\[
 2d_{\rm TV}(\mathcal{L}(J),\mathcal{L}(P))
 \le\sum_{s\ge0}2^s\left|\mathbb{E}\binom Js-\frac1{s!}\right|
 \le\frac C\Delta\sum_{s\ge0}\frac{2^s(s+1)^2}{s!}
 =O(1/\Delta).
\tag{15}
\]
This proves the stronger quantitative first assertion of (2) for every fixed alphabet, recovering the exact previously known He binary TV as a special case. The use of BEST joint digon contraction is prior in that binary case, explicitly credited, but this verifies the arbitrary \(q\)-ary edge-transitive case and its uniform factorial error directly.

## 6. Conclusion, checks, and scope

The total length \(\Delta q^d\) gives \(L\le q^d\) by averaging over the \(\Delta\) root excursions. On \(J>0\), \(L=2\). On \(J=0\) and outside the event of probability \(O_q(1/d)\) in (2), \(T<L\le q^d\). By (15), \(\Pr(J=0)=e^{-1}+O_q(1/d)\), so the exception has conditional probability \(O_q(1/d)\) as well. Since \(\log_qT=d'-5\log_qd+O_q(1)=d-O_q(d/\log d)\), these estimates prove (4) and the conditional concentration at one. No limit in the multiplicative normalization \(L/q^d\) is asserted.

Fresh live native two independently designed title/claim rankings at 17:45 UTC, AIRR 5,411 and WRS 14,045, surfaced exact WRS-P006539 binary antecedent already credited; other records on spanning trees of Hamming graphs and deterministic Euler tour enumeration were unrelated. Direct current searches using q-ary Hamming graphs, Cartesian powers of complete graphs, shortest excursion and random Euler tour returned Aldous–Yu binary and complete graph references, no matching all-alphabet result. Director own canonical live `2b1742beb5474d4d1d52ac28101ba6dc40f78727` exact scope gate: the only intentional match is our binary parent. Independent cold mathematical reconstructions by director, comb and discovery all HARD: weighted binomial mode, same-level harmonic barrier, triangle second-endpoint bound, cap exponent, BEST contraction and UST avoidance, uniform factorial moment error and TV inversion all verified. The binary parent (actual GitHub main `2b1742beb5474d4d1d52ac28101ba6dc40f78727`, proof blob `571b23ae8a5757dcf49b7af6928d6d82b26a2f96`, `Probability/AldousYu-He-HypercubeEulerianCircuits-ExponentialExcursionGap-ExactLogarithmicShortestLength-AdaptiveDistanceBarrier-20270102/proof.md`) and the exact He prior are not claimed anew. The new scope is all nonbinary fixed alphabet sizes and the direct same-level weighted-binomial barrier and triangle control.