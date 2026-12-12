# The factorial-scale bound for singular binary operators

**12 December 2026 · Supplement to [Counting binary affine circles](growth.md)**

Use the same notation. On a binary vector space of size $Q=2^d$, $C(L)$ counts single cycles $S$ for which $S+L$ is a permutation. The logarithm of the number $P(m)$ of complete permutations on a binary space of size $m$ satisfies $\log P(m)=m\log m-O(m)$ by [Eberhard, Manners and Mrazović](https://doi.org/10.1016/j.aim.2022.108423).

**Theorem.** Uniformly in all singular binary linear operators $L$,

$$
 \log C(L)\ge (1/5-o(1))Q\log Q.
$$

Together with the [invertible case](growth.md) this gives a uniform lower bound $(1/32-o(1))Q\log Q$ for the logarithm of the count for **every** $L\ne I$. The upper bound $\log((Q-1)!)$ has the same order.

## 1. A linear lift for a shift plus any invertible summand

Let $J_s$ be the binary shift $e_i\mapsto e_{i+1}$ on a chain $e_0,\ldots,e_{s-1}$, killing $e_{s-1}$. Let $B=J_s\oplus D$, where $s\ge3$ and $D$ is any invertible operator, possibly on a zero-dimensional space. We claim there is a linear complete permutation $F$ such that $BF$ is nilpotent.

Write $H=\operatorname{im}B$. Start its ordered basis with $e_1,\ldots,e_{s-1}$ and append companion bases for $D$ in rational canonical form. We build $R$ on $H$ sending the first basis vector to zero and each subsequent vector to its predecessor plus a combination of vectors strictly before that predecessor. Thus $R$ on $H$ is nilpotent of rank $\dim H-1$. We arrange that $(B+R)H$ has codimension at most one in $H$.

On the initial chain use the plain predecessor map. The columns of $B+R$ on $e_1,\ldots,e_{s-2}$ are independent since their highest positions are $e_2,\ldots,e_{s-1}$ respectively. Now append one companion block $g_1,\ldots,g_a$ at a time. Initially send each $g_i$ to its predecessor in the entire list. Modulo the preceding blocks the first $a-1$ new columns of $B+R$ are independent by the same highest-position argument. A one-dimensional block has nonzero column modulo earlier blocks since its polynomial is $X+1$.

Only one case needs adjustment. If the earlier image already has codimension one and adjoining all $a$ columns would give codimension two, then $a\ge2$ and the last new column is in the span of the earlier image and the first $a-1$ new columns. Add to $Rg_a$ any vector of the earlier blocks outside the earlier image. This vector is also outside the enlarged span by independence modulo those blocks. This restores codimension one and preserves the predecessor condition. This completes the construction on $H$.

Choose $R e_0=x\in H$ outside $RH$, requiring also $x+e_1\notin(B+R)H$ if the latter is proper. These two restrictions can be met. When the two hyperplanes are distinct the corresponding nonzero linear functionals are independent. When they coincide the restrictions agree since $e_1\in RH$. Now $R$ is nilpotent on the whole space, $R$ and $B+R$ both have image $H$, and $\ker R=\langle e_1\rangle$ differs from $\ker B=\langle e_{s-1}\rangle$.

As in [Section 1 of the invertible case](growth.md), lift $R$ through $B$ to obtain $BF=R$. For completeness, choose any linear lift. The kernels of $R$ and $B+R$ are distinct lines. At the generator of the first, $F$ takes a value in $\ker B$, and at the generator of the second, $F+I$ takes a value in $\ker B$. Add a linear map into $\ker B$ to make both values nonzero. These are independent prescriptions, and now both $F$ and $F+I$ are invertible. This proves the claim.

## 2. Many fibers over a smaller cycle

Write the space as $W\oplus E$ and the operator as $L_W\oplus L_E$. Suppose $L_W$ has a valid successor $S_W$, allowing the unique one-point cycle when $W=0$. Let $Y=\operatorname{im}L_E$, let $K$ be a complementary subspace of $Y$ in $E$, and write $B=L_E|_Y$. Assume $|K|\ge2$ and there is a complete $F_0$ on $Y$ with $BF_0$ linear nilpotent. We claim that

$$
 C(L)\ge P(|Y|)^{|W|(|K|-1)}. \tag{1}
$$

For each $w\in W$ and $c\in K\setminus\{0\}$ choose an independent complete permutation $F_{w,c}$ of $Y$, and set $F_{w,0}=F_0$. For all inputs $(w,x)$ with $L_E x=y$, assign the following outputs bijectively in any order:

$$
 \bigl(S_W(w),\ c+F_{w,c}(y)\bigr),\qquad c\in K.
$$

This list has $|K|=|\ker L_E|$ entries. Both outputs and labels are permutations, by completeness and the direct decomposition $E=K\oplus Y$.

Identify inputs with common $(w,y)$. In the resulting directed graph the edges for $c=0$ alone go to $(S_W(w),BF_0(y))$. Every vertex therefore reaches the single cycle on $W\times\{0\}$, so the graph is connected after forgetting directions. Whenever the original successor has multiple cycles, two must visit some common projected vertex. Exchange their successors there, merging them while preserving output lists and labels. The projected graph is unchanged. When a single cycle remains, the output lists still recover all the choices by their $K$ coordinates. This proves (1).

## 3. Counting by kernel dimension

Use the decomposition into nilpotent Jordan blocks and an invertible summand. Put $k=\dim\ker L$, the number of nilpotent blocks. All asymptotic statements below are for $d$ sufficiently large.

**Large kernel.** If $k\ge d/5$, the [singular-affine count](../Sun-polynomial-cycles/singular.tex) gives $C(L)\ge ((2^k)!)^{Q/2^k}/2^k$. Its logarithm is at least $Q k\log 2-O(Q)$.

**A long nilpotent block.** Suppose $k<d/5$ and $l\ge1$ of the nilpotent blocks have length at least four. Take $E$ to consist of these $l$ blocks and the entire invertible summand. Take $W$ to consist of the remaining nilpotent blocks. It admits a valid cycle by the singular-affine theorem or is zero. On $Y=\operatorname{im}L_E$ the restriction $B$ consists of the same invertible summand with shortened chains, all of length at least three. Apply Section 1 to one chain together with the invertible summand and separately to each remaining chain. Their direct sum gives the required $F_0$.

Now $|K|=2^l$, and

$$
 \dim Y\ge d-3(k-l)-l\ge d-3k>2d/5.
$$

Equation (1) gives $\log C(L)\ge (1-2^{-l})Q(\log |Y|-O(1))$, as required.

**Only short nilpotent blocks.** Suppose $k<d/5$ and all nilpotent blocks have length at most three. Let $W$ be the nilpotent part, $E$ the invertible part with operator $D$, and put $n=|W|$, $m=|E|$. Then $\log m>(2/5)\log Q$ and $nm=Q$. Fix a valid cycle on $W$.

For $n\ge4$ use the return construction of [Section 3 of the existence proof](README.md). This needs only a valid cycle on the base, so a singular base causes no problem. The return can be any product of $n$ complete maps on $E$ followed by $M=D^n$. Choose a primitive multiplier $T$ with $TM\ne I$, possible by taking a primitive multiplier or its inverse. By the existence theorem on $E$ there is a cycle $S$ with $S+TM$ bijective. Thus $S(TM)^{-1}$ and $T$ are two complete factors realizing the needed return when followed by $M$. Pad independently with $(n-2)/2$ inverse pairs. This gives

$$
 \log C(L)\ge (1/2-1/n)Q(\log m-O(1)).
$$

If $n\ge d$, the coefficient tends uniformly to $1/2$ and $\log m>(2/5)\log Q$. For $4\le n<d$, the coefficient is at least $1/4$ and $\log m=\log Q-O(\log d)$. Both ranges suffice.

For $n=2$, $L$ is zero on the single nilpotent bit. Identify inputs by their $E$-coordinate $y$ and use the outputs $(0,F_0(Dy))$ and $(1,F_1(Dy))$ in either order, with $F_0,F_1$ complete on $E$. If $D\ne I$, fix $F_0=SD^{-1}$ using a valid cycle $S$ for $D$. The projected zero-bit edges form a cycle and $F_1$ is free. If $D=I$, take $F_0$ a primitive multiplier. It gives one cycle on the nonzero elements and fixes zero. Any $F_1$ with $F_1(0)\ne0$ connects these components. This condition keeps a fraction $1-1/m$ of all complete maps, by translating outputs. In both cases the swaps from Section 2 give at least $(1-1/m)P(m)$ distinct circles, more than sufficient.

This completes the uniform proof. The construction uses the earlier binary existence theorem, the singular-affine count and the published complete-mapping asymptotic. [Finite tests](singular-growth.py) of the lift and the switches are provided as diagnostics. [Expected output](singular-growth.txt)
