# Minimum cylindrical breadth forces toroidal separation and an initial binary insertion tree

## Statement

A circular word on $0,\ldots,m-1$, $m\ge2$, has position $p_i\in\mathbb Z_m$ for value $i$. Write $\|x\|_m$ for cyclic distance to $0$. Its **cylindrical breadth** is
$$
 B=\min_{i<j}\big(j-i+\|p_i-p_j\|_m\big).
$$
Only positions wrap. The **toroidal breadth** also replaces $j-i$ by $\|j-i\|_m$. A legal insertion places the next maximum $m$ in any one gap and leaves cylindrical breadth at least the specified threshold.

**Theorem.** Let $r\ge3$ be an integer, $t=\lfloor r/2\rfloor$ and $N=\lceil r^2/2\rceil$.

1. A circular word of cylindrical breadth at least $r$ exists exactly for $m\ge N$. Every such minimum word ($m=N$) already has **toroidal** breadth at least $r$. Normalize by rotation to $p_0=0$. The possibilities are precisely
$$
 \begin{array}{ll}
 r=2t: &p_i=\pm\big(i+2t\pi(i\bmod t)\big)\pmod N,\\
 r=2t+1: &p_i=\pm ri\pmod N ,
 \end{array}                                                     \tag{1}
$$
with a single global sign and $\pi$ any permutation of $0,\ldots,t-1$ fixing $0$. The normalized counts, retaining orientation, are $2(t-1)!$ and $2$ respectively. For indexed words multiply by $N$.

2. From **any** such minimum word there exist indefinite legal insertions. For each $s=0,\ldots,t-2$, after **any** legal history of $s$ steps exactly two gaps accept $N+s$: the two adjoining the original value $s$. Thus the first $t-1$ levels form a full binary tree. This is sharp. At step $t$ (inserting $N+t-1$), for $t\ge2$ there are either two or three legal gaps. Among all normalized minimum words and all their $2^{t-1}$ histories the fraction with a third choice is
$$
 \begin{cases}
 t/(2(t-1)),&r=2t,\\
 1/2,&r=2t+1 .
 \end{cases}                                                     \tag{2}
$$
Section 4 gives the exact third-gap test. For $r=3$ the first insertion has three choices.

The toroidal constructions and their classification *under toroidal separation* have precedents in the interleaver, Lee code and prolific permutation literature; see [sources](sources.md). The cylindrical hypothesis is weaker. We prove its automatic upgrade at the threshold using finite windows, then use the same tight windows for growth. No optimality for a greedy all-layer pattern objective is asserted.

## 1. Tight windows

If $B\ge r$, consecutive values give $\lfloor m/2\rfloor\ge r-1$, hence $m\ge r$. Take $r$ consecutive values and label them locally $0,\ldots,r-1$. Read their positions in cyclic order. Each directed gap between successive labels $a,b$ is at least $r-|a-b|$. The sum of $|a-b|$ over this cycle is at most
$$
 \sum_{j=1}^{r-1}2\min(j,r-j)=\lfloor r^2/2\rfloor :
$$
each cut after the $j$ smallest labels is crossed at most twice per vertex on its smaller side. The directed gaps therefore sum to at least $r^2-\lfloor r^2/2\rfloor=N$.

Now suppose $m=N$. In each such window every directed gap is exactly $r-|a-b|$ and every cut bound is tight. No two of the smallest $t$ labels are neighbors, and similarly for the largest $t$. If $a,b$ are the neighbors of $0$, then $a,b\ge t$. Delete $0$ from the list, keeping positions unchanged. The merged directed gap has excess
$$
 (r-a)+(r-b)-(r-|a-b|)=r-2\min(a,b)
$$
above its required lower bound. It is nonnegative. More explicitly, for the remaining $r-1$ consecutive labels the sum of gap lower bounds is at least $r(r-1)-\lfloor(r-1)^2/2\rfloor$, equal to $N$ for even $r$ and $N-1$ for odd $r$. Every unmerged gap is still tight. Thus the sole possible excess is zero for even $r$ and at most one for odd $r$, hence exactly one in the latter case by parity. This includes the two directed gaps remaining when $r=3$. In both cases $\min(a,b)=t$.

Put $d=r-t$. The two positions for labels $0,t$ consequently differ by $\pm d$. Reversing labels gives the same for $r-1-t,r-1$. Starting windows at $0,\ldots,N-r$ shows that
$$
 p_{i+t}=p_i\pm d\pmod N \quad(0\le i<N-t):                 \tag{3}
$$
the two arguments cover $0\le i\le N-r$ and $r-1-t\le i\le N-1-t$, respectively, with no gap. The sign is fixed on each residue chain modulo $t$ by injectivity: a reversal of step would repeat a position. If two residues $0\le i<j<t$ had opposite signs, consider $p_{j+at}-p_{i+at}$ for $0\le a<t$. These give $t$ points with directed spacings $2d$ except for one spacing $2d$ or $2d+1$, since $N=2td$ or $2td+1$. One point has integer cyclic norm at most $d$, whereas the original value difference $j-i<t$ requires at least $d+1$. Thus reflect positions if necessary to take all steps positive.

## 2. Rigidity and existence

**Even case.** For $0\le i<j<t$, put $\delta=j-i$, $q=p_j-p_i\bmod N$ in $[0,N)$. Then $2t-\delta\le q\le N-2t+\delta$, so $q>t$. Comparing $j$ with $i+t$ gives $\|q-t\|_N\ge t+\delta$, hence
$$
                 2t\le q-\delta\le N-2t.
$$
Thus the $t$ residues $p_j-j$ for $0\le j<t$ have spacing at least $2t$ around a circle of length $2t^2$. They are equally spaced, and include $0$. Equation (3) now gives (1).

Conversely the positive-sign formula fills the residue chains modulo $t$ bijectively, and reflection preserves this. Compare two indices with forward cyclic difference $0<\delta<2t$. At $\delta=t$ the cyclic position distance is $t$; otherwise the $\pi$ term changes by a nonzero multiple of $2t$ modulo $N$, of norm at least $2t$ before adding $\delta$. This yields toroidal breadth at least $2t$.

**Odd case.** Now $d=t+1$ and $N=2t(t+1)+1$. Multiply the positions by the inverse of $d$ modulo $N$. By (3) the residue chains become disjoint consecutive intervals covering the circle. The chain starting at $0$ has length $2t+3$, the others $2t+2$. Therefore for $1\le j<t$,
$$
 p_j\equiv d\big(1+(2t+2)k_j\big)\equiv d+r k_j\pmod N,
$$
with the $k_j$ permuting $1,\ldots,t-1$. If $1\le i<j<t$ have $k_j=k_i+1$, then $p_j-p_{i+t}\equiv r-d=t$, impossible since the value difference $i+t-j$ requires distance at least $d+j-i$. Consecutive $k$-values therefore occur in descending index order, so $k_j=t-j$. This also holds for the empty or singleton list. Since $rt=N-d$, we get $p_j=-rj\bmod N$, first for the initial labels and then by (3) for all.

Conversely $\gcd(r,N)=1$ as $r^2=2N-1$. For $1\le\delta\le t$, both $\delta+r\delta$ and $\delta+N-r\delta=N-2t\delta$ are at least $r$. For $t+1\le\delta\le2t$ we have $N<r\delta<2N$ and both $\delta+r\delta-N$ and $\delta+2N-r\delta$ are at least $r$, by their endpoint values. This proves the toroidal bound for either sign. In both parities $p_t$ distinguishes the two step directions, and in the even case the first $t$ entries recover $\pi$. This gives the counts.

**All larger lengths.** Replace each base slot $i$ by a block containing all present labels congruent to $i\bmod N$, in any order. For equal residues the value difference alone is at least $N$. For different residues each positional arc has at least its length in the base circle, and the linear value difference is at least the cyclic distance of the residues. Thus the toroidal bound on the base gives the cylindrical bound on the result. Inserting each new maximum into its own block gives an indefinite history.

## 3. The forced binary levels

Suppose $0\le s\le t-1$ and the first $s$ insertions, if any, have followed the two-gap rule. At this point each old slot $i<s$ has been doubled, with companion $N+i$ next to $i$. The other slots are singletons. The new maximum is $N+s$.

On the original circle consider the $r$ slots with residues $s-j\bmod N$, in this paragraph **labeled by $j$**, $0\le j<r$. Because the base is toroidal, this is a tight window as in §1 even across the seam. For $j=1,\ldots,r-1$ the representative in slot $j$ is the actual value $N+s-j$, at value distance $j$ from the prospective maximum. For $j=0$ mark the original value $s$, at value distance $N$. No other old value can constrain the insertion. Inserting a point never decreases old cyclic distances.

The doubled slots are exactly labels $1,\ldots,s$ in this window. They are low labels and no two are adjacent in the window. A directed arc between successive marked representatives $j,k$ now has length
$$
                       D=r-|j-k|+e,
$$
where $e=1$ if a doubled endpoint has its unmarked member on this arc, and $0$ otherwise. This follows because **all** doubled slots are marked in the window and none is internal to such an arc. Insertion into a gap of the arc splits its new length $D+1$ into two positive distances along the arc.

If one endpoint is $0$, the other label $j$ is at least $t$ and neither is doubled. One needs at least $r-j=D$ steps to $j$, so insertion must be immediately beside $0$. Both such choices are legal by the block construction. If neither endpoint is $0$, their two requirements give
$$
                   2\min(j,k)+e\ge r-1.                     \tag{4}
$$
For $r=2t$, this is impossible unless the smaller label is $t-1$ and $e=1$, since the two halves alternate. This requires $s=t-1$.

For $r=2t+1$ condition (4) requires both labels at least $t$. Orient the base positions so that the position of label $j$ relative to $0$ is $-rj\bmod N$. For $t\ge2$ the order begins
$$
                0,\ t,\ 2t,\ t-1,\ 2t-1,\ldots,1,\ t+1
$$
around the circle: equivalently after $0$ list the pairs $(a,t+a)$ for $a=t,t-1,\ldots,1$. This follows from the explicit positions $d+r(t-a)$ of labels $a=1,\ldots,t$, with their partners $d$ steps later. Only the arc $t$ to $2t$ qualifies. It has length $t+1$, and the split is forced: $t+1$ steps from $t$, then one step to $2t$. The next label $t-1$ would be $1+t$ steps away along this direction unless its doubled slot puts the unmarked member first, so it would fail the required $t+2$. Again $s=t-1$ is necessary. This proves the binary rule inductively through the first $t-1$ insertions.

## 4. The first extra choice

Take $s=t-1$, $t\ge2$. Label $t-1$ now consists of original value $0$ and representative $N$. To check a candidate below, travel from it in **each** direction to the marked labels. Once at least $r$ steps have accumulated that direction needs no further checks. It is not enough to check just the two immediately bounding labels.

**Odd.** In the orientation of §3 the forced slot just before label $2t$ works exactly when $N$ follows original $0$ within their block. Indeed then label $t-1$ is $t+2$ steps away as needed, and the following representative $2t-1$ is at least $t+1$ further. In the other direction label $t$ is $t+1$ steps away, followed by label $0$ at a further $t+1$ steps. This proves sufficiency as well as necessity. Exactly half the histories meet the test.

**Even.** Orient positions so the label steps $j\mapsto j+t$ go forward by $t$ in the base. The base order consists of pairs $(a,t+a)$, in some cyclic order of the low labels $a=0,\ldots,t-1$. Indeed (1) applied after the toroidal relabeling gives low positions $a+2t\pi(a)$ relative to label $0$, and their partners $t$ steps later in the same length-$2t$ block. Let $a$ and $b$ be the predecessor and successor of $t-1$ in this cyclic low order, allowing $a=b$ for $t=2$.

The only candidate by (4) lies on the side of representative $t-1$ occupied by its unmarked companion. In either case equality holds in (4), so the split is unique.

* If $N$ follows original $0$, the arc is from $t+a$ to $t-1$. The new distances along it are $t-a$ and $t+1$, respectively. Toward $t-1$ the following high label is at least $t$ steps further, so this direction is clear. Toward $t+a$ the preceding low label $a$ is at least $t$ further, hence at distance at least $2t-a$, sufficient (label $0$ itself is unconstrained). If the low label preceding $a$ is $c$, the next high label $t+c$ in this direction is another $t+a-c$ or more steps away, so the accumulated length is at least $3t-c>2t$. Thus the choice is legal.
* If $N$ precedes original $0$, the arc is from $t-1$ to $2t-1$ with new distances $t+1$ and $1$. Toward $t-1$ the preceding high $t+a$ is at least $2t-1-a\ge t+1$ further. Toward $2t-1$, label $b$ is reached in at most $1+(1+b)+1=b+3$ steps, since the base gap to $b$ is $1+b$ and its block adds at most one. For $1\le b\le t-2$ this is less than $2t-b$, so the candidate fails. For $b=0$ there is no constraint at that label; its partner $t$ is reached at distance $2+t$, and the next low label $c$ is at least $t+c$ further. Hence the candidate works exactly for $b=0$.

The base change of labels $j\mapsto s-j\bmod N$ and renormalization of the position origin are a bijection on normalized toroidal minimum circles, since this amounts to relabeling and a uniquely determined rotation. Consequently the cyclic low order after choosing the positive-step orientation is uniform over the $(t-1)!$ orders starting at $0$, by (1). The fraction with $b=0$ is $1/(t-1)$. Independently, half the histories put $N$ after original $0$ in that orientation, by the first binary choice. This gives $1/2+1/(2(t-1))$ as claimed.

For $r=3$ there are five base gaps and only those two incident to the current maximum are forbidden. This finishes the proof. $\square$

## Two pattern interpretations

* For $k\ge1$ every linear rotation is individually $k$-prolific exactly when $B\ge k+2$: apply [Bevan–Homberger–Tenner, Theorem 2.25][B] to every cut, noting that each pair's shorter arc is realized by a suitable cut. Here $m>k$; distinctness is within each cut, not between different cuts.
* For $\ell\ge1$, $m\ge\ell+2$, being $\ell$-prolific among cylindrical king permutations is equivalent to $B\ge\ell+3$ by [Bagno–Eisenberg–Reches–Sigron, Theorem 6.2][CK]. The required patterns after deleting $\ell$ letters are distinct and themselves have no cyclically adjacent consecutive values. Thus the corresponding minimum size is $\lceil(\ell+3)^2/2\rceil$, with (1) giving all minimum words. The first interpretation has the same conclusion with $r=k+2$.

These are conditions on individual deletion layers. The legal histories here preserve a fixed threshold, not necessarily a global pattern-count maximizer. Nor do they enumerate arbitrary words of length above the minimum.

[B]: https://arxiv.org/pdf/1608.06931v3#page=11
[CK]: https://ecajournal.haifa.ac.il/Volume2022/ECA2022_S4PP5.pdf#page=11
