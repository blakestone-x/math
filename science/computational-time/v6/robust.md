# How long must a noisy quantum path wait?

**Candidate result.** A stationary qubit error source with only four memory states can require a number of sequential calls proportional to the **square** of its correlation length. A different source, whose distant sets are exactly independent, can require nearly every round. Both conclusions depend on the shape of the joint error distribution. An arbitrarily small fixed amount of independent depolarization on every wire gives a length-independent upper bound in either example. The crossover as that extra noise vanishes can be calculated up to constant factors.

## 1. The model and the two scales

Consider $n\ge2$ laboratories on a directed path. The error on each wire is a unitary drawn from a Weyl basis on a $d$-dimensional system, with label in $G=\mathbb Z_d^2$ of size $g=d^2$, $d\ge2$. The labels have a known joint distribution independent of the labs. Only the noisy wires are delivered. The hidden labels and the noise source are inaccessible. Labs may share entangled inputs and keep arbitrary private records. Write $E_r$ for the smallest worst-case final joint trace distance achievable in $r$ sequential batches, and $R_n(\epsilon)$ for the fewest batches with $E_r\le\epsilon$. Each lab is invoked exactly once. No cost is assigned to external memory and computation between batches. All asymptotic constants below may depend on $d$ and on the fixed tolerance $0\le\epsilon<1$.

We use the proposed reduction in [duality.md](../v5/duality.md), including the specified model of coherent scheduling. In its finite game, wire $i$ joins labs $i,i+1$, called in batches $s_i,s_{i+1}$. At each step choose the next batch and freely assign the newly completed forward wires from strictly earlier senders. Then assign fresh independent uniform labels on the newly completed **cuts**, where $s_i\ge s_{i+1}$. Later choices can depend on all prior outcomes. The minimum total variation distance to a law produced this way equals $E_r$. The lower bounds below use its dense-coding test, and the upper bounds use ordinary randomized schedules with quantum memory.

In both experiments a second noise source may independently replace each wire label with a fresh uniform label with probability $p\in[0,1]$. This is exactly composition with $(1-p)\operatorname{id}+p\mathcal D$ on that wire, where $\mathcal D$ completely depolarizes. Take $1/0=\infty$.

**Theorem 1.** Start with a uniform label. At each subsequent wire copy the previous label with probability $1-q$ or choose a fresh uniform one with probability $q$, with independent refresh decisions. After the additional noise,
$$
   R_n(\epsilon)=\Theta_{d,\epsilon}\!\left(\min\{n,(q^2+p)^{-1}\}\right).       \tag{1}
$$
The scale holds uniformly in $p,q\in[0,1]$. The upper construction is exact. Every single wire is completely depolarizing. At $p=0$ the correlation of a centered real label observable of positive variance at separation $j$ equals $(1-q)^j$. For $q\downarrow0$ the exponential correlation length $\xi=-1/\log(1-q)$ is asymptotic to $1/q$. The depth is of order $\xi^2$ when the path is long compared to $\xi^2$. In particular, choosing $q=n^{-1/2}$ gives depth of order $n$ while the correlation length is of order $\sqrt n$.

**Theorem 2.** For every $k$ use the stationary qubit source with finite lag $D=12k$ in [memory.md](memory.md). Its label at $i$ consists of a fresh fair bit $X_i$ and a specified parity of earlier bits $X_{i-a}$ with $1\le a\le D$ and the last tap included. Any $k$ distinct wires have independent uniform labels. Sets farther apart than $D$ are independent. Both properties survive the extra noise. Along sequences with $k=o(\min\{n,1/p\})$,
$$
           R_n(\epsilon)=\Theta_{\epsilon}(\min\{n,1/p\}).           \tag{2}
$$
This also holds for each fixed filter with constants allowed to depend on it, over all $p$ and $n$. In particular, as $np\to0$ and $k=o(n)$, at any fixed $\epsilon<1/2$ the necessary batch count is $n-o(n)$. The independently uniform comparison has exactly one batch even after the extra noise. The inspected-wire condition concerns marginal experiments with all other wires removed or replaced, as in memory.md.

## 2. Why the Markov lower bound is quadratic

In every consecutive group of $4r+1$ labs, some central wire $j$ has a sender called at a batch no earlier than every lab within distance two of that sender:
$$
                   s_j\ge\max(s_{j-2},s_{j-1},s_{j+1},s_{j+2}).
$$
Start at the group's middle lab. Whenever a strictly higher batch index occurs within distance two, move there. There are at most $r-1$ moves, each of length at most two. The final lab remains at least two sites from the ends. This argument uses only realized batch numbers.

At such a sender, wire $j$ is a cut. Both neighboring labels on wires $j-1,j+1$ are already assigned or completed in its batch. To avoid conditioning on a future adaptive schedule, select the **first batch** in this group containing an eligible sender, using the least eligible index as a tie rule. Eligibility is known immediately upon choosing the batch, since all four neighbors must belong to the called set or current batch. Expose all free choices and the other uniform draws before revealing the cut at $j$. Conditional on this information the chance that $Z_j$ equals either neighbor is at most $2/g$. The same construction in disjoint groups uses disjoint sets of draws. If several choices occur in one batch the relevant draws are conditionally independent. Multiplying conditional success bounds as the senders appear shows that the probability that **no group contains an isolated label** is at most $(2/g)^b$ in $b$ groups. An isolated label means a label that differs from both neighbors, at an internal wire of the group.

Under the original Markov law either of the two necessary changes occurs with conditional probability $(1-1/g)q$ given the preceding labels. Thus a particular interior label is isolated with probability $[(1-1/g)q]^2$. The second noise source changes this event only if a replacement occurs among the three relevant wires. Taking a union bound inside the groups gives the finite certificate
$$
 E_r\ge 1-b(4r-2)\big[(1-1/g)^2q^2+3p\big]-(2/g)^b,
 \qquad b(4r+1)\le n.                                        \tag{3}
$$
Here each group has $4r$ internal wires and $4r-2$ interior labels. Choose an integer $b$ with $(2/g)^b< (1-\epsilon)/2$. If the groups do not fit, $r>n/(5b)$, since $4r+1\le5r$. Otherwise (3) forces $r\ge(1-\epsilon)/(24b(q^2+p))$. This proves the lower bound even for positive error near one.

The same argument applies to a source that follows a fixed permutation of the preceding symbol except with conditional probability at most $Cq$. At the chosen cut the two predictions become the permutation of the preceding symbol and the inverse permutation of the next symbol. A violation of both requires two successive departures. Replace $(1-1/g)^2$ by $C^2$ in (3). No independence of distinct groups in the target is required.

## 3. Removing an independent layer of noise exactly

The upper bound uses an elementary factorization. Denote uniform replacement on labels by the stochastic matrix $U$, whose entries are $1/g$. Let $B_h=(1-h)I+hU$. For **any** Markov label law $P$ with initial probabilities and all transition entries at least $q/g$, $0<q\le1$, possibly with different transition matrices at different steps, put
$$
                         h=q^2/(8g).
$$
There is a probability distribution $Q$ on whole paths such that
$$
                        P=Q B_h^{\otimes(n-1)}.                 \tag{4}
$$
Independence in (4) holds between the entire initial string and the new replacement operations. The distribution $Q$ need not be a product or a Markov law.

**Proof.** Form $Q=P(B_h^{-1})^{\otimes(n-1)}$ in row-vector convention. Since $U^2=U$, the inverse is $(I-hU)/(1-h)$. Its row sums are one, yet it has negative entries, so positivity needs proof. Fix a requested string. Compute its entry by the usual left-to-right matrix product, dropping a common positive factor $(1-h)^{-1}$ per site. If the normalized incoming vector is $v$ and the requested symbol is $z$, multiply its entries by $\mathbf1_{x=z}-h/g$. This gives mass $v_z-h/g$. Propagation by the transition $T$ to the next wire and renormalization yields
$$
                v'=T_{z,\cdot}+\frac{h}{gv_z-h}(T_{z,\cdot}-vT).
$$
Inductively $v$ is a probability vector with minimum entry at least $q/(2g)$. Initially this is assumed with room to spare. The mass is positive. The subtractive error in any entry is at most
$$
                 h/(q/2-h)\le q/(2g),
$$
using $h\le q/4$. Hence $v'$ has the same lower bound and sums to one. The final multiplication has positive mass as well. This proves (4).

In Theorem 1, after the additional noise the total independent replacement rate is $a=h+p-hp\ge (p+q^2)/(16g)$. For $q=0$ simply use $a=p$. Draw a string from $Q$ and simulate independent depolarization with strength $a$ on every wire. Translate each label obtained in the game by its preselected symbol. This preserves every required uniform draw, and the policy can subtract the translation internally. Equivalently absorb the known Weyl operators into the receivers' operations. The exact upper bound $O_d(\min\{n,1/a\})$ in [weaknoise.md](../v5/weaknoise.md) gives (1). Section 5 below gives a separate game formulation of that upper bound. When $p=q=0$ use the direct schedule. More generally (4) supplies a universal $O_d(1/q^2)$ exact bound for strictly positive Markov laws satisfying its hypotheses. Theorem 1 shows the exponent cannot improve uniformly.

## 4. Perturbing the finite-lag example

For the lower bound in (2), take any $t\le n$ consecutive labs. In the absence of replacement their $t-1$ internal labels satisfy the local parity identities whenever all arguments are present. Call the event of satisfying these internal identities $F_t$. The support test of memory.md gives
$$
        \Pr_{\rm sim}(F_t)\le 2^{1-\lceil t/(r+2D-1)\rceil}.
$$
The test applies to any such interval because the schedules restricted to it still have at most $r$ batches. Other game variables may randomize the choices but provide no advance information about its fresh draws. The target probability is at least $(1-p)^{t-1}$ because no replacement among its internal wires suffices. Thus
$$
             E_r\ge(1-p)^{t-1}-2^{1-\lceil t/(r+2D-1)\rceil}.       \tag{5}
$$
Choose $t=\lfloor (1-\epsilon)\min\{n,1/p\}/4\rfloor$ in the diverging regime. By Bernoulli's inequality the first term is at least $1-(1-\epsilon)/4$. Choose an integer $J$ with $2^{1-J}<(1-\epsilon)/2$. If $E_r\le\epsilon$, (5) forces $r+2D-1\ge t/J$. This gives the lower bound when $D=o(\min\{n,1/p\})$. For fixed $D$, when the minimum is bounded by a constant depending on $D$ and $\epsilon$ use $r\ge1$. For $np\to0$ and $\epsilon<1/2$, set $t=n$ directly to obtain $r\ge n-2D+1$ eventually. The matching order upper bound follows by preselecting the original string and independently simulating the $p$-noise.

**Exact finite consequence for two inspected wires.** For the two-bit source of Section 2 of memory.md, use $r+2$ in place of $r+2D-1$ in (5). For $n\ge4$ and $(1-p)^{n-1}>1/2+\epsilon$, any $r<n-2$ incurs error above $\epsilon$. Indeed set $t=n$ in (5). The pairwise uniform marginals give an exact upper bound of $n-2$ by calling the first three labs together and sampling the conditional suffix. In particular if $np\to0$ and $\epsilon<1/2$, the optimum remains exactly $n-2$ eventually.

## 5. An exact construction in the label game

For clarity, the following is a classical-probability version of the run construction in weaknoise.md. It avoids an additional assumption about the cost of realizing a quantum dilation. The conversion to a physical simulator still uses the Bell construction of duality.md.

Fix $0<a<1$ and let $J=(1-a)\delta_0+aU$ denote the target one-wire distribution, using $U$ now for a uniform probability vector. Set $F=(1-a)\delta_0$, $\rho=(1-a)/(1-a+a/g)$, and fix $\theta=1/8$. Take $s,u$ positive integers such that $\rho^s\le\theta/(1+\theta)$ and $(1-a)^u\le1/2$. Both can be $O_g(1/a)$ since $1-\rho\ge a/g$. Write tensor powers as superscripts. On a block of $s+u$ wires define
$$
 T=F^s,\qquad C=J^s-T,\qquad A=J^u,\qquad B'=(A-F^u)/(1-(1-a)^u).
$$
The subprobability vector $C$ and probability vector $B'$ are mixtures of product patterns each containing a uniform wire, by expanding the powers. In particular $C$ is strictly positive. Use two sorts of baseline components and signed corrections.
 
- For every pattern $C_z$ of $C$ with its weight included, set $B_z=C_z\otimes A$ and $L_z=C_z(T/C)\otimes(A-B')$, with pointwise multiplication and division.
- For each product pattern of $T\otimes B'$ take that weighted pattern as $B_z$ and $L_z=0$.

Every $B_z$ has a uniform wire. Their masses $w_z$ sum to one. Since $B'\le2A$ and $T/C\le\rho^s/(1-\rho^s)$, one has $|L_z|\le\theta B_z$. Also $\sum_z (B_z+L_z)=J^{s+u}$ and summation over the final $u$ wires kills each correction.

On the line of complete blocks choose a random subset whose maximal selected runs have the following property. Any specified collection of whole runs separated by at least one block occurs with probability $\theta$ to the power of their combined length, possibly with other runs present. To see existence, prescribe these inclusion probabilities for compatible collections and zero for incompatible ones. Inclusion-exclusion gives the probability of each exact collection as its inclusion probability times a product over free gaps, after deleting adjacent positions. The gap factor for $j$ blocks is $Z_j=\sum_S(-1)^{\#\mathrm{runs}(S)}\theta^{|S|}$ over their subsets. Splitting by final bit gives $Z_0=1$, $Z_1=1-\theta$, $Z_j=(1+\theta)Z_{j-1}-2\theta Z_{j-2}$. Every ratio is at least $3/4$ by induction at $\theta=1/8$. Thus the inversion is nonnegative and normalized.

Independently choose all $z$ with their weights. Use $B_z/w_z$ on each unselected block. On a selected run of $l$ blocks sample from
$$
            \frac{\bigotimes_i B_{z_i}+\theta^{-l}\bigotimes_i L_{z_i}}{\prod_i w_{z_i}}.
$$
This law is nonnegative and normalized. Averaging over runs and patterns produces the desired product. For any given set of correction factors in the expansion, its maximal runs must be whole selected runs. Their probability exactly cancels the multiplier.

To implement a run with nonzero correction, reserve its final $u$ wires, whose joint law can be sampled conditionally once the preceding labels are known. Before them the marginal is the product baseline, and each affected block has a uniform head wire. For runs with zero correction or unselected blocks simply use the product baseline. Remove all precedence edges at uniform baseline wires outside reserved tails, and require strictly increasing calls on all other wires. For each reserved tail require every preceding sender in that run to precede its first sender. These added constraints point forward. By the time the first tail sender has been called every pre-tail label is known, so all tail choices can be free. At removed edges a forward assignment can choose a uniform label voluntarily and a cut obtains one by the game rule. Thus the policy is admissible.

Every full block has a removed ordinary edge. Count any restored precedence as added. No directed path can use two added edges. Within one run they lead to the same vertex, and separate runs have an intervening unselected block with a missing edge. Hence ordinary stretches in complete blocks have at most $2(s+u)-2$ edges. Layering by longest path and appending any final incomplete block costs at most $5(s+u)$ batches, proving the exact order bound. For $a=1$ one batch suffices.

## 6. Checks and scope

The accompanying [robust_check.py](robust_check.py) checks the peak length by exhaustive dynamic programming, small Markov factorizations with rational arithmetic, and the signed block construction. The proofs require the stated hidden-label model. A flagged replacement revealed to a lab would be a different channel. Timing the implementation itself would be a different resource. In particular a conclusion about sequential queries here gives no physical law of time.

Correlated Pauli channels with a copy-or-refresh memory are well established. See C. Macchiavello and G. M. Palma, [Entanglement enhanced information transmission over a quantum channel with correlated noise](https://arxiv.org/abs/quant-ph/0107052), and A. Fahmi, [Entanglement-assisted Enhanced Information Transmission Over a Quantum Channel with Correlated Noise](https://arxiv.org/abs/quant-ph/0605024). For general memory models see D. Kretschmann and R. F. Werner, [Quantum Channels with Memory](https://arxiv.org/abs/quant-ph/0502106). Those comparisons concern channel models and communication capacities. The proposed contribution for review here is a worst-case intervention-depth law in a specified call model, including the quadratic dependence on refresh time. No priority claim is made.
