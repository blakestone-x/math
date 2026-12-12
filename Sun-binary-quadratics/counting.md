# An exponential lower bound for binary affine circles

**12 December 2026 · Proposed extension of the [existence proof](README.md)**

Let $Q=2^d$. Count directed circular orders up to rotation, so two orders are distinct precisely when their successor maps differ. For every binary linear $L$ on $d$ bits other than the identity, and every $c$, write $C(L)$ for the number of orders with distinct labels $Lx+c+S(x)$. The constant translates the labels and has no effect on the count.

**Theorem.** If $d\ge10$, then

$$
 C(L)\ \ge\ 2^{9Q/32-d+3}.
$$

For $d\ge5$ the same estimate holds whenever $L$ has an invertible companion block of dimension at least $d-3$ and an invertible complementary block, including $x\mapsto ax^2$ on $\mathbb F_Q$ for $a\ne0$.

We use the decoder table and the existence theorem from the main note. The counting argument adds two choices to the large-block construction. We vary the order of the low words and translate each high fiber independently subject to one equation for every pair of low words. For a direct sum we vary the complete permutations used for padding.

## 1. Ordering the low words

Keep the notation of Section 2 of the [main note](README.md). Thus $r=d-4\ge1$, $n=2^r$, the low word $u$ has $r$ bits, and $v$ has four. With $J(u)=2u\bmod n$, the operator is

$$
 L(u,v)=(Ju+f(v)a,\ Wv+u_{r-1}e_0+f(v)w),
$$

where addition is bitwise XOR. The feedback vector $a$ is nonzero because the companion polynomial has constant term one. Fix any compatible row $(h,A,G,P)$ from [the table](decoders.txt), so $h(e_0)=h(w)=0$.

For $0\le j<r$ choose any Boolean function $\eta_j$ on $j$ bits whose truth table contains an odd number of ones. Set

$$
 K(u)_j=u_j+\eta_j(u_0,\ldots,u_{j-1}).
$$

This gives $2^{\sum_j(2^j-1)}=2^{n-1-r}$ different maps. All are single cycles. Indeed, if the first $j$ bits run through all their states before returning, the next bit changes an odd number of times on that tour. The period doubles, starting from period one on the empty word. Also $H(u)=K(u)+Ju$ is invertible by solving for the bits from low to high.

Write $u_i=K^i(0)$ for $0\le i<n$, taking indices modulo $n$. Let $T_0=A$, $T_1=G$ and $T_i=P$ elsewhere. The successor $(u_i,v)\mapsto (u_{i+1},T_i(v))$ is a single cycle by the table's return property.

## 2. Translating the high words

Choose a four-bit vector $s_i$ for each index, with $s_n=s_0$. Conjugating the preceding successor by $(u_i,v)\mapsto(u_i,v+s_i)$ gives another single cycle

$$
 S(u_i,v)=(u_{i+1},s_{i+1}+T_i(v+s_i)).
$$

Write $D_i=T_i+W$ for the pointwise sum. Its decoder satisfies $h(D_i(v))=f(v)$. The high label is

$$
 D_i(v+s_i)+Ws_i+s_{i+1}+(u_i)_{r-1}e_0+f(v)w.
$$

Applying $h$ gives the bit $b=f(v)+c_i$, where $c_i=f(s_i)+h(Ws_i+s_{i+1})$. Adding $ba$ to the low label gives $H(u_i)+c_i a$.

Partition the indices into pairs $i,j$ by $H(u_j)=H(u_i)+a$. Require $c_i=c_j$ on each pair. Now $H(u_i)+c_i a$ simply preserves or exchanges the two values of $H$ on each pair. This recovers $i$, hence $f(v)$ and finally $v$ by inverting $D_i$. Thus all the labels are distinct. The requirements are $n/2$ homogeneous linear equations on $4n$ bits, so at least $2^{7n/2}$ shifts qualify.

No shifts were counted twice. In each of the thirteen decoder rows, **at least one of $A,G$** has the following property, checked exhaustively in [counting.py](counting.py).

$$
 \text{For every }z\ne0,\qquad v\longmapsto T(v+z)+T(v)\quad\text{is nonconstant}.
$$

If two shift lists $s,s'$ give the same successor, then for this $T_i$ the difference with $z=s_i+s'_i$ is the constant $s_{i+1}+s'_{i+1}$. So $s_i=s'_i$. Equality propagates forward around the entire cycle. Different $K$ are already distinguished by the low successor. The logarithm to base two of the resulting count is at least

$$
 (n-1-r)+7n/2=9Q/32-d+3.
$$

## 3. Direct sums

Suppose $L=U\oplus B$ on $E\oplus W$, both dimensions at least four, $U\ne I$, and both operators invertible. Write $N=|E|$, $m=|W|$, so $Nm=Q$ and $N\ge16$. Fix a valid cycle on $E$. By Section 3 of the main note the return map on $W$ can be any product of $N$ complete permutations followed on the right by $M=B^N$. Distinct lists give distinct successors since conjugation and multiplication by $B$ are bijective operations on permutations.

A complete permutation $F$ of $W$ is one with $F+I$ bijective. Its inverse is complete too, by $(F+I)F^{-1}=I+F^{-1}$. To count such maps, split $W$ additively as $\mathbb F_{m/4}\oplus\mathbb F_4$. Fix $\lambda\in\mathbb F_{m/4}\setminus\{0,1\}$. Then

$$
 F(x,y)=(\lambda x,\ \mu_x y+t_x),
 \qquad \mu_x\in\mathbb F_4\setminus\{0,1\},\quad t_x\in\mathbb F_4
$$

is complete, as is seen by solving for $x$ and then $y$ in each map. There are $8^{m/4}$ distinct choices.

If $M=I$, two fixed complete factors realize a cycle as in the main note. If $M\ne I$, one fixed factor suffices, and we add a fixed cancelling triple. In either case at least $(N-4)/2$ pairs of slots remain, to be filled independently by $F,F^{-1}$. This gives

$$
 \log_2 C(L)\ \ge\ 3m(N-4)/8\ \ge\ 9Q/32.
$$

## 4. Coverage and checks

For $d\ge10$ all invertible nonidentity types are covered by the large-block or direct-sum cases of Section 4 of the main note. For singular $L$ with kernel size $k\ge2$, the [earlier count](../Sun-polynomial-cycles/singular.tex) is $(k!)^{Q/k}/k$ as a lower bound. Pairing the factors in the factorial gives $k!\ge2^{k/2}$, hence $\log_2 C(L)\ge Q/2-d\ge9Q/32-d+3$. For pure squaring and its nonzero multiples use the one-block coordinates and scaling from Section 1 of the main note.

Run `python3 -B counting.py` next to the original table and certificates. The thirteen derivative checks are the additional finite proof obligation. The script also tests the construction with all shift assignments in dimension five, selected assignments and all triangular counters in dimension seven, and complete permutations on sixteen elements. [Expected output](counting.txt)

The estimate leaves a substantial gap to the elementary upper bound $(Q-1)!$. The [asymptotic companion note](growth.md) raises the bound to $Q^{(1/32-o(1))Q}$ uniformly for invertible nonidentity operators.
