# Exact scale-free uniform simple critical connectivity window

Candidate stronger companion to the fixed-side scale-free threshold. Independent cold audit required. This manuscript concerns uniform simple graphs with actual scale-free degree sequence, including all powers gamma>2 with no structural hub cutoff. A separate configuration-model critical-window derivation can be credited separately; no duplicate configuration result claimed here.

Source: Takabe–Nakano–Wadayama, Phys. Rev. E 99 (2019) 050304(R), arXiv:1712.07807v2, https://arxiv.org/pdf/1712.07807, (iii) p.3 Eq.11 and p.4 predicted scale-free node failure threshold, open rigorous non-ER predictions. Earlier companion exact fixed-side proof uses direct conditional edge switchings in the uniform simple degree model, not conditioning a rare simple event of a configuration model. This note derives a stronger exact critical law using that lemma. All priority caveats in main companions apply; no first-proof claim, no general cavity-method justification.

## Theorem

Fix gamma>2, b>0, and integers \(m=m_n\sim b\log n\). Independently sample n degrees \(D_v\) with probability mass proportional to \(k^{-\gamma}\) for m<=k<n, condition on even sum and graphicality, and choose a uniform labeled simple graph with those degrees. Delete vertices independently with probability \(\epsilon_n\), writing the survival graph as H_n. Suppose
\[
m\log(1/\epsilon_n)-\log n+\log m\longrightarrow x\in\mathbb R. \tag{1}
\]
Then \(\epsilon_n\to\epsilon_*=\exp(-1/b)\in(0,1)\), and the number of isolated surviving vertices converges in law to
\[
{\rm Poisson}((\gamma-1)e^{-x}). \tag{2}
\]
With probability tending to one, every surviving vertex other than these isolates belongs to a single connected component. Consequently
\[
\Pr(H_n\text{ connected})\longrightarrow
\exp[-(\gamma-1)e^{-x}]. \tag{3}
\]
Here the tiny probability of zero or one survivors is immaterial. These conclusions also hold in probability for conditional laws given the whole degree list. In fact the conditional graph law given both the degrees and deletion statuses obeys (2)–(3) in probability over those parameters. We do not assert a quenched law conditional on the entire realized simple host graph. The prior regular theorem is quenched in that stronger sense, but this is not needed for the source's annealed claim.

The finite-logarithmic correction in (1) is important: the exponent at the transition is log n minus log m, whereas the regular model's k=1 exponent is log n. The source predicts the common leading exponential threshold, not this finite-width law.

## 1. Inputs from the fixed-side companion and concentration of weighted isolates

Recall its notation: degree sum L, maximum D, sum Q of the largest D degrees, and switching error E=4D+2Q. For some c>0, with probability 1-o(1) under the conditioned degree law,
\[
m\asymp\log n,\quad nm\le L=O(nm),\quad
D\le n^{1-c},\quad E/L=O(n^{-c}). \tag{4}
\]
The proof is elementary using the power-tail estimate, Markov and Erdős–Gallai criterion, so (4) holds for every gamma>2, even when configuration-model simplicity probability is tiny. Its complete source is the preceding fixed-side companion. Let B be the deleted set, V_+=V\setminus B, U=\sum_{v\in B}d_v. On a further high-probability event, \(U/L=\epsilon_n+O(n^{-c/4})\), and |V_+| is bounded below by a fixed positive multiple of n. This follows conditionally on the degrees by variance <=DL and the binomial survivor count, uniformly in the compact interior regime \(\epsilon_n\to\epsilon_*\).

We also need the two random weighted sums
\[
Z_n=\sum_v\epsilon_n^{D_v},\qquad
\Lambda_n=\sum_{v\in V_+}\epsilon_n^{D_v}. \tag{5}
\]
Before conditioning on parity and graphicality, independence of the degrees and statuses allows their precise expectations and variances. Put \(C_n=\sum_{k=m}^{n-1}k^{-\gamma}\sim m^{1-\gamma}/(\gamma-1)\). Then
\[
\begin{split}
\mathbb E Z_n
 &=n C_n^{-1}m^{-\gamma}\epsilon_n^m
 \sum_{h=0}^{n-1-m}(1+h/m)^{-\gamma}\epsilon_n^h\\
 &\sim \frac{(\gamma-1)n\epsilon_n^m}{m(1-\epsilon_*)}
 \longrightarrow \frac{(\gamma-1)e^{-x}}{1-\epsilon_*}.
\end{split}\tag{6}
\]
The geometric dominated convergence is valid since epsilon_n is eventually bounded by a constant less than one, and m,n-m tend to infinity. Relation (1) gives \(n\epsilon_n^m/m\to e^{-x}\). The expectation of Lambda is \((1-\epsilon_n)\mathbb E Z_n\to(\gamma-1)e^{-x}\). Each summand in (5) lies in [0,epsilon_n^m], so its variance is bounded by epsilon_n^m times its expected value. Summing these independent variances gives \(\operatorname{Var} Z_n+\operatorname{Var}\Lambda_n=O(\epsilon_n^m)=o(1)\). Both sums converge in probability to the stated constants. The same follows under conditioning on even sum and graphicality, because their common conditioning event has probability bounded away from zero, as proved in the main companion. Thus we may, uniformly throughout below, restrict to parameter histories satisfying (4), the good status mass/count events, and \(Z_n\le C\) with \(\Lambda_n\to\Lambda=(\gamma-1)e^{-x}\). For exact convergence statements, one may choose deterministic error sequence tending to zero for which all these bounds hold with probability 1-o(1).

The conditional switching lemma: after revealing a set F of present edges only, residual degrees r_v and sum R, choose u with positive residual degree using the history, and reveal a uniformly random one of its residual neighbors. Conditional law remains uniform over simple graphs with augmented present-edge set. For every vertex subset A,
\[
1-\frac{R-r(A)}{R-E}
\le\Pr(\text{next neighbor belongs to }A\mid F)
\le\frac{r(A)}{R-E}. \tag{7}
\]
This follows by counting two-edge switches removing a given edge uv; at most 4D+2Q orientations forbidden, and at most r_u r_v reverse choices, then summing conditional edge probabilities divided by r_u. No absent edge hypotheses are introduced by adaptive exposure: choosing a specified residual neighbor has probability exactly 1/r_u given its presence, the same across all compatible graphs.

## 2. Relative Poisson law for the whole isolate count

Choose a fixed \(\tau\in(0,\min(c/8,1/4))\), write W_0=n^\tau, and restrict initially to roots with degree <=W_0/log n. For any fixed j distinct such retained roots, let S consist of them and \(W=\sum_{v\in S}d_v\le W_0\) for all large n. In a simple graph simultaneous isolation occurs exactly if all neighbors of each marked root are deleted, including the requirement that no marked roots are neighbors of each other. Reveal all residual edges from the marked roots, continuing only on deleted-neighbor histories. Exactly W steps are required. On these histories \(R=L-O(W)\), \(r(B)=U-O(W)\), and (7) gives a per-step probability \(\epsilon_n+O(n^{-c/4}+W_0/L)\), with the same error width in both directions. Since
\[
W_0(n^{-c/4}+W_0/L)=o(1), \tag{8}
\]
the product through W steps is
\[
\Pr(\text{all marked roots isolated}\mid d_v,B)
=(1+o(1))\epsilon_n^W. \tag{9}
\]
The error is uniform over such root tuples, and j is arbitrary fixed. This relative estimate handles overlapping neighborhoods and shared deleted neighbors without independence.

Large roots contribute negligibly. To see this and prepare component estimates, choose a fixed f>epsilon_* sufficiently close to epsilon_* (below 1), and fixed \(\eta>0\) sufficiently small that for all large n
\[
a_n/f+b_n/f^2<1,\qquad
a_n=\frac{\epsilon_n+O(n^{-c/4})}{1-2\eta-O(n^{-c})},
\quad b_n=\frac{\eta}{1-2\eta-O(n^{-c})}. \tag{10}
\]
These are fixed uniform upper bounds, with positive signs in numerator and negative in denominator understood. Existence follows by first fixing f>epsilon_*, then eta small, since epsilon_*/f<1. If a retained set S has W<=eta L, reveal from S, stopping at first edge to another retained vertex outside S. Upon a successful step the remaining S stub count reduces by one (partner deleted, probability at most a_n) or two (partner internal, probability at most b_n). Induction on remaining count u gives probability to complete without a cross edge <=f^u, using (10) as in the fixed-side proof. Thus any singleton root isolation probability is <=f^{d_v}, since d_v<=D=o(L). The contribution of roots d_v>W_0/log n is at most \(n f^{W_0/\log n}=o(1)\).

For low-degree roots the weighted sum of \(\epsilon_n^{d_v}\) differs from Lambda by at most \(n\epsilon_n^{W_0/\log n}=o(1)\). The factorial-moment sum over distinct ordered j-tuples of these roots in (9) equals
\[
(1+o(1))\Lambda_n^j+o(1)\longrightarrow\Lambda^j, \tag{11}
\]
because the product sum over all ordered tuples is the jth power of the low-weight sum; the repeated-index terms are at most \({j\choose2}\epsilon_n^m Z_n^{j-1}=o(1)\) by a union bound over coincident pair indices (for j=1 none). Uniformity follows from the fixed bounds in (4),(5),(8). The factorial moments determine the Poisson law. Hence the low-degree isolate count converges conditional on good histories to Poisson(Lambda), and Markov makes the high-degree contribution negligible. This proves (2) including its stated conditional-in-probability form.

## 3. No nonsingleton separated component of small stub mass

Suppose S is a retained set of total initial stub mass W<=W_0. Conditional on any successful exposure history from S (no revealed edge to another retained vertex outside S), the probabilities of a deleted or internal next neighbor are bounded respectively by
\[
a=\frac{U}{L-2W-E},\qquad
b=\frac{W}{L-2W-E}. \tag{12}
\]
These are nonnegative for all large n. Let \(f_W=(a+\sqrt{a^2+4b})/2\). Then \(a/f_W+b/f_W^2=1\), \(a\le f_W\), and uniformly
\[
f_W=\epsilon_n+O(n^{-c/4}+W_0/L),
\qquad f_W^W=(1+o(1))\epsilon_n^W \tag{13}
\]
by (4),(8), the good status mass, and epsilon_n bounded away from zero and one. The recursion in §2 with f_W gives probability of completing all remaining exposure without a cross edge at most f_W^u.

Consider the event that S has no cross edge to other retained vertices and at least one internal edge (necessary for S to be a connected component with at least two vertices). Partition by the first internal edge, which follows j deleted-partner exposure steps, 0<=j<=W-2. The probability of surviving these j steps and taking that internal step is <=a^j b. At that point the remaining S stub count is W-j-2, and the conditional completion probability is at most \(f_W^{W-j-2}\). Thus
\[
\Pr(\text{no cross and some internal edge}\mid d_v,B)
\le \sum_{j=0}^{W-2}a^j b f_W^{W-j-2}
\le W b f_W^{W-2}
\le C W_0^2 L^{-1}\epsilon_n^W. \tag{14}
\]
This argument handles the internal edge without falsely treating its two half-edges as independent. A union bound over all subsets with W<=W_0 now gives
\[
C W_0^2 L^{-1}\sum_{S\subseteq[n]}\epsilon_n^{\sum_{v\in S}d_v}
=C W_0^2 L^{-1}\prod_v(1+\epsilon_n^{d_v})
\le C W_0^2 L^{-1}e^{Z_n}
=o(1). \tag{15}
\]
The sum over all subsets is an upper bound including many unsuitable sets, not a change in the events. Crucially this uses the actual small degree weights, not n times the minimum-degree weight (which is of order log n at the critical window).

## 4. Intermediate and macroscopic volumes

Refine the choice of f, eta in (10) as follows. Choose fixed \(u>0\), f>epsilon_* both sufficiently close to 0 and epsilon_* respectively that
\[
b\log(f e^u/\epsilon_*)<\tau/4,\qquad f e^u<1,
\tag{16}
\]
where b is the limiting minimum-degree coefficient. Then choose eta small as before. Since \(m/\log n\to b\) and \(b\log(1/\epsilon_*)=1\), (16) implies
\[
n(f e^u)^m\le n^{\tau/2}
\tag{17}
\]
for all large n. The no-cross probability for any S of stub mass W<=eta L is <=f^W by (10). Summing over W>=W_0, an exponential tilt bounds the sum by
\[
e^{-uW_0}\sum_{S\subseteq[n]}(f e^u)^{\sum_{v\in S}d_v}
\le e^{-uW_0}\exp[n(f e^u)^m]
=o(1). \tag{18}
\]
Thus with high probability no intermediate-volume S entirely separates from the rest of the retained vertices.

Finally if S has W>eta L and its retained complement T has original mass at least (L-U)/2>=c_0 L, perform the first floor(eta L/4) residual S exposure steps. Until an S–T edge occurs, T's residual degree mass is unchanged; (7) then bounds each step's chance of avoiding T by \(1-c_0/2\), since R>=L-eta L/2 and E=o(L). Enough S stubs still exist because at most two vanish per step. Hence complete avoidance probability at most exp(-c_1 L). Union over at most 2^n such sets gives o(1), since L>=nm and m->infinity.

If H had two different nonsingleton components, choose one of smaller original stub mass; its complement of all other retained vertices has at least as much mass and so at least half the total retained stub mass. The three volume estimates (15),(18), and macroscopic bound rule it out. In fact they rule out any nonsingleton component of at most half the retained mass. Therefore with high probability all nonisolated survivors are in one component, and there is at least one nonsingleton component because the number of isolates is tight by (2) while the survivor count grows linearly. In particular H is connected exactly when there are no isolates, except on an event of probability o(1). Together with (2), this gives (3). Every step was uniform conditional on the good degree-status histories; this also establishes the claimed conditional convergence.

## 5. Limits

This is a mathematical candidate for the actual simple-graph ensemble with power-law degree list. The proof does not use configuration-model conditional simplicity or a structural hub cutoff; the polynomial bound on sum of top D degrees suffices. A separate configuration model result may use analogous rare-event matching, but the graph model here is specifically uniform simple. We have not claimed a quenched window conditional on the entire host or higher-k scale-free connectivity. The original prediction is the leading regular and scale-free failure threshold; a precise critical law is extra. No external priority, clinical/hardware application, or expert acceptance asserted.
