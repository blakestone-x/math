# The sharp one-site pivot bound for a repeated permutation pattern

## 1. Problem and result

How many occurrences of **one** repeated pattern can be made unique by inserting **one specified host site**? We measure the size of the ambiguity by the number of different prefix counts in the two orders, summed over cuts. The maximum is quadratic in this cost apart from an unavoidable squared logarithm. A recursive construction nearly saturates both marginal rank bounds at once.

Take any finite permutation $P$ of length $m$. Its sites have two orders, position $x$ and value $y$, numbered from one. A mask $Y$ is a subset of sites. Its type is the standardized subsequence read in position order. Write $\mathcal F_a$ for all masks of type $a$ and call $a$ repeated if $|\mathcal F_a|\ge2$. A mask is unique if it is the only occurrence of its type. Include the empty type.

A pivot at $z$ is a repeated-type mask $Y$ with $z\notin Y$ for which $Y\cup\{z\}$ is unique among **all** masks, not just those using $z$. For repeated $a$, let $N_z(a)$ count these masks in $\mathcal F_a$. For gaps $0\le g\le m$, define
$$
\begin{aligned}
 B_g(Y)&=\#\{u\in Y:x(u)\le g\},&
 C_g(Y)&=\#\{u\in Y:y(u)\le g\},\\
 R_g(a)&=\{B_g(Y):Y\in\mathcal F_a\},&
 V_g(a)&=\{C_g(Y):Y\in\mathcal F_a\},\\
 p(a)&=\sum_g(|R_g(a)|-1),&
 v(a)&=\sum_g(|V_g(a)|-1).
\end{aligned}
$$
These are excesses in the **number** of ranks, not their diameters. For real $T\ge0$ let $F(T)$ be the largest $N_z(a)$ over all such hosts, repeated types and single sites subject to $p(a)+v(a)\le T$, using zero for an empty class.

**Theorem.** As $T\to\infty$,
$$
                      F(T)=\Theta\!\left((T/\ln T)^2\right).
$$
The host length is unrestricted. The [large-breadth extension](high-breadth.md) separately shows how one exceptional type can still have very many pivots when almost every host mask is unique. Neither result is about an average over types or about a specified greedy trajectory.

## 2. Upper bound

For a pivot at $z$ its two slot ranks
$$
                   (B_{x(z)}(Y),C_{y(z)}(Y))
$$
determine the enlarged type: insert after the first number of entries with new relative value one more than the second number. Uniqueness recovers the entire enlarged mask, and erasing the inserted entry recovers $Y$. Thus, with $r=|R_{x(z)}(a)|$, $s=|V_{y(z)}(a)|$,
$$
                         N_z(a)\le rs .                            \tag{1}
$$
This injection actually holds across all pivot sites for the same base type, since the inserted entry is specified by position.

If $|R_g(a)|=r$ then $r\le g+1$ and
$$
 r\le(j+1)|R_{g-j}(a)|\quad(0\le j<r),
 \qquad p(a)\ge r\left(\sum_{i=1}^r\frac1i-1\right).              \tag{2}
$$
Indeed a prefix count $j$ sites earlier has only $j+1$ possible continuations. Sum the resulting excess bounds at the $r$ distinct gaps. The same argument applies to $s,v(a)$. In particular the integer maximum defining $F$ is finite. If $T\ge e^4$ and $r\ge\sqrt T$, then $T\ge r(\ln(r+1)-1)\ge r(\ln T)/4$; smaller $r$ also obeys $r\le4T/\ln T$. Apply this to both factors of (1).

## 3. A single cut with many uniquely occurring ranks

Use standard inflation notation $\rho[A_1,\ldots,A_k]$: replace each entry of $\rho$ in position order by a block with pattern $A_i$ on consecutive positions and consecutive values, with the blocks ordered in value as prescribed by $\rho$. A direct split has a nonempty initial segment strictly below the entire nonempty remainder; a skew split has it above. Complementation (bar) reverses values only.

An interval in a permutation occupies consecutive positions and consecutive values. A simple permutation here has length at least four and no intervals of lengths between two and one less than its length. In any occurrence, the entries selected from a host interval form an interval in the occurrence if nonempty. Consequently a simple pattern occurring across several inflation blocks uses at most one site per block.

Let $c_h=2h+6$ and let $\tau_h$ be the evens in increasing order followed by the odds in increasing order on $[c_h]$, for $h\ge0$. This is simple: a nonsingleton consecutive segment confined to one half misses an intermediate value, while one crossing the halves contains both extremes.

Set
$$
 \beta=\tau_0[21,21,21,21,21,21],\quad
 \pi_0=12[\beta,\beta],\quad H_0=2413[\beta,\beta,\beta,\beta].
$$
For $h\ge1$ put
$$
 \begin{aligned}
 A&=\overline{\pi_{h-1}},\qquad B=\overline{H_{h-1}},\\
 \pi_h&=132[A,\tau_h,A],\\
 H_h&=14253[A,\tau_h,B,\tau_h,A].
 \end{aligned}                                                     \tag{3}
$$
Then $n_h=|\pi_h|=34\cdot2^h-2h-10$ and $|H_h|=2n_h$ by $n_0=24$, $n_h=2n_{h-1}+c_h$. Every simple subpattern of $\pi_h,H_h$ has size at most $c_h$: use the inflation observation recursively, noting the outer skeletons have at most five sites and complementing preserves simplicity.

**Cut lemma.** The occurrences of $\pi_h$ in $H_h$ number $5\cdot2^h-2$. At gap $n_h$ at least $2^h$ different counts strictly between $0$ and $n_h$ each identify exactly one occurrence. The rank costs $p_h,v_h$ of this fiber satisfy
$$
                      p_h+v_h\le(192+408h)2^h.                     \tag{4}
$$

**Base case.** Every proper interval of $\beta$ has size at most two. Indeed if it meets several of the six blocks of size two, the set of blocks met is an interval of $\tau_0$, hence all six. The four interior blocks are then fully included and contain both extreme value blocks, forcing the entire permutation. Thus an occurrence of $\beta$ in $H_0$ cannot span several of the four host blocks: four proper pieces would cover at most eight sites instead of twelve. The two copies in $\pi_0$ therefore occupy an increasing pair of whole blocks. In $2413$ there are just three such pairs, with cut counts $0,12,24$. At each of 48 nonzero gaps either excess is at most two, giving (4).

**The root choices.** In (3) write $n=n_{h-1}$, $c=c_h$. The pattern $A$ has no direct split, since $\pi_{h-1}$ has a direct split and so cannot have a skew split. Also $A$ has no skew split with initial part of length at most $c$. Equivalently, $\pi_{h-1}$ has no such early direct split. At $h=1$ its initial $\beta$ is directly indecomposable of size $12>8$ (no split through a descending pair or between blocks of $\tau_0$). At $h\ge2$ its first block $\overline{\pi_{h-2}}$ is directly indecomposable of size $n_{h-2}>c_h$.

The middle marker $\tau_h$ of $\pi_h$ must occupy exactly the left or the right marker in $H_h$. It cannot span several blocks, since $c>5$, or occur in any other block by the preceding simple-size bound.

* If it uses the left marker, the low initial copy of $A$ is forced by length. The right marker is higher than the chosen marker and cannot be used. The final copy of $A$ in the occurrence must lie wholly in $B$ or wholly in the final host block: a mixture would give a direct split.
* If it uses the right marker, the final host block is forced. The initial copy of $A$ in the occurrence must either be the entire low block or avoid it, again by direct indecomposability. In the latter case the left marker cannot supply the whole copy since $c<n$. Taking a nonempty piece of that marker followed by entries of $B$ would give a forbidden skew split with initial length at most $c$. So this copy lies in $B$.

All four alternatives are legal by the displayed order of the host blocks. Two use one occurrence in $B$ and two omit $B$ entirely. The number of occurrences thus satisfies $f_h=2f_{h-1}+2$, $f_0=3$. The position cut is the central cut in $B$. If an old interior count $u$ was unique, it produces the two unique counts $u$ and $n+c+u$. The two choices omitting $B$ give only $n$ and $n+c$, and neither can interfere. This proves the count assertions.

**Cost.** At a gap inside $B$, the position counts are contained in two translates of the old set of counts at that gap, together with two possible extra values. The same statement holds for value counts: $B$ is one consecutive value block, and the reversal of its values replaces the old count at the reflected gap by $n$ minus that count. In either order the new excess is at most twice the corresponding old excess plus three. At any gap outside $B$ there are at most four possibilities, since each of the four alternatives fixes the counts in every complete block and fills or omits each outer block. Classify nonzero gaps by the preceding site; reflected endpoint excesses are both zero. Therefore
$$
 p_h+v_h\le 2(p_{h-1}+v_{h-1})+12n_h .
$$
Iterating with $n_h\le34\cdot2^h$ proves (4).

## 4. Two independent cuts and one pivot

Let $n=n_h$, $C=c_{h+2}$, and $\Gamma=\tau_{h+2}$. Put
$$
 \begin{aligned}
 Q_h&=123[H_h,\Gamma,H_h^{-1}],\\
 a_h&=123[\pi_h,\Gamma,\pi_h^{-1}],\\
 L_h&=|Q_h|=4n+C=136\cdot2^h-6h-30 .
 \end{aligned}
$$
Add one site $z$ to $Q_h$ after $n$ positions, with $3n+C$ old sites below it in value. Denote the result by $P_h$. The site is before the separator $\Gamma$ in position and above it in value.

Every occurrence of $a_h$ in $P_h$ avoids $z$. Otherwise the entry assigned to $z$ would be among the first $n+1$ in the pattern and have at most $n$ larger entries, impossible: the first $n+1$ have ranks at most $n+2$ in a pattern of length $2n+C$, $C\ge10$. In $Q_h$ the separator must occupy its full host block by simplicity and the size bound $c_h$ for the two other blocks (inversion preserves simplicity). Thus the occurrences form the Cartesian product of the two component fibers with the separator fixed.

Choose independently any of the $2^h$ distinguished ranks from the cut lemma on each side, using transposition on the right. The number of selected sites before $z$ is the chosen left count; the number below $z$ is $n+C$ plus the chosen right count. Each pair specifies exactly one base occurrence. After adding $z$ the enlarged pattern occurs only once: in any occurrence, erase its designated inserted position. The remaining occurrence of $a_h$ uses the entire separator. The erased site had to be before and above that separator, hence was $z$. Its two ranks then force the base. We have proved
$$
                              N_z(a_h)\ge4^h.                       \tag{5}
$$

Before adding $z$ the two rank costs are each $p_h+v_h$ by the fixed block sizes and transposition. Adding $z$ leaves the fiber unchanged and duplicates one gap per order with excess at most $n$ in each. Thus
$$
            p(a_h)+v(a_h)\le2(p_h+v_h)+2n\le1000(h+1)2^h.          \tag{6}
$$

For any $T\ge1000$ take the largest $h\ge0$ with $1000(h+1)2^h\le T$. Then $T<2000(h+2)2^h$ and $h\le\log_2 T$. Equations (5)–(6) give the lower bound for **all** sufficiently large $T$. This proves the theorem.

See the [finite checks and sources](reproduction.md) and a separate [elementary asymmetric example](asymmetry.md).
