# One batch versus nearly all batches with two bits of memory

**Candidate proof, 20 December 2026.** We solve [Stone VII](../v5/CONJECTURES.md) in the one-call laboratory model, conditional on the [finite game theorem](game.md). For $n\ge3$ qubit laboratories in a line, the maximum exact batch cost over hidden Pauli distributions with independent uniform two-wire marginals is **$n-2$**. The same maximum holds for each global trace-distance tolerance below $1/2$. A stationary source storing only two previous fair bits attains it. Its outputs more than two time steps apart depend on disjoint underlying randomness. A separate construction covers any sublinear marginal budget with memory linear in that budget.

The point of the comparison is precise. Any selected pair of wires, when all others are discarded or replaced independently, has exactly the same channel law as two independent completely depolarizing links. Keeping unexamined wires live can reveal more information. The full joint intervention criterion and the number of lab-call batches are essential. Physical clock time and the cost of generating the noise are outside this theorem.

## 1. Exact error from a rank calculation

Consider a finite acyclic network with an arbitrary hidden *uniform affine* Pauli law. Each qubit wire has a two-bit label, and the vector of all labels is an affine function of independent fair bits over $\mathbb F_2$. Its law is uniform on its affine support. Fix a deterministic schedule of at most $r$ batches. A wire is a cut if its sender is called at or after its receiver. Reveal each label when both endpoints have been called, with free assignments before cut draws within a batch. Break ties in a fixed order. For a set $S$ of revealed wires let $\rho(S)$ be the rank of their linear parts, counting both rows per wire. A cut $e$ whose predecessors in reveal order are $S$ incurs the integer charge
$$
               2-\rho(S\cup\{e\})+\rho(S).
$$
Free labels incur no charge. Let $D_r$ be the smallest sum of charges among deterministic schedules. The sum within one class of tied cuts telescopes, so tie-breaking inside that class is immaterial.

**Proposition.** The optimal global simulation error, including the coherent schedules specified in [quantum.md](../v5/quantum.md), is
$$
                       E_r=1-2^{-D_r}.
$$

**Proof.** By the finite game theorem, it suffices to optimize total variation distance to the ideal law. A partial assignment is called valid if it extends to a point in the support. If valid, the next label has exactly $2^g$ admissible values, where $g$ is its rank gain. Under the target distribution, these values are equally probable. Both facts follow by restricting the latent uniform vector to a coset of the kernel of previously revealed rows.

Even with adaptive scheduling, each cut draw is independently uniform on all four labels given the entire past and the committed action. The current charge is determined before the draw. Starting at one, maintain a weight that becomes zero on any invalid assignment and otherwise doubles once per unit of charge. At a cut its conditional mean is unchanged because validity survives with probability $2^{g-2}$. A free assignment cannot increase the weight. Every complete realized schedule has total charge at least $D_r$. The simulated probability of the support is therefore at most $2^{-D_r}$. This is the lower bound, without conditioning on a schedule chosen using future draws.

For attainment choose a minimizing fixed schedule. On free steps draw the label according to its ideal conditional distribution given earlier labels, with arbitrary fallback on invalid histories. Free draws in a common batch can all be sampled before the cut draws. Each valid complete string then receives its ideal probability multiplied by $2^{-D_r}$, since only the cut factors change. The remaining probability falls outside the support. The total variation distance is exactly $1-2^{-D_r}$. The finite game theorem realizes this policy by ordinary adaptive calls with quantum memory. This proves the proposition.

The proposition separates scheduling from label assignment. Adaptation of the schedule itself gives no advantage for this class. The label choices can and generally do use earlier outcomes.

## 2. A stationary example attaining the largest possible depth

Write $m=n-1$. On a two-sided sequence of independent fair bits $X_i$ take the $m$ labels
$$
             Z_i=(X_i,Y_i),\qquad Y_i=X_{i-1}+X_{i-2},\qquad 1\le i\le m,
$$
with addition modulo two. Use both preceding random bits at the start. The associated Pauli operator may be taken as the shift raised to $X_i$ times the phase flip raised to $Y_i$. This is a stationary process. At each emission two bits are stored between steps. Collections of indices at mutual separation greater than two depend on disjoint independent inputs.

Two consecutive labels are uniform independent because their four outputs recover all four underlying fair bits. At separation two, the first label uses $X_i$ and a fresh independent parity. Conditional on those two values, the second label still contains the independent fresh $X_{i+2}$ and the fair parity $X_{i+1}+X_i$. Larger separations are immediate. In contrast any three consecutive labels obey a deterministic parity constraint.

**Key property.** In any interval of at least three consecutive wires, all labels except one determine at least one bit of the omitted label. If the missing wire is at position three or later within the interval, the preceding two first bits determine its second bit. For either of the first two positions, the third second bit and the other first bit determine its first bit.

Call a cut *charged* if its rank charge is at least one. A schedule partitions the path vertices into stretches of strictly increasing batch numbers, each having at most $r$ vertices. Every stretch except the last ends in a cut. Represent such a stretch by the interval of wire indices consisting of its internal forward wires and its closing cut. The number of represented wires equals the number of vertices of the stretch. Internal forward wires are revealed before the closing cut, including within-batch ties.

Any consecutive group of stretches ending in uncharged cuts has at most two vertices altogether. Otherwise their represented wires form one interval of length at least three. Consider the last closing cut of that group in reveal order. All other labels of the interval have already been revealed, so the key property forces at least one bit and the cut has positive charge. This contradicts the choice of group.

If there are $C$ charged cuts, there are at most $C+1$ groups of uncharged stretches, $C$ charged stretches and one final stretch. Thus
$$
             n\le (C+1)(r+2),\qquad
             E_r\ge1-2^{1-\lceil n/(r+2)\rceil}.
$$
In particular $r<n-2$ forces error at least $1/2$, and $r=o(n)$ forces error tending to one. This lower bound need not be the exact finite value.

For **every** target with the specified pairwise marginals, call the first three labs together. The resulting two random cut labels have exactly the required joint law. Then sample the remaining suffix conditionally on that pair and call the remaining labs in order. The result is exact in $n-2$ batches. The argument includes $n=3$, where the first batch is already the entire simulation. Together these prove sharpness. The independent reference network needs only one batch, since all its labels are independent uniforms.

**A numerical consequence with extra noise.** With $n=100$, independently replace every label by a uniform label with probability $0.001$ per wire. Every pair is still uniform and independent. Couple to the original string when no replacement occurs. Its law moves by at most $1-0.999^{99}$ in total variation. Distance to the game polytope is 1-Lipschitz, so at every budget below 98 the error is at least
$$
                0.999^{99}-1/2>0.4056 .
$$
At tolerance $0.40$ exactly 98 batches are therefore required, against one batch for the independent reference. This is a statement about the defined simulation task, with a worst case over laboratory interventions.

## 3. An exact finite algorithm for the two-bit source

The rank formula can be evaluated on a path without enumerating all schedules. For $S\subseteq\{1,\ldots,m\}$ write $h(S)=2|S|-\rho(S)$. Then
$$
 h(S)=\#\{j\ge3:\ j,j-1\in S,\ \{j-2,j-3\}\cap S\ne\varnothing\}.       \tag{1}
$$
No nonpositive index belongs to $S$. To see this, view the parity rows $Y_i$ as incidence vectors of edges between bit indices $i-2,i-1$. They form a forest. Each observed first bit is a unit vector at a vertex. In a connected component, the parity rows span the even-weight subspace and are independent. The first observed unit vector adds one rank and all later ones there are redundant. Consequently the nullity contribution is the positive part of the number of observed unit vectors in that component minus one.

For a maximal run $[a,b]$ of wire indices in $S$, the corresponding nontrivial component has bit indices $[a-2,b-1]$. Its observed unit vectors are those at $a,\ldots,b-1$ and possibly one at $a-2$. The index $a-1$ is missing by maximality. The nullity contribution is therefore $(b-a-1+\mathbf1_{a-2\in S})_+$. Isolated vertices contribute zero. Counting the same run on the right of (1) gives exactly this number, including the case of a one-wire run.

Let $s_i$ be the batch of lab $i$ and set the lexicographic reveal time
$$
          t_i=(\max(s_i,s_{i+1}),\mathbf1_{s_i\ge s_{i+1}}).
$$
Take $t_0$ as a formal infinity. For each $3\le j\le m$, the indicator in (1) first turns on at
$$
       \max\{t_j,t_{j-1},\min(t_{j-2},t_{j-3})\}.
$$
It contributes exactly the second component of that time to the total charge. Sum these contributions and minimize over schedules. Each summand uses at most five consecutive batch numbers. A left-to-right dynamic program retaining the last four numbers and minimizing over the next one thus evaluates $D_r$ exactly in $O(nr^5)$ time and $O(r^4)$ memory. Empty batch indices are harmless. For $n\le3$ there are no summands. As checks, $D_1=n-3$ for $n\ge3$ and $D_{n-2}=0$.

## 4. Linear memory for a growing inspection budget

For each $k\ge1$ set $D=12k$. There is a fixed binary vector $(a_1,\ldots,a_D)$ with $a_D=1$ such that the stationary sequence
$$
             Z_i=\left(X_i,\sum_{j=1}^D a_j X_{i-j}\right)
$$
has independent uniform labels on every set of at most $k$ distinct indices, simultaneously for paths of any length.

**Proof.** First draw all $D$ coefficients independently and fairly. A linear dependence on at most $k$ observed labels must use at least one parity row because first rows alone are distinct unit vectors. Let $h$ be the greatest index whose parity row is used. Restrict the sum of the chosen parity rows to the $D$ bit coordinates $h-1,\ldots,h-D$. The coefficient at $h-j$ is $a_j$ plus a combination of $a_1,\ldots,a_{j-1}$ determined by which earlier parity rows were used. Only choices at $h-1,\ldots,h-D+1$ can matter. For each fixed pattern this is an invertible triangular transformation of the random coefficients. Hence the restricted sum is uniform on $D$ bits.

For cancellation by at most $k$ first rows, this sum must have weight at most $k$. There are at most $B=\sum_{j=0}^k\binom Dj$ earlier parity patterns and at most $B$ possible low-weight sums. No union over the absolute index $h$ is needed, since all relative patterns use the same coefficients. The probability of a bad pattern is at most
$$
 B^2 2^{-D}\le ((12\mathrm e)^2/2^{12})^k<1/2,
$$
where $B\le(\mathrm e D/k)^k$ follows by weighting the binomial sum by $(k/D)^j$. Since $a_D=1$ has probability $1/2$, a good choice with this last coefficient exists. Full row independence implies uniformity of the joint labels.

In any consecutive interval of at least $2D$ wires, every single omission forces one bit. For position $i$ in the first $D$ places use the parity at $i+D$ and $a_D=1$ to recover $X_i$. For every later position use its $D$ predecessors to infer the omitted parity. The stretch argument now gives
$$
 E_r\ge 1-2^{1-\lceil n/(r+2D-1)\rceil}.
$$
Thus the largest exact batch cost under uniform $k$-wire marginals lies between $n-24k+1$ and $n-k$ for $1\le k\le n-1$, with the same inequalities at every fixed tolerance below $1/2$. The upper bound uses the first $k+1$ labs simultaneously and the conditional remainder sequentially. The lower bound is useful when $n>24k$. For $k=o(n)$ and $r=o(n)$ the error tends to one. This construction uses $12k$ bits of state between emissions and has dependence range at most $12k$. Large separation in required batches therefore does not require long-range dependence of the labels.

## 5. Closed form for all batch budgets of the two-bit source

For $r\ge2$ define
$$
 F_r(d)=(\lfloor d/2\rfloor+1)(r+2)+2(d\bmod 2).
$$
Then $D_r$ is the **least** nonnegative integer $d$ such that $n\le F_r(d)$. Combined with Section 1 this gives the exact error at every budget. In particular $E_{n-3}=1/2$ for $n\ge5$. For $r=1$ the exact charge is $(n-3)_+$.

**Lower bound.** The same formula for $F_1(d)$ is a valid upper bound on the number of vertices of a one-batch schedule of charge $d$, because $3+d\le F_1(d)$. Use induction on the length of a schedule and the allowed budget. The claim for $n\le3$ is immediate. If batch $r$ is not used, decrease the budget. Otherwise let $i$ be its first occurrence. For $i<n$, $t_i=(r,1)$ is a largest possible reveal time. All charges in the suffix on vertices $i+1,\ldots,n$ remain among the charges of the original schedule. Indeed its first possible summand from (1), indexed by $j=i+3$, uses $\min(t_{i+1},t_i)=t_{i+1}$, as if $t_i$ were infinity. Every subsequent summand is identical. Likewise all charges in the prefix on vertices $1,\ldots,i-1$ are retained.

- If $i=1$ or $2$, the summand at $j=3$ is charged because it takes the maximum of $t_1,t_2,t_3$. Thus $n\le F_r(d-1)+2\le F_r(d)$, since successive increments of $F_r$ alternate between 2 and $r$.
- If $i=n$, the prefix has budget $r-1$, so $n\le F_{r-1}(d)+1\le F_r(d)$.
- If $i=n-1\ge3$, the summand at $j=i$ is charged and $n\le F_{r-1}(d-1)+2\le F_r(d)$.
- If $3\le i\le n-2$, the summands $j=i,i+1$ are both charged. With prefix charge $a$ and suffix charge $b$ we obtain $a+b+2\le d$ and
$$
       n\le F_{r-1}(a)+1+F_r(b)\le F_r(a+b+2)\le F_r(d).
$$
The middle inequality has slack $\lfloor a/2\rfloor$ plus an additional $r-2$ if both $a,b$ are odd, by direct substitution.

**Attainment.** Let $A=(1,1,1,2,3,\ldots,r)$ denote a length-$(r+2)$ sequence of batch indices and $B=(1,2)$ followed by $A$. Within $A$ all summands are free. Within $B$ only $j=3$ is charged. Indeed $t_1=(2,0)$ and $t_2=(2,1)$ there, so the minimum in $j=4$ is $(2,0)$, larger than the two following batch-one cut times. Each append of $A$ to a block ending with $A$ charges exactly two new summands. For boundary wire $i$, its time $(r,1)$ forces $j=i,i+1$. At $j=i+2$ the minimum of $(r,1)$ and the preceding $(r,0)$ is free and dominates the two new $(1,1)$ times. From $j=i+3$ onward the summands are those internal to the appended block. Therefore $a+1$ copies of $A$ realize $F_r(2a)$, and $B$ followed by $a$ copies of $A$ realizes $F_r(2a+1)$. Taking an initial segment of the desired length cannot increase the charge.

## Scope and provenance

This is an internal derivation extending release 5. Its ingredients are standard finite-dimensional linear algebra, conditional probability and the earlier game equivalence. The binary rank calculation concerns sequential simulation of a prescribed network, with unlimited operations between calls. The second and fourth sections restrict tests by removing all other links. They make no claims about indistinguishability to a device that leaves a long network active. None of the results derives physical time or a spacetime metric.
