# Sharp pin sums below every inverse logarithmic density in rectangles

**28 December 2026 · AI-assisted proposed proof for independent review**

[Grid guide](README.md) · [Sieve input](spread-sieve.md) · [Further density improvement](cube-root.md) · [Thin squares](thin-squares.md) · [Checks](check_long_lifts.py) · [Output](long-lifts-results.txt)

## 1. Statements

Let $v,w$ be any real-linearly independent vectors in the plane, $[m]=\{0,\ldots,m-1\}$ and
$$
                 P\subseteq v[m_1]+w[m_2],\qquad
                 n=|P|\ge2,\qquad N=m_1m_2 .
$$
Write $D_x(P)$ for the number of distinct positive distances from a site $x$ into $P$. We propose
$$
   \boxed{\quad n\ge N\exp(-(\log(2N))^{3/10})\quad\Longrightarrow\quad
           \sum_{x\in P}D_x(P)\gg \frac{n^2}{\sqrt{\log(2n)}} .\quad}       \tag{1}
$$
There is no additional energy or distribution condition. The implicit constant is absolute. The log density exponent is chosen for the proof without attempting optimization.

We prove the same estimate for **many rectangles** with the exact common-minimum hypotheses of [Thin squares §1](thin-squares.md) (TH). Fix $0<\beta<1/2$ and $C\ge1$. Work in one imaginary quadratic field $K$ of absolute discriminant $\Delta\le N^C$, allowing both the field and the pieces to vary. Up to similarity take
$$
       P\subseteq\bigcup_j (a_j+b_j[m_{j1}]+c_j[m_{j2}]),\qquad
           N=\sum_j m_{j1}m_{j2},\qquad \min_{j,i} m_{ji}\ge N^\beta .
$$

All coefficients are in $K$, the two steps in each piece are independent and at each prime ideal $\mathfrak p$ over a split rational prime the two hypotheses are
$$
        \min(v_{\mathfrak p}(b_j),v_{\mathfrak p}(c_j))=l_{\mathfrak p}
                \text{ independent of }j,\qquad
                         v_{\mathfrak p}(a_j)\ge l_{\mathfrak p}.
$$
Use integer orders and infinite order for zero. Assume TH (2), namely for every nonzero $d\in P-P$,
$$
         \prod_{p\ {\rm split}}p^{\sum_{\mathfrak p\mid p}
                              (v_{\mathfrak p}(d)-l_{\mathfrak p})}\le N^C .
                                                                         \tag{2}
$$
The implied constant in this version may depend on $\beta,C$. Assign the sites uniquely among the pieces. The single rectangle follows immediately by the reductions in TH §1 and [Rank two](../pinned-604-additive-sets/rank-two.md) (RT). Indeed $n=N^{1-o(1)}$ is sufficient for the short side argument there, and in the remaining nontrivial case $\beta=1/3$ and an absolute $C$ suffice.

### Dependencies and changes

We rely on TH, its inputs, and the new [sieve with classes of maximum relative density](spread-sieve.md) (SS) as proposed proofs. We use the same notation for [All powers](all-powers.md) (AP), [Moving cosets](prime-square.md) (MC), [Three labels](three-labels.md) (TL), [Translated squares](../pinned-604-additive-sets/translated-squares.md) (TS), [Affine translates](../pinned-604-additive-sets/affine-translates.md) (AT) and [Quadratic rotations](../pinned-604-additive-sets/quadratic-rotations.md) (QR). The sieve and the reciprocal prime estimates in these notes use ideas and arguments from [Price](https://hexagonmath.org/2612.03581v1). We do not use an unrestricted ordinary-distance theorem.


The entropy in TH was spent over a sequence of doublings. Here the actual change of any visible order is bounded well below the label depth. This permits **additive** increments of the depth, of which there are far more available. The other obstacle in TH was the gap between the small primes and the sieve. We now apply SS uniformly to the fine classes, moving a prime into the label set whenever it can cost too much on average. This changes the density range from $n/N\ge(\log(2N))^{-A}$ for fixed $A$ to (1).

## 2. Normalization and a preliminary case

Use
$$
 L=\log(2N),\quad T=L^{3/10},\quad B=T^{2.25},\quad
       \delta=n/N\ge e^{-T},\quad X=N^\theta ,
$$
with $N$ sufficiently large and $\theta>0$ small enough as in SS, also satisfying $\theta<\beta/1000$. Use only split primes for all selections. At each such prime and on each side divide by a local element of order $l_{\mathfrak p}$ as in TH §2 to obtain the affine observations $\pi_{ph}$ of the two coefficient indices in each piece. Each form has a unit coefficient. The two difference orders $j_{ph}(y-x)$ are nonnegative with sum determined by the length.

We first reduce to
$$
                               \log\Delta\le C_1 T                          \tag{3}
$$
with $C_1$ fixed. We give details since TH used a smaller density loss. Use the proof of TH §3 with $Z=e^{10T}$ and $D=\Delta^\xi$ instead of its original cutoffs. Take $\xi>0$ sufficiently small, with $C\xi<\theta/2$, and $C_1\xi\ge10$. Thus when (3) fails, $Z\le D<N^{\theta/2}$. Trim pieces of assigned density below $\delta/8$ and use the one-band sieve of TH (4) on $D<p\le X$.


The Gram error there is $O(\Omega_f g_0/(\delta D))$ as before. For $p\le D$ cap each order at $\lceil\log D/\log p\rceil$. The independent mean of cap hits on both sides is $O(D^{-1/2})$ by splitting at $\sqrt D$, and the actual unsieved mean is at most $O(\delta^{-1} D^{-1/2})$ by fixing one endpoint. Delete cap hits using TH (4). For the log score of the capped orders the terms with powers at most $Z$ have mean $O(T)$ by [Sparse pins §2](../pin-fibers/sparse-pins.md) applied to each piece separately as in TH §2. That proof uses moments of order $O(T)$ and products of moduli of size $\exp(O(T^2))=N^{o(1)}$, valid here with log inverse density at most $T+\log 8$. For powers above $Z$ the nonconstant coefficients on each side are $O((\log D)/Z)$ and the independent mean is $O(\log D)$, as in TH §3. The character Gram bound applies since all powers are at most $D^2$. The total mean is $O(\log D)$ and by TH (4) the mean counting only passing pairs is $O(\Omega_f\log D)$.

The constants so far are independent of $\xi$. As in TH §3 keep a fixed fraction of the passing pairs with log score at most $C_2\log D$, taking $\xi C_2<1/3$. Group by pin, length and orders above $X$, at bounded cost by (2). The denominator norm of every rotation within a group is at most $D^{C_2}<\sqrt\Delta/2$ for large $N$, so by QR §2 every group has size at most two. RT gives $\Omega_f\gg_\xi\sqrt{\log D/L}$, sufficient for (1). This proves the reduction.


## 3. Spending the entropy at additive depth increments

Let $\mathcal B$ initially contain the split primes through $B$. We will add some split primes in $(B,\exp(200T^2)]$, retaining every earlier addition. At each eligible prime define $J_p$ using **all** the sites, independently of the current prime set. It is the smallest $j\ge1$ at which two independent uniform sites agree on at least one of the two observations modulo $p^j$ with probability at most $T^{-2.5}$. Here the probability refers to the union over the two sides. Such a $j$ exists with $J_p\log p\ll T+\log p$, since we can take the first $j$ with $p^j\ge e^{2T}$ and fix one endpoint. The probability on each side is then $O(\delta^{-1}/p^j)$ by box counting because $p^j\le\exp(O(T^2))=N^{o(1)}$.

At depth $r$ use the index modulus
$$
                         D_r=\prod_{p\in\mathcal B}p^{rJ_p}.
$$
Record the assigned piece and both **indices** modulo $D_r$ for a uniform site. The reference chooses the piece by volume and the indices uniformly modulo $D_r$. Denote the relative entropy of the actual law with respect to the reference by $K_r(\mathcal B)$. The laws are consistent under restriction. For $r\le 1+\lceil T\rceil$ and total log weight $\sum_{\rm added}\log p\le 2T^{2.23}$, we claim
$$
   \log D_r\ll T^{3.25}=o(L),\qquad K_r(\mathcal B)\le T+\log2 .            \tag{4}
$$

### How many digits are needed?

For any modulus of log size $o(L)$ every index class has population at most twice its reference mass times $N$ by direct box counting. This proves the entropy bound as soon as we have the modulus bound. It also holds for any projection of the data. Choosing one observation per prime and reducing it modulo any given powers in this modulus gives independent uniform residues under the reference, even conditional on the piece.

Write $q_p=p^{J_p-1}$. For $q_p>T^{10}$ some side has collision probability at least $\frac12T^{-2.5}$ at modulus $q_p$. Its symbols of mass at least $T^{-2.5}/4$ carry total mass $u\ge T^{-1.25}/2$, since the sum of their squared masses is at least $T^{-2.5}/4$. Their uniform mass is at most $4T^{2.5}u/q_p$. By projection onto this event the relative entropy against uniform is at least
$$
              u\log(q_p/(4T^{2.5}))-u\gg T^{-1.25}\log q_p .
$$
The sum of the individual entropies is bounded by the joint entropy relative to the product reference, by the chain rule and convexity. To check the modulus budget first take a shortest initial list of these large $q_p$ with log product at least $T^{2.28}$, if one exists. Its log product is $O(T^{2.28})$ since the last term costs $O(T^2)$. Thus box counting applies, forcing this log product to be $O(T^{2.25})$, a contradiction. Applying the estimate to the entire list now gives $\sum_{q_p>T^{10}}\log q_p\ll T^{2.25}$. Smaller $q_p$ cost $O(T^{2.25})$ altogether by the prime count through $B$ and the additions budget. Adding $\sum_{p\in\mathcal B}\log p\ll B+T^{2.23}$ proves (4).

After fixing an index class the new index box has sides of length at least $N^{\beta/2}$, and outside $\mathcal B$ the observations are still primitive.

### When to add a prime

Starting at $k=1$, do $\lceil T\rceil$ successive refinements from $k$ to $k+1$, each starting where the preceding one ended. At each new depth repeat the following rule until no addition is called for.

* Take all index classes $E$ at that depth of assigned density at least $\delta/8$. Use their **unconditional** site masses $\mu_E=|E|/n$. For each split $p$ in $(B,\exp(200T^2)]$ outside $\mathcal B$, a site in $E$ is heavy at $p$ if on at least one side its symbol modulo $p$ has probability greater than $\tau=T^{-2.2}$ within $E$. Put $r_p(E)=\Pr_E(\text{heavy at }p)$ and $b_p=\sum_E\mu_E r_p(E)$.
* If some $b_p>T^{-1.2}$, add that prime to $\mathcal B$ at the current depth and recompute.

In each old class counted choose a side whose heavy symbols carry mass $u\ge r_p(E)/2$. The conditional reference assigns their event probability at most $u/(\tau p)$. Thus the conditional relative entropy is at least $u\log(\tau p)-u\gg r_p(E)\log p$ for large $T$ since $p>T^{2.25}$. By the chain rule each addition costs $\gg T^{-1.2}\log p$. Up to and including any first crossing of total added log weight $T^{2.23}$, (4) holds since a single step adds at most $200T^2$. Thus the total log weight added is $O(T^{2.2})$ and there is no crossing.

Some refinement has total entropy increment at most two, including all its additions. Fix its final $\mathcal B$ and use the same prime set at both depths. Increasing the initial information to include the new primes through depth $k$ only reduces the remaining increment. Thus
$$
                    K_{k+1}(\mathcal B)-K_k(\mathcal B)\le2 .               \tag{5}
$$
At the finer depth we have
$$
                  b_p\le T^{-1.2}\quad\text{for every candidate},\qquad
                                   \sum_p b_p\ll T .                       \tag{6}
$$
To see the second assertion, fix $E$ and write $r_p=r_p(E)$, $M=\sum_p r_p$. In the uniform residue model the heavy event has probability at most $2r_p/(\tau p)\le 2T^{-0.05}r_p$ by the two symbol counts. For $h=\lceil T\rceil$ distinct primes the joint probability in $E$ is bounded by $2e^{2T}$ times the product of these bounds. Indeed the product modulus has log size at most $200hT^2=o(L)$ so count in the new box and restrict to $E$. If the number of heavy events is $Z$, summing over ordered distinct tuples gives
$$
                (M-h)_+^h\le \mathbb E_E[Z(Z-1)\cdots(Z-h+1)]
                                    \le 2e^{2T}(2T^{-0.05} M)^h ,
$$
using Jensen on $(Z-h)_+^h$. Hence $M<2h$ for large $T$. Average to obtain (6).

### Coarse symbols, fine classes and actual orders

The **label** of a site is the vector of both observations through depth $k$ (that is, $kJ_p$ digits per side) at primes in $\mathcal B$, forgetting the piece and the full index vector. Write $\mu$ for its original law. As in TH §4 discard fine index classes of density below $\delta/8$ and classes where the conditional likelihood ratio of the fine indices given the coarse indices and piece exceeds a sufficiently large absolute constant. The losses are at most $n/8$ and $n/16$, respectively, by (5) and the bound $1/e$ on the mean negative part of a log likelihood ratio.

Let $T_0$ be the labels retaining at least half their original mass. Then $\mu(T_0)>1/2$. Keep only these labels. All label tests use the original law.

Given a label, the subprobability of retained sites satisfies the following simultaneous estimate. For every choice of one side per prime the next $J_p$ digits at each $p$ on these sides are dominated by an absolute constant times independent uniform digits. Indeed the conditional reference has this property with constant one even fixing the entire coarse index class, by primitivity and CRT. Use the likelihood restriction once and average over such classes given the label.

Delete zero arms and arms with an order $\ge J_p$ on any label side. The unsieved probability of the order deletion is
$$
                      \le |\mathcal B| T^{-2.5}=O(T^{-0.25}).               \tag{7}
$$
This event is determined by the coarse labels. We charge the deletion **after sieving** in §4. Hence all actual label orders on surviving arms are visible at depth $k$, and a change of order at $p$ requires at most $J_p$ extra digits. This is why (5) suffices even at large $k$.

## 4. Tests and an unlabelled range below the tests

Apply the label choices of TH §6 with the final $\mathcal B$ in place of the initial segment there, revealing primes in decreasing order. Fix $\lambda$ small as in AP §2, $0<a<1$ sufficiently small as in AT §6, and $H$ a sufficiently large fixed dyadic threshold. The letter $T$ in AT is replaced here by $\Delta^a$. Use the same scores, cores, variation $R_*$ and near and far conditions. At primes $\le H$ use raw information as there.


Use the largest exceptional dyadic interval $[R,2R)$ of TH §6 if it exists. Thus inside one $R_*$ ball of radius $R^{0.04}$ intersected with $T_0$, at least $R^{0.8}$ primes have exceptions of absolute mass at least $\eta=R^{-0.04}$. As there, exceptions are far histories or a residue and its complement on either side at any depth. We have
$$
                              R^{0.56}\ll T .                              \tag{8}
$$
Indeed apply the entropy chain rule in decreasing order at the coarse index depth. Conditioning also on the piece and preceding indices, then projecting and using convexity, bounds the mean relative entropy of either side given the preceding labels against uniform by the corresponding chain increment. A far history costs $\gg R^{-1/5}$ on at least one side by Pinsker, hence a far exception costs $\gg\eta R^{-1/5}$. A cut with mass at least $\eta$ against at most $1/p$ costs $\gg\eta^2$. Sum using (4).

Set $Y=\max(\Delta^a,\exp(R^{0.19}))$ in the interval case, or $Y=\max(\Delta^a,H)$ in the fixed case where $\eta=1$. By (3) and (8) we have
$$
                        \log Y\le (C_1+1)T
$$
for large $N$ at fixed parameters. Importantly $Y$ may exceed $B$.

Use the small-prime label weights of TH §6 at $p\in\mathcal B$ with $p>Y$. In particular use its constant weight $1-1/p$ when test 1 is ineligible, as allowed by (7). Put
$$
      \Omega_b=\prod_{p\in\mathcal B,\ p>Y}(1-1/p),\qquad
             \mathcal K=\text{product of the label weights}/\Omega_b .
$$
All tested primes of $\mathcal B$ are below $X$ eventually.

We have $\mathcal K\ll\log(2B)$ since the weights are at most one and the added primes have total reciprocal sum $o(1)$, using Mertens' bound for all primes. The sharper mixing estimates of MC (6) hold for this label kernel and its initial products exactly as in TH, since they use conditional laws only.

At the remaining split primes $Y<p\le X$ outside $\mathcal B$ take the free tests $W$ of SS, forbidding first-side agreement. Call their product of independent passing probabilities $\Omega_f$. Thus
$$
             \Omega=\Omega_b\Omega_f
                 =\prod_{Y<p\le X,\ p\ {\rm split}} (1-1/p)
                          \gg_a\sqrt{\log Y/L}                              \tag{9}
$$
by RT's uniform reciprocal sum, since $\log Y\ge a\log\Delta$.

### Classes at the two ends

For each retained target fine class $F$ take its partition in SS §2 using only primes outside $\mathcal B$. In that construction simply maximize over moduli avoiding $\mathcal B$, so (3) there applies off $\mathcal B$ and the exceptional list. Use the same partition for every source class $E$. Retain the subclasses $F'$ and on $E\times F'$ impose $W'$, including the exclusions on the list $J(F')$. All these inputs qualify for SS by (4) and the density trimming. We do not need to partition the sources.

At the unlabelled split primes $p\le Y$ (necessarily $p>B$) also keep only arms for which
$$
     j_{ph}(y-x)<\lceil 2\log Y/\log p\rceil,\qquad
              \sum_{p,h} j_{ph}(y-x)\log p\le C_3\log Y                     \tag{10}
$$
where the sum is over that unlabelled range alone. This costs at most $\Omega_f/8$ on each $E\times F'$ by SS (7) and Markov for sufficiently large $C_3$.

If $Y\le B$ there is no such cost. The constant $C_3$ can be fixed independently of $\lambda,a,H$, since the upper bound on $\log Y/T$ is fixed, and whenever (10) is needed $Y>B\to\infty$.

Give a surviving arm weight $w=\Omega_b\mathcal K$ and all others weight zero. Up to (7), its mean on $E\times F'$ is at most $O(\Omega\mathcal K)$ and at least
$$
             \Omega\mathcal K\left(\frac12-
                               \Pr_E(D_{F'})\right)              \tag{11}
$$
by SS. The **entire** error in this lower bound, summing over the original fine-class and subclass masses, is in units of $\Omega$ at most
$$
                O\big(\log(2B)\,T^{-0.2}\big)=o(\eta^2) .                 \tag{12}
$$
Indeed estimate the probability of an extra agreement for independent sites, using the original masses without renormalizing.

* When the source is light at the prime, fix the target subclass first. The agreement costs at most $2\tau$ for each of at most $5T^2$ primes on its list, by the source probabilities in the fine class.
* When the source is heavy but the target light, drop membership in the target list and sum the target subclasses back into their original fine class, bounding by the whole class. Fix the source, then use the light target probabilities **in the fine class**. The cost is at most $2\tau\sum_p b_p$.
* With both endpoints heavy, again drop the list condition and charge $\sum_p b_p^2$.

Here light means the complement of heavy in §3, separately at each candidate prime. By (6) the three terms sum to $O(T^{-0.2})$. Multiply by the kernel bound and use $\eta^2\gg T^{-1/7}$ from (8). For (7) apply the **upper** bound $O(\Omega\mathcal K)$ on each fine-class and subclass pair since order deletion depends only on coarse labels. This costs $O(\Omega\log(2B)T^{-0.25})$. The diagonal costs at most $1/n$ even without sieving. All error bounds persist with any additional multiplier in $[0,1]$ on label pairs.

Consequently the reserve arguments of TH §6 apply with absolute constant factors. More explicitly the nonerror term in (11) on labels in $T_0$ dominates a fixed multiple of $\Omega\mathcal K\,d\mu^2$, since the target partition loses at most $1/100$ in each fine class. The total error, including (7), is $o(\eta^2\Omega)$, sufficient even after restricting to the rectangles of successes in the interval case. Therefore we can make the following selections.

* In the interval case use the cut or both-far witnesses, the witnessing ball, the far orientation by original label mass, and success fraction at least $a_0=c_0\eta^2$ of TH §6. The sum of weights times success fraction is $\gg\eta^2\Omega n^2$.
* In the fixed case use the reference and orientation of MC §4 and the lists and pruning of AP §2. Weight $\gg\Omega n^2$ remains.


## 5. Keeping the denominator factors in the rotation bound

Group selected arms by pin, length and the two orders at all primes above $X$. The number of groups per pin and length is bounded as in TH by (2). For a comparison $z=x+u(y-x)$ in a group let $q$ be the norm of the reduced denominator ideal of $u$ as in QR. The norm is supported on split primes and each exponent is the absolute change in the first-side order. There are no changes at a tested free prime, since the first order is zero on both arms. Thus
$$
             q=q_b q_f,\quad
    q_b\mid\prod_{p\in\mathcal B}p^{J_p},\quad
    q_f\ \text{supported outside }\mathcal B\text{ through }Y,
                   \qquad q_f\le Y^{C_3}.                                \tag{13}
$$
In fact on each outside prime the expanding side of the first arm has order at least the exact exponent in $q_f$, by nonnegativity of the output order. Sum using (10). For $u^{-1}$ one obtains the reverse statement on the other arm.

For a fixed $u\ne1$, take $x,y$ as inputs, allowing at most the unique physical output. On labelled primes require local integrality of the output and that its label belong to the support of $\mu$. Every such observation on the output is determined by the input fine classes. At an expanding side with change $r>0$, both coefficients $u,1-u$ have order $-r$, so the formula uses just the first $r\le J_p$ digits after the first $kJ_p$. On the other side no extra digits are needed.

On free primes we must retain the congruences $A_{q_f}$ of SS on the expanding sides. For each pair of input fine classes, including the partition of the second input, SS (2) gives a bound $O(\Omega_f/q_f)$ for the fraction meeting them and the free tests with the extra exclusions. This is where both the tending-to-zero exponent $1/T$ of SS (3) and (13) enter. Summing over target subclasses is harmless since the same upper bound holds for each one and the physical output has no multiplicity.


Bound the arm weight at $z$ by one. After summing over fine classes and using §3's conditional digit bound, the weighted count divided by $\Omega n^2$ is at most a constant times
$$
    \frac1{q_f}\int \mathcal K(c_x,c_y)\,1_{\rm required}
                       \,d\mu(c_x)d\mu(c_y)\,d\mathcal H .                \tag{14}
$$
Here $c_x,c_y$ denote labels. As in TH (9) the integral can use independent uniform extra digits on each expanding side of each input, with law $\mathcal H$. One may complete the digits by independent uniform tails, since they are not observed. We include all needed selections on labels and order implications on labels from actual comparisons in the indicator. The factor $1/q_f$ is exactly the integral charge at changes outside the label modulus in AT §5. The reversed integral is obtained on **actual comparisons** by using $x,z$ as inputs and then applying the same estimates, including the extra exclusions attached to $z$ as a target. No relation between the two subclass lists is needed.

## 6. Completing the comparison

Here are the details of the transfer to the prior rotation estimates. We use them after formation of the integral. None requires any estimate on the distribution of free digits of the actual output site.

* With $V=R_*(c_x,c_y)+R_*(c_x,c_z)\le V_0$, the cost for a given rotation in units of $\Omega n^2$ is $O(e^{b V_0}C_4^{\omega(q)}/q)$, $b=1/(1-\lambda^2)$, by AT (7). The suffix bound in MC (7) works with one label fixed. In using this bound **inside** (14), retain the constant $1/q_f$ outside the integral. For largest change in $[U,2U)$ above $Y$ it must be a label change, and all larger label primes are unchanged. Thus for $V\le0.001\log(2U)$ the prefix estimate AP §2 with QR (1) costs $O(U^{-0.006})$ after summing the rotations.

* In the interval case the preceding sum over dyadic $U$ is $o(\eta^2)$ as $H$ increases, since $V\le8R^{0.04}$. For remaining changes through $Y$ use AT §5. If $Y=\Delta^a>\exp(R^{0.19})$, QR (4) gives total nonreal cost $O(e^{16R^{0.04}}\Delta^{-1/16}(\log(2Y))^{O(1)})=o(\eta^2)$. Otherwise the tail $\log q>R^{0.36}$ costs $o(\eta^2)$ by QR (1) as in TS §7. For cuts join arms sharing a fraction at least $a_0^2/2$ of the witnesses. Each shared success forces divisibility of $qN_{K/\mathbb Q}(1-u)\le4q$, impossible at $\gg R^{0.64}$ primes for the remaining denominators. For far successes join all distinct arms. Use the endpoint with smaller label mass as the first target, at cost at most two by reversal. The far orientation bounds the pin mass by each endpoint mass, giving the symmetric bound in TS §6. The determinant estimate of MC §5 at $\gg R^{0.72}$ successes apart from $O(1+\log q)$ singular or changed primes gives $O(q^{O(1)})\exp(-cR^{0.52})$ per rotation, summing to $o(\eta^2)$. As in AT, in the large-discriminant alternative join the nonreal pairs. Independently retain arms with probability $w$ and delete one per surviving joined pair within groups. The sum of success fractions is bounded per group as in TH §7, and its expectation is still $\gg\eta^2\Omega n^2$. This gives (1) by (9) and $\eta^2\sqrt{\log Y}\ge R^{0.015}$.

* In the fixed case, for largest change through $\max(H,\Delta)$ and $V\le0.001\log\Delta$ the nonreal total is bounded by AT §6 using QR (4). For all untreated pairs the pair total $D_*$ of AT §6 satisfies $D_*\gg\lambda V\gg\lambda\log\Delta$, and $D_*\gg\lambda\log(2U)$ when the largest change is above $Y$. Use AP §§3–7 and AT §6 with (14). All label changes are covered by the AP estimates. In fact at a first power, writing $l$ for the smaller order on the expanding side, the agreeing residue at depth $l+1$ and the disagreement of the other arm are visible by (7), even at an untested label prime. This gives the rare agreement or second list used in AP §5. For **free** changes use AT §6 with every such changed prime marked. The total log weight of the marked primes in a comparison is at most $C_3\log Y$ by (13) and it vanishes unless $Y=\Delta^a>B$. As a fraction of $D_*$ the missing log weight in AT §6 is therefore $O(C_3 a/\lambda)$, tending to zero on choosing $C_3 a\le\lambda^2$. Higher powers are already eligible in AP §3, and all the factors at these free changes are present in (14). The truncated branch uses no extra test implications. The singular divisibility, prescription counts in QR §3 and limiting arguments of AP are unchanged. Thus for some fixed parameters the slow comparisons have bounded clique number, the decaying bins have bounded total and the nonedge estimate of TL §7 gives
$$
                   \sum_g\left(\sum_{(x,y)\in g}w(x,y)\right)^2
                                                   \ll\Omega n^2 .
$$
  Here $g$ runs over the groups. Diagonal and real comparisons cost at most twice the total arm weight. With §4's reserve the estimate gives (1) by Cauchy–Schwarz.


All choices in (4)–(6) precede the label tests. Constants of SS for (10) are fixed using (3). In the rotation estimates choose $\lambda$ small, $a$ sufficiently small for the marked weight, then $H$ sufficiently large. Bounds for (14) may use the fixed exponent $C_3(C_1+1)$ in SS (2). These are outside the local exponential estimates. None grows with the size of the set.

## 7. Consequences and limits

One may replace the log inverse density bound $T$ by $A T$ for any fixed $A$, allowing dependence on $A$. Indeed run SS and the proof above with the parameter $(A+1)T$ in place of $T$ and $B$ set to its power $2.25$. All estimates have power room and the additive constants in $\log(1/\delta)$ are absorbed. Thus (1) passes to any fixed positive fraction of the sites. For each fixed $0<\epsilon<1$ all but $\epsilon n$ pins see $\gg_\epsilon n/\sqrt{\log(2n)}$ distances in the single rectangle setting, by applying (1) to the set of putative bad pins. The corresponding statement with the allowed constants holds in the many-piece version as well.

The [checks](check_long_lifts.py) and [output](long-lifts-results.txt) exercise additive increments, class refinements, and the digits needed at an expanding prime, complementing the [sieve diagnostic](check_spread_sieve.py). The finite checks do not establish the estimates for growing parameters or verify the internal proof inputs.

The common split minima in §1 and the origin requirement make every observation primitive on its piece with no negative displacement orders. They are substantial restrictions for unions or periodic patterns. Can the new sieve be used when an unlabelled prime divides an individual denominator? Another limitation is that the product of the label moduli over the successive digit blocks still has log size bounded here only by $O(T^{3.25})$. The proof leaves arbitrary polynomially sparse squares and unrestricted [Erdős 604](https://www.erdosproblems.com/604) open.
