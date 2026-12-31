# The joint Poisson law of all fixed-length permutation cycles in the random transposition giant

Blake Stone — 31 December 2026

## Abstract

At a fixed supercritical linear time t=cn/2+O(1), c>1, in the random transposition shuffle, the counts of permutation cycles of each prescribed finite length lying in the associated graph's giant component converge jointly in total variation to independent Poisson variables. We identify their means in closed form as differences of Poisson tails at the supercritical degree c and its subcritical dual cq. In addition, we prove an exact enumeration identity for the finite marked unicyclic transposition configurations used in the proof. The argument generalizes the tagged-card fixed-point law by marking every card in each requested final permutation cycle. Tree components of the resulting observed transposition multigraph cannot contribute to the giant. Unicyclic components contain exactly two permutation cycles, and cannot support two distinct giant cycle marks. Only disjoint unicyclic marked structures contribute to the leading factorial moments. A uniform tail estimate based on the number of jumps that revisit previously visited positions permits removal of the truncation. The mean evaluation combines the subcritical duality identity with Berestycki–Kozma's exact global cycle expectation and an exact isolated-tree subtraction. He (WRS-P006917, December 2026) already disproved Berestycki's giant-component uniformity conjecture; our claim is the joint microscopic cycle law, not the first disproof.

## 1. Setting and exact statement

In the ordinary discrete random transposition walk on [n], start at the identity, take t independent uniform ordered pairs (i,j) from [n]^2, and interchange the two positions, including the trivial identity when i=j. Let X be the permutation taking original card labels to positions after t steps. Using the inverse convention does not change any cycle counts or their membership in graph components. Let G be the undirected graph of all nontrivial applied transpositions, and C its largest component vertex set, with any tie-breaking convention. Every permutation cycle lies in one component of G.

Fix c>1 and integer t=cn/2+O(1). Let q in (0,1) be the solution of q=exp(-c(1-q)). For positive integer j define N_j to be the number of j-cycles of X contained in C.

We first define finite nonnegative integers a_{v,j} for v>=j+1. On the labelled set [v], take an ordered sequence of exactly v nontrivial unordered transpositions, possibly with repeated pair at different times, having a connected union graph. Start at the identity and compose them in temporal order as position swaps. Mark one j-cycle of their final permutation, meaning mark its set of original card labels. Retain this marked configuration if *every one* of the v transpositions moves at least one marked card, i.e. at that time at least one of the two endpoints is occupied by a marked card. Let a_{v,j} be the count of such ordered sequences together with their distinguished final j-cycle. These are ordinary finite enumeration numbers, requiring no limiting objects to define.

**Theorem.** For every fixed J>=1, the random vector (N_1,...,N_J) converges in total variation to a vector of mutually independent Poisson variables of means
\[
 \lambda_j(c)= e^{-cj}\sum_{v=j+1}^{\infty}
       \frac{a_{v,j}c^v}{(v!)^2}(1-q^{v-j}),\qquad 1\le j\le J.
 \tag{1}
\]
The series converge absolutely, and their coefficients and resulting means have the explicit forms
\[
 a_{v,j}=v!j^{v-1}\quad(v\ge j+1),\qquad
 \lambda_j(c)=\frac{\mathbb{P}({\rm Pois}(jc)>j)-\mathbb{P}({\rm Pois}(jcq)>j)}{j}.
 \tag{1a}
\]
In particular E N_j tends to lambda_j(c) for each fixed j. Define
\[
 M_j(s)=e^{-sj}\sum_{v=j+1}^{\infty}\frac{a_{v,j}s^v}{(v!)^2},
 \qquad s>0.
 \tag{2}
\]
This series also converges absolutely for every s>0, with M_j(s)=P(Pois(js)>j)/j, and
\[
 \lambda_j(c)=M_j(c)-M_j(cq).
 \tag{3}
\]
For j=1, a_{v,1}=v! for v>=2 and the formula becomes
\[
 \lambda_1(c)=e^{-c}(q^{-1}-1).
 \tag{4}
\]

The total variation lower bound for giant uniformity thereby strengthens to the distance between the two product-Poisson vectors with means lambda_j(c) and 1/j, respectively, for every fixed J. This is a bound using the observed microscopic statistics, not an identification of the full permutation's total variation distance.

## 2. Background and prior attribution

The standard supercritical Erdos–Renyi theorem applies to G: |C|/n tends in probability to 1-q, and the second-largest component is o_P(n). Indeed the number of loops and the count of repeated unordered edges from t uniform ordered pair draws are O_P(1), by their bounded means. Given the number m of distinct nonloop edges, their set is uniform G(n,m), with 2m/n tending to c. The deterministic-count graph theorem extends to this random count by a subsequence argument. We use this again on a complement of O(1) vertices under an analogous conditional pair model. The graph theorem is classical, not a new contribution.

The conjecture attributed to Berestycki in Teyssier [1], Conjecture 1.3, and reiterated in Jain–Sawhney [2], journal Conjecture 1.4, asks for uniformity of the permutation on C at all t>=cn/2 for fixed c>1. It was already disproved by He [3], through an aggregate fixed-point deficit. We explicitly credit that result. Our preceding fixed-point note derives the exact j=1 law (4). Berestycki–Kozma [4] give exact expected cycle counts in the full continuous-time interchange permutation; Schramm [5] establishes the macroscopic Poisson–Dirichlet cycle law on the giant. Neither statistic is the joint microscopic count law *restricted to the giant*. The near-cutoff result and separate hitting-time theorem in [2] are unaffected. We restrict all our assertions to fixed c and fixed J.

## 3. Observed transpositions and graph surplus

For a specified set A of marked original card labels, call a step *observed* if it involves at least one position currently occupied by a marked card and the two endpoints are distinct. Equivalently it changes at least one marked card's position. Retain exactly its time and unordered pair whenever this occurs. The observed graph is the temporal multigraph of these steps, with vertex set the marked cards' visited positions, including initial positions. A repeated unordered pair with different times is counted as a distinct edge. There are no loop edges.

The observed sequence, read alone with all other transpositions deleted, gives exactly the same marked-card trajectories and final positions as the full sequence. Proof by induction on original steps: at a deleted step no marked card moves, and at a retained step the same transposition acts on the same marked positions. Accordingly the product of observed transpositions preserves every requested final marked permutation cycle and acts on it just as the full permutation. This holds also when the marked set is the union of several specified disjoint final cycles.

For a specified marked final cycle (its original labels, for which the full product has a single cycle), all marked trajectories belonging to it lie in one connected component of the observed graph. Indeed each path connects its initial label to the next label in that final cycle, so all initial labels are connected by concatenation, and each visited vertex is connected to one of them. All observed edges move some marked card, so every nontrivial component of the observed graph contains at least one requested marked cycle, and any isolated vertex of the observed graph is also a marked label. The requested cycles thus partition among components of the observed graph.

We use the following classical elementary multigraph fact about temporal transposition products; compare Berestycki–Durrett [7, §2] on the graph surplus and cycle fragmentation. A connected observed component with v vertices and e edges has e>=v-1. If e=v-1, its edge sequence forms a tree, and the product on its v vertices is a single v-cycle. In chronological order every tree edge connects different prefix graph components, each of which by induction supports precisely one permutation cycle, so each transposition merges two cycles. This argument includes the empty tree of one vertex. If e=v, the multigraph is unicyclic (allowing a doubled edge as its cycle of length two). Exactly v-1 edges, in chronological order, connect different prefix graph components; exactly one joins vertices already connected in a prefix graph component. Prior to this latter edge the graph is a forest, so its endpoints are in the same permutation cycle, and that transposition splits the cycle in two. All other edges are component merges and each merges two permutation cycles. Starting with v singleton cycles, the final cycle count is therefore v-(v-1)+1=2. This proof works for every ordering of the edges, and explicitly allows parallel edges at distinct times.

**Isolation observation.** If a component of the observed graph has all its v vertices initially occupied by marked cards, it is isolated in the full graph. The marked cards in that component stay within it throughout the sequence of observed swaps; at every stage they occupy all v positions, by bijectivity. The deleted steps move no marked card, so they cannot involve a nontrivial edge incident to the component. Neither can an observed edge join its vertices to the observed complement, by the component definition. Thus all full graph edges incident to it are internal. This is true regardless of transpositions among unmarked positions elsewhere.

Fix J and in all truncated counts below impose the extra requirement |C|>2J. The probability of failure of this requirement tends to zero, and on failure at most 2J vertices can contribute to any of our original count statistics. If each requested marked cycle has size at most J and is contained in C, a tree component of the observed multigraph is impossible: its observed permutation has a single v-cycle, necessarily the requested marked one, of size v<=J. All its vertices are initially marked, so the isolation observation contradicts |C|>2J. Thus each observed component has e>=v, and the whole observed graph satisfies e>=v when e,v now denote its total edges and vertices.

A unicyclic component with two distinct requested marked cycles would have exactly those two cycles as its entire observed product, so all its vertices would again be marked. Its size is at most 2J and it would be isolated, impossible under our imposed requirement. More than two requested cycles in such a component is impossible by its total permutation cycle count. Therefore each unicyclic component contributing to the giant has *one* requested marked cycle, with length j<v, since its other permutation cycle is nonempty.

## 4. Uniform truncation in the number of observed jumps

For a specified set A of j original card labels, with j fixed and n large, the chance a step is not observed conditional on all previous positions is
\[
 b_{n,j}=\frac{(n-j)^2+j}{n^2}.
\]
The allowed pairs are the wholly unoccupied ordered pairs and the j occupied-position loops. This probability does not depend on which positions are occupied. The observed jump indicators are thus iid Bernoulli(1-b_{n,j}), so the total jump count L_A has the Bin(t,1-b_{n,j}) law and converges to Pois(cj). For any fixed power p, its pth moments are uniformly bounded in n, since t(1-b_{n,j}) is bounded and its falling-factorial moments are bounded by powers of that mean.

Condition on the complete pattern of observed jump times, with ell such times. At each such jump its conditional ordered pair is uniform on the 2jn-j^2-j pairs that nontrivially move at least one marked card. The conditional law of the current pair given the past of the marked trajectories and these jump times follows by factorization: the future indicator event has probability depending on the pattern alone, not on the current marked positions, since all indicator conditional probabilities are constants. Equivalently construct the chain by first iid jump indicators and then the conditional pair rule depending on the current marked positions. Deleted pairs do not change the marked positions.

Call a jump *nonfresh* if it introduces no new visited position. At any observed jump at least one endpoint is occupied by a marked card, hence already visited; a jump can introduce at most one new vertex. Initially the visited set has size j. After ell observed jumps it has size v=j+number of fresh jumps. The conditional probability of a nonfresh jump, given any previous jump pairs and the fixed ell jump times, is at most
\[
 \frac{2j(j+\ell)}{2jn-j^2-j}\le \frac{2(j+\ell)}n
 \tag{5}
\]
for all sufficiently large n depending on j. The numerator bounds all ordered permitted pairs with the second endpoint also in the at-most-(j+ell) visited set, counting either orientation. Bounds greater than one still give valid upper estimates.

If A forms one final permutation cycle lying in the giant with |C|>2J, its observed graph is connected and cannot be a tree, by Section 3. Hence ell>=v. This implies at least j nonfresh jumps. For specified j indices among the ell jump times, iterated conditional probabilities and (5) bound the chance they are all nonfresh by (2(j+ell)/n)^j. Summing over such indices bounds the probability of the desired event conditional on L_A=ell by
\[
 \binom{\ell}{j}\left(\frac{2(j+\ell)}n\right)^j
 \le C_j(1+\ell)^{2j}n^{-j}.
 \tag{6}
\]
This proves the bound uniformly in ell, in the specified original labels, and in the jump time pattern. The right side may exceed one, which is harmless for the tail estimate.

Let Y_{j,R} count the j-cycles contained in C, with |C|>2J, that have at most R observed jumps when marking exactly their j cards. Set Y_{j,R}=0 on |C|<=2J. There are at most binom(n,j) possible original label sets A, each defining at most one j-cycle. By (6), averaging over L_A and summing those sets gives
\[
 0\le\mathbb{E}(N_j-Y_{j,R})\le
   2J\mathbb{P}(|C|\le2J)
  +C'_j\mathbb{E}[(1+L_A)^{2j}\mathbf 1_{\{L_A>R\}}].
 \tag{7}
\]
The higher uniform moments, e.g. order 2j+1, bound the second term by O_j(1/R). Thus truncations approximate all the counts in mean and in probability in the successive limits n to infinity and R to infinity. There is no use of a tail probability unaccompanied by the small return probability in (6); summing over all potential marked cycles required that factor n^{-j}.

## 5. Leading configurations in joint factorial moments

Fix J,R and nonnegative integers k_1,...,k_J. The mixed factorial moment
\[
 \mathbb{E}\prod_{j=1}^J(Y_{j,R})_{k_j}
\]
expands over ordered lists of distinct final cycles of each length. Equivalently index requested cycles by i=1,...,k with k=sum_j k_j, in an order fixed by their type and the within-type ordering, and call the corresponding lengths j_i. If k=0 the moment is 1. Otherwise actual distinct permutation cycles have disjoint original label sets.

Expand each event further by the exact observed jump sequence and times of all marked cards. Each individual requested cycle has at most R jumps involving its own card labels, so the union of jump times over all marks contains e<=kR distinct times. Its observed multigraph is precisely the retained sequence for the union of all requested original label sets: a step is observed for the union if and only if some individual marked cycle observes it. This representation is unique for each list of requested actual cycles and sample path. In particular no count divides by the orientation of a requested final cycle: its label set and the realized permutation determine it.

For fixed lengths and bounded e, there are finitely many choices of equality pattern among vertex labels, jump times, and the memberships/orderings of the initial marked cycles in the visited vertex set. With v visited vertices (including marked initial positions) and e distinct times, each pattern has at most O_{k,J,R}(n^v t^e) labelled choices. Each specified time forces one unordered nonloop pair, of probability 2/n^2, independently. Ignoring all nonjump restrictions and all extra constraints gives a probability at most (2/n^2)^e. Thus all candidates with e>v contribute O_{k,J,R}(1/n) to this moment. Inconsistent time specifications simply have zero probability.

By Section 3, tree components are impossible on the event counted, so e>=v. If e=v, each component must be unicyclic and can contain only one requested marked cycle. Therefore the surviving patterns consist of k mutually vertex-disjoint observed unicyclic structures, one per requested cycle, with v_i=e_i between j_i+1 and R. Their observed edges occur at mutually distinct times, because different vertex-disjoint components cannot jump on the same transposition. Every transposition in component i moves at least one marked card in its requested cycle, since only those marked cards occupy marked positions in that component. Its relative chronological ordering therefore gives exactly one of the configurations counted by a_{v_i,j_i}. Conversely a collection of such disjoint configurations, supplied with interleaved jump times preserving the order within each, together with absence of any other marked moves, realizes precisely the prescribed marked cycles and no extra observed edges. For a component having one requested cycle, its own observed count equals its component's full edge count v_i; thus the individual R truncation is exactly respected.

Let e=sum_i v_i and m=sum_i j_i be the total number of marked cards. The number of labelled structures with the specified v_i is
\[
 (n)_e\prod_{i=1}^k \frac{a_{v_i,j_i}}{v_i!}.
\]
Indeed choose each abstract labelled structure on [v_i] and an injection of their disjoint label sets into [n]; every resulting actual structure has exactly product_i v_i! descriptions, by relabelling each abstract vertex set. This division is valid whether or not a structure has automorphisms, because the injection is part of the description. The number of assignments of e distinct jump times preserving the local temporal order is (t)_e/product_i v_i!. Therefore before requiring membership in the full graph giant, the total probability of these chosen sizes and configurations is
\[
 (n)_e(t)_e\left(\frac{2}{n^2}\right)^e
       b_{n,m}^{t-e}\prod_i\frac{a_{v_i,j_i}}{(v_i!)^2}
 \longrightarrow
 e^{-cm}\prod_i\frac{a_{v_i,j_i}c^{v_i}}{(v_i!)^2}.
 \tag{8}
\]
The extra probability factor b_{n,m}^{t-e} comes from requiring that no unprescribed time moves any marked card. At each such step there are (n-m)^2+m allowed ordered pairs. These are independent one-step restrictions, with positions of all marked cards determined by the chosen structure and times. At prescribed steps the desired pair moves marked card(s) of exactly its own component and none of the other marks. The choice of orientation of that unordered pair has no effect, giving probability 2/n^2.

## 6. Conditional attachment to the giant

Condition now on the specified disjoint observed structures and times contributing to (8). Write S_i for the v_i vertices of component i and W for the complement of their union, of size n-e. During all times, exactly j_i positions in S_i are occupied by its marked cards. The prescribed edges connect each S_i, and at every other time the unordered graph pair is obtained from an independent uniform ordered pair among the (n-m)^2+m ways of not moving any marked card. This is exact product conditioning: specifying the observed sequence determines the marked positions at every time, so the remaining independent draws are constrained individually.

For each nonjump time, partition the admitted pairs into wholly-W pairs, cross pairs between a specified S_i and W, and all remaining pairs. The number of possible wholly-W pairs is (n-e)^2; for the cross category indexed i it is 2(v_i-j_i)(n-e), since only the v_i-j_i unoccupied positions in S_i are available. The remaining category comprises O_{J,k,R}(1) pairs (within the finite union of the S_i's, including loops). The category counts are thus multinomial with t-e trials and these fixed cardinalities divided by (n-m)^2+m. In particular the numbers A_i of cross pairs and B of remaining pairs satisfy
\[
 (A_1,\ldots,A_k)\xrightarrow{d}\bigotimes_i
              {\rm Pois}(c(v_i-j_i)),\qquad
 B=o_{\mathbb{P}}(1).
 \tag{9}
\]
The multinomial generating function gives independence in the limit, and B has O(1/n) expectation.

Given the category sequence, wholly-W pairs are iid uniform on W^2 and all W-endpoints of cross pairs are iid uniform on W, independent of the wholly-W pairs: for any fixed W-endpoint there are exactly 2(v_i-j_i) admitted cross pairs for category i, regardless of the current occupied positions. The number of wholly-W pairs is t-e-sum A_i-B=t-O_P(1). Applying the classical graph theorem on W conditionally on these counts, let H be its giant and M_2 the size of the second-largest component; then |H|/(n-e) tends to 1-q and M_2/n tends to zero in probability. To justify the use of the random number of pairs, truncate the tight attachment counts at a fixed bound, apply the deterministic-count theorem uniformly over the finitely many possible differences from t, then remove the truncation.

With probability tending to one, B=0, and no two crossing endpoints fall in the same small component of the graph on W. Indeed condition on its graph and the category sequence. The chance two independent uniform W-endpoints belong to the same component different from H is at most M_2/|W|, by summing squares of the small component fractions. The crossing count is tight, so its pairwise collision union bound goes to zero by truncation and bounded convergence in probability.

On these good events, an S_i that hits H through at least one of its A_i endpoints belongs to the full giant, and one missing H cannot join through another S_j and only attaches to A_i small components, with total size o_P(n). Thus all S_i's belong to the full giant iff every one hits H, up to an o(1) error. When all hit H the component containing H is necessarily the unique giant, with |C|>2J with probability tending to one; if any misses it has a sublinear component and cannot be a member of a full component containing H. This establishes independence of the conclusion from the tie-breaking convention.

The probability of hitting H for each group, given the W graph and category sequence, is exactly
\[
 \prod_i\left[1-\left(1-\frac{|H|}{|W|}\right)^{A_i}\right].
\]
Replace |H|/|W| by 1-q with o(1) error in its expectation, by truncating the tight exponents and using convergence in probability of the fraction. The joint independent-Poisson limit in (9) then gives
\[
 \mathbb{P}(\text{all marked cycles are in }C,\ |C|>2J
   \mid\text{specified disjoint structures and times})
 \longrightarrow
 \prod_i(1-q^{v_i-j_i}).
 \tag{10}
\]
Here the equation for q was used to simplify the Poisson zero-hit factors. No independence between the random component size and the random cross counts is assumed: the replacement is justified by tightness. All convergence estimates are uniform in the specified labelled structures and jump-time assignments, because category cardinalities and the conditional law on W depend only on v_i,j_i and n, not on those specifications.

## 7. Mixed factorial moments and removal of truncation

Combining (8) and (10), summing over all v_i in the respective bounded ranges, and discarding the o(1) contribution of excess configurations from Section 5 gives
\[
 \mathbb{E}\prod_{j=1}^J (Y_{j,R})_{k_j}
 \longrightarrow
 \prod_{j=1}^J(\lambda_{j,R}(c))^{k_j},\qquad
 \lambda_{j,R}(c)=e^{-cj}\sum_{v=j+1}^R
       \frac{a_{v,j}c^v}{(v!)^2}(1-q^{v-j}).
 \tag{11}
\]
An empty sum means zero. These are exactly the mixed factorial moments of independent Poisson variables. The joint method of moments applies: ordinary mixed moments are finite linear combinations of these factorial moments, giving tightness from first moments and uniform integrability from higher moments. Every linear combination of the limiting independent Poisson vector has a moment generating function finite in a neighborhood of zero, so moment determination for those linear combinations and Cramer–Wold give joint convergence. Thus (Y_{1,R},...,Y_{J,R}) converges in law to that independent-Poisson vector. This also gives the means for each truncated count.

By (7), the untruncated count means are bounded uniformly in n for fixed j (use any fixed R and (11)). Hence the increasing truncated mean series have finite limit lambda_j(c). The same bound shows the expected difference between N_j and each truncated count tends uniformly to zero as R goes to infinity. Summing this bound over j<=J also gives convergence of the full vector to its sequence of truncations in probability in the successive-limit sense. For any bounded function on the integer lattice, its expectation difference on original and truncated counts is at most twice its sup norm times the probability that the vectors differ. Taking first n to infinity and then R to infinity proves the joint distribution limit in (1), since the product-Poisson laws with parameters lambda_{j,R}(c) converge as the parameters increase to lambda_j(c). The same argument in mean proves E N_j tending to lambda_j(c). The convergence in distribution on the integer lattice to a probability law supported on it is equivalent here to convergence in total variation: truncate to a finite box carrying all but a small amount of limiting mass, and use convergence of probabilities at each lattice point in the box, then let the box grow.

## 8. Absolute convergence of the universal series and duality

We also justify (2) for every s>0, without needing a supercritical giant. Run the same uniform transposition model at integer t=sn/2+O(1). For each j-set of original labels A, consider the event that A is a final j-cycle whose observed graph is connected and unicyclic; no graph-giant condition is imposed. The graph has ell edges and v=ell visited vertices, so the number of nonfresh jumps is exactly j. Thus the probability bound (6), with s replacing c, applies unconditionally to this event given its jump count. Summation over at most binom(n,j) sets and bounded moments of the binomial observed count show that the expected total number of these unicyclic observed j-cycles is bounded uniformly in n; cycles with more than R observed jumps have expected count O_{s,j}(1/R).

For the expected number of these unicyclic observed j-cycles truncated at R, there is a single observed component per marked set, and its structure is exactly counted by a_{v,j}. The counting of Section 5 for k=1 applies with no need for giant attachment or the e>v analysis, because the event itself requires the observed graph to be unicyclic. Thus its expectation tends to
\[
 M_{j,R}(s)=e^{-sj}\sum_{v=j+1}^R\frac{a_{v,j}s^v}{(v!)^2}.
\]
These partial sums are bounded uniformly in R by the preceding expected-count estimate, proving (2). In fact it also identifies M_j(s) as the limiting expected number of unicyclic-observed j-cycles in the *whole* permutation at linear time s, regardless of whether their full graph component is giant. The truncation error tends to zero as before. The same construction gives a polynomially small certified truncation error from the binomial moment bound, for every fixed j,s; no efficient evaluation of a_{v,j} is asserted.

Now by absolute convergence subtract the two series in (2):
\[
 M_j(cq)=e^{-cqj}\sum_{v\ge j+1}
          \frac{a_{v,j}c^v q^v}{(v!)^2}
 =e^{-cj}\sum_{v\ge j+1}
          \frac{a_{v,j}c^v q^{v-j}}{(v!)^2},
\]
since q=exp(-c(1-q)). Equation (3) follows.

## 9. Closed means and finite coefficient enumeration

We now evaluate all the universal series, using Berestycki–Kozma's exact formula [4, Theorem 1] for the expected number of cycles of length j in the **whole** continuous-time interchange permutation. This is a classical antecedent, not a new global count formula.

### 9.1. Poissonized observed-count limit and the exact tree term

For s>0, put a separate independent Poisson process of rate 1 on every unordered edge of the complete graph and run for time s/n. The number of events on each unordered pair is Poisson(s/n), independently, and their relative global time ordering conditional on the total number of events is the iid uniform-unordered-edge model. Equivalently, take a Poisson number T of mean sn/2 of iid uniform ordered pairs on [n]^2, ignoring their loops. The equivalence follows by independent marking/thinning of a Poisson process: each unordered nonloop pair has probability 2/n^2 per event and thus rate (sn/2)(2/n^2)=s/n over the duration, independently of every other pair; loop events have no effect. This exactly gives [4]'s interchange clock convention.

The limiting expected count M_j(s) of j-cycles whose marked observed graph is unicyclic remains the same in this Poissonized model. Here is a justification of transferring that limit. All proofs for the bounded observed-size expectation in Section 8, and the tail bound (6), work unchanged for any deterministic sequence of total draws t with 2t/n tending to s and t=O(n). In (8) the only relevant property is this convergence of t/n. For any fixed R the bounded-size enumeration probabilities converge uniformly over t in a shrinking relative neighborhood of sn/2 (otherwise a subsequence of deterministic choices in that neighborhood would contradict that statement). The tail bound in Section 8 is uniform over t<=An for each fixed A, since all the needed binomial moments are bounded in terms of A and j alone. For T Poisson(sn/2), T/n tends to s/2 in probability, with exponentially small chance of T>An for A sufficiently large; the contribution of this latter event to expected cycle count is at most n times that probability. On T<=An the conditional expected unicyclic-observed count is bounded uniformly, by (6) summed over all label sets and averaged over a uniformly bounded binomial moment. This permits averaging the deterministic convergence over T, and then removing the truncation R uniformly. Thus M_j(s) is indeed the Poisson-clock limit. The same argument will apply to all super-unicyclic observed contributions below.

Every j-cycle in the full permutation has a connected observed graph when exactly its own labels are marked, by Section 3. If that graph is a tree, the tree product and isolation argument show that it is precisely an isolated connected component of j vertices, and that each of its j-1 tree edges was used exactly once, with no other nontrivial transpositions within or across this set in the full process. Conversely such a component produces exactly one j-cycle of tree-observed type. For j=1 this is simply an isolated vertex; the empty tree count is conventionally one. The Poisson-clock expected number of these isolated tree components, denoted by T_{n,j}(s), is exactly
\[
 T_{n,j}(s)=\binom nj j^{j-2}(s/n)^{j-1}
       \exp\left[-\frac{s}{n}
         \left(j(n-j)+\binom j2\right)\right].
 \tag{12}
\]
Indeed there are j^{j-2} labelled trees on j specified vertices by Cayley's formula. Each chosen tree edge must have exactly one event, all other pairs within the set or incident across it must have zero events, and independent Poisson probabilities supply one s/n factor per tree edge and an exponential factor for every such unordered pair. For j=1 use 1^{-1}=1 as the empty-tree convention. It is important here that a graph-theoretic simple tree whose edge was used twice is *not* included in (12).

A j-cycle whose observed graph is neither tree nor unicyclic has e>v. Its expected count tends to zero in this model: for bounded observed size R the excess estimate of Section 5 with one mark gives O_{j,R}(1/n) for a deterministic t=O(n); for more than R observed jumps, (6) applies since e>=v, hence the expected count has the uniform O(1/R) tail. The Poissonization argument above controls the same two bounds for random T. Therefore if S_{n,j}(s) denotes the total number of permutation j-cycles in the continuous-time process at s/n, decomposition by observed surplus proves
\[
 \lim_{n\to\infty}\left[\mathbb{E} S_{n,j}(s)-T_{n,j}(s)\right]=M_j(s).
 \tag{13}
\]
This is an exact identification of the order-one excess over isolated tree components, not merely cancellation of the leading order-n terms.

### 9.2. Second-order evaluation from the prior exact global count

In [4, Theorem 1] write x=exp(-js/n), and phi(y)=y^{n-j}(1-y)^{j-1}. Their formula in our clock convention is
\[
 \mathbb{E} S_{n,j}(s)=
 \binom nj\left[\frac1j x^{n-j+1}(1-x)^{j-1}
                +\int_x^1 y^{n-j}(1-y)^{j-1}\,dy\right].
 \tag{14}
\]
This prior identity is valid for every relevant n,j and is the sole representation-theoretic input here.

For fixed j and s>0 introduce
\[
 A_j(s)=\frac{j^{j-2}s^{j-1}e^{-js}}{j!}.
\]
For the first term of (14), expand the elementary factors:
\[
 \begin{aligned}
 \binom nj &=\frac{n^j}{j!}\left(1-\frac{j(j-1)}{2n}+O(n^{-2})\right),\\
 x^{n-j+1}&=e^{-js}\left(1+\frac{js(j-1)}n+O(n^{-2})\right),\\
 (1-x)^{j-1}&=(js/n)^{j-1}
       \left(1-\frac{js(j-1)}{2n}+O(n^{-2})\right).
 \end{aligned}
\]
These also hold for j=1 with exponent zero and corresponding correction zero. Multiplying the factors yields
\[
 \frac1j\binom nj x^{n-j+1}(1-x)^{j-1}
 =nA_j(s)+\frac{j(j-1)(s-1)}{2}A_j(s)+O(n^{-1}).
 \tag{15}
\]
For the integral in (14), change variable z=n(1-y), obtaining
\[
 \frac{\binom nj}{n^j}
 \int_0^{n(1-x)}(1-z/n)^{n-j}z^{j-1}\,dz
 \ \longrightarrow\ \frac1{j!}\int_0^{js} e^{-z}z^{j-1}\,dz .
 \tag{16}
\]
The interval endpoints converge to js and the exponential factor converges uniformly on a fixed bounded containing interval, justifying the limit.

For the isolated tree count (12), note that j(n-j)+binom(j,2)=jn-j(j+1)/2. Its expansion is
\[
 T_{n,j}(s)=nA_j(s)+\frac{sj(j+1)-j(j-1)}{2}A_j(s)+O(n^{-1}).
 \tag{17}
\]
Subtract (17) from (15) plus (16) and invoke (13). The remaining constant is
\[
 M_j(s)=\frac1{j!}\int_0^{js}e^{-z}z^{j-1}\,dz-sjA_j(s).
\]
For an integer j>=1 the integral divided by (j-1)! equals P(Pois(js)>=j), by the elementary incomplete gamma identity obtained by repeated integration by parts (or differentiation and matching at s=0). The subtraction term sjA_j(s) equals e^{-js}(js)^j/(j\,j!), which is (1/j)P(Pois(js)=j). Thus
\[
 M_j(s)=\frac1j\mathbb{P}({\rm Pois}(js)>j).
 \tag{18}
\]
Applying the previously proved identity (3) gives the explicit formula for the giant mean in (1a). In particular we have separately credited the exact global expectation from [4]; its second-order isolated-tree subtraction, together with the observed-unicycle law and attachment duality, produces the stated microscopic giant means.

### 9.3. Exact enumeration by coefficient uniqueness

By (2) and (18), for every real s>0,
\[
 \sum_{v\ge j+1}\frac{a_{v,j}s^v}{(v!)^2}
 =e^{js}M_j(s)=\frac1j\left(e^{js}-\sum_{r=0}^j\frac{(js)^r}{r!}\right).
\]
The series on the left has nonnegative coefficients and finite sum for every s>0 by Section 8, hence infinite radius of absolute convergence (apply the root test, or comparison on any bounded complex disk). Both sides are entire power series. Uniqueness of their coefficients gives
\[
 a_{v,j}=v!\,j^{v-1},\qquad v\ge j+1.
\]
This provides an exact finite combinatorial enumeration of the marked unicyclic ordered transposition configurations. The proof derives it from the classical global continuous-time expectation through the order-one surplus decomposition; no independent novelty is asserted for [4]'s underlying cycle expectation or tree count.

## 10. Explicit fixed-point specialization

For j=1 a marked fixed card's observed transposition sequence consists of all its jumps. Exactly v jumps on v visited vertices with return to its original label force a simple return: at least one jump (the last) revisits its original position, and v-1 new visited positions must have been introduced over v jumps, so every earlier jump visits a new position. Conversely any ordered cyclic traversal of v distinct positions with the first distinguished as the marked label gives a retained configuration, including v=2 where the only edge is used twice. On [v] their count is v!, and this counts the ordered list with its marked distinguished fixed label (even when v=2 both labels are fixed, the two marked configurations are different). Therefore a_{v,1}=v!, and
\[
 \lambda_1(c)=e^{-c}\sum_{v\ge2}\frac{c^v}{v!}(1-q^{v-1})
             =e^{-c}(q^{-1}-1),
\]
using the defining equation for q. This agrees with the independent direct fixed-point result in the companion. The same expression follows directly from (18) and duality, since P(Pois(s)>1)=1-(1+s)e^{-s}.

## 11. Consequence for total variation on the giant

For a uniformly random permutation on m elements, the vector of counts of cycles of lengths 1,...,J tends in distribution, and hence in total variation, to independent Poissons of means 1/j. A direct elementary factorial-moment verification: for any prescribed k_j, let d=sum_j jk_j. The number of choices of disjoint ordered cycles of these lengths is (m)_d/product_j j^{k_j}; the probability all chosen cycles are present in a uniform permutation is 1/(m)_d for m>=d, since the remaining m-d labels can be arbitrarily permuted. Thus the mixed factorial moments equal product_j j^{-k_j} exactly for all sufficiently large m. The same joint method of moments and integer-lattice TV argument as above applies.

Since |C| tends to infinity in probability, the mixture of uniform-cycle count distributions on C tends to that same product-Poisson law in total variation. In the joint comparison retaining the actual C marginal, the expected conditional TV of X|_C to the uniform law is the joint TV, and projection to the vector of microscopic cycle counts cannot increase TV. The two limiting vector laws are those already identified, giving
\[
 \liminf_n\mathbb{E} d_{\rm TV}(\mathcal{L}(X|_C\mid C),U_C)
 \ge d_{\rm TV}\!\left(\bigotimes_{j=1}^J{\rm Pois}(\lambda_j(c)),
                       \bigotimes_{j=1}^J{\rm Pois}(1/j)\right).
\]
The j=1 marginal alone is strictly discrepant; the full finite vector supplies the joint obstruction. No claim is made that these microscopic statistics exhaust permutation discrepancy or that increasing J with n is permissible.

## References and scope

[1] L. Teyssier, "Limit profile for random transpositions", Annals of Probability 48(5) (2020), 2323–2343, Conjecture 1.3. https://doi.org/10.1214/20-AOP1424 ; https://arxiv.org/abs/1905.08514 .

[2] V. Jain and M. Sawhney, "Hitting time mixing for the random transposition walk", Probability Theory and Related Fields 196 (2026), 1697–1722, published 16 March 2026, Conjecture 1.4 and Theorem 1.5. https://doi.org/10.1007/s00440-026-01479-9 ; https://arxiv.org/abs/2410.23944 .

[3] He, WRS-P006917, version 1, 10 December 2026. Direct manuscript Eq. (9) derives the fixed-point deficit and establishes the failure of the giant uniformity conjecture with quantitative bounds. https://worldresearchstate.com/research/papers/WRS-P006917/v/1/paper.pdf . Our novelty scope is the complete fixed-length joint count law, not the prior negative answer.

[4] N. Berestycki and G. Kozma, "Cycle structure of the interchange process and representation theory", Bulletin de la Societe Mathematique de France 143(2) (2015), 265–280. https://doi.org/10.24033/bsmf.2686 ; https://arxiv.org/abs/1205.4753 . Explicit expected global cycle counts (Theorem 1). We use its exact incomplete-beta expression in Section 9 and credit it as the classical input to the mean evaluation; the joint microscopic count law is restricted to the giant.

[5] O. Schramm, "Compositions of random transpositions", Israel Journal of Mathematics 147 (2005), 221–243. Macroscopic normalized cycle lengths, distinct from all fixed-length microscopic counts here.

[6] B. Bollobas, Random Graphs, second edition, Cambridge University Press (2001), standard supercritical component theorem.

[7] N. Berestycki and R. Durrett, "A phase transition in the random transposition random walk", Probability Theory and Related Fields 136 (2006), 203–233, classical graph-component/fragmentation comparison in §2. https://doi.org/10.1007/s00440-005-0479-7 ; https://arxiv.org/abs/math/0403259 .

Companion: "Exact Poisson law of fixed points inside the random transposition giant," same date, direct j=1 tagged-card proof. Immutable manuscript: https://github.com/blakestone-x/math/blob/fc87b6ca1868429a32e62b4cad2a699ec6c560b9/Probability/TeyssierJainSawhney-TranspositionGiant-FixedPointPoissonLaw-20261231/paper.md . This paper extends the count law simultaneously to every fixed finite set of cycle lengths.
