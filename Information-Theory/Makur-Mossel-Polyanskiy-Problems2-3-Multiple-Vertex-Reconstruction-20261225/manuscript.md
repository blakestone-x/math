# Multi-vertex reconstruction impossibility in random broadcasting DAGs, including the two-input threshold

**Mathematical research note, 25 December 2026. AI-assisted proof, independently internally audited as described below. No first-priority, external peer-review, or formal-verification claim.**

## Verification record

The mathematical text below is unchanged from the exact reviewed manuscript of 27,370 UTF-8 bytes, SHA-256 `d1984d95c9343e07bee881277268a9ea71fa1a6499309565b2b5d11055906586`. Two independent AI-based mathematical reviews passed that manuscript on 25 December 2026. The first review was performed by an agent who authored only the separate deterministic Problems 4–5 construction, not this random-DAG converse; its 8,248-byte review receipt has SHA-256 `08817634216efebeb67b65e68ae19f65a89eca3b03c2c62c0a575f0bfb08f8e6`. The second independent review was performed by the research director; its 1,445-byte receipt has SHA-256 `0f64d3a2f1be088673efbda434023583c2883ba1b4cc8b6841078e53402af446`. Both verified the exact source scope, imported formula contraction, product-TV estimate, collision bound, graph-adaptive logarithmic-width proof, the d=2 threshold including equality, and the limited even d≥4 consequence. Neither identified a mathematical correction. Their reviews are internal, not human expert peer review, and no formal Lean certification is claimed. This version updates only the title-page status and prior/verification record; all mathematical statements and proofs are unchanged.

## 1. Source problem and scope

Anuran Makur, Elchanan Mossel and Yury Polyanskiy, *Broadcasting on Random Directed Acyclic Graphs*, IEEE Transactions on Information Theory, DOI 10.1109/TIT.2019.2935772, arXiv:1811.03946v3 (https://arxiv.org/pdf/1811.03946), Proposition 1 part 2 proves that, at noise δ at or above the majority threshold for odd d≥3, a specified single vertex in a deep layer cannot reconstruct the root, even with knowledge of the entire graph and arbitrarily graph-dependent processing functions. Their assumptions are lim_{k→∞} L_k=∞ and R_k=inf_{n≥k}L_n=O(d^{2k}). Section VI item 2 (PDF p.24) asks to extend this to two or more vertices. Item 3 asks for an analogous result at even fan-in, in particular d=2 using the potential method of Unger. We prove the fixed-multiple-vertex extension of Problem 2, including growing sample sizes in explicit ranges, and the d=2 part of Problem 3 at its exact threshold. The general even d≥4 sharp-threshold question and all-layer reconstruction remain open here.

The source model for this paper is the **random** DAG of their Section I-C: each non-root vertex independently chooses its d incoming parents uniformly with replacement from the preceding layer, across all vertex ports and layers. Each edge is an independent BSC with crossover δ∈(0,1/2). Each nonroot vertex applies a deterministic Boolean function of its received d bits, allowed to depend arbitrarily on the entire graph. The graph G is independent of the unbiased binary root. The decoder may know G, including processing-function choices, but not realized channel noises. This manuscript concerns that random model, not the deterministic regular graph constructions in the companion paper addressing Problems 4 and 5.

Write
\[
 {\cal V}_k(S,G)=\|\mathcal L(X_{k,S}\mid X_0=1,G)
                  -\mathcal L(X_{k,S}\mid X_0=0,G)\|_{\rm TV},
\]
for a set S of vertices in layer k. Conditional distributions given an exact graph are taken in the finite-depth channel experiment with processing functions fixed by G. With the unbiased root, the optimal conditional reconstruction error is \((1-{\cal V}_k(S,G))/2\). Expected TV convergence to zero implies vanishing reconstruction advantage and, by Markov's inequality, impossibility on all but a vanishing fraction of graph realizations.

For odd d≥3 let
\[
 \delta_{\rm maj}(d)=\tfrac12-\frac{2^{d-2}}{\lceil d/2\rceil
       {d\choose\lfloor d/2\rfloor}},
\]
and put \(\beta=(3-\sqrt7)/4\), the alternating-AND–OR threshold for d=2. Define the following regimes:
* odd d≥3 and \(\delta\ge\delta_{\rm maj}(d)\);
* d=2 and \(\delta\ge\beta\).

### Theorem 1 (specified observation sets)

In either indicated regime, assume only \(L_k\to\infty\) (not the source's additional \(R_k=O(d^{2k})\)). For every fixed t≥1, any deterministic sequence \(S_k\subseteq [L_k]\) with \(|S_k|\le t\), and every graph-dependent collection of processing functions,
\[
 \lim_{k\to\infty}\mathbb E_G{\cal V}_k(S_k,G)=0 .
\]
In particular this extends Proposition 1 to two or any fixed number of specified vertices in odd d, and gives the d=2 result for arbitrary binary Boolean gates including equality at its critical threshold. It is uniform over processing choices. It does not assert impossibility given the entire growing layer.

More precisely, there exists a deterministic bound \(B_m(d,\delta)\to0\), independent of all Boolean processing choices, such that for any integer \(1\le m\le k\) and deterministic \(S_k\) of size t_k≥1,
\[
 \mathbb E_G{\cal V}_k(S_k,G)
 \le C_d\, \frac{t_k^2 d^{2m}}{R_{k-m}}
         + C_{d,\delta}\sqrt{t_k}\,B_m(d,\delta).
 \tag{1}
\]
If \(k-m=0\), \(R_0\) is interpreted as \(\inf_{n\ge0}L_n\) with \(L_0=1\); the bound is valid albeit usually trivial. Constants do not depend on k, m, t_k, gate choices or S_k. The explicit decay bounds are
\[
 \begin{array}{ll}
 B_m(d,\delta)\le C_d m^{-1/2},
     & d\ge3\text{ odd},\ \delta=\delta_{\rm maj}(d);\\
 B_m(d,\delta)\le \rho^{m-1},\quad
 \rho=(1-2\delta)/(1-2\delta_{\rm maj}(d))<1,
     & d\ge3\text{ odd},\ \delta>\delta_{\rm maj}(d);\\
 B_m(2,\delta)\le C_\delta
       ((1-2\delta)/(1-2\beta))^m,
     & \delta>\beta.
 \end{array}
 \tag{2}
\]
At d=2, δ=β we use the qualitative convergence \(B_m\to0\) supplied by the potential proof below; no polynomial rate is asserted at that boundary.

For example at \(L_k=\Theta(\log k)\) and the critical odd-d threshold, every deterministic \(t_k=o(\log\log k)\) specified observation set has vanishing expected TV. Above the odd-d threshold, for every fixed
\[
 0<a<\min\{1/4,-\log\rho/(2\log d)\}
\]
the same holds for \(t_k=O((\log k)^a)\). The analogous assertion above the two-input threshold uses \(d=2\) and \(\rho=(1-2\delta)/(1-2\beta)\). General sufficient growth conditions are the two terms in (1) tending to zero for some choice of m=m(k). These are proved sufficient ranges, not necessary or sharp maximal sample sizes.

### Theorem 2 (graph-selected fixed observation sets)

In either indicated regime, if \(L_k=\Theta(\log(k+1))\), then for every fixed integer t≥1,
\[
 \lim_{k\to\infty}\mathbb E_G\left[
     \max_{\substack{S\subseteq[L_k]\\ |S|\le t}}
     {\cal V}_k(S,G)\right]=0 .
 \tag{3}
\]
In particular a decoder choosing which ≤t vertex labels to observe based on the entire graph cannot reconstruct even when its selected backward neighborhoods intersect. The bound applies uniformly to arbitrarily graph-dependent gates. We do not assert (3) for all irregular width sequences in Theorem 1: the proof of (3) uses local comparability of logarithmic widths. The distinction between graph-selected and predetermined output labels is explicit.

### Prior

The primary source's Appendix A derives a uniform binary-input-pair TV bound for one collision-free backward formula, using the noisy-formula contraction of Evans and Schulman (2003), itself extending Hajek and Weller (1991). We credit that exact lemma, the tree collision argument, and the scalar map. Our first extension uses a disjoint backward forest and product-divergence control; the graph-selected extension requires a bounded-repeat argument and a collision-free depth interval, not a false assertion that every selected forest is disjoint.

For d=2, F. Unger, *Noise threshold for universality of 2-input gates*, IEEE Transactions on Information Theory 54 (2008), 3693–3698, arXiv:0711.0351v2 (https://arxiv.org/pdf/0711.0351), Theorem 1 and Lemma 1 establish the exact noisy-formula threshold and weighted bias contraction. This prior theorem is an imported ingredient, as MMP explicitly suggests. We apply its lemma to any two deterministic assignments of the full cutoff layer, not only to a single changing input bit. The proof does not claim to improve Unger's formula threshold or solve the threshold problem for general circuits.

The separate manuscript on Problems 4 and 5 constructs deterministic logarithmic-width networks below the thresholds and is not part of the present random-model impossibility proof. It has its own audit trail. This manuscript does not resolve source Problem 1 about processing-independent reconstruction from the entire random layer.

Priority screening, 25 December 2026: the direct prior gate for MMP 1811.03946 in the Problems 4–5 companion found zero exact source/full-text WRS hits and no matching direct Hexagon or Evidence Press records. An additional independent direct WRS search for Makur Mossel Polyanskiy and random DAG several vertices reconstruction returned zero matching records. The targeted live Hexagon query "single vertex broadcast reconstruction" returned zero; the Evidence Press direct releases index had no occurrences of broadcasting DAG, single vertex reconstruction, or Makur. Conventional targeted author/source searches for multi-vertex / single-vertex reconstruction after the primary work found the original paper, Unger's underlying noisy formula result and related broadcast/circuit literature, not this exact fixed-multiple-vertex result. Internal repository search before the companion found no matching source other than the present research. These screens are provisional; they cannot certify priority.

## 2. Two noisy-formula contraction ingredients

All statements in this section are conditioned on a fixed collision-free ancestry and on either of two deterministic configurations x^0,x^1 of the layer at its bottom. There is no independence assumption on the actual earlier DAG state. Conditional on these deterministic configurations and the graph, inputs to distinct subtrees use disjoint independent edge noises.

Add an auxiliary independent BSC(δ) above each observed top output. For each non-top ancestral vertex, regard its outgoing edge BSC as occurring **after** its noiseless gate instead of as the input BSC of the next gate. Because we have a tree, the resulting noisy-wire model is exactly a formula with independent δ-noisy output gates; its bottom leaves are deterministic assignments followed by independent BSC noise. This is the exact transformation in MMP Appendix A. If Y is an observed top output of the original unmodified formula and \(\widetilde{Y}\) its value after the extra BSC, then for Bernoulli laws under the two assignments,
\[
 \|\mathcal L(\widetilde{Y}\mid x^1,G)-
       \mathcal L(\widetilde{Y}\mid x^0,G)\|_{\rm TV}
     =(1-2\delta)\|\mathcal L(Y\mid x^1,G)-
       \mathcal L(Y\mid x^0,G)\|_{\rm TV}.
 \tag{4}
\]
Thus bounds on the noisy formula top transfer to the actual pre-extra-BSC output (δ<1/2). The auxiliary BSCs are only used to invoke formula lemmas; we never invert a product channel.

### Odd d, including criticality

Let \(h(p)=\mathbb P(\operatorname{Bin}(d,p)\ge(d+1)/2)\) and \(g(x)=h(\delta+(1-2\delta)x)\). MMP Appendix A Lemma 2 (Evans–Schulman) states the closed contraction region for all Boolean d-input δ-noisy gates when d odd and δ≥δmaj; its application to the two arbitrary deterministic bottom-layer assignments gives Eq.(111) in that paper. In particular for any depth-m collision-free formula and any x^0,x^1 as above, the single pre-extra-BSC output difference is bounded by
\[
 \frac{1-2(\delta+(1-2\delta)\,g^{\circ(m-1)}(0))}{1-2\delta}
       =1-2g^{\circ(m-1)}(0)=:B_m(d,\delta).
 \tag{5}
\]
For m=1 this is 1, a harmless bound. The source derivation begins from the region \(S(0)\) at the bottom, \(S(a)=\operatorname{conv}\{(a,a),(1-a,1-a),(0,1),(1,0)\}\); a δ-noisy gate updates \(S(a)\) into \(S(\delta+(1-2\delta)h(a))\). Thus this bound does not depend on the processing functions or the particular bottom pair. Source Eq.(111) applies after the exact wire transformation and (4). We do not reprove Evans–Schulman's contraction.

The source establishes \(g^{\circ j}(0)\uparrow1/2\) in this noise range. For quantitative rates, put \(\rho=g'(1/2)=(1-2\delta)/(1-2\delta_{\rm maj}(d))\). Directly differentiating the binomial tail gives for \(0\le x\le1/2\)
\[
 g'(1/2-x)=
   \rho\,[1-4(1-2\delta)^2x^2]^{(d-1)/2}.
\]
For \(\rho<1\), this is at most \(\rho\); hence with \(b_j=1/2-g^{\circ j}(0)\) we have \(b_{j+1}\le\rho b_j\), \(b_0=1/2\), yielding \(B_m\le\rho^{m-1}\). At \(\rho=1\), since \((d-1)/2\ge1\),
\[
 b_{j+1}=\int_0^{b_j} g'(1/2-x)\,dx
       \le b_j-c_d b_j^3,\qquad
 c_d=\tfrac43(1-2\delta_{\rm maj}(d))^2>0 .
\]
The factor \(1-c_d b_j^2\) is positive (c_d≤4/3, b_j≤1/2); if a b_j vanishes, all further terms vanish. Otherwise the inequality implies
\(b_{j+1}^{-2}\ge b_j^{-2}(1-c_d b_j^2)^{-2}
\ge b_j^{-2}+2c_d\).
Thus \(b_j\le(4+2c_d j)^{-1/2}\), proving the critical bound in (2).

### Binary d=2 at and above \(\beta=(3-\sqrt7)/4\)

Unger, arXiv:0711.0351v2, Section III Lemma 1, uses the positive bounded symmetric convex quartic \(Q\) of his Eq.(3), on \([\beta,1-\beta]\) bounded by \(0<Q_{\min}\) and \(Q_{\max}<2.1\), with \(Q_{\min}>0.9\). For a binary noisy wire W define
\[
 p_i(W)=\mathbb P(W=0\mid x^i,G),\qquad
 a(W)=\tfrac12(p_0(W)+p_1(W)),\quad
 D(W)=p_0(W)-p_1(W),\quad
 P(W)=|D(W)|Q(a(W)).
\]
On every bottom noisy wire and every noisy gate output, each p_i lies in [δ,1−δ]⊆[β,1−β]. Lemma 1 states for a δ-noisy OR or parity gate with conditionally independent inputs \(U,V\) and output W that
\[
 P(W)\le \max(P(U),P(V)),
\]
and, for each fixed ε>0, when \(\max(|D(U)|,|D(V)|)\ge\epsilon\), the right hand side can be multiplied by some \(\theta_\epsilon<1\) uniform over all such probabilities and δ≥β. This is precisely the content of Lemma 1 parts 1 and 2, with its displayed input constraints (7). Its proof uses only the four conditional Bernoulli input probabilities, independence conditional on the two hypotheses, and the BSC output law (see its explicit OR equations immediately after Lemma 1). Therefore it applies to arbitrary full bottom assignments x^0,x^1, not just the special pair differing in a single input used later in Unger's formula theorem. Conditional independence is guaranteed by the two disjoint subtrees.

Every Boolean function on two bits is a constant, identity/NOT of one input, or an OR or parity function with input and output negations. This can be checked by its truth table: with one or three truth-table ones it is an OR-class function up to flips; with two ones there are four adjacent pairs (one-input functions) and two opposite pairs (parity-class); zero/four are constants. The potential is invariant under a perfect NOT because Q is symmetric. For a constant noisy gate D=0. A δ-noisy identity or NOT contracts potential by at most \(1-2\delta\) since its probability-average moves toward 1/2 and Q decreases toward 1/2. These operations preserve the input probability constraints; thus the same nonexpansion and strict-above-ε property holds for all binary gates by enlarging \(\theta_\epsilon\) to at least \(1-2\beta<1\).

For any pair of bottom configurations, at depth zero the noisy-wire potentials are at most \(Q_{\max}\). If \(M_j\) is the uniform worst-case potential at j noisy gates above the bottom wires, the lemma implies, for every ε>0,
\[
 M_j\le\max(Q_{\max}\epsilon,\theta_\epsilon M_{j-1}),
 \quad
 M_m\le\max(Q_{\max}\epsilon,\theta_\epsilon^m Q_{\max}).
 \tag{6}
\]
Indeed if both input TV differences are <ε, nonexpansion gives ≤Qmax ε; otherwise the strict factor applies. Iterate and then let m→∞ followed by ε↓0. It follows that there is a bound \(B_m(2,\delta)\to0\) on the pre-extra-BSC output TV, uniform over all functions and bottom pairs, using (4) and \(Q_{\min}>0\). For example define
\[
 B_m(2,\delta)=
 \min\!\left(1,\frac{Q_{\max}}{(1-2\delta)Q_{\min}}
       \inf_{0<\epsilon<1}\max(\epsilon,\theta_\epsilon^m)\right).
\]
No claim of an explicit critical rate is needed or made.

For δ>β, improve the argument uniformly: holding the two input-pair laws fixed, a δ-noisy gate is a β-noisy gate followed by an independent BSC whose reliability factor is \(\rho=(1-2\delta)/(1-2\beta)\). The potential decreases by at least this factor, because the TV difference is multiplied by ρ and the average moves toward 1/2. Apply nonexpansion for the intermediate β-noisy gate, valid for the input probabilities already in [β,1−β]. Consequently \(M_j\le\rho M_{j-1}\), giving \(M_m\le Q_{\max}\rho^m\) and output TV ≤\(Q_{\max}\rho^m/((1-2\delta)Q_{\min})\) by (4). This proves the third bound in (2). The thresholds are as in source Eq.(15), and equality was included in (6).

## 3. Forest tensorization and random collision bound

Take t≥1 distinct deterministic observed vertices in layer k, and expose their parents backwards through m layers. At each level expose each distinct current vertex's d independent port-parent choices. Let \(\mathcal F\) be the event that there are no duplicated parent labels within any of these layer exposures. On this event the ancestry is a disjoint union of t complete d-ary depth-m trees. Condition on \(\mathcal F\) and the entire graph G; the event depends only on G. The processing functions, however graph-dependent, are now fixed.

The conditional channel from full lower-layer state \(X_{k-m}=x\) to the t observed output bits is a product of t binary channels, since no noises in distinct trees are shared and the input configuration has been fixed. For two deterministic lower states x^0,x^1, each pair of output marginal probabilities differs by at most \(B_m(d,\delta)\) by Section 2. This bounds the TV diameter of the full t-output transition channel. To retain a square-root dependence on t rather than a linear union bound, note that a final gate either is constant (the two output laws coincide) or has at least one input pattern yielding 0 and one yielding 1. Regardless of its parent bits, each received d-bit pattern has probability at least \(\delta^d\) because the independent BSC edge noises each have probability at least δ of their requisite outcome. This lower bound survives averaging over parent bits. Hence for each nonconstant final gate both hypothesis-dependent pre-extra-BSC probabilities lie in \([\delta^d,1-\delta^d]\). They have bounded Bernoulli relative entropy:
\[
 D_{\rm KL}(\operatorname{Bern}(p)\,\|\,\operatorname{Bern}(q))
 \le \frac{(p-q)^2}{q(1-q)}\le C_{d,\delta} B_m^2 .
\]
The first inequality is elementary from \(\log x\le x-1\); constant gate products contribute zero. Add over the independent product factors and use Pinsker to obtain
\[
 \sup_{x^0,x^1}\|K(\cdot\mid x^0,G)-K(\cdot\mid x^1,G)\|_{\rm TV}
 \le C_{d,\delta}\sqrt{t}\,B_m,
 \tag{7}
\]
where K is this t-output kernel. In particular there is no need to infer that outputs are independent conditional only on the root. They may be correlated through the lower random state.

For any two distributions over that lower state, integrate the two product measures against the product of those two input distributions. By convexity of TV, the distance between their corresponding mixtures is at most the supremum in (7). This is the elementary Dobrushin two-point bound. It applies to the actual conditional laws of \(X_{k-m}\) under either root value, regardless of their dependence. Indeed, with G fixed, all subsequent edge noises are independent of earlier channel outcomes. Thus the root-conditioned t-output laws have TV ≤ the right side of (7) on \(\mathcal F\).

For completeness, the probability of failure of \(\mathcal F\), under independent uniform parent selection, is at most
\[
 \sum_{h=1}^m {t d^h\choose2}\frac1{L_{k-h}}
  \le C_d\frac{t^2d^{2m}}{R_{k-m}} .
 \tag{8}
\]
To justify even when the possible number of ancestors would exceed a layer width, expose level by level up to first duplication. Before that event there are \(t d^{h}\) parent draws in level h, independent uniform labels conditional on previously exposed levels (distinct later vertices). The chance of a duplication is bounded by the pair union bound, which remains valid even if greater than one. Sum over levels. On the bad event use the trivial TV bound 1. Equations (7) and (8) establish (1).

To conclude fixed t under \(L_k\to\infty\), take eventually
\[
 m(k)=\left\lfloor\min\{k/2,\log(R_{\lfloor k/2\rfloor})/(4\log d)\}\right\rfloor.
\]
This tends to infinity and for large k lies between 1 and k. Because \(k-m\ge\lfloor k/2\rfloor\), \(R_{k-m}\ge R_{\lfloor k/2\rfloor}\), and \(d^{2m}\le R_{\lfloor k/2\rfloor}^{1/2}\). Thus the first bound in (1) tends to zero, and the second does so by the formula lemmas. No upper growth bound on R was necessary.

When \(L_k=\Theta(\log(k+1))\), \(R_{\lfloor k/2\rfloor}=\Theta(\log k)\). With the same m, \(m=(\log\log k)/(4\log d)+O(1)\). At the critical odd threshold the first term in (1) is \(O(t_k^2/\sqrt{\log k})\), tending to zero for \(t_k=o(\log\log k)\), and the second term by (2) is \(O(\sqrt{t_k/m})\to0\). Above threshold, for \(t_k=O((\log k)^a)\), the first tends to zero when \(a<1/4\), the square of the second when \(a<-\log\rho/(2\log d)\). The binary above-threshold case has the same proof with d=2 and its ρ. These establish the explicit sufficient growing ranges.

## 4. Adaptively selected observation sets at logarithmic width

A union bound on outright failure of the forest event over all pairs would not vanish, and we do not make that incorrect strengthening. Instead a bounded number of collisions in every fixed-depth ancestry is sufficient.

Fix t≥1, a finite depth H≥1 (later chosen as a function of a tolerance), and an observed t-tuple of distinct vertices. Explore its union ancestry backwards, querying each distinct vertex only once. At each layer label a newly revealed parent draw a *repeat* if its label was already revealed at that layer in this exploration. Such a repeat counts a collision; the duplicated vertex is then treated as one vertex for future exploration.

There are at most \(B=t\sum_{h=1}^H d^h\) parent choices in this procedure. For any choice that is reached, condition on the past exploration. The queried parent is an independent uniform draw in the relevant previous layer, because we have not queried this port before and its identity was determined using only already-exposed edges strictly above it or distinct ports. At most B labels in its layer were exposed, so the conditional probability of a repeat is at most \(B/R_{k-H}\). For a fixed t-tuple and fixed H, the probability of at least c repeat draws is at most
\[
 {B\choose c}(B/R_{k-H})^c .
 \tag{9}
\]
This follows by summing over the c designated exposure positions and multiplying conditional repeat-probability bounds using iterated conditioning. A procedure with fewer than B exposures can formally be padded with never-repeat dummy steps.

Take c=t+1. There are at most \(L_k^t\) choices of t-tuple, each having this bound. At logarithmic width and fixed H, \(L_k=O(R_{k-H})\) and \(R_{k-H}\to\infty\). Therefore with probability \(1-O_{d,t,H}(1/R_{k-H})\), simultaneously every t-tuple union ancestry of length H has at most t repeats. This is an event depending only on G. Since every smaller set can be extended to t labels for large k, it suffices to consider exactly t observations.

Now fix an arbitrary tolerance \(\varepsilon>0\). Construct t+1 successive depth segments with endpoints
\[
 0=h_0<h_1<\cdots<h_{t+1}=H
\]
independent of k and of G, as follows. Given h_i, choose finite integer length \(\ell_i=h_{i+1}-h_i\ge1\) so that
\[
 C_{d,\delta}\sqrt{t d^{h_i}}\,B_{\ell_i}(d,\delta)
       <\varepsilon .
 \tag{10}
\]
This is possible by the proven convergence of B_m, no numerical rate needed. Choose H only after this recursion; it is a fixed finite constant for the given tolerance. In the preceding high-probability event, any one observed t-set has at most t repeats across these t+1 disjoint layer-exposure segments. At least one segment has no repeat. The distinct ancestral frontier at its upper depth h_i consists of at most \(t d^{h_i}\) labels. Its ancestry down through the \(\ell_i\) further layers is a disjoint collision-free forest, exactly because no port-parent repeat occurs during this segment. The part from that upper frontier to the observations may have repeats; this does not matter.

Fix the graph, the observed t-set, and one such repeat-free segment. These choices use only G and not channel noise. Conditional on the full layer at depth h_{i+1} below the output layer, the frontier channel factors into its disjoint formulas. By (7) and (10) its TV diameter is less than ε. The observations in the top layer are obtained by further stochastic processing of that frontier and the independent upper channel noises, with graph and gates fixed. No other earlier variables are needed: the frontier contains all ancestors of the observations in that layer. Hence data processing for TV cannot increase the diameter. Mixture over arbitrary root-conditioned lower-layer states as in Section 3 gives
\[
 {\cal V}_k(S,G)\le\epsilon .
\]
This statement holds simultaneously for every t-set on the high-probability graph event, because the collision count bound was simultaneous and the formula constants uniform. In particular it holds if the set and processing functions were chosen after seeing G (but before seeing edge noises). On the exceptional event use 1. Therefore the expected maximum in (3) is at most \(\varepsilon+O_{d,t,H}(1/R_{k-H})\); first take k→∞ for this fixed H and then ε↓0. This completes Theorem 2.

The argument is intentionally not extended to arbitrary graph-selected subsets at highly irregular widths, where \(L_k^t/R_{k-H}^{t+1}\) need not tend to zero, nor to selecting output labels based on realized noisy layer bits. The source's fixed-label Proposition 1 model, and adaptive graph knowledge in the canonical logarithmic width regime, are both handled.

## 5. Additional immediate even-degree bound (not a sharp general-even threshold)

For even d≥4 there is a weaker analogous impossibility theorem at \(\delta\ge\delta_{\rm maj}(d+1)\), with the same fixed observation results and the graph-selected logarithmic-width conclusion. In the **formula contraction lemma** only (not by changing the actual graph), regard a d-input gate as a \((d+1)\)-input Boolean gate ignoring one dummy argument. Give that dummy a fixed hypothesis-independent input before a BSC or any common nondegenerate distribution. Its probability pair is identical under both hypotheses, so its λ pair in MMP's \(S(a)\) belongs for every a (it lies on the segment from (0,1) to (1,0)). It is independent of the actual inputs. The odd-\((d+1)\) gate contraction therefore applies at every formula vertex, with the depth contraction bound in (5) for d+1. The ancestry branching and collision probabilities are still those for actual d. The tensorization and adaptive-segment proofs are unchanged. This yields a valid but possibly nonoptimal even-degree upper-noise impossibility range; it does not settle the full optimal noise threshold for even d≥4. Note that \(\delta_{\rm maj}(d+1)\) here exceeds the known sufficient majority threshold at even d in the source.

**Conclusion.** The source's fixed-multiple-vertex question for odd d is affirmative even at criticality, and the source's separate d=2 converse also holds with the exact known threshold and multiple observations. This is a sharper observation-limited converse for random DAGs. It deliberately leaves general full-layer reconstruction and the optimal general even fan-in threshold unresolved.

**References.**
1. Makur, Mossel and Polyanskiy, *Broadcasting on Random Directed Acyclic Graphs*, IEEE TIT, DOI 10.1109/TIT.2019.2935772, arXiv:1811.03946v3, particularly Prop.1, Lemma 2 of Appendix A, Eq.(111), §VI problems 2–3.
2. W. S. Evans and L. J. Schulman, *On the maximum tolerable noise of k-input gates for reliable computation by formulas*, IEEE TIT 49 (2003), 3094–3098, Lemma 2 as used in [1]. B. Hajek and T. Weller, *On the maximum tolerable noise for reliable computation by formulas*, IEEE TIT 37 (1991), original odd d=3 result.
3. F. Unger, *Noise threshold for universality of 2-input gates*, IEEE TIT 54 (2008), 3693–3698, arXiv:0711.0351v2, Lemma 1 and quartic Eq.(3).
4. Standard product relative-entropy additivity, Pinsker's inequality and elementary two-point total variation diameter.
