# When one fewer batch suffices for correlated quantum errors

**Candidate theorem.** Take a path of $n\ge2$ laboratories in the open-record model of quantum.md. Each of the $m=n-1$ wires carries a Weyl unitary on its own $d_j$-dimensional port. The labels $z_j$ lie in $G_j=\mathbb Z_{d_j}^2$, with $g_j=d_j^2$. The string $z$ has a known arbitrary joint law $P$, independent of all lab operations and hidden from the laboratories. Here we characterize the best attainable approximation in $n-1$ batches by a convex hull of distributions on label strings. The independent depolarizing formula of oneround.md is a special case. A final example gives an exact answer for every batch count.

## 1. The first cut determines the feasible distributions

Number sites consecutively, and label the wires by sender. Write $E_r(P)$ for the optimum worst-case private-record trace distance using at most $r$ batches. The game equivalence in duality.md gives
$$
              E_r(P)=\min_{Q\in\mathcal C_r}\frac12\sum_z |P(z)-Q(z)| .          \tag{1}
$$
For clarity, here is the equivalent game directly on completed wire labels. At each move, let $S$ be the previously called set and choose a batch $A$ of unused vertices. Keep the labels already assigned inside $S$. Set arbitrary free labels on wires going from $S$ to $A$. Only then draw fresh independent uniform labels on wires from $A$ into $S\cup A$. These are precisely the newly completed cuts. Later actions can depend on the earlier observations. The set $\mathcal C_r$ consists of terminal laws obtained by randomized policies finishing within $r$ moves.

To connect the two descriptions, the dense-coding test uses independent uniform masks $x_j$ on outgoing wires and Bell outcomes $y_j$ on incoming wires, with inferred error label $z_j=y_j-x_j$. The batch lemma in quantum.md reduces its joint law under a coherent simulator to a classical predictor choosing all current $y$ before observing the current $x$. On $S\to A$ the old mask is known, so the inferred label is free. On $A\to S\cup A$ the guess is committed before a fresh independent mask, so the inferred label is uniform. Averaging the predictor's conditional action probabilities over extra private history, conditional on the completed labels, called set and layer, preserves this transition law. In the opposite direction, apply free Weyls directly to retained payloads. On each cut supply half a fresh maximally entangled pair to its receiver, then Bell-measure the sender return against the other half when available. In a fixed complete branch these contractions insert the resulting Weyls with amplitude factors $1/d_j$. The remaining circuit on the path is normalized, so branch probabilities equal the product of $1/g_j$ over the cuts, even with adaptive schedules and entangled interventions. This implements the game. Total variation is attained by testing the inferred labels and is an upper bound by convexity on the simulated mixtures.
 
Define a distribution by choosing an index $j\in\{1,\ldots,m\}$ and a prefix $z_1,\ldots,z_{j-1}$, drawing $z_j$ uniformly in $G_j$, then drawing any suffix conditionally on the prefix, index and $z_j$. All initial choices may be randomized.

**Theorem 1.** The collection of these laws is exactly $\mathcal C_{n-1}$.

**Proof.** In the game let $s_i$ denote the batch of lab $i$. There must be a first index $j$ along the path with $s_j\ge s_{j+1}$. The key is to avoid conditioning on an eventual schedule. At the commitment to the batch containing lab $j$, the event that $j$ is this first index is already determined. It is the condition that labs $1,\ldots,j-1$ have been called in strictly increasing batches before this one and that $j+1$ has been called already or belongs to the current batch. All preceding labels are free and determined by this commitment, including $z_{j-1}$ when $j>1$. At this point $z_j$ is a fresh uniform draw. Summing over the disjoint eligible prefixes and commitment times preserves this conditional uniformity. Later labels may have arbitrary dependence. This proof applies to the classical predictor obtained from coherent schedules above. It makes no claim that a coherent schedule has a unique history.

Conversely choose the index and prefix in advance, invoke labs $1,\ldots,j-1$ sequentially, then $j$ and $j+1$ together. The final prefix edge is supplied as part of this simultaneous batch. The game gives a uniform label on wire $j$. Choose the suffix according to the desired conditional law, then call the remaining labs sequentially. This takes $n-1$ batches, proving the claim. $\square$

## 2. Exact feasibility and the error recursion

Use the prefix tree of the labels. Write $P(v)$ for the total probability of leaves extending prefix $v$. A node at depth $j-1$ has $g_j$ children $vz$. Define the deficit at each leaf as $D(v)=P(v)$. At internal nodes set
$$
    D(v)=\sum_{z\in G_j}\left(D(vz)-\min_{w\in G_j}P(vw)\right)_+ .         \tag{2}
$$
Then exact simulation in $n-1$ batches is possible if and only if $D(\varnothing)=0$.

To prove (2), consider the maximum submass dominated pointwise by the descendant leaf masses of $P$ that can be generated with the uniform draw still required at or below $v$. This equals $P(v)-D(v)$ by induction. At a leaf the mass must be zero. Drawing uniformly at $v$ consumes an equal amount $u$ in each child with $0\le u\le\min_w P(vw)$. The remainder within each child contributes at most $\min\{P(vz)-u,P(vz)-D(vz)\}$. Both contributions are attainable together. First take that feasible remaining mass in the child, scaling an optimizer down if necessary. Then allocate $u$ anywhere in its unused leaf capacity, since a draw at the parent allows an arbitrary conditional suffix. The total contribution of the child including $u$ is nondecreasing in $u$, hence choosing the largest $u$ proves the recursion. The deficit tests exact feasibility. It need not equal the minimum approximation error.

For independent label laws $p_j$ this recursion uses a single scalar per wire. Put $d_{m+1}'=1$ and recurse backwards by
$$
              d'_j=\sum_{z\in G_j}\left(p_j(z)d'_{j+1}-\min_w p_j(w)\right)_+.
$$
Indeed $D(v)=P(v)d'_j$ at depth $j-1$, including zero-mass prefixes. The primes distinguish these scalars from the wire dimensions.

For the full approximation error, fix a number $t\in[0,1]$ and a bound $b\in[0,1]$ on leaf test values. Define $U_v(b,t)=P(v)b$ at leaves and otherwise
$$
 U_v(b,t)=\max_{\substack{0\le b_z\le b\\\sum_z b_z\le g_j t}}
              \sum_{z\in G_j} U_{vz}(b_z,t).
$$
Then
$$
         E_{n-1}(P)=\max_{0\le t\le1}\bigl(U_{\varnothing}(1,t)-t\bigr).         \tag{3}
$$
Indeed the best simulated expectation for a fixed test $f$ is the largest, over internal nodes, of the mean of the child subtree maxima of $f$. The simulator picks the node, draws the next label uniformly and optimizes the suffix. Bounding this mean by $t$ at every node is exactly the condition in the recursion for allocating test bounds. Finite minimax duality applied to (1) gives the maximum of the ideal expectation minus the best simulated expectation over all tests with values in $[0,1]$. This proves (3).

## 3. Checks and examples

**Independent depolarization.** For common $g=d^2$, identity probabilities $H_j$ and equal other probabilities $(1-H_j)/(g-1)$, with $H_j\ge1/g$, only the identity term in the independent deficit recursion can be positive. Starting from the leaf value yields
$$
                D(\varnothing)=\frac{(\prod_j H_j-1/g)_+}{1-1/g}.
$$
The exact minimum error is $(\prod_j H_j-1/g)_+$ by the sharper explicit construction in [oneround.md](oneround.md). This illustrates the distinction between deficit and distance.

**Different wire dimensions.** Suppose labels on each wire are independently uniform on a nonempty subset $S_j\subseteq G_j$. The error of saving one batch is exactly
$$
                     1-\max_j |S_j|/g_j .
$$
The test that all labels belong to the designated subsets gives the lower bound by Theorem 1. Replacing the best single coordinate by a uniform label on the full alphabet attains it. For a qubit and a qutrit wire with subset sizes two and six, the error is $1/3$.

## 4. Identical small experiments can hide almost every round

Suppose the wires have common dimension $d$, write $g=d^2$, and fix $1\le k\le m=n-1$. Choose uniformly from a set of $g^k$ label strings such that specifying the labels on **any** $k$ wires determines a unique string in that set. Equivalently every projection to $k$ coordinates is bijective. Then
$$
                   E_r(P)=1-g^{1-\lceil (n-k)/r\rceil}
                    \qquad (1\le r\le n).                          \tag{4}
$$
In particular exact simulation needs $n-k$ batches. Every experiment restricted to at most $k$ chosen wires, discarding and replacing the other wires independently, sees the same law as fully independent, completely depolarizing channels. The independent network takes one batch. This conclusion concerns the stated wire restrictions, without access to the hidden draw.

**Construction.** When $g$ is a prime power and $m\le g$, identify the label alphabet by any bijection with the field of $g$ elements. Choose $m$ distinct field points and evaluate at them a polynomial of degree less than $k$ with $k$ independent uniform coefficients. Two such polynomials agreeing at $k$ points coincide since a nonzero polynomial of degree less than $k$ cannot have that many roots. Counting gives the required bijections. The field is used only to specify a finite probability table. For $k=1$ the construction simply repeats a single uniform Weyl label on every wire and works at any dimension and length.

**Proof.** Test whether the string belongs to the chosen set. In each game batch order completed labels with the free assignments first, breaking ties by a fixed rule. After the first $k$ labels, the unique possible valid string is determined. Each subsequent cut must match its prescribed value. If $C$ counts these subsequent cuts, multiplying a running weight by $g$ on each passed comparison and zeroing it on failure gives
$$
       \mathbb E_{\rm sim}[\mathbf 1_{\rm valid}\,g^C]\le1.
$$
This follows by conditional expectation at each uniform reveal. The first $k$ positions may be selected adaptively. Validity of the bound does not require conditioning on the final schedule.

Split the vertices at cuts into stretches of strictly increasing batch indices. A stretch ending in a cut among the first $k$ labels contributes every internal forward edge and that cut to the first $k$ labels. Indeed its forward edges were completed by the sender batch of the cut, with free assignments preceding the uniform draws. These contributions are disjoint and their total size is the number of vertices in all such stretches, hence at most $k$. The other $C+1$ stretches have lengths at most $r$. Thus $n\le k+(C+1)r$, proving the lower bound in (4).

For the upper bound call sites $1,\ldots,k$ in batch one and give each site $i\ge k+1$ batch $1+((i-k-1)\bmod r)$. The first $k$ wires are cuts in batch one. Their independent labels specify a uniform valid string. Copy that string at every later free choice. There are $\lceil(n-k)/r\rceil-1$ remaining cuts, each giving a required match with probability $1/g$. If $r=1$ read the first $k$ labels first among the simultaneous independent draws. The probability of validity is exactly $g^{1-\lceil(n-k)/r\rceil}$, with a uniform valid string conditional on success. The total variation distance in (1) is therefore exactly (4). $\square$

**Scope.** The reduction uses a hidden classical mixture of Weyl products and distinct ports for each wire. General correlated quantum channels may lack this form. The argument does not establish equality between coherent and classical schedules for every possible physical task. The Bell identities and related causal correlation precedents are given in quantum.md and oneround.md.

## 5. Fixed qubits and every sublinear set of inspected wires

The growing alphabet in the interpolation example can be avoided if we seek an asymptotic lower bound. For **any** sequence $1\le k=k(n)=o(n)$ there are hidden classical mixtures of Pauli errors on qubit paths with these two properties.

- On every set of at most $k$ wires the labels are independent uniform, exactly as for independent completely depolarizing channels.
- At every fixed global error $\epsilon<3/4$, at least $n-o(n)$ batches are required. The independent comparison needs one.

The first property is simultaneous over the choices of wires. It concerns the marginal with other wires removed or replaced, not an experiment that leaves additional wires available to convey information. The second property uses joint access to the final records.

**Proof.** Write $g=4$, $m=n-1$. Choose
$$
 \begin{split}
 L&=\lceil k+k\log_g(\mathrm e n/k)+3\log_g n\rceil,\\
 W&=L+\lceil 2L\log_g(\mathrm e n/(2L))+3\log_g n\rceil .
 \end{split}
$$
Both are $o(n)$ by $x\log(1/x)\to0$ at zero. All following bounds concern sufficiently large $n$. Pick $m$ independent uniform column vectors in an $L$-dimensional space over the four-element field. We require every $k$ columns to be independent, and every union of at most $L$ intervals of consecutive wire indices of total size at least $W$ to span the space.

A particular $k$-set fails independence with probability at most $g^{k-L}$ by a union bound on nonzero linear combinations. There are at most $(\mathrm e n/k)^k$ choices. A specified union of size at least $W$ fails to span with probability at most $g^{L-W}$ by testing nonzero linear forms. The unions are encoded by at most $2L$ boundaries among $n$ possible gaps, so their number is at most
$$
 \sum_{i=0}^{2L}\binom ni\le(\mathrm e n/(2L))^{2L}.
$$
The inequality follows by weighting the binomial sum by $(2L/n)^i$. Both failure probabilities after summing are at most $n^{-3}$. Fix successful columns and pair them with a single uniform vector by the field dot product, translating each field value into one of the four Pauli labels. The first condition gives the required joint marginals.

In reveal order as in Section 4 mark a cut when its column increases the rank of all previously assigned columns. There are at most $L$ marked cuts. Each unmarked cut is forced to one value on any still-valid history. If there are $C$ unmarked cuts, the same conditional expectation bound gives $\mathbb E[\mathbf1_{\rm valid}g^C]\le1$.

Take the stretches ending in marked cuts, each represented by its internal forward edges and its closing cut. These are at most $L$ disjoint intervals of wires. Delete the last marked cut in reveal order from their union. Every remaining edge in the union was already assigned before this last marked cut, including the internal edges of its own stretch. The rank was still below $L$, so their total number is less than $W$. Restoring the one removed wire shows these stretches have at most $W$ vertices altogether. If there are no marked cuts this bound is automatic. The other $C+1$ stretches have at most $r$ vertices each. Hence
$$
 n\le W+(C+1)r,\qquad
 E_r(P)\ge1-4^{1-\lceil(n-W)/r\rceil}.
$$
In particular $r<n-W$ forces error at least $3/4$. If $r=o(n)$ the error tends to one. The construction is existential and uses long-range correlations imposed at preparation. It makes no assertion about the prevalence of such noise in a physical device.
