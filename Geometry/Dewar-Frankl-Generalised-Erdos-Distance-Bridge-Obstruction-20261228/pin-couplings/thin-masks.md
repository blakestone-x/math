# Inverse logarithmic density inside arbitrary periodic masks

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Thin squares](thin-squares.md) · [All powers](all-powers.md) · [Checks](check_thin_masks.py) · [Output](thin-masks-results.txt)

## 1. Results and the new difficulty

Fix $A>0$, $0<\epsilon<1$. Put $[m]=\{0,\ldots,m-1\}$. Let $Q_0\le m^{1-\epsilon}$ be a positive integer, $S$ **any** nonempty subset of $\mathbb Z[i]/Q_0\mathbb Z[i]$ and
$$
            B_0=\{x\in[m]^2:x\bmod Q_0\in S\}.
$$
Identify Gaussian numbers with pairs in this statement. For $P\subset B_0$ of size $n\ge2$ with $n\ge |B_0|/(\log(2m))^A$, let $D_x(P)$ count the distinct positive distances from $x$ into $P$. We propose
$$
                    \sum_{x\in P}D_x(P)\gg_{A,\epsilon}
                              n^2/\sqrt{\log(2n)}.                           \tag{1}
$$

In fact fix also $C\ge1$. Put $L=\log(2M)$, $W=\log L$. Work in any imaginary quadratic field $K$ of absolute discriminant $\Delta\le L^C$ with full ring $\mathcal O$ and standard integral basis $1,\omega$, where $\omega=(t+i\sqrt\Delta)/2$, $t\in\{0,1\}$. Interpret $[M]^2$ and residue vectors in this basis. Take shifts $a_j\in K$ of height at most $M^C$ after a common translation, where height bounds the two numerators and the denominator of their basis coordinates in lowest common terms. In this version use the same notation $n=|P|\ge2$. Suppose
$$
 P\subset\bigcup_{j=1}^s(a_j+[M]^2),\quad
 \delta=n/(sM^2)\ge L^{-A}.
$$
We propose (1), allowing dependence also on $C$, if **either**

* the least common integer denominator $Q_0$ of the shifts satisfies $Q_0\le M^C$, with no separate bound on $s$, or
* $s\le M^{2-\epsilon}$, with no common denominator bound.

The periodic result follows by dividing by its modulus and covering each residue by a translate of $[\lceil m/Q_0\rceil]^2$. The covering volume is comparable to $|B_0|$, so increase $A$ by one and take $C$ sufficiently large depending on $\epsilon$. The least common denominator may decrease. The same deduction applies to periodic masks in the indicated integral basis when $\Delta\le(\log(2m))^{C^*}$ for a fixed exponent, increasing $C$ accordingly. In both models $\log(2n)\asymp L$, since the height bound alone permits only polynomially many distinct sites. We take $M$ sufficiently large. Constants below may depend on the fixed parameters. Assign sites to pieces uniquely.

We rely on the following earlier proofs and their dependencies as internal candidates.

* [Thin squares](thin-squares.md) (TH) gives the sparse two-box sieve and the entropy choice of a depth. See [Sparse pins](../pin-fibers/sparse-pins.md) (SP) for the underlying moment bound and [Rank two](../pinned-604-additive-sets/rank-two.md) for the character Gram bound.
* [All powers](all-powers.md) (AP), [Moving cosets](prime-square.md) (MC), [Three labels](three-labels.md) (TL) and [Translated squares](../pinned-604-additive-sets/translated-squares.md) (TS) give the rotation estimates. For varying fields we use [Affine translates §§4–6](../pinned-604-additive-sets/affine-translates.md) (AT) and [Quadratic rotations](../pinned-604-additive-sets/quadratic-rotations.md) (QR). We invoke estimates inside these proofs, since their fixed-density statements do not give (1).
* The two alternatives above enter in §6, using [Congruence pins §6](../pin-scales/crt-pins.md) (CP) or TS §7 respectively.

There are two problems with simply adding the shifts to TH. The original modulus can carry very high powers, so a changed order can require more lift digits than supplied by the entropy step. Also the primes between the small labels and the free sieve may already divide individual denominators. The positive and negative orders can cancel, so recording the positive allocations need not cost a bounded number of groups per length. We use rare joint congruences to treat both issues. A key point is that two independent inputs need only supply a **difference** of lifts. No independence assumption on the digits of either input will be made.

## 2. Joint residue events

Take $B=L^\alpha$, $Z=L^b$ with $0.9<\alpha<1$ sufficiently close to one and $b>2A+10$ sufficiently large. Constants are fixed independently of $M$. Only primes splitting in $K$ are used for these ranges. Let $\mathcal I$ be any subset of $B<p\le Z$. Fix positive integers $J,d$ and a small $\tau>0$. Precise parameter choices are given in §8.

Consider one piece's free index vector $v\in[M]^2$ restricted to a class modulo an integer $D=M^{o(1)}$ coprime to $\mathcal I$. In this class box let $E$ be a subset of density at least $\delta/8$. At each $p\in\mathcal I$ the observation is $v\bmod p^J$ in **both** coordinates. Let $f_S$ denote the density of the observation on a tuple $S\subset\mathcal I$ for a uniform point of $E$ relative to independent uniform residues. Put $f_\varnothing=1$. For $|S|\le d$ define a record event $A_S$, for nonempty $S$, by
$$
   f_S>L^\tau f_T\quad\text{for every }T\subsetneq S,\qquad
   f_T\ge L^{-c}\quad\text{for every }T\subsetneq S,                        \tag{2}
$$
evaluated at the observed values, with $c>bd+10$. The event that some $f_T<L^{-c}$ for $|T|\le d$ has probability $O(L^{-9})$ by summing over tuples. Use $\mathbb P_E$ and $\mathbb P_0$ for the actual and independent uniform laws.

**Bounded expected count.** Uniformly in these data,
$$
                 \sum_{1\le |S|\le d}\mathbb P_E(A_S)\ll 1 .                \tag{3}
$$
For a proper subset $T$ of $S$, conditional on its values, the uniform probability of $A_S$ is at most $L^{-\tau}$ times its actual conditional probability, by (2). If $f_T<L^{-c}$ the event is empty.

Let $F$ be the maximum conditional expected count of records extending $T$ strictly, over $|T|<d$ and values with $f_T\ge L^{-c}$, including the empty tuple. Choose a maximizer and condition on it. For an integer $h>(A+c+2)/\tau$ count ordered sequences of $h$ occurring records extending this $T$, each adding a prime outside the union of $T$ and all preceding records. Under the actual conditional law the mean count is at least
$$
                         (F-K)_+^h,\qquad K=(2hd+2d)^d .
$$
Indeed at each step at most $K$ tuples are entirely internal, and one applies Jensen to the total number occurring. Under the uniform conditional law the mean is at most $(K L^{-\tau} F)^h$. Given the past observations, partition possible next tuples by their intersection with the exposed indices. There are at most $K$ intersections, each proper, and the preceding conditional bound and the definition of $F$ apply to each. For any one sequence the actual conditional probability is at most $O(L^{A+c})$ times the uniform one, since only boundedly many prime powers are inspected, the class is coprime to them, and $f_T\ge L^{-c}$. This follows by direct counting on the full box. Comparing proves $F\le2K$ for large $M$, as needed.

### Convolution on a bounded tuple

Use two possibly different such boxes $E,F'$ with the same observations. For a tuple $S$ of size at most $d$, restrict the pair to having no shared record on any subset of $S$ and no small value $f_T<L^{-c}$ for either input there. For any prescribed difference on $S$ the pair mass is bounded by
$$
                   (2^{d+1} L^\tau)^{|S|}                                 \tag{4}
$$
times uniform difference probability. Indeed in the uniform convolution of the two densities, for nonempty $S$ one of them is at most $L^\tau$ times its marginal on a proper subset $T$, since they cannot both have (2). Sum over the possible choices. Keep the restrictions on $T$ only and average out the omitted variables, which marginalizes the other density as well. Iterate to the empty set. This step would fail for a condition on the separate higher digits of both inputs.

## 3. Refining the labels

Maintain a set $\mathcal B$ of primes, initially the split primes through $B$, and write $D_r=\prod_{p\in\mathcal B}p^r$. A class at depth $r$ records the assigned piece and its two free indices modulo $D_r$. Its reference law chooses the piece uniformly, then uniform indices modulo $D_r$. Its actual law comes from a uniform site. Their relative entropy is at most $AW+\log 2$ whenever $D_r=M^{o(1)}$, by counting each class. All refinements below are consistent under projection.

Start at $r_0=\lceil W^3+(10+2A)W\rceil$ and use successive doublings $k\to 2k$ through $L^{(1-\alpha)/3}$. For each doubling, after forming the classes at $2k$ perform the following further refinements at that same depth. On the classes $E$ carrying at least fraction $\delta/8$ of their sites take the events of §2 with $\mathcal I=(B,Z]\setminus\mathcal B$ restricted to split primes. Ignore the other classes for this decision. If some tuple $S$ has record mass greater than $W^{-20}$, averaged over the actual sites and counting ignored classes as zero, add its primes to $\mathcal B$ and repeat. These choices persist for future doublings.

Each such addition increases relative entropy by at least
$$
                       (\tau W-1) W^{-20} .
$$
Indeed $2k\ge J$ for large $M$. The conditional reference on the added primes is uniform. In each class of actual record probability $u$ its reference probability is at most $uL^{-\tau}$. Projecting to this binary event bounds the conditional relative entropy below by $u(\tau W-1)$. Sum by the chain rule. Thus at most $O(W^{20})$ tuples are added across the whole construction. This bound is valid inductively since through that many additions $\log D_{2k}=O(k(B+W^{21}))=o(L)$.

There are $\gg_\alpha W$ doublings, hence at one of them the total entropy increase including its additions is $O(1)$. Use its final $\mathcal B$ for **both** depths $k,2k$. Monotonicity under refinement bounds the mean conditional relative entropy from this new coarse class to its fine class by the same constant. Use $\mathcal I$ for its final remaining primes.

Discard fine classes of density below $\delta/8$, and those where the conditional fine-class likelihood ratio over the reference given the coarse class exceeds a sufficiently large fixed $C_0$. As in TH §4 this costs at most $n/8+n/16$. Define
$$
      Q=Q_0D_k,\qquad c(x)=Q_0x\bmod Q\mathcal O,\qquad
             \mu=\text{original law of }c(x).
$$
Keep labels in $T_0$ retaining at least half their original mass, so $\mu(T_0)>1/2$. The label is determined by the coarse class. Use the original $\mu$ throughout, including in all conditional probabilities. For upper bounds the retained law given an original coarse class is a subprobability dominated on its fine classes by $C_0$ times the conditional reference. This gives independent Haar lifts up to $k$ further digits on each split side at primes of $\mathcal B$, at cost $C_0$ per input, also after mixing over pieces given the label. Indeed changing the free indices by multiples of $D_k$ induces all these digits by the Chinese remainder theorem and the invertible two split projections. The product $Q$ may be extremely large, but the free-index class size depends only on $D_{2k}$.

For each split prime put $e_p=v_p(Q_0)$ and $k_p=v_p(Q)=e_p+k1_{p\in\mathcal B}$. Distinguish the **unscaled** orders $v_{ph}(y-x)$ on the two sides $h=1,2$ from the nonnegative scaled orders of $Q_0(y-x)$ obtained by adding $e_p$. The extra precision is in the label modulus, with no change to this scaling. Impose
$$
               v_{ph}(y-x)<k\quad(p\in\mathcal B,\ h=1,2).                  \tag{5}
$$
Thus both scaled orders there are strictly below $k_p$. By holding one endpoint fixed and varying a free coordinate in every original piece as in TH (6), this costs $O(n^2\delta^{-1}\sum_{p\ge2}p^{-k})=o(n^2 L^{-3})$. The deletion can be performed last.

## 4. Selection and free tests

Put $X=M^\theta$ with a sufficiently small fixed $\theta>0$. Apply AP §2 as in AT §§4–6 and TS §4, using the complete label law $\mu$, revealing first the nonsplit part and split factors above $X$ with kernel one, then the split powers dividing $Q$ through $X$ in decreasing prime order. The last set $\mathcal P$ supplies all profiles. Use the scores, cores, reference and lists there, with $\lambda$ small and the fixed dyadic threshold $H$ sufficiently large. Use cuts at all depths on either side. Take $T=\Delta^a$ with $0<aC<1/4$ sufficiently small as in AT. For a witnessing interval $[R,2R)$ of MC §4 take $\eta=R^{-0.04}$ and first set $Y=\max(T,\exp(R^{0.19}))$. If $B\le Y<Z$, increase $Y$ to $Z$. This increase can occur only on the $\exp(R^{0.19})$ branch since $T\le L^{1/4}<B$. Then $\log Z=bW\le(b/\alpha)R^{0.19}$, and the original witnessing set and success primes are unchanged. In the fixed case use $Y=\max(T,H),\eta=1$.

Indeed $R^{0.66}\log R\ll L$ by TS §4. The sum of $\log p$ on the nonzero split symbols of any one label is $O(L)$, from the individual denominator and the primes of $\mathcal B$. Hence $\log Y\ll L^{0.29}$ and $2R<Y<X$ in the interval case. Call the range $Y\ge Z$ the large interval case. In the remaining cases $Y<B$ and $\eta^2\gg W^{-1}$.

At $Y<p\le X$ use MC test 1 with its weights when eligible. Otherwise use the following choices.

* For $p>Z$ use MC test 2. On the first side of scaled order at least $k_p$ require exactly that order. This is one affine exclusion on the remaining free indices. Use constant weight $1-1/p$ if neither side qualifies.
* Through $Z$ always use the constant $1-1/p$ in place of test 2.

Use $w$ for the arm weight, $\mathcal K$ for the product of normalized label kernels (one except at test 1), and $\Omega=\prod_{Y<p\le X}(1-1/p)\gg_a\sqrt{\log Y/L}$ over split primes by RT, the uniform estimate in [Rank two](../pinned-604-additive-sets/rank-two.md). On a pair of retained fine classes $E,F$, the assigned passing count with weights is between fixed positive multiples of
$$
                   \Omega\mathcal K |E|\,|F| .                             \tag{6}
$$
Indeed TH (4) with $G=1$ applies to any subset of free test primes above $Z$ with error relative to its sieve product $O(1/(\delta Z))$. Label factors and constants supply the rest. More generally for subsets of respective fractions $u,v$ of $E,F$ the upper bound in units of (6) is
$$
                   O\big(uv+(\delta Z)^{-1}\sqrt{uv}\big),                 \tag{7}
$$
by the same Gram estimate. These constants are independent of $\alpha$. All class boxes have side $M^{1-o(1)}$.

Use the label selection in TS §4 and AP §2. In particular in the interval case far successes require both labels far in the witnessing set and use the orientation $\mu(c_x)\le\mu(c_y)$, writing $c_x=c(x)$. For cuts keep the pin missing and endpoint hitting the residue. In the fixed case use the six-cycle reference, orientation MC (9), first lists at every profile prime, second lists and rare-agreement pruning as in AP. The kernel bounds MC (6), including for initial products, apply since we use exactly the original conditional laws. The changed free tests do not affect the normalized label kernel. Thus we have reserve $\gg\eta^2\Omega n^2$, weighted also by the success fraction in the interval case, where every retained arm has success fraction at least $a_0=c_0\eta^2$ as in MC §4. This transfers from labels by (6) and the lower bound on retained fractions in $T_0$.

## 5. Unrefined middle primes

We need this section only when $Y<B$. For $p\in\mathcal I$ we want both unscaled orders nonpositive at every **change**, even in the presence of cancellation. All deletions except the shared-record deletion and negligible global losses will cost arbitrarily small fixed fractions of (6) per pair, so preserve the reserve including success fractions.

Delete the sites with a small $f_T$ as in §2, costing $O(nL^{-9})$. Also remove arms sharing a record $A_S$ between their respective fine classes. For the error term in (7), summing over $S$ costs $O(1/(\delta Z))$ by (3) and Cauchy–Schwarz. For the main term let $g_S(c)$ be the original conditional probability given label $c$ of being retained after §3 and having record $S$. Put $a_S=\int g_S\,d\mu$. By the final refinement decision and (3), $a_S\le W^{-20}$ and $\sum a_S=O(1)$. By MC (6), with $\mathcal K^2$ denoting composition,
$$
       \langle g_S,\mathcal K g_S\rangle
              \le \sqrt{a_S\langle g_S,\mathcal K^2 g_S\rangle}
              \ll a_S^{23/16}.
$$
Indeed the row $L^8$ bound gives the inner product under the square root at most $O(a_S^{15/8})$. Summing, the loss in units of $\Omega n^2$ is $O(W^{-20\cdot7/16})=o(\eta^2)$.

### Excluding positive orders at individual denominators

Fix two fine classes. The set $\mathcal D$ of primes in $\mathcal I$ dividing either individual shift denominator has
$$
                  \sum_{p\in\mathcal D}1/p
                         \le\log(1/\alpha)+o(1)=:\zeta+o(1).                \tag{8}
$$
Indeed their sum of log primes is $O_C(L)$. Use Mertens through $L$, and the count $O_C(L/\log L)$ above it. At a prime here delete any arm with a positive order on either side. Such a hit, when possible, is one affine equality modulo $p$ on that side of the two free vectors.

At least one of the observations has $f_{\{p\}}\le L^\tau$ on an arm without a shared singleton record. Suppose this holds at the second endpoint and fix one side. Its distribution on the required scalar residue, counting only this light part, is a subprobability $\phi_p$ of maximum atom $L^\tau/p$. As a function of the first input let $G$ be the sum of the $\phi_p$ evaluated at the required residues, for $p\in\mathcal D$. Under independent uniform residues the mean is at most $\zeta+o(1)$. For $t=W^2$ each summand is $o(1/t)$ if $\tau<0.1$, so
$$
            \mathbb E_0 e^{tG}\le\exp((\zeta+o(1))t).
$$
Use $l=\lfloor t\zeta\rfloor$. Each monomial in $G^l$ is nonnegative and uses a modulus at most $Z^l=M^{o(1)}$. Counting on the first class box gives
$$
              (\mathbb E_E G)^l\le (16/\delta)\, l!\,t^{-l}
                                              \exp((\zeta+o(1))t).
$$
By Stirling $\mathbb E_EG\le\zeta+o(1)$. This bounds the unsieved sum of hit fractions with the indicated light endpoint.

To impose the free sieve use (7) separately at every such prime on each matched pair of scalar residue classes, restricting the second class to its light part. The main costs sum to $O(\zeta)+o(1)$. The square-root errors sum to $O(|\mathcal D|/(\delta Z))=o(1)$ by Cauchy–Schwarz at each prime. Allow both sides and both choices of light endpoint. Choose $\alpha$ sufficiently close to one to make the loss as small as needed. This choice uses only absolute sieve constants, independently of the likelihood truncation constant of §3.

### All other middle primes

Off $\mathcal D$ the two orders are nonnegative. Require their total over these primes bounded by a large fixed constant, by TH §5, using $B,Z$ of this note. Explicitly the number of hits has unsieved expectation $O_{A,b}(1)$ by TH (3) divided by $\log B$, and bounded independent mean. TH (4) transfers this to the upper sieve. The maps for cross-piece agreement can have different translations, which are absorbed into the scalar residue maps. Reaching order $j_0=\lceil10(A+2)\rceil$ at any such prime costs $O(\delta^{-1}\sum_{p>B}p^{-j_0})=o(L^{-3})$ before sieving, by fixing one input and varying a free coordinate. Thus the bounded-total restriction costs arbitrarily little of (6).

Record both unscaled orders at every prime in $\mathcal I$ where the **length** gives positive sum. By the preceding deletions they are then nonnegative and of bounded total, so the number of choices per length is bounded. At all other primes of $\mathcal I$ both orders are now nonpositive. Hence at a change in one record both arms have scaled orders at most $k_p$ on both sides, and a negative unscaled order must occur, forcing $p\mid Q_0$.

## 6. Restricting the rotation denominator

In all cases remove zero arms. Write $d=y-x$ for an arm. Above $X$ delete arms with both a strictly positive and a strictly negative unscaled order at the same prime. This requires a prime dividing one of the two individual denominators, so there are $O(L)$ candidates per pair of pieces. A positive order costs a fraction $O(1/X+1/M)$ in the full pair box by one free coordinate. Summing over pieces costs $O(n^2\delta^{-2}L(1/X+1/M))$ in total. Group by pin, positive length, the record of §5 when used, and the two unscaled orders at every prime above $X$. There are boundedly many choices since the sum of orders at a prime is fixed by length and the numerator and denominator of $d\bar d$ have polynomial size.

### A short product of positive orders

For each surviving arm require the sum of positive unscaled orders, weighted by $\log p$ at $p\le D_*=\max(Y,Z)$, to be at most $L^{0.95}$. To see that this loss is negligible at the reserve scale, ignore original pieces with density below $\delta L^{-4}$ at cost $O(nL^{-4})$ sites. On each pair of the other pieces work without tests and apply TH §2 with $A+4$ in place of $A$.

On an individual side the order can be positive only when the shift difference is integral there. For original boxes all such tests are affine equalities with a unit in each block. Use (3) of TH through $S=L^{A+12}$, including prime powers up to $S$, to bound the expected contribution there by $O(W)$. For $p\le D_*$ truncate the order at $\lceil\log D_1/\log p\rceil$ where $D_1=\max(D_*,S)^2$. The terms $p^i>S$ through this cap have independent mean $O(\log D_1)$ and each nonconstant Fourier coefficient on each side is $O((\log D_1)/S)$ by a geometric sum. The two-block Gram estimate in TH §3 gives expectation $O(\log D_1)$ since all denominators are $M^{o(1)}$. The chance of reaching a cap is $O(L^{A+4}/\sqrt{D_1})$ by the full-box bound. Thus the lost fraction of arms is
$$
         O(L^{-4}+L^{-0.95}\log D_1)=o(L^{-1/2}).
$$
This suffices since $\eta^2\Omega\gg L^{-1/2}$ by the definitions of $Y,\eta$.

### Two ways of deleting large denominators

In any group write a comparison as $z=x+u(y-x)$, $N(u)=1$ in $K$, and $q=q(u)$ as in QR, the norm of the denominator ideal. In particular $q\le M^{O_C(1)}$ by polynomial heights. At $p^r\Vert q$ the two orders change in opposite directions by $r$. For primes not dividing either unscaled displacement denominator, both arms have nonnegative orders. At $p>D_*$ these orders cannot change. Indeed above $X$ we grouped them, and in the tested range test 1 cannot pass with both symbols equal while test 2 forces first order zero in unscaled units. Here $p>Z$ so $k_p=e_p$. At smaller primes the order gap at any such prime is at most the sum of the first arm's orders. Hence outside the displacement denominators the product of the changed powers is $\le\exp(L^{0.95})$. This part including its signs has $M^{o(1)}$ choices.

The two displacement denominators are determined by the three pieces, as adding an integer vector preserves the denominator. On their prime support the choices of signed powers of product at most $M^{O_C(1)}$ number $M^{o(1)}$ by TS §5. In the common-denominator case this argument works **globally** using $Q_0$ in place of these two denominators. A signed ideal gives at most six rotations.

* In the common-denominator case delete arms with a comparison of $q>M^{1/2}$ in groups originally of size at least four, by CP (4). Indeed $Q_0P$ consists of algebraic integers with squared diameter polynomial in $M$, and $\log n\gg L$. The proof of CP (4) works in $K$ as follows. A simultaneous pair of distinct nonreal rotations $u,v$ on at least $n^2M^{-\xi}$ arms gives a subset $B'$ of size $\gg nM^{-\xi}$ and small sums with the dilate $t=(u/(u-1))/(v/(v-1))$ by the walk argument there, with growth parameter $M^{O(\xi)}$. For the numerator ideal of $t$ of norm $d>1$, use the least $l$ with $d^l$ above the squared diameter. This ideal power separates $B'$, and the branching and base-$t$ sums in CP use just ideal divisibility. Thus $\log|B'|/l\ll \xi L+O(1)$, giving $d\le M^{O_C(\xi)}$ for small $\xi$. The same holds for the denominator by inversion. If its norm is $a$, then $\gamma=at$ is integral of norm $ad$, and the formula $u=\gamma(a-\bar\gamma)/(\bar\gamma(a-\gamma))$ gives $q\le M^{O_C(\xi)}$. This contradicts the threshold for small fixed $\xi$. As in CP the second nonreal rotation is available in the original group, and the global list costs only $M^{o(1)}$.
* For $s\le M^{2-\epsilon}$ delete first arms with a comparison of $q>M^{2-\epsilon/2}$. At fixed pin and ordered target pieces the first free indices for a given rotation belong to one coset of the denominator ideal, since differences of outputs are integral. Its minimum spacing is $\sqrt q$ or greater. The physical diameter of the first box is $O(M\sqrt\Delta)$, so the count is $O(1+M^2\Delta/q)$. Summing over pieces and the list costs at most $s^2 M^{\epsilon/2+o(1)}\ll nM^{-\epsilon/2+o(1)}$ per pin.

The losses are negligible relative to the reserve. Groups originally of size below four contribute at most three units each to the reserve and need no comparison estimate.

## 7. Two estimates for the lift integral

For a fixed $u$ compare two surviving arms with the product of their weights, in units of $\Omega n^2$. Write $I_u$ for the upper integral of AT §5 and TS §6. Its inputs are independent labels of law $\mu$ and independent Haar lifts where needed. It requires an integral scaled output $Q_0z$ with allowed label and retains the normalized kernel of the first arm. Any necessary conditions on labels may be retained, including bin and list conditions. These are indicators on the original paths. In particular we do not condition transition probabilities on passing. The output is uniquely determined by the two sites, without a factor for its number of possible pieces. At a change $p^r\Vert q$ only the expanding side requires the next $r$ digits beyond $k_p$. This follows by applying $Q_0z=Q_0x+u(Q_0y-Q_0x)$. At $k_p=0$ the condition is just local integrality. The estimates also apply with the inputs $x,z$ and $u^{-1}$ by reversing on the actual site count first.

**Crude estimate.** At cost $L^{C_7}$ for a fixed $C_7=C_7(A,C)$ we have the bound by $I_u$, for every rotation left by §6. In using $I_u$ here and below one may drop free tests at changed primes at cost $\prod_{p\mid q}(1-1/p)^{-1}$, included in the usual divisor weights of the rotation estimates. To prove the crude estimate start from **coarse** classes of §3 and ignore their internal restrictions after fixing the coarse label. We can also discard sites in coarse classes of density below $\delta L^{-4}$, losing $O(n L^{-4})$ sites. Thus the full coarse boxes cost $L^{O_A(1)}$ against the original conditional weights. In each coarse box the step on the scaled input is $Q_0D_k=Q$. Use free index classes modulo the denominator ideal of $u$, of index $q$, exactly as in TS §7. These determine integrality and the label of the scaled output. Under uniform choices they supply exactly the required lifts by the Chinese remainder theorem.

For clarity in varying fields, the ideal lattice in coefficient coordinates has covolume $q$ and shortest vector of size $\gg\sqrt{q/\Delta}$. A reduced basis has vectors of size $O(\sqrt{q\Delta})$ by the two-dimensional successive minima bound, hence inverse entries $O(\sqrt{\Delta/q})$. With $M'=M/D_k$ each lift region therefore lies in a translated box of side comparable to $M'\sqrt{\Delta/q}$, at least $M^{\epsilon/5}$ at the larger threshold of §6. The enlargement costs at most $O(\Delta)$ per input relative to uniform lift mass. At unchanged free primes the basis determinant is a unit, so apply the full-box upper sieve to the first arm there, with $\theta$ sufficiently small. The label tests are unchanged. This proves the claim with e.g. $C_7=4A+4C+30$.

### A sharper estimate for moderate denominators

Now take $Y<B$, all changed primes at most $Z$, and $\log q\le C_8 W^2$ for a fixed $C_8$. Assume also that every exponent in $\mathcal I$ is at most $J$. At primes of $\mathcal B$, $r\le C_8 W^2/\log 2< W^3\le k$ for large $M$, so the fine classes determine all their lifts. Let $R_u\subseteq\mathcal I$ be the remaining changed primes. Given fine classes the additional information for the output label is a function of the **differences of the two free index vectors** modulo $p^J$ for $p\in R_u$. Indeed the coarse input and its symbol determine the first term $Q_0x$ modulo the label modulus, while the higher part enters only through $u Q_0(y-x)$. The shifts are fixed. Necessary label conditions and the order implications at changes are retained. For this estimate all changed orders are visible through the labels, using (5) or the upper bound $k_p$ from §5 together with the known direction and size of the change. When a scaled order equals $k_p$, a visible lower bound at this depth suffices.

For each specified pair of observations on $R_u$ keep only the §2 restrictions on subsets of $R_u$. Reindex the two boxes by these observations **before** applying the free sieve. Write $D'=\prod_{p\in R_u}p^J=M^{o(1)}$ and $m_0=(D')^2$. In each input the $m_0$ residue boxes have side $M^{1-o(1)}$ and volume at most twice the original class volume divided by $m_0$. All free exclusions are at primes above $Z$, hence still primitive on each block. Apply the Gram argument of TH (4) on these new boxes. In units of (6), if the fractions in the specified observations are $v_1=f_{R_u}/m_0$ and $v_2=g_{R_u}/m_0$, the main bound is $O(v_1v_2)$ and the error is
$$
 O\left(\frac{\sqrt{v_1v_2}}{\delta Z m_0}\right)
           =O\left(\frac{\sqrt{f_{R_u}g_{R_u}}}{\delta Z m_0^2}\right)
           =O(1/m_0^2).
$$
The extra $1/m_0$ compared with (7) comes from the geometric mean of the two smaller ambient volumes. The two observation densities are $O(L^A)$ by direct counting, even for the whole tuple. Thus the error is bounded by a constant times uniform observation mass. The main term relative to uniform has density bounded by a constant times $f_{R_u}g_{R_u}$ subject to the retained restrictions.

Expand $f_{R_u}$ in Fourier components according to exact prime support. The component on $S$ is
$$
                h_S=\sum_{T\subseteq S}(-1)^{|S|-|T|} f_T ,
$$
since averaging out a variable kills its nontrivial characters. Let $f^{\rm lo}$ be the sum through $|S|\le d$ and $\Gamma_{E,u}$ the remainder for this fine class $E$. Define the analogous terms for $g$. We have $|R_u|=O(W)$, so $|f^{\rm lo}|$ is bounded by a sum of $W^{O(1)}$ nonnegative marginals with support size at most $d$. In particular it is $\le W^{O(1)}L^A$ up to fixed factors.

On the low-low term the density of any prescribed difference is at most
$$
                      W^{O(1)} L^{d\tau} .                                 \tag{9}
$$
Indeed for a product of two marginals keep just the restrictions on the intersection of their supports. With the difference prescribed the other variables average out to the marginal densities on the intersection. Apply (4). Thus the same factor suffices against uniform observations on any allowed differences, including their projections to only the required digits. If $R_u$ is empty the factor is **one**. Uniform observations yield the required Haar lifts independently at these primes, and mixing over fine classes supplies the other lifts at cost $C_0^2$ by §3. Thus (9) is the extra cost on $I_u$.

### Summing the remainder

Suppose $V=R_*(c_x,c_y)+R_*(c_x,c_z)\le C_9 W$ in the notation of MC, with $C_9$ fixed. The product error in absolute value is bounded by
$$
                 O(W^{O(1)}L^A)
                             (|\Gamma_{E,u}|+|\Gamma_{F,u}|),
$$
by expanding first against $g$ and then against $f^{\rm lo}$. Freeze the input carrying the error, including its fine class and all its observed residues. For the other input average uniform observations and use the domination of §3 for the fine-class lifts. AT (7), i.e. the one-label bound of AP §2, holds uniformly in the fixed input and all its lifts. Hence the error per rotation costs at most
$$
        W^{O(1)}L^{A+2C_9}\frac{C_{10}^{\omega(q)}}q
                     \sum_E \frac{|E|}{n}\|\Gamma_{E,u}\|_2                \tag{10}
$$
up to a fixed constant. Norms here are for uniform observations. In (10) the sum uses the original assigned sets in retained fine classes, with no conditional renormalization. The two inputs have the same class population. The notation $\omega(q)$ counts distinct prime factors.

For each $E$ separately,
$$
        \sum_{u}\frac{C_{10}^{\omega(q)}}q\|\Gamma_{E,u}\|_2^2
                \ll W^{O(1)} L^A (C_{11}/B)^{d+1}.                        \tag{11}
$$
To see this, the squared norm is a sum of squared Fourier coefficients of the uniform point law on $E$ over characters with more than $d$ primes in their exact support. Count each character just once across all these tuples. Their rational denominators are $\le\exp(JC_8 W^2)=M^{o(1)}$. Pullback to the free box indices is injective since $D_{2k}$ is a unit at these primes. The RT Gram bound therefore gives total squared mass $O(L^A)$. For a given character $q$ must contain every prime of its support. The Euler estimate QR (1) with those factors prescribed bounds the sum of its weights by $W^{O(1)}$ times $\prod_{p\text{ in support}} C_{11}/p$, which proves (11). Cauchy–Schwarz and QR (1) now show that the sum of (10) is
$$
                  \ll W^{O(1)} L^{3A/2+2C_9-\alpha(d+1)/2}.
$$
This use of high Fourier supports allows $d$ fixed even though arbitrarily many primes may change.

## 8. Using the estimates

We specify the uniformity of the earlier arguments needed here. The large-prime and large-variation estimates of AT §§5–6 apply to $I_u$. At a tested prime the order implications of TS §6 are sufficient for the prefix argument and the first-power step of AP §5. Above $Z$ both tests are used as there. At primes of $\mathcal B$ the upper order bound is strict by (5). At changes in $\mathcal I$ when $Y<B$ it holds on **both** sides by §5. Test 1 is used whenever eligible at all tested primes. In the fixed case the missed tests at $H<p\le T$ are entirely in $\mathcal B$. Both orders are visible there, so the larger-order arm agrees with the pin where the other misses, at depth one more than the smaller order. This gives the same first-power saving directly as in TH §7. No marked error from AT §6 is needed.

In particular all the estimates can use the **same** constants as the normalized integral estimates of AT, with arbitrary original law $\mu$. For the symmetric integral in the interval case order the endpoints so $\mu(c_y)\le\mu(c_z)$, at cost two. At far successes $\mu(c_x)\le\mu(c_y)$, so $\mu(c_x)\mu(c_y)\le(\mu(c_x)\mu(c_y)\mu(c_z))^{2/3}$ as in TS §6. This replaces the probabilities on the complete paths including the initially revealed factors. On unchanged nonsplit factors $u$ is a unit and the kernel is one. The possible singular costs in the symmetric estimate are covered by QR §3. At unchanged split factors above $X$ the same reasoning applies. Other estimates just use row bounds there. Constants in this section can depend on fixed parameters, including the final choice of $H$.

Here are the quantitative consequences in units of $\Omega n^2$, **before** paying the lift costs of §7.

1. For largest change in $[U,2U)$ above $Y$, at $V\le0.001\log(2U)$ the rotation sum costs $O(U^{-0.006})$ by AP §2 and QR (1). This covers every such comparison in the interval case since $V\le8R^{0.04}$.
2. In the fixed case use AT §6 and AP §§3–7 on the other comparisons. There is a graph of slow pairs of uniformly bounded clique number on every group. Its nonedges in this remaining range have total cost at most a fixed constant, and those with largest changed prime at least $F_0>H$ cost $O(F_0^{-\gamma})$ for some fixed $\gamma>0$. Their cost at $D\ge d_0$ is $O(e^{-\gamma d_0})$ for $d_0$ large, where $D$ is the pair total of TL §3. For precision, as in AT §6 first sum nonreal rotations through $\max(H,\Delta)$ with $V\le0.001\log\Delta$ using QR (4). This costs $O(\Delta^{-1/16+0.002}(\log(2H\Delta))^{O(1)})$ and need only be included in the bound by $F_0$, not the tail in $D$. On the remaining nonedges the bins of TL §7 have decay $e^{-\lambda D}$ with polynomial losses in $1+D$ and $1+\log(2U)$, and $D\gg\lambda V$ and $D\gg\lambda\log(2U)$ for largest change above $Y$. For changes through $Y$ the latter bound uses $U=Y$ unless $Y=H$, by $V>0.001\log\Delta$. Thus dyadic and bin summation give both tails for these bins on reducing $\gamma$. The slow graph concerns only these bins above a fixed threshold. Bounded totals as in AT cost $O(1)$. Diagonal and real rotations cost at most twice the actual total arm weight.
3. In the interval case with changes through $Y$ use TS §7 and AT §5. If $Y=T>\exp(R^{0.19})$ the QR (4) sum on nonreal rotations costs $o(\eta^2)$ as $H$ grows. Otherwise discard $\log q>R^{0.42}$ at cost
$$
                 \exp(O(R^{0.04}+\log R)-c_b R^{0.23})
$$
by the one-label estimate and QR (1), since $\log Y\ll_b R^{0.19}$ even after increasing $Y$. For the remaining rotations join distinct arms sharing at least $a_0^2/2$ of the witnesses in the cut case, or all distinct arms in the far case. The former require $\gg R^{0.64}$ primes dividing $q N(1-u)\le4q$, impossible. In the latter the $\gg R^{0.72}$ successes give the symmetric saving of MC §5 except at $O(1+\log q)$ primes. Thus the joined pairs cost $\exp(-c R^{0.52}+O(R^{0.42}))$ after summing. For the $Y=T$ alternative join just the nonreal pairs.

### Parameter order and summation with the lift costs

The choices can be made in the following order. Fix $\alpha$ by §5 and $\lambda,a,H$ for the preceding estimates. In choosing $H$ allow the fixed factor $C_0^2$ for small changes. This factor may be chosen in terms of $A,\alpha$ alone by §3, since the number of doublings is $\gg(1-\alpha) W$ and all other depth costs are absorbed at sufficiently large $M$. In particular the interval estimates with the original $Y<B$ can have losses arbitrarily small compared with $\eta^2$. Put $\gamma_0=\min(0.006,\gamma)>0$. Take $b$ so large that $b\gamma_0>C_7+10$, also imposing the earlier lower bound on $b$.

In a large interval all estimates can use the crude cost $L^{C_7}$. Indeed for largest changes above $Y$ the sum is $O(L^{C_7}Y^{-0.006})=o(\eta^2)$, using $Y\ge Z$ and $\log Y\ge R^{0.19}$. For the joined pairs through $Y$ we are in the exponential estimates of item 3 since $T<B$. Here $R^{0.19}\ge\log B$, so both exponents $0.23,0.52$ suffice to pay the crude cost. All these errors are $o(\eta^2)$ as $M$ grows.

Suppose $Y<B$. Use the crude cost first on the following tails.

* Largest change above $Z$ by items 1–2, and the decaying bins of item 2 with $D\ge C_{12}W$, taking $\gamma C_{12}>C_7+10$. These cost $O(L^{-9})$.
* There is now a fixed $C_9$ such that $V\le C_9 W$ on all comparisons still to be bounded. This uses $D\gg\lambda V$, the small-variation ranges and $R^{0.19}<\log B$ in an interval. At $q>\exp(C_8W^2)$ the one-label estimate and QR (1) with $U=Z$ give cost at most $W^{O(1)}L^{C_7+2C_9-C_8/b}$. At any $p\in\mathcal I$ with exponent exceeding $J$, summing the geometric tail instead gives $O(W^{O(1)} L^{C_7+2C_9}B^{-J})$ by summing $p^{-J-1}$ over $p>B$. Take $C_8,J$ sufficiently large to make both costs $O(L^{-8})$.

Use the sharper estimate of §7 on what remains. Choose $d$ large enough that the sum of (10) is $O(L^{-8})$, then choose $\tau>0$ so small that $d\tau<\alpha\gamma_0/4$ and $\tau<0.1$. Thus these are fixed choices in §2, including the bound $c$ there. For rotations with a change in $\mathcal I$ the largest changed prime is above $B$, hence above $Y$. Items 1–2 cost $O(B^{-\gamma_0})$ on the required pairs before the factor (9). After that factor the cost is still $o(W^{-1})$. With no change in $\mathcal I$ the extra factor is one, so the original summations of items 1–3 suffice. In using these bounds the bins may be intersected with the indicated ranges. Specifically, keep disjoint label-bin indicators on the error integrals before applying (10). At fixed rotation, these bins are determined by the labels and the rotation, so summing those errors in either input orientation costs just (10) for the union, using $V\le C_9W$. In the pin estimate of TL (7), if the two bounds on the same count are $a_1+e_1$ and $a_2+e_2$ with errors $e_i\ge0$, use
$$
          \min(a_1+e_1,a_2+e_2)\le\sqrt{a_1a_2}+e_1+e_2.
$$
Thus the geometric mean applies to the uniform-lift terms alone. In the preliminary large-total case of AP §3 one can select the first qualifying label in a fixed order.

### Finishing

In the fixed case TL §7 gives a positive fraction of squared group weight on nonedges, including the diagonal. We have bounded their total by $O(\Omega n^2)$. With the reserve and boundedly many groups per pin and length, Cauchy–Schwarz gives (1). In the interval case independently keep arms with probabilities $w$, then delete one per surviving joined edge, including all pairs in discarded rotation ranges. This leaves expected sum of success fractions $\gg\eta^2\Omega n^2$. As in MC §5 each group contributes at most a constant, by the independent-set bound on the success indicators for cuts, or the absence of nonreal comparisons otherwise. Since $\eta^2\sqrt{\log Y}\ge R^{0.015}$ this again gives (1).

## 9. Limitations and checks

These bounds pass to every fixed positive fraction of $P$ by increasing $A$ by one. Thus the usual almost-all-pins and fixed tree consequences apply as in [Graph assembly](../pin-scales/graphs.md). The unrestricted [Erdős problem 604](https://www.erdosproblems.com/604) remains open. The sparse allowance here remains inverse logarithmic **relative to the designated union or periodic set**. In particular, using just the crude lift bound everywhere loses an unbounded power of the logarithm. For the individual shifts, polynomial heights enter both the cancellation estimate (8) and the denominator list. Can these be weakened while keeping the same relative density?

Run [the checks](check_thin_masks.py) and compare with [the saved output](thin-masks-results.txt). These examine the record condition, restricted difference law and support decomposition in finite examples. They do not certify the asymptotic estimates or their proof dependencies. Also run the [earlier checks](replay.py).
