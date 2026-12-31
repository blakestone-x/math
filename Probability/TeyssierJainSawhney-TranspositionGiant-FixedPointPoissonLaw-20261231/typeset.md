# Exact Poisson law of fixed points inside the random transposition giant

Blake Stone — 31 December 2026

## Abstract

At time t = cn/2 + O(1), for fixed c>1, the number of fixed points of the random transposition permutation that lie in its associated graph's giant component converges in distribution and in mean to a Poisson random variable of mean e^{-c}(q^{-1}-1), where q is the extinction probability of a Poisson(c) branching process. The proof counts finitely long tagged card return paths, showing that only vertex-disjoint simple temporal cycles contribute to the limiting factorial moments; the exceptional overlapping repeated-edge cycles are isolated pairs and cannot be in the giant. Conditional on these paths the unrevealed graph has asymptotically independent Poisson attachments to the outside giant. We derive a consequent total variation lower bound for uniform mixing on the giant. He (WRS-P006917, 10 December 2026) already disproved Berestycki's giant-component uniformity conjecture via a first-moment isolate deficit; our distinct result is the exact Poisson law and exact mean.

## 1. Definitions and theorem

Start at the identity on the symmetric group of [n]. At each of t independent steps draw an ordered pair (i,j) uniformly on [n]^2 and transpose i,j, with i=j meaning the identity. Put an undirected graph edge between distinct i,j whenever they are transposed; loops do not affect components. Denote the permutation by X and its graph's largest component vertex set by C, with any tie-breaking convention. A component is preserved setwise by X, since every applied transposition is internal to some final component. Define F_C as the number of fixed points of X in C.

For fixed c>1, let t=cn/2+O(1) be integer and let q in (0,1) be the unique solution q=exp(-c(1-q)). Write theta=1-q.

**Theorem.** As n tends to infinity,
\[
 F_C\ \xrightarrow{d}\ {\rm Pois}(\lambda),\qquad
 \mathbb{E} F_C\longrightarrow\lambda,\qquad
 \lambda=e^{-c}(q^{-1}-1).
 \tag{1}
\]
In addition, the convergence in distribution of the integer-valued counts is convergence in total variation. If Z is a Poisson(1) variable, then
\[
 \liminf_n\mathbb{E}\, d_{\rm TV}(\mathcal{L}(X|_C\mid C),U_C)
 \ \ge\ d_{\rm TV}({\rm Pois}(\lambda),{\rm Pois}(1))>0,
 \tag{2}
\]
where U_C denotes a uniform permutation on the specified vertex set and d_TV is the usual half-L1 distance. In particular the bound is at least exp(-lambda)-exp(-1). The same lower bound applies to comparing the full joint laws with the same C marginal, or after relabelling C in increasing order and discarding the vertex set.

The setting is that of Teyssier [1], Conjecture 1.3 (attributed to Berestycki), and the published Jain–Sawhney [2], Conjecture 1.4, which explicitly asserts uniformity at all times t at least cn/2 with fixed c>1. Their near-cutoff theorem (Theorem 1.5) concerns the much later regime around (n log n)/2 and is unaffected, as is their separate hitting-time theorem. He [3] already disproved the giant conjecture for fixed c>1 and even established quantitative mean-TV and probability bounds. We use his obstruction below to locate our exact law relative to the uniform one. No priority claim is made for that disproof.

## 2. Preliminaries: giant, return paths and mean deficit

The standard supercritical Erdos–Renyi theorem for G(N,m), with 2m/N tending to c>1, states that the largest component size divided by N converges in probability to theta, and the second largest has size o_P(N). It applies to t=cn/2+O(1) uniform ordered pairs with replacement: the number of loops has bounded mean, and the number of repeat unordered nonloop pairs is at most the number of pairs of equal nonloop step-index draws, of expected size at most 2 binom(t,2)/n^2=O(1). Given its distinct nonloop edge count m, the simple graph is uniform G(n,m), by symmetry over the equally likely unordered edges. Thus 2m/n tends to c, and the deterministic-count theorem extends by the subsequence principle to this random count. We will use the same assertion on a complement of a fixed finite number of vertices, with t-O_P(1) independent uniform pairs on that complement. Conditionally on the pair count, its law is exact, and the conclusion holds uniformly when that count differs from t by a bounded amount, then by tightness when it differs by O_P(1).

We record He's first-moment obstruction [3] in our notation. Track one original card. Its transition matrix on positions is P=(1-2/n)Id+(2/n^2)J, with J the all-ones matrix. Consequently the expected number F of fixed points of X is exactly
\[
 \mathbb{E}F=1+(n-1)(1-2/n)^t.
\]
The expected number I of isolated graph vertices is exactly n(1-2(n-1)/n^2)^t. Every isolate is fixed, outside C unless |C|=1, which can occur only if all t steps are loops, of probability n^{-t}. Therefore F_C<=F-I+1_{|C|=1}. Write t=cn/2+delta_n with bounded delta_n. The expansions
\[
 \begin{aligned}
 (n-1)(1-2/n)^t&=e^{-c}(n-1-c-2\delta_n)+O(n^{-1}),\\
 n(1-2(n-1)/n^2)^t&=e^{-c}(n-2\delta_n)+O(n^{-1})
 \end{aligned}
\]
give limsup E F_C<=1-(1+c)e^{-c}<1. Standard bounded truncations of the fixed-point count then already disprove uniformity; the exact law in (1) goes further.

For a fixed original card v, its position changes with constant conditional probability a_n=2(n-1)/n^2 at each step, given all its previous positions. Thus its jump indicators are iid Bernoulli(a_n). Given its jump times, the embedded position chain at jumps chooses uniformly among the n-1 other positions. These facts follow sequentially because both the jump probability and conditional uniform destination law are independent of the current position (except that the destination excludes that position). In particular the jump count L is Bin(t,a_n), converging to Pois(c). Composing transpositions on the other side amounts to tracking the inverse permutation, which has exactly the same fixed labels.

If L=0, the card stays at v, which must be isolated. The sum over all v of these zero-jump contributions to F_C is at most 1_{|C|=1}. If L=1, return is impossible. For every L=ell>=1, the probability of return conditional on L=ell is at most 1/(n-1), by the uniform last-jump destination (zero if already at v immediately before that jump).

For fixed ell>=2, call a return simple if its positions
\[
 v_0=v,\ v_1,\ldots,v_{\ell-1},\ v_\ell=v_0
\]
have the first ell positions distinct. A nonsimple return requires some repeat among the first ell positions, an event of conditional probability O(ell^2/n) by the uniform jump destinations and the union bound. Then the final jump returns with conditional probability at most 1/(n-1), irrespective of those previous positions. The conditional probability of a nonsimple return is thus O(ell^2/n^2) for fixed ell, uniformly over card labels and jump times.

Fix an integer R>=2. Let Y_R count the fixed cards in C whose returns are simple with jump count between 2 and R, with Y_R set equal to zero when |C|<=2. Since |C| tends to infinity in probability, and nonsimple returns for bounded ell have expected total O_R(1/n), the truncated counts approximate F_C in probability. Precisely,
\[
 \mathbb{P}(F_C\ne Y_R)\le \mathbb{P}(|C|\le2)
 +O_R(1/n)+\frac{n}{n-1}\mathbb{P}(L>R).
 \tag{3}
\]
For approximation in mean there is also no loss from the event |C|<=2: its entire contribution is at most 2P(|C|<=2). Thus
\[
 0\le \mathbb{E} F_C-\mathbb{E} Y_R
 \le 2\mathbb{P}(|C|\le2)+O_R(1/n)+
       \frac{n}{n-1}\mathbb{P}(L>R).
 \tag{4}
\]
The last terms follow by summing the last-jump return bound over card labels, without needing any symmetry of the largest-component tie-break. By tightness of L, the right sides can be made arbitrarily small on taking first n to infinity and then R to infinity.

## 3. Factorial moments: classification of overlap patterns

Fix positive integer k independently of n and R. The expected falling factorial (Y_R)_k is the sum over ordered k-tuples of distinct original card labels of the probability all have their specified simple return lengths in [2,R], return to their original labels, and lie in C with |C|>2. Expand each event into its exact path vertex sequence and jump times; for each tuple of tagged cards these choices are disjoint events, because each card's path has a unique such description.

For given return lengths ell_i in [2,R], a candidate tuple of paths specifies a finite temporal multigraph. Its vertices are all positions visited, with number v; its edges are distinct specified jump times with their forced unordered pair, with number e. Inconsistent candidates, e.g. a common time specifying distinct unordered pairs, have probability zero. Multiple uses of the same unordered pair at distinct times are retained as distinct parallel edges. Each path is a cycle of length ell_i in this multigraph; length 2 uses two parallel edges at different times. There are no loops among the jump edges. Every edge belongs to at least one such simple (multigraph) cycle. In each connected component, the number of edges is therefore at least the number of vertices: there is a cycle and the component is connected. Hence e>=v.

For any fixed equality pattern among the vertex labels and among all jump times, there are O(n^v t^e)=O(n^{v+e}) choices, since k,R are fixed. At each of the e prescribed times the original ordered pair must take one of two specified orientations, of probability 2/n^2, independently across those times. Ignoring every other restriction gives a probability at most (2/n^2)^e. There are finitely many equality patterns for bounded path length, so all configurations with e>v have combined contribution O_{k,R}(1/n) to the factorial moment.

Suppose instead e=v. Each connected component has exactly one cycle (in the multigraph sense). Because every edge lies on a simple cycle, a component consists exactly of that unique cycle; there can be no tree edges. In particular every tagged path in such a component must use the entire cycle, and hence the same set of jump times. If two distinct tagged cards traverse it, then at every one of those times both move under the same transposition. They occupy its two endpoints before and after the swap. At the next such time they still occupy that same unordered pair of positions, since neither has any other jump in between. Inductively all their common jumps must use the same pair. Consequently the only possible component with more than one tag is a two-edge cycle on two vertices, occupied by the two tags throughout. No nontrivial transposition incident to either position can occur at any other time, as it would move at least one of these two tags. Thus these two vertices are an isolated connected pair in the full graph. They cannot contribute to Y_R, which requires |C|>2. (There cannot be three tags occupying these two vertices.)

We conclude that, apart from the o(1) excess contributions just bounded, the only surviving patterns have k vertex-disjoint cycles, one per tag, of lengths ell_1,...,ell_k. In particular their jump times are mutually disjoint: disjoint vertex sets cannot have two paths jumping on the same transposition.

## 4. Exact leading count for disjoint cycles

Let e=sum_i ell_i for a fixed ordered vector of lengths in [2,R]^k. The number of labelled vertex sequence choices with all e vertices distinct is exactly (n)_e: list the first ell_i positions of the ith tagged cycle in order, starting at its original card label. The final position is forced equal to the starting one. These choices automatically include the ordered choice of the k original labels. No rotation division is appropriate because the original card label is distinguished. The number of assignments of e distinct jump times in {1,...,t}, increasing within each of the k cycles, is exactly (t)_e/product_i ell_i!.

At the prescribed jump times, the required unordered edges have independent probability (2/n^2)^e, and the other k-1 tagged cards do not move because all cycles are vertex-disjoint. At every other time, all k card positions must remain fixed. The allowed ordered pairs are precisely pairs with both endpoints outside their k current positions, together with the k loops at those positions. Hence at each such time the probability of remaining stationary for all tags is
\[
 b_{n,k}=\frac{(n-k)^2+k}{n^2}
          =1-\frac{2k}{n}+\frac{k^2+k}{n^2}.
\]
This uses no constraint on the transpositions at other, untagged locations. All specified-path constraints are independent one-step restrictions, because the paths fix every current tagged card position before every step. The probability factor for the specified disjoint paths and their times is exactly (2/n^2)^e b_{n,k}^{t-e}. Thus the sum of their probabilities before requiring membership in the giant is
\[
 \frac{(n)_e(t)_e}{\prod_i\ell_i!}
       \left(\frac{2}{n^2}\right)^e b_{n,k}^{\,t-e}
 \longrightarrow
 e^{-ck}\prod_{i=1}^k\frac{c^{\ell_i}}{\ell_i!}.
 \tag{5}
\]
The restriction to distinct times was crucial for this exact counting, and has already been justified for all surviving patterns.

## 5. Conditional giant attachment for all disjoint cycles

Condition on a specified disjoint collection of simple returns and their jump times. Write S_i for the ell_i vertices of cycle i and W for the complement of their union, with |W|=n-e. The prescribed jump edges make each S_i internally connected, even when ell_i=2. As above, at a nonjump time all k tagged positions are specified, one in each S_i; the independent ordered pair at that time is uniform on the (n-k)^2+k pairs that move none of them. This conditional independence follows because the conditioning event is a product of one-step allowed-pair events for the original independent transposition draws. At jump times its only effect is to fix the unordered pair, with either orientation; at nonjump times it excludes moving any tagged card.

Classify a nonjump pair according to whether it lies wholly in W, joins a specified S_i to W, lies between two different S_i's, or lies wholly in one S_i. These categories partition the allowed pairs. The counts of allowed pairs wholly in W and crossing a specified S_i to W are respectively
\[
 (n-e)^2,\qquad 2(\ell_i-1)(n-e).
\]
The subtraction of 1 in ell_i-1 is essential: the current position of tag i is forbidden as the endpoint of a cross edge. All remaining categories combined contain O_{k,R}(1) allowed pairs, including loops in the S_i's. These counts depend only on the lengths, not on the chosen vertex names or locations of the current tagged cards. In particular the category sequence is iid with these probabilities divided by (n-k)^2+k, while the prescribed jumps are excluded from that sequence.

Let A_i be the number of crossing pairs from S_i to W, and B the number in the remaining categories other than wholly-W. Since the number of trials is t-e, the multinomial law yields
\[
 (A_1,\ldots,A_k)\ \xrightarrow{d}\
    \bigotimes_{i=1}^k{\rm Pois}(c(\ell_i-1)),\qquad
 B=o_{\mathbb{P}}(1).
 \tag{6}
\]
For instance the joint probability generating polynomial of the A_i is (1+sum_i p_{n,i}(z_i-1))^{t-e}, with (t-e)p_{n,i} tending to c(ell_i-1), giving the stated independent Poisson limit. The expected B is O(1/n).

Given the category sequence, all wholly-W pairs are iid uniform ordered pairs drawn from W^2. All W-endpoints of crossing pairs are iid uniform elements of W, independent of the wholly-W pairs. Indeed each candidate W-endpoint has exactly 2(ell_i-1) allowed ordered cross pairs in the specified S_i category, regardless of current tagged position. Independence again follows from the independent conditional one-step distributions.

The number of wholly-W pairs is t-e-sum_i A_i-B=t-O_P(1). Let H be the largest component of their graph on W, and M the size of its second-largest component (zero if absent). The initial graph theorem therefore gives |H|/(n-e) tending to theta and M/n tending to zero in probability under this path conditioning. To verify the use of the random pair count, truncate the multinomial totals at a fixed bound; condition on those counts and category sequence, for which the graph law is exactly the uniform-pair graph on W, and apply the deterministic-count theorem to the finitely many counts differing from t by bounded constants. Remove the truncation by the tightness in (6). All errors are uniform over the prescribed disjoint return paths and their times.

We claim that, with conditional probability tending to one, every S_i lies in the full giant C if and only if each S_i has at least one of its A_i crossing endpoints in H. Here all S_i's are internally connected. If all hit H, they are jointly connected to H; the remaining wholly-W components are sublinear, so this is the unique full giant. More generally on the event B=0 and if no two crossing endpoints (even from the same group) land in the same wholly-W component outside H, an S_i missing H cannot be linked to any other S_j through a small component. Its full component is confined to its own bounded vertex set plus its A_i small W-components, of total size o_P(n). Therefore it is not the giant, whereas H remains within a linear connected component. To justify the stated no-collision event, condition on the wholly-W graph and category sequence. For each pair of independent uniform crossing endpoints, the chance they lie in the same component outside H is
\[
 \sum_{J\ne H} (|J|/|W|)^2 \le M/|W|.
\]
The total crossing count is tight by (6). Truncating it at a fixed bound, the union bound and M/n tending to zero give no such collisions with probability tending to one. Also B=0 with probability tending to one. Thus the equivalence, including uniqueness of the full giant on the relevant events, follows. This argument works for any tie-breaking convention and does not assume independence of the random giant size and the random attachment counts.

Conditional on the wholly-W graph and category sequence, the probability that each S_i has some crossing endpoint in H is exactly
\[
 \prod_{i=1}^k\left[1-\left(1-\frac{|H|}{n-e}\right)^{A_i}\right].
\]
We may replace |H|/(n-e) by theta in the expectation with o(1) error: truncate all tight A_i at a fixed bound, use continuity of finitely many powers and convergence in probability, then let the bound tend to infinity. By (6), the resulting expectation tends to
\[
 \prod_{i=1}^k\left[1-\exp(-c(\ell_i-1)(1-q))\right]
 =\prod_{i=1}^k(1-q^{\ell_i-1}).
 \tag{7}
\]
The equivalence just proved shows this is also the limiting conditional probability that all tagged cards lie in C and |C|>2. Uniformity over prescribed path labels and times follows from all the preceding bounds, which depend on k,R,c and the length vector alone.

## 6. Poisson limit and exact mean

Multiply (5) by (7), sum over the finitely many ordered length vectors, and add the o(1) contributions from overlaps (Section 3). For every fixed positive integer k this gives
\[
 \mathbb{E}(Y_R)_k\longrightarrow (\lambda_R)^k,\qquad
 \lambda_R=e^{-c}\sum_{\ell=2}^R
                \frac{c^\ell}{\ell!}(1-q^{\ell-1}).
 \tag{8}
\]
These are the factorial moments of a Poisson variable of mean lambda_R. Since ordinary integer moments are fixed linear combinations of factorial moments, convergence of all the moments follows. The Poisson law is moment determinate (its moment generating function is finite in a neighborhood of zero), and bounded moments of one order higher provide the needed uniform integrability for the usual method-of-moments argument. Thus Y_R converges in distribution to Pois(lambda_R), and its mean converges to lambda_R.

Now lambda_R increases to
\[
 \begin{aligned}
 \lambda
 &=e^{-c}\sum_{\ell=2}^\infty\frac{c^\ell}{\ell!}
       (1-q^{\ell-1})\\
 &=1-(1+c)e^{-c}-q^{-1}e^{-c}(e^{cq}-1-cq)\\
 &=e^{-c}(q^{-1}-1).
 \end{aligned}
\]
The final identity uses e^{-c}e^{cq}=q. The series is positive for c>1 and shows lambda<1-(1+c)e^{-c}<1. Equations (3) and (4) allow first n to infinity, then R to infinity. For example, for any bounded test function on the nonnegative integers, the expectation difference between F_C and Y_R is at most twice its sup-norm times the right side of (3). The Poisson(lambda_R) laws converge to Poisson(lambda) by continuity of each mass and tightness, proving the distribution assertion for F_C. The mean assertion follows by (4) and (8) with k=1. Convergence in distribution on the nonnegative integers to a probability law supported there implies convergence in total variation: truncate to a large finite interval capturing all but a small limiting probability mass, and use masswise convergence on that interval, then remove the truncation.

## 7. Consequence for the restricted permutation law

A uniform permutation of m elements has fixed-point count Z_m tending to Pois(1) in total variation as m tends to infinity. This follows directly by inclusion-exclusion: for each fixed integer j>=0, P(Z_m=j)=(1/j!)sum_{r=0}^{m-j}(-1)^r/r!, tending to e^{-1}/j!. The masswise convergence again implies TV convergence. Since |C| tends to infinity in probability, the mixture of the laws of Z_|C| under the actual C marginal converges to Pois(1) in TV: use convexity of TV and bounded convergence in probability.

The joint laws of (C, X|_C) and (C, U_C) have the same C marginal, so their total variation distance is exactly the expectation of the conditional distances in (2). Projection to the fixed-point count cannot increase total variation. By (1), the reverse triangle inequality for total variation and the above mixed uniform-Poisson limit, this joint distance has lower limit at least d_TV(Pois(lambda),Pois(1)); this is positive, and testing the zero-count event gives exp(-lambda)-exp(-1). The same test and count projection establish the conclusion even after deterministic relabelling and discarding C. Because the conditional distance is in [0,1], a nonzero lower bound on its mean precludes convergence to zero in probability.

## 8. Scope and source context

The exact mean and law above apply for each fixed c>1, not for a growing c=c_n. They concern fixed points in the graph's giant, not just the total number of moved fixed points. The classical global one-card transition expectation and the supercritical graph theorem are background; the exact conditional graph enumeration of returning temporal paths is the new mechanism here. Related explicit mean cycle counts for the entire continuous-time interchange permutation are studied by Berestycki–Kozma [5]. Their global statistic does not by itself locate cycles inside the graph giant.

He [3] already proved the negative answer to Berestycki's question with the isolate deficit and quantitative conditioned-TV bounds. We explicitly credit that earlier disproof, and do not claim an alternative disproof as novel. Our main theorem identifies the entire asymptotic one-cycle count distribution restricted to the giant and its exact mean. It also gives a corresponding explicit Poisson-distance obstruction, but does not identify the exact total variation distance of the *full permutation* from uniform. We make no claim about higher microscopic permutation cycle counts, the cutoff window, or the stopped hitting-time law.

## References

[1] L. Teyssier, "Limit profile for random transpositions", Annals of Probability 48(5) (2020), 2323–2343, Conjecture 1.3. https://doi.org/10.1214/20-AOP1424 ; https://arxiv.org/abs/1905.08514 .

[2] V. Jain and M. Sawhney, "Hitting time mixing for the random transposition walk", Probability Theory and Related Fields 196 (2026), 1697–1722, published 16 March 2026, Conjecture 1.4 and Theorem 1.5. https://doi.org/10.1007/s00440-026-01479-9 ; https://arxiv.org/abs/2410.23944 (initial preprint Conjecture 1.3).

[3] He, World Research State WRS-P006917, version 1, 10 December 2026. Direct manuscript, especially Eq. (9): the prior fixed-point deficit E F_giant <= 1-(1+c)e^{-c}+o(1), and quantitative nonuniformity. https://worldresearchstate.com/research/papers/WRS-P006917/v/1/paper.pdf . The actual manuscript gives an upper bound, not the exact giant mean or Poisson law.

[4] O. Schramm, "Compositions of random transpositions", Israel Journal of Mathematics 147 (2005), 221–243. Macroscopic permutation cycle-size convergence.

[5] N. Berestycki and G. Kozma, "Cycle structure of the interchange process and representation theory", Bulletin de la Societe Mathematique de France 143(2) (2015), 265–280. https://doi.org/10.24033/bsmf.2686 ; https://arxiv.org/abs/1205.4753 .

[6] B. Bollobas, Random Graphs, second edition, Cambridge University Press (2001), chapter on the evolution of random graphs. Standard supercritical largest- and second-largest-component theorem.