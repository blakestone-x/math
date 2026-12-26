# Sharp independent-node-deletion connectivity for logarithmic-minimum-degree power-law configuration networks

26 December 2026. Candidate companion to the independently audited fixed-degree regular-network theorem. Independent audit and external priority remain pending.

## Source and exact scope

S. Takabe, T. Nakano and T. Wadayama, “Fault Tolerance of Random Graphs with respect to Connectivity: Mean-field Approximation for Semi-dense Random Graphs,” Phys. Rev. E 99 (2019), 050304(R), DOI 10.1103/PhysRevE.99.050304; arXiv:1712.07807v2, https://arxiv.org/pdf/1712.07807. The source p.3 Eq. (11) defines the power-law degree probabilities \(p_n(k)=C_n^{-1}k^{-\gamma}\) for \(\tilde k\le k<n\), with \(\gamma>2\), and Eq. (12) gives its cavity equation. With average degree \(d\log n\) the predicted deletion threshold is \(\exp\{-(\gamma-1)/[(\gamma-2)d]\}\) (p.4). Its discussion explicitly leaves rigorous non-Erdős–Rényi predictions open. The source specifies a degree distribution, but not a unique random law on graphs with that distribution in the mathematical mean-field model. Here we answer that threshold and an exact logarithmic critical window for the natural configuration **multigraph** realization. We neither assume nor conclude that the same proof works for uniform simple graphs with strongly heterogeneous degrees; conditioning on simplicity can be very costly. The regular-network theorem is separate.

Conventional direct source and title/author/scale-free node-deletion/logarithmic-degree searches found the original and adjacent Erdős–Rényi and geometric-network papers. Independent prior screen remains provisional; classical configuration-model pairing and generating functions, and independent vertex percolation, are not claimed as new. No unrestricted degree-distribution or physical reliability result is asserted.

## Theorem

Let \(m=m_n\) be an integer sequence with \(m/\log n\to a\in(0,\infty)\), and fix \(\gamma>2\). Sample independent degrees \(D_i\) on \(\{m,\ldots,n-1\}\) with the source probabilities
\[
\Pr(D_i=j)=\frac{j^{-\gamma}}{C_n},\qquad C_n=\sum_{j=m}^{n-1}j^{-\gamma}.
\]
Condition on \(\sum_iD_i\) even and pair all stubs uniformly to obtain the configuration multigraph (loops and parallel edges allowed). Independently delete each vertex with probability \(\epsilon=\epsilon_n\), assumed to stay in a fixed compact subinterval of (0,1); retain with probability \(p=1-\epsilon\). The surviving graph is the induced multigraph on retained vertices; connectivity ignores loops and multiplicity. Let \(X\) count retained vertices having no edge to a different retained vertex. Define the deterministic quantity
\[
\Lambda_n=n p\,\mathbb E[\epsilon^{D_1}]=\frac{np}{C_n}\sum_{j=m}^{n-1}j^{-\gamma}\epsilon^j .
\]
The expectation in this formula uses the unconditioned one-degree law above. Then
\[
\Pr(H\text{ connected})=\Pr(X=0)+o(1)=e^{-\Lambda_n}+o(1).
\tag{1}
\]
If \(\Lambda_n\to\lambda<\infty\) then \(X\Rightarrow\mathrm{Poisson}(\lambda)\); if \(\Lambda_n\to\infty\), \(X/\Lambda_n\to1\) in probability. More strongly, the same Poisson/zero-event conclusions hold conditionally on the degree sequence and retained vertex labels, in probability over that conditioning data. This is not conditional on a fixed already paired host graph.

The exact mean asymptotic is
\[
\Lambda_n=(1+o(1))(\gamma-1)n\,\epsilon^m/m
\tag{2}
\]
uniformly for the prescribed compact interval. In particular fixed \(\epsilon<e^{-1/a}\) gives connectivity probability tending to one, and fixed \(\epsilon>e^{-1/a}\) gives zero. In the centered critical window
\[
m\log(1/\epsilon_n)-\log n+\log m\to x\in\mathbb R,
\]
the probability of connectivity tends to
\[
\boxed{\exp\{-(\gamma-1)e^{-x}\}.}
\tag{3}
\]
If the centered expression tends to +∞ or −∞ the respective limits are one or zero. The source average degree scaling is \(\mathbb E D_1/\log n\to d=a(\gamma-1)/(\gamma-2)\), so the deletion threshold equals its stated prediction. Formula (3) differs in the logarithmic correction from the regular case: only order \(n/m\) individuals have degrees within a fixed additive distance of the minimal degree.

## 1. Degree and deletion data concentration, even with infinite limiting second-moment scale

By integral comparison \(C_n\sim m^{1-\gamma}/(\gamma-1)\) and \(\mathbb E D_1\sim m(\gamma-1)/(\gamma-2)\). Choose a number \(q\) with \(1<q<\min(2,\gamma-1)\). Integral comparison similarly gives \(\mathbb E D_1^q=O(m^q)\), uniformly in n. Write \(L=\sum_iD_i\), let \(B_i\) indicate deletion, and \(F=\sum_i B_iD_i\). Before parity conditioning the independent summands satisfy the classical von Bahr–Esseen inequality for centered independent random variables at exponent q:
\[
\mathbb E|L-n\mathbb E D_1|^q+\mathbb E|F-n\epsilon\mathbb E D_1|^q\le C n m^q.
\]
Pick \(c=(q-1)/(2q)>0\). Markov's inequality implies with probability tending to one both quantities differ from their respective means by at most \(nm\,n^{-c}\), because \(n^{1-q+cq}=n^{-(q-1)/2}\to0\). In particular
\[
L\asymp nm,\qquad f:=F/L=\epsilon+O(n^{-c}),\qquad \#\{i:B_i=0\}\asymp n .
\tag{4}
\]
The last assertion uses an ordinary Bernoulli law of large numbers and compact interior probabilities. For the parity condition, the decreasing weights \(j^{-\gamma}\) give by the alternating sum bound \(|\mathbb E(-1)^{D_1}|\le m^{-\gamma}/C_n=O(1/m)\). Thus the probability of even L is \((1+(\mathbb E(-1)^{D_1})^n)/2\to1/2\). Every event of probability tending to one above remains such after conditioning.

To obtain (2), write the sum as \(m^{-\gamma}\epsilon^m\sum_{h=0}^{n-1-m}(1+h/m)^{-\gamma}\epsilon^h\). The geometric upper bound uniform in the compact interval and convergence of each fixed h term show that the last sum is \((1+o(1))/(1-\epsilon)\) uniformly. The retained weight
\[
W=\sum_{i:B_i=0}\epsilon^{D_i}
\tag{5}
\]
has mean \(\Lambda_n\) and variance at most \(\epsilon^m\Lambda_n\) before parity conditioning, since each summand lies in \([0,\epsilon^m]\). Consequently \(W-\Lambda_n\to0\) in probability for bounded \(\Lambda_n\), and \(W/\Lambda_n\to1\) if it diverges. These concentration statements also survive the parity conditioning argument. Choose a sufficiently large constant \(K_0\), depending only on the compact interval and a, so \(n\epsilon^{K_0\log n}\to0\). Trimming (5) to degrees ≤\(K_0\log n\) changes it by at most this deterministic o(1); denote the trimmed weight \(W_{\rm low}\).

## 2. Exact pairing bookkeeping

Condition on the full degree sequence and retained labels satisfying (4) and, as appropriate, the concentration of (5). The only randomness left is uniform pairing of L labeled stubs. Fix a nonempty subset S of retained vertices; write \(w=\sum_{i\in S}D_i\) and let T be all other retained vertices. The event of no S-to-T edge consists of pairing exactly j disjoint pairs internal to the w S-stubs, then the remaining \(w-2j\) of them to distinct deleted stubs. For \(w\le\delta L\), with small fixed \(\delta<1/4\) and \(f\) bounded away from zero, a union bound over the prescribed internal/outside pairs gives, for any integer \(J\ge0\),
\[
\begin{split}
&\Pr(\text{no S--T edges and at least J internal S-stub pairs})\\
&\quad\le \left(\frac{F}{L-2w}\right)^w
\sum_{j\ge J}\frac{1}{j!}\left(\frac{w^2(L-2w)}{2F^2}\right)^j.
\end{split}
\tag{6}
\]
Indeed the number of selections of the internal unordered pairs is \((w)_{2j}/(2^j j!)\le w^{2j}/(2^j j!)\); the possible injective assignments to F deleted stubs are ≤\(F^{w-2j}\). The probability of any fixed \(w-j\) disjoint pairs in a uniform matching is the reciprocal of \((L-1)(L-3)\cdots(L-2(w-j)+1)\), hence ≤\((L-2w)^{-(w-j)}\). This proves (6), including incompatible choices by discarding them. Let \(\tau=Cw^2/L\) with a uniform C large enough. The factorial tail gives
\[
\Pr(\text{no S--T and at least J internal pairs})
\le f^w \exp(C' w^2/L)\frac{\tau^J}{J!}.
\tag{7}
\]
We used \((1-2w/L)^{-w}\le\exp(Cw^2/L)\) and \(\sum_{j\ge J}\tau^j/j!\le \tau^J e^\tau/J!\). Constants are uniform once compact interiority and \(\delta<1/4\) fixed, and can be chosen independent of decreasing \(\delta\).

For \(w=O(\log n)\), the opposite bound requires every S-stub to pair to a deleted stub, which is the exact probability
\[
\frac{(F)_w}{(L-1)(L-3)\cdots(L-2w+1)}
=f^w(1+O(w^2/L)).
\tag{8}
\]
The error follows by multiplying factors \(1-O(w/L)\) or taking logarithms, with F uniformly proportional to L. Equations (7)-(8) bound even the event that each vertex of S has no edge to a different retained vertex: the all-to-deleted event ensures it, while the no-S--T event contains it. Internal loops are correctly permitted for isolation, and edges between distinct roots contribute only to the upper bound.

## 3. Isolated-vertex count

Consider first all retained vertices with \(D_i\le K_0\log n\). For any fixed number b of distinct such vertices, \(w=O_b(\log n)\), so (7)-(8) and (4) give the joint isolation probability
\[
(1+o(1))\,\epsilon^{\sum_iD_i}
\tag{9}
\]
uniformly over the selected b roots, since \(w|f-\epsilon|\to0\) and \(w^2/L\to0\). Thus the b-th conditional factorial moment of the low-degree isolated count equals \((1+o(1))\sum_{\rm distinct}\prod \epsilon^{D_i}\). The duplicate-index terms excluded from \(W_{\rm low}^b\) are at most \({b\choose2} \epsilon^m W_{\rm low}^{b-1}\) for b≥2: choose repeated positions, then \(\sum_i(\epsilon^{D_i})^2\le\epsilon^m W_{\rm low}\). This suffices for convergence to \(\lambda^b\) when \(W_{\rm low}\to\lambda<\infty\) (including λ=0), and for normalized first/second moments and Chebyshev when \(W_{\rm low}\to\infty\). Poisson moment criterion and Markov establish the finite cases.

High-degree isolated vertices have negligible conditional probability by choosing \(K_0\) sufficiently large. Every single degree is at most n−1, hence \(D_i/L=O(1/m)\to0\), so (7) with J=0 bounds individual isolation by
\[
f^{D_i}\exp(C D_i^2/L)
\le e^{-\kappa D_i}
\]
for fixed \(\kappa>0\) uniformly on (4), all large n. Increase \(K_0\) so that \(n e^{-\kappa K_0\log n}\to0\). The union bound gives no high-degree isolate with probability tending to one. These estimates, concentration of conditional weights, and subsequence arguments yield the stated Poisson and divergent mean statements conditionally in probability and annealed. More explicitly along a subsequence where the conditioning data estimates hold and W has its specified limit, the deterministic factorial-moment proof applies. Every probabilistic subsequence has a further almost-sure-good subsequence, proving in-probability conditional convergence.

## 4. A nonsingleton component is negligible when isolated vertices cease to dominate

If \(\Lambda_n\to\infty\), the connectivity probability is already o(1) by isolated vertices and the retained-count event. We only need work with bounded \(\Lambda_n\). Equation (2) implies
\[
m\log(1/\epsilon)\ge\log n-\log m-O(1)=(1-o(1))\log n.
\tag{10}
\]
On conditioning data of probability tending to one, use (4) and \(W\le C_0\) for fixed \(C_0\) (possible since bounded \(\Lambda_n\) and weight concentration). Suppose H has no isolates but is disconnected. Select a component S of smaller original stub volume, necessarily \(s=|S|\ge2\) and \(w\le(L-F)/2\). T is the other retained vertices. Their stub count is at least \((L-F)/2\), a fixed positive fraction of L. We bound the probability of any such connected separated S.

**Large stub volume.** For \(w\ge\delta L\), expose pairs by repeatedly choosing an unpaired S-stub. On the event of no S-to-T edge, all T stubs remain unpaired during this exploration. At every step with an unpaired S-stub, there are therefore at least \(c_1 L\) disallowed partners out of at most L candidates. At least \(\lceil w/2\rceil\) steps are necessary to exhaust S stubs. For the first \(\lfloor w/2\rfloor\) such steps there is always an available S stub, regardless of previous choices. Sequential conditioning gives probability ≤\((1-c_1)^{\lfloor w/2\rfloor}\le C e^{-c_2 w}\). There are at most \(2^n\) subsets, whereas \(w\ge\delta L\asymp n\log n\); the union probability is o(1).

**Small stub volume, many vertices.** Choose \(0<\eta<\min(c/2,1/8)\). Then choose fixed \(\delta>0\) sufficiently small that for all \(w\le\delta L\), (7) with J=0 and (4) gives
\[
f^w e^{C'w^2/L}\le \exp[-(1-\eta/4)\log(1/\epsilon) w].
\tag{11}
\]
This follows from \(w^2/L\le\delta w\), \(\log(1/\epsilon)\) uniformly bounded below, and \(f-\epsilon=o(1)\). Since \(w\ge ms\), (10) gives, for all sufficiently large n, an upper bound \(n^{-(1-\eta/2)s}\) in (11). For \(s\ge n^\eta\) the number of s-sets is at most \((en/s)^s\le e^s n^{(1-\eta)s}\). Summing their probabilities gives \(\sum_{s\ge n^\eta}(e n^{-\eta/2})^s=o(1)\).

**Small vertex count but unusually large stub volume.** If \(s<n^\eta\), \(w\le\delta L\), but \(w\ge 3ms\), (11) and (10) give a bound ≤\(n^{-2s}\) for large n. At most \(n^s\) choices of S, summed over \(s\ge2\), give o(1).

**Remaining components.** For \(2\le s<n^\eta\) and \(w<3ms\), one has uniformly \(w^2/L=O(m n^{2\eta-1})=o(1)\) and \(w|f-\epsilon|=O(m n^{\eta-c})=o(1)\). Hence (7) with J=0 bounds the separation event by \((1+o(1))\epsilon^w\). The weight sum over all s-subsets of retained vertices is bounded by \(W^s/s!\). This gives uniform bound \((1+o(1))\sum_{s\ge s_0}C_0^s/s!\), arbitrarily small as the fixed s0 increases. For each remaining fixed \(2\le s<s_0\) connectivity of S requires at least \(s-1\) internal stub pairs (a connected multigraph contains a spanning tree of distinct nonloop edges). Apply (7) with J=s−1; here \(w=O_s(m)\) and \(\tau=O_s(m^2/L)\to0\). Thus the bound is \(o(1)\epsilon^w\), uniformly. Weighted summation gives o(1) at each fixed s. Taking limsup first and then s0→∞ proves that no such connected nontrivial component occurs with probability tending to one, uniformly on these good data.

These four cases cover all possible selected components by volume and size. They do not exclude loops or parallel edges by assumption, and they do not use degree bounds on the largest retained vertex beyond (4). The selection by **original stub volume** is essential; selection only by vertex cardinality would not ensure a large surviving T-stub reservoir in a heterogeneous graph. The conditional arguments survive integration over data. Finally, as any sequence of \(\Lambda_n\) has subsequences tending to extended limits, the connectivity–isolation disagreement vanishes without restriction on that sequence and equation (1) follows.

## 5. Conclusion and limitations

The source's scale-free threshold now has a rigorous natural configuration-model realization for the entire range γ>2, including degrees with no bounded second-moment scaling. The exact Poisson critical window and logarithmic correction follow from (1)-(2); the mean-field statement alone does not specify this correction. The argument is conditional on degree and deletion data, so it is not a quenched result conditional on a fixed full host. It does not address simple-graph conditioning, correlated or adaptive deletions, fixed-k>1 in the degree-heterogeneous multigraph, or validity of the entire cavity iteration.

No priority claim, formal verification, external acceptance, or physical network measurements claimed. The only external probabilistic ingredients are classical von Bahr–Esseen's inequality (B. von Bahr and C.-G. Esseen, “Inequalities for the rth absolute moment of a sum of random variables, \(1\le r\le2\),” Ann. Math. Statist. 36 (1965), 299–303, DOI 10.1214/aoms/1177700291), Poisson factorial-moment criterion, and uniform matching elementary prescribed-pair probability, latter derived in (6).