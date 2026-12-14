# Two-sided birth windows and transport of maximum prefix-rank excess

## 1. Statement

Fix a nonempty finite permutation seed. At each step insert the next maximum and allow arbitrary cyclic shifts, maximizing the number $D$ of distinct standardized subsequences of all lengths, including empty. Ties may be broken arbitrarily. Write $p_m$ for the actual chosen linear permutation of size $m$, $d_m=D(p_m)/2^m$.

For a linear permutation $P$ of size $m$, a mask $X$ is a selection of its letters; $a(X)$ is its standardized subsequence, called its type. Use every gap $g=0,\ldots,m$ and let $B_g(X)$ count selected letters among the first $g$ positions. Write $U=2^m$ and put
$$
 R_g(a)=\{B_g(X):a(X)=a\},\qquad
 \Psi(P,g)=U^{-1}\sum_{a\ \mathrm{present}} (|R_g(a)|-1),
 \qquad \psi(P)=\max_g\Psi(P,g).
$$
Thus **all** extra ranks count, not just whether the type has a second rank. Set $\psi_m=\psi(p_m)$.

At an insertion producing row $n$ let
$$
 \beta_n=\min_{x<n}\left(n-x+
 \min\{|\mathrm{pos}_n(n)-\mathrm{pos}_n(x)|,\
            n-|\mathrm{pos}_n(n)-\mathrm{pos}_n(x)|\}\right).
$$
This birth number uses circular distance, even if a pair straddles the cut. By contrast, a two-deletion failure at $m>2$ means fewer than $\binom m2$ distinct patterns after deleting two entries of the **linear** word $p_m$.

**Theorem 1 (local transport).** Along any subsequence $m\to\infty$,
$$
                         \psi_m\to0\quad\Longleftrightarrow\quad
                         \psi_{m+1}\to0.
$$
Quantitatively let $\tau_m=|d_{m+1}-d_m|+|d_{m+2}-d_{m+1}|$. For every sufficiently large integer $B$ and all sufficiently late $m$ at fixed $B$, for **both** assignments $(i,l)=(m,m+1),(m+1,m)$,
$$
             \psi_l\ \ll\ B^{16}(\psi_i+\tau_m+2^{-B}).          \tag{1}
$$
The implied constant is absolute.

**Theorem 2 (detached windows).** There is an absolute $C>0$. On each such trajectory, for all sufficiently large integers $j$ and all sufficiently late $m$ at that fixed $j$, each two-deletion failure at $m$ has the following property. For **every** integer
$$
                   0\le r\le r_j=\left\lfloor
                        \frac{j}{128\log_2 j}\right\rfloor
$$
there is a birth with $\beta_n\le Cj^2$ in **each** of the two integer intervals
$$
           [m-r-10j+1,m-r],\qquad [m+r+1,m+r+10j].               \tag{2}
$$
In particular for any fixed lag $r\ge1$, some fixed length and fixed birth threshold suffice for all sufficiently late failures. One witness is strictly earlier than the failure and one strictly later; neither need belong to the failed pair. The constants for this fixed-lag consequence and the onset of the result can depend on the path and lag, not on the particular failure. For $r=0$ the left interval includes the birth into the failed row. More generally, the same conclusion holds at every row with $\psi_m\ge\delta$ for any fixed $\delta>0$, allowing the thresholds for $j,m$ to depend also on $\delta$.

[2461](sources.md) proved the strictly future witness at lag zero, using [2452](sources.md). The new issues are control at the **end** of a separated block despite all its recuts, and two-way transmission across unrestricted intermediate steps. We use the finite lookahead of 2452, not a rate assumption on score convergence. The issue in [A371823](https://oeis.org/A371823) for the [A371822](https://oeis.org/A371822) trajectory is not settled: (2) does not preclude arbitrarily late isolated failures, let alone prove that all canonical rows after six pass.

## 2. Counts and imported estimates

All type families below are sets, not multisets of witnesses. A type $a+t$ is obtained by inserting a maximum just after $t$ entries of $a$. Write
$$
 S_a(P)=\{t:a+t\text{ occurs in }P\},\quad n_a(P)=|S_a(P)|,\quad
 e_g(a)=|R_g(a)\setminus S_a(P)|,\quad
 \Omega(P,g)=U^{-1}\sum_a |R_g(a)\cap S_a(P)|.
$$
Set all these counts to zero on absent types. For the unrotated insertion $W=P^+_g$ the new types are indexed by the fresh slots: erase the maximum to recover the base and slot. Consequently
$$
 \begin{aligned}
 2(d(W)-d(P))&=\Psi(P,g)-\Omega(P,g),\\
 n_a(W)&=n_a(P)+e_g(a),\qquad d(P)=D(P)/U .                    \tag{3}
 \end{aligned}
$$
In the second identity, a previously absent base cannot acquire an extension because erasing the maximum of an occurrence in $W$ leaves a type already in $P$. Put
$$
 A_g=U^{-1}\#\{a:|R_g(a)|\ge2\},\qquad
 Z_g=U^{-1}\#\{a\text{ present}: e_g(a)=0\}.
$$
Then $\Omega(P,g)\le\Psi(P,g)+Z_g$, since a type with at least one fresh slot has at most $|R_g(a)|-1$ old slots.

Here are the path inputs, with [file pins and roles](sources.md).

* $d_m$ converges to a positive limit, by [1346 and 1350](sources.md); thus $\tau_m\to0$. At every sufficiently late row $m$, every rotation $P$ of $p_m$ satisfies $d(P)\le d_m$ (it was a competitor), and inserting a maximum without further rotation at any gap of $P$ is legal from $p_m$. A position at the seam can be taken at either end in the resulting word. Set
$$
 \eta(P)=d_m-d(P),\quad \epsilon_m=2(d_{m+1}-d_m)_+,\quad
 \sigma(P)=2(d_{m+1}-d(P))_+\le\epsilon_m+2\eta(P).
$$
* Use the **row-local comparison** of [2452, §2 (6)](sources.md), proved there from 2361. For an absolute constant $A\ge2$, each sufficiently large integer $B$ and all sufficiently large $m$ at fixed $B$, at most $AB^3$ gaps of $P$ are unsafe. Each unsafe gap is within $AB^2$ steps of the gap preceding one of the top $2B$ labels. At every safe gap,
$$
        A_g+Z_g+U^{-1}\sum_{a\ \mathrm{present}} (e_g(a)-1)_+
                   \ \le\ A(\sigma(P)+2^{-B}).                    \tag{4}
$$
This applies to the indicated rotations, not arbitrary hypothetical continuations: any time (4) is used, that word is already a rotation of the actual row and its unrotated insertions are legal competitors for the next score.
* By [2452, Theorem (1)–(2)](sources.md), if $\beta_{s+i}>C_0 j^2$ for $1\le i\le10j$, then $\psi_s\ll j^6 2^{-j}$, for all sufficiently large $j$ and late $s$ at that fixed $j$. Finally, by [2461, finite host theorem (2)](sources.md), each two-deletion failure on our path has $\psi_m\ge\delta>0$ eventually. Indeed its linear breadth is at most three by [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25), and the path has positive limiting density.

## 3. Membership marks and small base families

Write $G(P)$ for the maximum, over individual labels $x$, of the number of types admitting witnesses disagreeing about membership of $x$, divided by $U$. For a family $\mathcal F$ of types put
$$
             N_P(\mathcal F)=U^{-1}\sum_{a\in\mathcal F} n_a(P),
             \qquad \alpha_P(\mathcal F)=|\mathcal F|/U.
$$
Use the denominator of the word indicated, including when passing to a word one site larger. Absent bases do not contribute to $N_P$.

**Initial bounds.** In every word, $G(P)\le2\psi(P)$, since disagreement changes the count at one of the two incident gaps. For $1\le B\le m$,
$$
            N_P(\mathcal F)
                   \le B(\alpha_P(\mathcal F)+\psi(P))+2^{-B}.      \tag{5}
$$
Take one occurrence per extension $a+t$, $a\in\mathcal F$. These are distinct masks since erasure recovers $a,t$. At most $2^{-B}U$ omit the top $B$ labels. For each possible selected maximum $v$ among those labels, erasure gives a mask of type $a$ whose count just before $v$ is $t$. This costs at most $|\mathcal F|+U\psi(P)$ per $v$.

**Rotation.** For a rotation $Q$ of $P$ let $\ell=|d(P)-d(Q)|$. Then
$$
 \begin{aligned}
  G(Q)&\le G(P)+2\psi(P)+\ell,\\
  N_Q(\mathcal F)
    &\le B(\alpha_Q(\mathcal F)+2\psi(P)+\ell)+2^{-B}+\psi(P).
                                                                    \tag{6}
 \end{aligned}
$$
In the bipartite graph of types attained by a common mask of labels, let $E$ count distinct edges. Every vertex has a neighbor. The type on the $P$ side and the count at the recut determine the type on the $Q$ side. Hence $E-D(P)\le U\psi(P)$ and $E-D(Q)\le U(\psi(P)+\ell)$, as in [2410, §2](sources.md). A disagreeing $Q$-type either has degree at least two or neighbors a disagreeing $P$-type. This gives the first line, charging degree excess on both sides. For the second, take the $P$ neighbors of the present $Q$ bases in $\mathcal F$. They number at most $|\mathcal F|+E-D(Q)$. Every $Q$ extension of one of the bases has a neighbor extending one of these $P$ bases: take the same mask and erase its largest letter in both orders. Thus the extension count is at most the $P$ extension count on that neighbor family plus $E-D(P)$. Apply (5). This preimage-of-bases step controls high slot multiplicities, not merely the number of affected types.

**Insertion.** For $W=P^+_h$, writing $\Psi_h,\Omega_h$ at $P,h$, we have
$$
 \begin{aligned}
 G(W)&\le G(P)+(\Psi_h+\Omega_h)/2,\\
 N_W(\mathcal F)&\le \tfrac12 N_P(\mathcal F)
                           +\alpha_W(\mathcal F)+\tfrac12\Psi_h.  \tag{7}
 \end{aligned}
$$
For an old mark, omission contributes at most $UG(P)$ disagreeing types within that branch; selection contributes at most $U(G(P)+\Psi_h)$ within its branch by erasing the maximum. Disagreement using both branches costs at most the intersection $U\Omega_h$. For the new mark only this intersection applies. The second line follows from (3) and $\sum_{\mathcal F}e_h\le|\mathcal F|+U\Psi_h$.

**From these bounds to all gaps.** Suppose $P$ is a rotation of an actual late row, (4) holds, and for some $\rho\ge \sigma(P)+2^{-B}$ we have
$$
    G(P)\ll\rho,\qquad
    N_P(\mathcal F)\ll B(\alpha_P(\mathcal F)+\rho)
                     \quad\text{for every }\mathcal F .           \tag{8}
$$
With absolute constants throughout, these imply
$$
                         \psi(P)\ll B^7\rho .                      \tag{9}
$$
Indeed at any $g$ move left to the nearest safe gap $z$, allowing gap zero whether safe or not. At most $AB^3$ sites intervene. The family $\mathcal F_g$ of types ambiguous at $g$ needs ambiguity at $z$ or a membership disagreement at one of these sites. Thus $\alpha_P(\mathcal F_g)\ll B^3\rho$. At a safe $z$ the number of ranks of this family, divided by $U$, is at most
$$
       \alpha_P(\mathcal F_g)+A(\sigma(P)+2^{-B})+N_P(\mathcal F_g)
                       \ll B^4\rho
$$
by (4). At zero there is just one rank per type. Each count at $z$ gives at most $1+AB^3$ possible counts at $g$. This proves (9) since only $\mathcal F_g$ contributes to $\Psi(P,g)$.

## 4. Proof of one-step transport

Write $P=p_m$, $R=p_{m+1}$, $U=2^m$. Fix one actual address: insertion into $P$ at $h$, then rotation to $R$. Write $Q$ for $R$ with the new letter erased, a rotation of $P$, and $h'$ for the insertion gap in $Q$ producing $R$ without rotation. The seaming determines which end to take when needed.

**Reverse direction.** Every gap in $Q$ lifts to a gap in $R$ and all its witnessing masks persist by omitting the new letter. Thus $\psi(Q)\le2\psi(R)$ and (3) gives
$$
             0\le d(P)-d(Q)\le \tau_m+\psi(R).
$$
Rotate from $Q$ to $P$ using (6). This gives (8) at $P$ with $\rho=O(\psi(R)+\tau_m+2^{-B})$ chosen sufficiently large, since $\sigma(P)\le2\tau_m$. Now (9) proves the reverse bound.

**Forward, safe insertion.** Put $a_*=\psi(P)+\tau_m+2^{-B}$. First suppose $h$ is safe in $P$ at parameter $B$, and set $W=P^+_h$ without rotation. Then $\Omega(P,h)\le\Psi(P,h)+Z_h=O(a_*)$, and
$$
        0\le d(R)-d(W)
                 \le \tau_m+Z_h/2=O(a_*).
$$
Since $W$ rotates to $R$, $\sigma(W)=O(a_*)$ using the step out of $R$. Equations (5) and (7) yield (8) for $W$ with $\rho=O(a_*)$, so $\psi(W)\ll B^7a_*$. Rotating to $R$ by (6) gives (8) with $\rho=O(B^7a_*)$ at $R$. Another use of (9) gives $\psi(R)\ll B^{14}a_*$. In particular a potentially large simultaneous pair of rank counts at two arbitrary gaps has not been bounded by multiplying two marginal estimates.

**Forward, unsafe insertion.** We detail a local record bound from [2452, §7](sources.md). Let $k=\lceil(A+2)B^2\rceil$, with $m$ sufficiently large relative to $B$. Some top-$k$ letter $v$ has preceding gap $c_v$ within $k$ steps of $h$. For any second gap $g$ the number of distinct records
$$
                   (a(X),B_g(X),B_h(X)),\quad a(X)\in\mathcal F
$$
is at most $O(k^4)(|\mathcal F|+U\psi(P))$. Indeed adjoin $v$ if absent. The resulting type is unchanged or given by the old type with a top-$k$ selected value inserted within $k$ slots of one of its $h$ counts. Thus there are at most
$$
             |\mathcal F|+ k(2k+1)(|\mathcal F|+U\psi(P))
$$
possible resulting types. Recording the $g$ count of the augmented mask adds at most $U\psi(P)$ to the count of resulting records. To decode, specify the rank from the top of $v$ in the selected values, the addition bit and $B_h(X)-B_{c_v}(X)$. These cost a factor at most $2k(2k+1)$. The position of $v$ in the resulting type gives $B_{c_v}(X)$ by subtracting one, and the bit gives the correction at $g$. This proves the bound.

Take the recut from $P$ to $Q$ for $g$. The triple determines the type in $Q$ and the insertion slot for the new maximum there, by rotating by the selected count at $g$ and using the selected count along the circular interval from $g$ to $h$. With coincident seams the address fixes the end; the two endpoint descriptions of a linear cut cause no ambiguity. Take $\mathcal F$ to be the types ambiguous at either $g$ or $h$, of size at most $2U\psi(P)$. All remaining types have just one record per type. The selected branch of $R$ therefore has size
$$
        M=D(Q)+U\Psi(Q,h')\le D(P)+O(B^8\psi(P))U .
$$
But $D(R)\le D(Q)+M$ and $d(R)\ge d(P)-\tau_m$. Thus
$$
 \begin{aligned}
      0\le d(P)-d(Q)&\ll B^8a_*,\\
       \Psi(Q,h')+\Omega(Q,h')&\ll B^8a_* .
 \end{aligned}
$$
For the second line first subtract $D(Q)$ from the upper bound on $M$ and then use (3) and $d(Q)\le d(P)$. Apply (6) to rotate $P$ to $Q$, then (7) for the insertion into $Q$. They give (8) for $R$ with $\rho=O(B^8a_*)$. Using (9) gives $\psi(R)\ll B^{15}a_*$, proving (1) in the last case. The subsequential equivalence follows by first taking the limsup along the given subsequence at fixed $B$, and only then sending $B$ to infinity.

## 5. Uniform control through a separated block

The one-step estimate need not stay small if naively iterated $10j$ times. We instead keep the initial cut throughout the block, applying a rotation estimate only on the way back to actual rows.

Choose an integer $K\ge12+10\log_2(2A+2)$ and $C\ge C_0$ large enough that $2Kj+A(Kj)^2+1\le Cj^2$. Assume $\beta_{s+i}>Cj^2$ for $1\le i\le10j$. For fixed large $j$ take $s$ sufficiently late for all the cited bounds at parameters $j,Kj$, and for $\epsilon_{s+i}\le 2^{-Kj}$ throughout $0\le i\le10j$. Track $W_0=p_s$ and form $W_i$ by inserting the actual new label at the actual circular gap but without rotating, appending at a coincident seam. Every $W_i$ is a rotation of $p_{s+i}$. The tracked insertion gap $h_i$ in $W_{i-1}$ is safe at $Kj$, since otherwise the birth number would be at most $2Kj+A(Kj)^2+1$.

Put $\eta_i=d_{s+i}-d(W_i)$. As in [2452, §2](sources.md), (3) and (4) give
$$
 0\le\eta_i\le \tfrac12(\sigma(W_{i-1})+ Z_{h_i})
                  \le (A+1)(\eta_{i-1}+2^{-Kj}).
$$
Starting at zero, $\eta_i\le(2A+2)^i2^{-Kj}\le2^{-12j}$. Thus the entire left hand side of (4) at each $h_i$ is at most $q=4A\,2^{-12j}$.

For any **fixed family** $\mathcal F$ used up to time $i$, put $\alpha_i=|\mathcal F|/2^{s+i}$. Using $e_{h_i}$ directly in (3) with (4), including zero on absent bases, gives
$$
 \begin{aligned}
 N_{W_i}(\mathcal F)
    &\le \tfrac12N_{W_{i-1}}(\mathcal F)+\alpha_i+q/2\\
    &\le (j+i)\alpha_i + 2^{-i}(j\psi_s+2^{-j})+q.               \tag{10}
 \end{aligned}
$$
The second line follows by iteration from (5) with $B=j$; the changing denominator makes each of the $i$ contributions of the family size exactly $\alpha_i$. This holds simultaneously for every family, including a family picked at the end of the iteration.

At $h_i$ in $W_{i-1}$ take the family of ambiguous types, with $\alpha_{i-1}\le q$. Using (4) to count its fresh ranks and (10) for its old ones gives
$$
  \Psi(W_{i-1},h_i)\ll j q+2^{1-i}(j\psi_s+2^{-j}).
$$
Also $\Omega(W_{i-1},h_i)\le\Psi(W_{i-1},h_i)+q$. Consequently (7), summed over the steps, and the initial $\psi_s\ll j^6 2^{-j}$ give
$$
                G(W_i)\ll j^7 2^{-j}\qquad(0\le i\le10j).
$$
Together with (10) these give (8) for $W_i$ at $B=j$ with $\rho=O(j^7 2^{-j})$. Thus $\psi(W_i)\ll j^{14}2^{-j}$ by (9). Rotate to the actual $p_{s+i}$; the density change is only $\eta_i$. By (6) we have (8) there with $\rho=O(j^{14}2^{-j})$, using also $\epsilon_{s+i}\le2^{-Kj}$. One last application of (9) gives the block bound
$$
                    \max_{0\le i\le10j}\psi_{s+i}
                                  \ll j^{21}2^{-j}.              \tag{11}
$$
In particular the estimate is available at the **right endpoint**, not just where the tracked word started.

## 6. Proof of Theorem 2

Fix $j$ sufficiently large, then $m$ sufficiently late for (1), (11), and $\tau_l\le2^{-j}$ at every relevant index $l$, including any needed following score. This is possible since all offsets are bounded at fixed $j$. If the first interval in (2) has no such birth, set $s=m-r-10j$. By (11), $\psi_{m-r}\ll j^{21}2^{-j}$. If instead the second interval has no such birth, take $s=m+r$ and get the same bound on $\psi_{m+r}$. In either case iterate (1) in the needed direction $r$ times with $B=j$. For sufficiently large $j$, one step takes any upper bound $z\ge 2^{-j}$ to at most $j^{18}z$. Hence
$$
            \psi_m\ll j^{21}2^{-j}j^{18r}
                       \le j^{21}2^{-j+18j/128}\,O(1).
$$
This is below the fixed positive failure threshold $\delta$ for sufficiently large $j$. Thus neither missing interval is possible. $\square$

The [diagnostic](verify.py) checks the finite transfers on all small words, seams and unrotated insertion branches and also tests short histories. It does not replace the asymptotic proof. The order of limits matters: no growth rate of $j$ with the row number and no effective last exceptional row are asserted.
