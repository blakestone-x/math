# Identical experiments, incompatible speed laws

Fix any integer $M\ge2$, however large. We can arrange that two models agree on the **entire observed position process at every capacity up to $M$**, over arbitrarily many generations and repetitions, and even have the same mean offspring measure. In one the deficit scales like $1/\log^2N$ and in the other like $1/\log N$. The speed ratio here concerns the deficits from the common infinite-population speed. The finite coupling below is exact independently of the proposed asymptotic proofs.

## A common visible law

Every parent makes $J$ copies of a single jump, independent of $J$. The jump equals 1 with probability $1/4$ and otherwise zero. Use independent parent draws. Let $B=2M$ and $q=1/(B-1)$. With probability $1-q$ take $J=1$. With probability $q$ take a random integer $J\ge M$ of conditional mean $B$. Then $\mathbb E J=2$. All members of this class have the same
$$
              \psi(t)=\log((3+e^t)/2).
$$
After any generation keeping at most $M$ particles, every large family can be replaced by exactly $M$ copies without changing the surviving positions. Couple the single jumps and the indicators of large families. Sort using a common parent order, then child order inside a family. The entire retained history, including retained parent identities, is identical by induction. This covers any sequence of allowed retention counts chosen from observed histories with common randomization, using at most $M$ initial particles and at most $M$ retained children per step. Counts of discarded children, direct observations of the family sizes and changing the reproduction rule are outside this experiment.

## Changing only the unseen part

The bounded model uses $J=B$ on the large event. For any fixed $c>0,\alpha>0$ the following alternative preserves the visible law. Choose a large integer $m$ with $j_m>B+1$ and assign **unconditional** tail masses
$$
 j_k=\lceil e^k\rceil,\qquad p_k=\frac{2c}{j_k}(k^{-\alpha}-(k+1)^{-\alpha}),\quad k\ge m .
$$
Write $P=\sum p_k$, $D=\sum j_k p_k=2c m^{-\alpha}$. Assign additional masses $a=(D-BP)/(B-M)$ to $M$ and $q-P-a$ to $B$. These are nonnegative for sufficiently large $m$, sum with the tail to $q$, and contribute total large-family mean $qB$ including the tail. Leave the mass $1-q$ at one. The marked tail is $F(t)=ct^{-\alpha}+O(t^{-\alpha-1})$.

Using the [proposed width theorem](width.md) and [leading-speed classification](leading.md), this single observable law has all the following extensions. Here $L=\log N$ and $K=\pi^2\sigma^2/2$.

| Hidden family law | Predicted $\theta(v-v_N)$ |
|---|---|
| Bounded | $K/(L+3\log L+O(1))^2$ |
| $\alpha=3$, $c=3\sigma^2/2$ | $K/(L+O(1))^2$ |
| $\alpha=3$, $c=3\sigma^2$ | $K/(L-3\log L+O(1))^2$ |
| $\alpha=2$, $c=\sigma^2$ | Asymptotic to $2.0457485\ldots K/L^2$ |
| $\alpha=1$, $c=1$ | Asymptotic to $1/L$ |

The laws can depend on the chosen observation ceiling. A single pair need not agree at every unbounded capacity. With equal prior mass on two alternatives, every test of their identity based solely on the stated observations has success probability exactly one half. This follows by equality of the observation laws. The result concerns identifiability even with unlimited observation time.

## Checks and limits

The [diagnostic](phase_check.py) compares rational finite versions by direct enumeration, including families with the same mean but very different second moments. Separately it compares the critical coefficient with the smallest eigenvalue of a tridiagonal discretization and evaluates the phase correction for model tails. Its numerical tests concern the analytic formula, without simulating an asymptotically large rare family. These checks cannot establish the speed limits.

![Two regimes for the family tail](phase.png)
