# Independent adversarial audit of the parity construction

**Verdict.** I found no mathematical gap. The argument establishes the coefficient $\sqrt{2}-1$ as a lower bound for the liminf through **all** exact degrees for undirected diameter-two circulants. The proof uses only §4 of the companion argument. It does not depend on that argument's seed or mixed-radix construction. This is an informal mathematical check, with separate finite tests below.

I checked `parity.md` at SHA-256 `95c22f75d6a5e8aae54c5c84088c6883e8001c51fdaeac4f7d0d93ec3f6d7496` and §4 of `proof.md` at `e602af9a77149ecf9491f4c65729905ea91b6fd13def2565711bbbb4828ebbe5`. Jia and Shen, arXiv:2612.32407v1, Theorem 1 and Lemma 3 on pp. 1–3, give the directed lower bound and the lifting calculation cited. The modified signed lift is justified independently below.

The hashes identify the review drafts, before editorial changes to the links, review status and choice of the already specified interval in §2 of the companion proof.

## The two lifts and lost sums

1. The initial digit lists have length $4k$ with signs and cover every residue using one index from each position. For any signed list of length $d$, sums using the same opposite pair twice have at most $d+1$ values, namely zero and the signed doubles. Repetitions and self-opposites do not increase this bound.
2. In either lift, $L$ need only be a common multiple of $2,w,1,\ldots,b$. The displayed lcm choices suffice. With $P>L$ coprime to $L$, the CRT factors $w,Q,P$ are pairwise coprime, and $j-i$ is invertible modulo $Q$. For $P>2L$ the integer $e$ in the draft satisfies $-2<e<2b$. Moving $(u,v)$ by $(-h,h)$ therefore stays in the stated interval and adds exactly $Le$ to the weighted sum. Replacing either interval $I$ by $-I=I+(1-Q)$ translates its image in both auxiliary coordinates. This works separately for every choice of signs, even if the underlying residues coincide.
3. With $\ell>t$ prime and $\ell\nmid w$, each first slope is a unit modulo $\ell$ and $\ell$ divides $P$. Each signed input contributes $|I|/\ell$ occurrences up to an error of one per class. For $a\ne0$, every indexed pair meeting $a$ has exactly one member in it. Hence its count $n_a$ is $s/\ell+O(d)$ **without a factor of one half**. Zero has half the signed count. All orientations are per indexed pair, which remains valid for repeated group elements.
4. Fix $d,w,\ell$ before increasing $P$. The largest slope $N$ is asymptotic to $s/\ell$ and $N^3>W$ eventually. At most two distinct primes larger than $N$ can divide $W$. The prime number theorem puts the first three primes above $N$ at $(1+o(1))N$, so a suitable $p$ exists. In particular $p$ is coprime to $L'$.
5. For each signed entry there are at most $\ell+1$ signed partners of equal slope, since a slope occurs on at most one opposite pair per class pair, including zero. Every newly discarded sum consumes at least one such ordered pair. This bounds the fraction of discarded base residues by $s(\ell+1)/W$, even when some group elements have several indexed occurrences. Each remaining represented residue gets its whole fiber by the second lift.

## Projections and parity

The second projection is a surjective homomorphism with index $J=\ell Q'p$. The missed fraction of $X+Y$ equals the missed fraction in this image because all fibers have the same size. In each selected class $a$, the choice $u=x$ gives $n_a$ different third coordinates whenever $0\le x<Q'$ and $p\nmid x$. Thus at least $n_a(Q'-\lceil Q'/p\rceil)$ images occur in that class. Negation bijects those images with images over $-a$. This argument needs equality of **total counts** in those two classes. In particular there is no assumption that the canonical representative of $-x$ modulo $Q'$ remains nonzero modulo $p$. Discarding class zero entirely now gives the claimed bound.

Since $L'$ is even and $P'$ odd, $J$ is odd. The subgroup of index $J$ in $\mathbb Z_m$ contains $J$, so $x\mapsto J-x$ permutes $X$. The two maps $u\mapsto2u$ and $u\mapsto2u-J$ biject $\mathbb Z_m$ onto the even and odd classes of $\mathbb Z_{2m}$ respectively, regardless of the parity of $m$. The odd coset is symmetric and has at most one self-opposite entry, $m$ when $m$ is odd. The even part carries the full indexed list $2Y$, preserving repetitions. Thus a budget $v+|X|+O(1)$ is valid. Even sums contain $2(Y+Y)$ and odd sums equal $2(X+Y)-J$.

## Quantifiers

For fixed $d,w,\ell,P,p$, letting $P'$ grow gives $m/v^2\to W/s^2$ and $|X|/v\to W/(s\ell p)$. Next $P\to\infty$ with $d,w,\ell$ fixed makes both limits $w/d^2$, makes $s(\ell+1)/W\to0$, and makes every $n_a/p\to1$ for selected nonzero classes. Only after these choices must $\eta$ and $1/\ell$ tend to zero. Equivalently, for the $j$th initial example one can first choose $P$ to make all its error terms $<1/j$, then choose $P'$ with those data fixed to do the same for the remaining terms. The rapidly growing lcm causes no uniformity requirement. The new order is even. Iterating the map $f(c)=2c/(1+c)^2$ from $1/16$ increases to $\sqrt2-1$. The final liminf dominates each **fixed** iterate, which suffices.

## Transfer through every exact degree

After removing duplicates the support has size at most the budget $d$ and at least $\sqrt{(1-o(1))n}$. Deleting the zero and possible involution loses at most $2d$ targets, and discarding same-pair representations loses at most $d+1$ further targets. Thus the remaining number $K$ of holes is $o(d^2)$.

Fix one such example. For $g_i=L+iq$, $q\equiv1\pmod L$, the displayed $u,v$ satisfy $u+v=LA$, $iu+jv=L^2B$. All targets occur because $L^2$ is a unit modulo $q^2$. Write $U=\lfloor u/q\rfloor$, $V=\lfloor v/q\rfloor$. Replacing both coefficients by remainders removes $Lq(U+V)$ modulo $q^2$, restored by $C(g_i-g_j)$ with $C=L(U+V)/(i-j)$. Since $-1\le U+V\le L-1$, the interval $[-L^2,q+L^2)$ suffices for all pairs. A change of signs translates the two interval images. The fiber parameter in $\mathbb Z_{nq^2}$ is modulo $q^2$ without any coprimality assumption on $n,q$.

With $r=\lceil\sqrt K\rceil>0$ the decomposition $z=qrj+\ell$ for $0\le z<q^2$ fits the specified ranges. Before symmetrization the repair uses at most $2rq+K$ entries. A common translation and its opposite have at most $4rq+2K$ forbidden choices, less than $nq^2$ eventually. For $K=0$ omit this step. An explicit upper bound for the even size after adjoining negatives is
$$U(q)=(d+4r)q+2dL^2+2K.$$
The largest $q\equiv1\pmod L$ with $U(q)\le D'-1$ equals $D'/(d+4r)+O(1)$ for the fixed example. Even $n$ guarantees an unused involution. Adding it for odd $D'$ and padding by unused pairs gives exactly $D'$. For large $D'$ we have $D'<nq^2-1$, which rules out diameter one. The liminf for this fixed example is at least $n/(d+4r)^2$. Now $r/d\to0$ along the approximate sequence. No simultaneous uniformity in $L,K$ is needed.

## Finite checks

I tested the stages separately in Python. The lcm parameters of a full iterated example grow too quickly for a direct enumeration.

- For $(w,t,\ell,P)=(2,2,3,9),(4,3,5,125),(6,4,5,125),(9,3,7,49)$, I enumerated all distinct slope pairs and all four sign choices, checking the full product of horizontal and vertical residues and the first class counts.
- For $(W,\ell)=(5,5),(10,5),(7,7),(14,7)$, I used $p=3,P'=27$, selected classes $0\le a\le(\ell-1)/2$, and representatives $a+(k-1)\ell\bmod W$ with slopes $k=1,2$. I also tried deleting all of class zero and slope 2 over class 1. All eight tests satisfied the distinct-slope fiber claim, projection bounds, odd coset symmetry and parity coverage. For the reduced $W=10$ case, $m=4590$, the counts were $|Y+Y|=4144$, $|X+Y|=3672$, and $|E+E|=7818$.
- For $n=8,10,12,18$, representatives $1,2,3$, $L=2$ and $q=11,13,17$, I enumerated the main fibers, common-shift repair and exact padding. With a deliberately loose budget $d=10$, both $U(q)+1$ and $U(q)+2$ were realized in every case, covering the entire group by two sums.
