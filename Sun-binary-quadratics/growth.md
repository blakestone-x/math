# Counting binary affine circles on the factorial scale

**12 December 2026 · Proposed proof · [Existence theorem and four-bit tables](README.md) · [Elementary finite-dimensional bound](counting.md)**

Let $Q=2^d$ and let $L$ be any invertible binary linear operator other than the identity. Let $C(L)$ count directed circular orders on the $Q$ vectors, up to rotation, for which $Lx+S(x)$ gives distinct labels, where $S$ is the successor. Adding a constant to all labels changes nothing.

**Theorem.** Uniformly in these operators,

$$
 \left(\frac1{32}-o(1)\right) Q\log Q
 \ \le\ \log C(L)\ \le\ \log((Q-1)!)
 \qquad(d\longrightarrow\infty).
$$

In particular, the logarithm has order $Q\log Q$ even for a single companion block, including squaring over $\mathbb F_Q$. The coefficient in the lower bound is unlikely to be optimal.

Write $P(m)$ for the number of complete permutations on a binary space of size $m$. A permutation $F$ is complete when $F+I$, with pointwise addition, is a permutation too. We use the theorem of [Eberhard, Manners and Mrazović](https://doi.org/10.1016/j.aim.2022.108423), [arXiv:2003.01798](https://arxiv.org/abs/2003.01798). Our groups are abelian and their Sylow 2-subgroups are noncyclic for $m\ge4$. Thus

$$
 P(m)=(e^{-1/2}+o(1))m\frac{(m!)^2}{m^m},
 \qquad \log P(m)=m\log m-2m+O(\log m). \tag{1}
$$

The counting constructions below are finite. Only the conversion to the displayed asymptotic uses (1).

## 1. A singular shift with many circles

Let $J_a$ shift a binary word of length $a$ by one place towards higher positions and discard the top bit. We first prove that for $s\ge3$, $b\ge0$, the operator

$$
 A=J_{s+1}\oplus I_b
$$

admits at least $P(2^{s+b})$ cyclic successors $K$ such that $K+A$ is bijective.

Write an input as $(x,t,z)$ with $s$ low bits $x$, the discarded bit $t$ and $b$ bits $z$. Put $y=(x,z)$ in $Y=\mathbb F_2^{s+b}$. Read an output in the order consisting of its first bit, the next $s$ bits and its last $b$ bits. In this order $A(x,t,z)=(0,y)$. For two complete mappings $F_0,F_1$ of $Y$, initially send the two inputs over $y$ to the two outputs

$$
 (0,F_0(y)),\qquad (1,F_1(y)),
$$

in either order. Both the outputs and their sums with $(0,y)$ run through the entire space.

Take $F_1$ arbitrary. We will construct a fixed linear complete $F_0$ such that

$$
 B F_0\text{ is nilpotent},\qquad B=J_s\oplus I_b\text{ acting on }Y. \tag{2}
$$

This is sufficient. Project the successor edges by identifying the two inputs above each $y$. The edge with output first bit zero goes from $y$ to $BF_0(y)$. These edges alone connect the graph, since iteration reaches zero. If the successor has several cycles, two of them must therefore visit the same projected vertex. Exchange their two successors over this vertex, merging the cycles. The output lists at each vertex are unchanged, so the labels stay bijective and the projected graph stays connected. Continue until only one cycle remains. The final successor still determines $F_1$ by looking at the unique output with first bit one over each $y$. This proves the count once (2) is established.

### Constructing the complete linear map

Use a basis $e_0,\ldots,e_{s-1},g_1,\ldots,g_b$ for $Y$, the $g$ coordinates being fixed by $B$. Write $H=\operatorname{im}B$, with ordered basis

$$
 e_1,\ldots,e_{s-1},g_1,\ldots,g_b.
$$

Let $v$ be its last basis vector. On $H$, let $R$ send each vector of this list to its predecessor and the first one to zero. Set $R e_0=v$ if $s$ is odd, and $R e_0=v+e_1$ if $s$ is even. Then $R$ is nilpotent, has image $H$, and has kernel $\langle e_1\rangle$, different from $\ker B=\langle e_{s-1}\rangle$.

We need $B+R$ to have image $H$ too. Suppose a functional $\ell$ on $H$ annihilates that image. From the columns $e_1,\ldots,e_{s-1}$ its values on even subscripts vanish and its values on odd subscripts equal $\ell(e_1)$. The last column of this chain gives $\ell(e_{s-2})=0$. This kills $\ell(e_1)$ for odd $s$. On all $g$ coordinates its value equals $\ell(e_{s-1})$, by the predecessor rule. For even $s$, $(B+R)e_0=v$, so $\ell(e_1)=\ell(e_{s-1})=\ell(v)=0$ as well. This proves surjectivity onto $H$.

Choose any linear lift $D$ with $BD=R$, possible since $\operatorname{im}R=H$. The kernels of $R$ and $B+R$ are distinct lines, since any vector on both would lie in $\ker B\cap\ker R=0$. Denote their nonzero vectors by $u,w$ and let $k=e_{s-1}$. Then $Du$ and $(D+I)w$ belong to $\langle k\rangle$. Choose a linear functional $\lambda$ so that

$$
 F_0=D+k\lambda,\qquad F_0u=k,\qquad(F_0+I)w=k.
$$

These are two independent prescriptions on $\lambda$. Now any kernel vector of $F_0$ must lie in $\ker R$, and any kernel vector of $F_0+I$ in $\ker(B+R)$. The two prescriptions exclude nonzero vectors in both cases. This gives (2).

## 2. Applying the four-bit construction

Suppose first that an invertible $L$ has a companion block of dimension $d-k$, $0\le k\le3$, with $d\ge8$. Use Section 2 of the [existence proof](README.md). In the coordinates $(u,v)$ with $v$ of length four, it has the form

$$
 L(u,v)=(Au+f(v)a,\ Wv+\beta(u)e_0+f(v)w),
$$

where $A=J_{d-4}$, and $\beta(u)$ is the high bit of the low word. The same form works for a companion block of dimension $j\ge8$ plus **any number** $b$ of identity bits. Put the top four companion bits into $v$, leaving the other companion bits and all identity bits in $u$. Now $A=J_{j-4}\oplus I_b$ and $\beta$ selects the last of the retained companion bits. Use the decoder with no extra block, padding $a$ by zeros on the identity coordinates.

In each case Section 1 supplies at least $P(Q/32)$ low cycles $K$ with $K+A$ bijective. Order the low fibers by $u_i=K^i(0)$. Apply the table permutations $T_i$ in order, the first two special permutations followed by the padding permutation on every remaining fiber. Then

$$
 S(u_i,v)=(u_{i+1},T_i(v))
$$

is a single cycle by the same return product as before. The decoder recovers $f(v)$ from the high label. Subtract $f(v)a$ from the low label and invert $K+A$ to recover $u_i$. The high label then gives $v$ by the table. Different $K$ have different low successors. Thus

$$
 C(L)\ge P(Q/32). \tag{3}
$$

## 3. Direct sums with a large complementary space

For $L=U\oplus B$ on $E\oplus W$, assume both dimensions at least four, $U\ne I$, and put $N=|E|$, $m=|W|$. By Section 3 of the existence proof the return on $W$ may be chosen as any product of $N$ complete permutations followed by $B^N$. Lists of factors give distinct successors for a fixed cycle on $E$. At most four fixed factors are needed to obtain a cycle and leave an even number of unused slots. Fill the remaining pairs independently with $F,F^{-1}$. The inverse is complete by $(F+I)F^{-1}=I+F^{-1}$. This gives

$$
 C(L)\ge P(m)^{(N-4)/2}. \tag{4}
$$

## 4. Coverage

Take $d\ge14$ and write the rational canonical form with largest block of dimension $j\ge2$.

- If $j>d/2$, apply (3) when the complement has dimension at most three or is the identity. Otherwise use the complement as $E$ and that largest block as $W$ in (4).
- If $4\le j\le d/2$, use the largest block as $E$.
- If $j=2$ or $3$, start with this block and add whole blocks just until the dimension reaches four. The resulting $E$ has dimension at most six and contains a nonidentity block.

In all split cases $N\ge16$ and $m\ge Q^{1/2}$. By (1) and (4) we get $\log C(L)\ge (3/16-o(1))Q\log Q$. In the remaining cases (3) gives the asserted constant $1/32$. The upper bound counts all circular orders.

## Verification and scope

The [verifier](counting.py) tests the linear lift by exhaustive evaluation in small dimensions, merges cycles by the two-input switches, and checks the resulting four-bit extensions. [Expected output](counting.txt). These are diagnostics. The proof uses the previously verified four-bit tables, the existence theorem, and the published complete-mapping asymptotic. No asymptotic equivalent for the number of valid circles is asserted.

A natural next question is whether the leading coefficient can be raised to one uniformly. For any invertible $L$, the permutation $SL^{-1}$ is complete for every valid $S$. Thus (1) also gives the sharper upper bound $P(Q)$.
