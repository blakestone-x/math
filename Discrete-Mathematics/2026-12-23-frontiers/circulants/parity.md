# A symmetric variant of the Jia–Shen parity construction

**INFORMAL PROOF** · 23 December 2026. [Internal review](parity-audit.md) completed.

The intended conclusion for undirected circulants of diameter two is

$$\liminf_{d\to\infty}\frac{CC(d,2)}{d^2}\ \ge\ \sqrt2-1.$$

The setting requires cyclic groups and symmetric sets. [Jia and Shen](https://arxiv.org/abs/2612.32407) proved this coefficient for directed circulants. In their projection construction the two signs of a generator would have to carry the same slope. That loses half the slopes if we project only to the two new coordinates. Here we first spread the labels uniformly in an auxiliary odd quotient, orient the generators coherently within each opposite pair of classes, and reuse slopes *between* classes. This leaves few missing sums and few missing projection values simultaneously.

## 1. Approximate signed lists

Use lists of pairs $\pm b_i$ in $\mathbb Z_w$, allowing repetitions and self-opposite entries, with size $d$ counting both signs every time. Call $c>0$ attainable if along a sequence of such lists, $d$ tends to infinity, $w/d^2\to c$, and all but $o(w)$ targets are expressible by adding two entries. Requiring different indices $i$ loses at most $2d$ extra targets. We may start with $c=1/16$ by taking the two lists of $k$ base-$k$ digits at places $1,k$ in $\mathbb Z_{k^2}$ and their negatives.

We show that attainability of $c$ implies attainability of $2c/(1+c)^2$ with even group orders. Iterating from $1/16$ gives values increasing to the positive fixed point $\sqrt2-1$, as this map is increasing on $[0,1]$. For each such value with even orders, §4 of the [companion proof](proof.md) converts the approximate lists into exact graphs of every sufficiently large degree, with lower limiting coefficient at least that value. There, using a budget instead of the actual cardinality is valid since the initial set size is bounded above by the budget and below by $(1-o(1))\sqrt{w}$.

## 2. A lift used twice

We record [Jia–Shen, Lemma 3](https://arxiv.org/pdf/2612.32407#page=2) in the form needed here. For any fixed $w$ and slope bound $b$, let $L$ be an even multiple of $w$ and all $1,\ldots,b$, and let $P$ tend to infinity coprime to $L$. Set $Q=P-L$, $D=3bL$, $I=[-D,Q+D)\cap\mathbb Z$. The group $\mathbb Z_w\times\mathbb Z_Q\times\mathbb Z_P$ is cyclic by pairwise coprimality. For a chosen sign representative $a$ and slope $1\le i\le b$, lift the pair $\pm a$ to all pairs

$$\pm(a,u,iu),\qquad u\in I.$$

Two base entries of distinct slopes, with any chosen signs, fill the whole fiber over their sum. Indeed for slopes $i\ne j$ and any $0\le x<Q$, $0\le z<P$, we may solve $u+v\equiv x$, $iu+jv\equiv z$ modulo $Q$ with $0\le u,v<Q$. Write $iu+jv=z+Qe$, so $|e|\le 3b$ for large $P$. Replace $(u,v)$ by $(u-h,v+h)$ with $h=Le/(j-i)$ integral of magnitude at most $D$. The weighted sum is now $z+Pe$. Thus $I,I$ suffice, and replacing either interval by $-I$ translates the image, preserving coverage.

## 3. Spreading and orienting

Fix one list of length $d=2t$ in $\mathbb Z_w$ from a sequence attaining $c$. Let $\eta$ be the missing fraction for distinct indices, so $\eta\to0$ down that sequence. Choose an odd prime $\ell>t$ with $\ell\nmid w$, tending to infinity along the sequence. First apply §2 with slopes $1,\ldots,t$, one per opposite pair, and $L=\mathrm{lcm}(2,w,1,\ldots,t)$. Take $P$ through powers of $\ell$. Denote the new cyclic group by $G$, of order $W=wQP$, and the new list length by $s=d(Q+2D)$. At most $\eta W$ targets are missed. As $P$ increases with the old data fixed, $W/s^2\to w/d^2$.

Project $\pi:G\to\mathbb Z_\ell$ via the last coordinate. The number of signed entries in each class $a$ is $s/\ell+O(d)$, since every slope is invertible modulo $\ell$ and the parameters are consecutive. For each unordered pair $\{a,-a\}$ with $a\ne0$, choose one of the two classes, say $a$, and orient every list pair over these two classes so its chosen representative lies over $a$. The number $n_a$ of such pairs is $s/\ell+O(d)$. The class zero contains $s/(2\ell)+O(d)$ pairs, oriented arbitrarily.

Assign slopes $1,\ldots,n_a$ injectively inside each class pair, reusing the same slopes for other class pairs. Do likewise within class zero. Each slope occurs on at most $(\ell+1)/2$ opposite pairs. Choose an odd prime $p$ exceeding the maximum assigned slope, with $p\nmid W$ and $p\sim s/\ell$ as $P\to\infty$ with $w,d,\ell$ fixed. This follows from the prime number theorem since $W=O(s^2)$ has at most two distinct prime factors exceeding the maximum slope for large $s$.

## 4. Second lift and projection

Apply §2 to $G$ with these slopes, $L'=\mathrm{lcm}(2,W,1,\ldots,p-1)$ and $P'$ tending to infinity through powers of $p$. Put $Q'=P'-L'$, $D'=3(p-1)L'$. The new cyclic group $G'=G\times\mathbb Z_{Q'}\times\mathbb Z_{P'}$ has order $m=WQ'P'$. Denote the new symmetric list by $Y$ and its length by $v=s(Q'+2D')$.

The fraction missed by $Y+Y$ is at most

$$\eta + O(s\ell/W).$$

Indeed among the $s^2$ ordered pairs of signed entries at the preceding stage at most $s(\ell+1)$ have equal slopes, including self-pairs. Every target with a different-slope representation has its entire fiber covered.

Use the surjection

$$G'\longrightarrow \mathbb Z_\ell\times\mathbb Z_{Q'}\times\mathbb Z_p,\qquad
 (g,u,z)\longmapsto(\pi(g),u,z\bmod p).$$

Its kernel $X$ has odd index $J=\ell Q'p$ since $L'$ is even. In the projection of $Y$, for each oriented nonzero class $a$ and every $0\le x<Q'$ with $p\nmid x$, we see

$$(a,x,kx\bmod p),\qquad 1\le k\le n_a.$$

These are $n_a$ different points. The opposite class $-a$ has the same total coverage by symmetry, with the horizontal residue negated. Counting the zero class as entirely missing, the fraction missed by $X+Y$ is at most

$$1/\ell + \max_{a\ne 0}(1-n_a/p) + 1/p + 1/Q',$$

where the maximum is over the selected nonzero classes. The reason for orienting all representatives coherently was precisely to enable the common choice $u=x$ in a selected class.

## 5. Parity and limits

Under any cyclic identification of $G'$ with $\mathbb Z_m$, $X$ is the subgroup of multiples of $J$. In $\mathbb Z_{2m}$ put

$$E=\{2x-J:x\in X\}\ \cup\ \{2y:y\in Y\}.$$

The first part is odd and symmetric by $x\mapsto J-x$. The second part is even and symmetric. For conversion to a list of opposite pairs, repeat any self-opposite entry of the first part, costing at most two extra entries. Even targets have at most the missing fraction of $Y+Y$ and odd targets at most that of $X+Y$.

Take limits first in $P'$, then $P$, then along the initial sequence in $d$, choosing a diagonal sequence. The two missing fractions above tend to zero. We have

$$\frac{m}{v^2}\sim\frac{W}{s^2}\to c,\qquad
  \frac{|X|}{v}=\frac{WP'}{\ell p\,s(Q'+2D')}\sim\frac{W}{s^2}\to c.$$

Thus $2m/(v+|X|+O(1))^2\to 2c/(1+c)^2$, as required.

The only asymptotic number theory used is the existence of primes in fixed relative intervals. All subsequent issues of completing degrees and making the covers exact are addressed by §4 of the [companion proof](proof.md).
