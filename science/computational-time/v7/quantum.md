# A strict cost for simulating arbitrarily long noisy paths

**Candidate result for Stone VI.** Consider $d$-dimensional laboratories on a path, one call per laboratory, with independent depolarizing links of strength $p$. Write $r_*(p,d)$ for the least number of sequential batches that suffice for every finite length at zero error. We obtain
$$
              \liminf_{p\downarrow0} p\,r_*(p,2)\ge 2.0054616 .
$$
For qubits the previous lower bound from saving the first round was $\log(4)/(3/4)\approx1.84839$. Thus the obstruction from overlapping windows persists to **first order** as the noise vanishes. There is a strict improvement in every dimension. At large dimension we obtain
$$
 \liminf_{d\to\infty}\left[
     (1-d^{-2})\liminf_{p\downarrow0} p\,r_*(p,d)-2\log d
                  \right]\ge\log 2 .
$$
These are lower bounds. Existence of the limit in [Stone VI](../v5/CONJECTURES.md) remains open.

## 1. A finite score for a family of shifted windows

We use the [finite game](../v6/game.md). Write $a=d^{-2}$, $b=1-a$ and $H=1-bp$. Under the target law each wire independently has identity label with probability $H$. A fault means a nonidentity label. A laboratory batch is chosen using only previous results. All wires from earlier senders to this batch receive arbitrary chosen labels. Then each wire from this batch to a receiver already called or in the same batch receives a fresh independent label, with identity probability $a$. These latter wires are called cuts. The model permits arbitrary outside processing and entanglement, with joint private records as the target. The game bound applies to the coherent schedule class by the prediction lemma of the linked proof.

Let $r\ge2$ be the batch budget and choose integers
$$
             0=D_0<D_1<\cdots<D_m\le r/2,\qquad m\ge1 .
$$
Take a path containing the $r+D_m$ consecutive wires numbered $1-D_m,\ldots,r$. Wire $i$ goes from laboratory $i$ to $i+1$. For each chosen shift $D$, window $W_D$ consists of wires $1-D,\ldots,r-D$. Write $G_D$ for the event of all identities in $W_D$. In $W_0$ let $j<k$ be the first two fault positions in spatial order. If fewer than two occur, the following event $F_D$ is false. For $D>0$, define $F_D$ by requiring all three conditions

- wires $1-D,\ldots,0$ have identity labels,
- $k\le r-D$,
- $k-j\le D$.

Put $F=\bigcup_{i=1}^m F_{D_i}$. For any law $Q$ produced by the game, we claim
$$
 Q(G_0)+a\sum_{i=1}^m Q(G_{D_i})+aQ(F)\le a(1+ma).             \tag{1}
$$
The corresponding score takes values between zero and $1+ma$, since $F$ precludes $G_0$. Consequently, for arbitrary target law $P$, the amount by which the left side evaluated at $P$ exceeds the right side, divided by $1+ma$, lower bounds the worst-case simulation error. This uses the trace distance convention with maximum one.

The score bound is sharp as a linear inequality for these windows on the path of $r+D_m$ wires. Call the vertices $1-D_m,\ldots,1$ in increasing order starting in batch one, in parallel with the increasing stretch $2,\ldots,r+1$. Each stretch has at most $r$ vertices. Give all forward wires identity labels. The only cut is wire 1, common to every window. Then $F$ is impossible and every $G_D$ has probability $a$. This does not assert tightness for the product target.

## 2. Proof without conditioning on a completed schedule

Each window must contain a cut, since $r+1$ vertices cannot strictly increase in $r$ batches. For each $D$ stop just before revealing its first cut, after all batch and free choices have been made. Break ties by increasing wire index. Write $X_D$ for the indicator of identity at this first cut. Its chance of success conditional on the history at this stop is $a$. Thus
$$
       \Delta_D=a-Q(G_D)=\Pr(X_D=1,\ G_D^c).
$$
In particular we can charge a subset of this event to $\Delta_D$. On a set of histories known at the stop we may instead use the conditional budget $a-\Pr(G_D\mid\text{history})$.

Call a history at the stop for $W_0$ **good** if the already committed calls and free assignments admit a completion with all $W_0$ labels identity and exactly one cut there. This test concerns possible schedules consistent with the past. The policy need not choose that completion. Otherwise call the history bad and denote that event by $B$. On $B$, success of $G_0$ requires at least two successful cut draws, of conditional probability at most $a^2$. Indeed the decision to reveal another cut is made before its draw, so the probability of reaching and passing a second test after passing the first is at most $a$. Therefore
$$
                  ab\Pr(B)\le\Delta_0 .                         \tag{2}
$$

**A shared charge on bad histories.** On $F$ all wires from $1-D_1$ through 0 are identity and $G_{D_1}$ fails. If $X_{D_1}=1$, charge $F\cap B$ on these outcomes to $\Delta_{D_1}$. If $X_{D_1}=0$, its cut is in $W_0$, so the first reveal of $W_0$ is no later. Whether the cut is in $W_0$ and $B$ holds is then known before drawing it, including for simultaneous reveals. The probability of this second case on $F\cap B$ is at most $b\Pr(B)\le\Delta_0/a$. This uses a single charge regardless of the number of shifts.

**Good histories.** For each positive shift $D$ examine the histories $A_D$ specified by the following conditions, all known at the stop for $W_D$.

1. The first cuts of $W_D$ and $W_0$ are the same wire $l\ge1$, in the same batch $t$.
2. The $W_0$ history is good.
3. $t<l+D$.

On these histories, the calls up to laboratory $l$ in $W_0$ are already committed with strictly increasing batch numbers. Indeed they must have increasing numbers in the proposed completion, because $l$ is its only cut. Laboratory 1 is therefore called by $t-l+1\le D$. At least one cut on the $D$ prefix wires $1-D,\ldots,0$ is unavoidable, since a forward prefix would require laboratory 1 to be called no earlier than batch $D+1$. No such cut has yet been revealed. Conditional on this history the chance that the whole prefix is identity is at most $a$, by its first fresh cut draw. Both $F_D$ and $G_D$ require that prefix and they are disjoint. Hence on $A_D$ the full conditional probability of $F_D$ can be charged to the conditional budget of $\Delta_D$.

On the complementary histories, $F_D\cap B^c$ requires $X_D=1$. To prove this, suppose the first cut of $W_D$ is a fault. It must be in $W_0$ by the prefix requirement. The first cut of $W_0$ cannot be a different wire. Such a wire would lie to the right of $r-D$, and its good completion would force all preceding wires of $W_0$ to be forward and already resolved before or in that batch. This contradicts the overlap cut. Thus the two stops have the same cut, say $l$, and all earlier wires in $W_0$ are already identity, so $l=j$.

In the good completion, laboratories $j+1$ through $r+1$ are called in strictly increasing order. Each laboratory $i$ in that stretch must be called by batch $i-1$. If $t\ge j+D$, then all laboratories up to $k+1\le j+D+1$ in the stretch are already committed. Wire $k$ must already be a free identity in that very history, contradicting its fault. We obtain $t<j+D$, placing the history in $A_D$ after all.

Thus outside $A_D$ we only charge a subset of $\{X_D=1,G_D^c\}$. For $D=D_1$ this includes the first charge on bad histories, disjoint from the good ones since $A_{D_1}$ excludes $B$. Combining the charges and taking the union bound on the good part gives
$$
                  Q(F)\le\Delta_0/a+\sum_{i=1}^m\Delta_{D_i}.
$$
This proves (1). All stopping arguments refer only to committed actions and previously available observations.

## 3. Exact evaluation and the weak-noise limit

For the independent target $P$ one has
$$
 P(F)=\sum_{i=1}^m\big(H^{D_i+D_{i-1}}-H^{2D_i}\big)
                -D_m(1-H)H^{r-1}.                              \tag{3}
$$
Indeed the newly covered part at $D_i$ is exactly $F_{D_i}$ with $D_{i-1}<k-j\le D_i$, because all shorter prefixes are identity and the earlier windows extend farther right. Summing the probabilities $H^{D_i+j+(k-j)-2}(1-H)^2$ over these gaps and $1\le j\le r-D_i-(k-j)$ gives (3). In particular the exact simulation threshold must satisfy
$$
                H^r+\frac{a}{1+ma}P(F)\le a.                   \tag{4}
$$

Now write $r=r_*(p,d)$, $z=-\log H$. The first-cut bound gives $rz\ge\log(1/a)$. Choose fixed real numbers $0=t_0<t_1<\cdots<t_m\le\tfrac12\log(1/a)$ and set $D_i=\lfloor t_i/z\rfloor$. These shifts are admissible for sufficiently small $p$. Put $y_i=e^{-t_i}$ and
$$
                  S=\sum_{i=1}^m y_i(y_{i-1}-y_i).
$$
Along any sequence with $rz\to L<\infty$, (3) tends to $S-t_m e^{-L}$. Since $z/p\to b$, (4) yields
$$
 b\liminf_{p\downarrow0} p\,r_*(p,d)
       \ \ge\ \log\frac{1+ma-a t_m}{a(1+ma-S)} .               \tag{5}
$$
The bound is automatic if the liminf is infinite. Taking just one small positive $t_1$ improves the old constant because $S/t_1\to1>a$. For qubits take $y_1=793/1000$, $y_2=586/1000$. The right side divided by $b$ lies strictly between 2.0054616 and 2.0054617, as certified by the accompanying rational series calculation.

For fixed $m$ and $y_m$, equal decrements in the $y_i$ maximize (5). Indeed
$$
            S=\tfrac12\left(1-y_m^2-\sum_{i=1}^m(y_{i-1}-y_i)^2\right).
$$
In particular $S\le1/2$. The ratio inside (5) cannot exceed $2/a$ for any choice of shifts in this calculation.

For arbitrary dimension take $m=d-1$ and $y_i=1-i/d$. Then $t_m=\log d$ and $S=(d-1)/(2d)$. The ratio inside (5) is $(2+o(1))/a$ as $d\to\infty$, giving the claimed additive improvement and reaching the best large-dimension additive constant available from (5). The order of limits is important. We first send $p$ to zero at fixed dimension.

## 4. A uniform failure bound for arbitrarily long paths

The same constant applies at any fixed global error tolerance below one along sequences $p\downarrow0$, $np\to\infty$ with $n$ laboratories. More precisely, write $C$ for the right side of (5) divided by $b$, and take any $0<c<C$. If the budget satisfies $pr\le c$, the optimal error tends to one at least as fast as
$$
                  E_r(n,p)\ge1-2\exp(-c'np)
$$
for some $c'>0$ and all sufficiently far terms of the sequence.

To see this, choose $\bar c$ strictly between $\max(c,\log(1/a)/b)$ and $C$ when (5) strictly improves the single-window constant. Use the larger budget $\bar r=\lfloor\bar c/p\rfloor$ and the shifts used in (5). Their admissibility follows from $b\bar c>\log(1/a)$. For the normalized score in (1), the target excess above the game bound tends to
$$
 \frac{(1+ma-a t_m)e^{-b\bar c}-a(1+ma-S)}{1+ma}>0 .
$$
If (5) does not improve the single-window bound, take $c<\bar c<\log(1/a)/b$ and use the single-window score instead, with limiting excess $e^{-b\bar c}-a>0$.

In either case, place disjoint copies of this test along the path. Each uses at most $2\bar r+1$ laboratories. There are at least a positive constant times $np$ copies eventually. The target labels on them are independent. The [amplification inequality](../v5/amplification.md) gives the claim with any fixed lower bound on the single-copy excess smaller than its limit. Its proof permits the simulator to adapt between copies, by taking a product of their one-step conditional value bounds. Reducing the budget back to $r$ can only increase the error. Thus the obstruction concerns the full error curve even in a simultaneous weak-noise and growing-length limit.

## 5. Verification and limits

The [independent check](quantum_check.py) enumerates adaptive batch choices and all free assignments on short paths using integer objective values. It checks (3) by enumerating outcomes and brackets (5) with rational arithmetic. This is a finite diagnostic of the argument. The proof of (1) handles arbitrary lengths.

The earlier [two-window inequality](../v6/overlap.md) used a fault event on two fixed adjacent wires. Its probability vanishes at weak noise. Here both the tested separation and the allowed range of fault locations grow with the batch budget. The resulting obstruction stays positive at the scale of the first-round threshold. This rules out equality with that threshold to leading order, while leaving the limiting optimum and a matching construction open. The [known project construction](../v5/weaknoise.md) gives a finite upper constant depending on dimension. No statement about physical elapsed time follows from the laboratory cost.
