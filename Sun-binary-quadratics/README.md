# Circular labels for every binary affine map in dimension at least four

**Counting extension, 12 December 2026.** With $Q=2^d$, the logarithm of the number of valid directed circles up to rotation has order $Q\log Q$ uniformly for $L\ne I$. [Combined manuscript](affine-counts.pdf) · [TeX](affine-counts.tex) · [Finite estimate](counting.md) · [Invertible case](growth.md) · [Singular case](singular-growth.md)

December 12, 2026 · Proposed proof with exact finite certificates

Let $V=\mathbb F_2^d$. For a function $f:V\to V$, call a circular ordering of $V$ valid when all labels $f(x_i)+x_{i+1}$ are distinct, including the closing edge. Equivalently its successor $S$ is one cycle and $f+S$ is a permutation.

**Theorem 1 (binary affine maps).** For $d\ge4$, a map $f(x)=Lx+c$ with $L$ binary linear has a valid circle **if and only if $L\ne I$**.

**Theorem 2 (pure quadratics).** Over $\mathbb F_{2^d}$, for $a\ne0$ and any $c$, the polynomial $aX^2+c$ admits a valid circle **exactly for $d=2$ or $d\ge4$**. For $d\ge5$ the number of directed circles up to rotation is at least

$$
64^{\,2^{d-5}-1}.
$$

Consequently every genuine quadratic works in characteristic two at order four and at every order at least sixteen. When the linear coefficient $b$ is nonzero, $x\mapsto ax^2+bx$ has the nonzero kernel element $b/a$, so the earlier [singular-affine theorem](../Sun-polynomial-cycles/singular.tex) applies in every dimension. Together with the [odd-field theorem](../Sun-polynomial-cycles/odd-fields.tex), this covers every quadratic of degree two over every finite field, including the exceptional cases. At orders two and eight precisely the pure ones fail among genuine binary quadratics. At order three all genuine quadratics fail. The degree restriction in Sun's original question excludes degree two at orders two and three.

The first proof below is a short, uniform construction for squaring. It stands alone. The general affine theorem then uses a larger table of the same kind and a way to join solutions on smaller spaces.

## 1. A four-bit construction for squaring

Adding $c$ simply translates the labels. Scaling a circle $(y_i)$ for squaring by $x_i=a^{-1}y_i$ gives

$$
ax_i^2+c+x_{i+1}=a^{-1}(y_i^2+y_{i+1})+c.
$$

Squaring is binary linear and becomes one-bit cyclic rotation in a normal basis. One can also see the required basis directly from rational canonical form. The Frobenius $F$ satisfies $F^d=I$. No nonzero binary polynomial of degree less than $d$ annihilates $F$, since the corresponding nonzero sum of monomials $X^{2^i}$ would vanish on all $2^d$ field elements despite having degree at most $2^{d-1}$. Thus its minimal polynomial is $X^d+1$, and it has a single companion block. Number the bits starting at zero, least significant first. The rotation sends bit $j$ to bit $j+1\bmod d$.

In the following tables a hexadecimal string gives the images of $0,1,\ldots,15$ in order. Write $\oplus$ for bitwise addition modulo two, $J(v)=2v\bmod16$, and $D_T(v)=T(v)\oplus J(v)$.

| Map | $T$ | $D_T$ |
|---|---|---|
| $A$ | `3b4ca27fe509d618` | `390a28b1e74f5cd6` |
| $G$ | `9ae43bcd6782f510` | `98a2b10365c47fde` |
| $P$ | `01543267efbadc89` | `0312b8a9edfc5647` |

Every column entry is a permutation. The crucial fact in each row is

$$
(D_T(v))_2=v_3.
$$

Also $P^2=I$. The orbits of zero under $A$ and $GA$ (composition acts right to left) are respectively `03cd67f8e1b9524a` and `048123f6dc5ea9b7`, each returning to zero. These are direct sixteen-entry checks.

For $d=4$, take successor $A$. Its label is $D_A(v)\oplus v_3$, with the last bit added into position zero. Position two recovers $v_3$, so the label determines $D_A(v)$ and then $v$.

For $d\ge5$ put $r=d-4$, $n=2^r$ and write a word as $(u,v)$, with $r$ low bits $u$ and four high bits $v$. Define

$$
S(u,v)=((u+1)\bmod n,T_u(v)),\qquad
T_0=A,\quad T_1=G,\quad T_u=P\quad(2\le u<n).
$$

The low word runs through every value. After one turn starting at $u=0$, the high word has undergone $P^{n-2}GA=GA$, a sixteen-cycle. This proves that $S$ has one orbit of length $16n$.

The two words of the label are

$$
\left(H_r(u)\oplus v_3,\quad D_{T_u}(v)\oplus u_{r-1}\right),
\qquad H_r(u)=((u+1)\bmod n)\oplus(2u\bmod n).
$$

The single bits in these formulas again enter position zero. Read bit two of the high label to learn $v_3$, then recover $H_r(u)$. The map $H_r$ is bijective because its bit $j$ is $u_j$ plus a function only of lower bits. Indeed the carry into position $j$ in the increment is determined by those lower bits, and the shift contributes only the preceding bit. Recover $u$ from low bits upwards. Now $T_u$ and $u_{r-1}$ are known and the high label determines $v$. This proves bijectivity.

For the small cases the exact numbers of circles for squaring, up to rotation, are $0,4,0$ at orders $2,4,8$. To reproduce the obstruction, fix zero first, permute the remaining elements, and test all adjacent labels under bit rotation. This takes only $1+6+5040$ orders in total. For example, $(0,1,2,3)$ works at order four, with labels $(1,0,2,3)$.

### A count from cancelling pairs

Each consecutive pair of copies of $P$ can be replaced independently by $T,T^{-1}$ if both satisfy the same decoder conditions. There are exactly 64 such choices. Here is a short exhaustive count. Write $h(v)=v_2$ and $z(v)=v_1+v_3$ in $\mathbb F_2$. The two bit conditions are equivalent to

$$
(h(T(v)),z(T(v)))=(z(v),h(v)).
$$

Thus $T$ must send the four-element class with key $(i,j)$ bijectively onto that with key $(j,i)$. For each of $(4!)^4$ assignments, write $y=T(x)$ and count it if both lists $J(x)\oplus y$ and $J(y)\oplus x$ have sixteen distinct elements. The function `count_inverse_pairs` in [check.py](check.py) implements exactly this test. Distinct choices change the successor on at least one fiber, so give different directed circles even after identifying rotations. There are $(n-2)/2$ independent pairs, giving Theorem 2.

## 2. From rotation to one large companion block

For Theorem 1, $L=I$ is impossible because the label $c$ would require a fixed point of the successor. The [singular case](../Sun-polynomial-cycles/singular.tex) was proved previously. Henceforth take $L$ invertible and $c=0$. Conjugation by a linear bijection transports both the successor and the labels, so coordinates may be chosen freely.

Use [rational canonical form](https://mathworld.wolfram.com/RationalCanonicalForm.html), listing monic invariant factors in **decreasing** divisibility order. Each has constant term one. The block of a degree-$m$ polynomial $p=X^m+\sum_{i<m}p_iX^i$ shifts bits upward, drops its top bit, and adds that bit times the vector $(p_0,\ldots,p_{m-1})$.

Suppose $d\ge5$ and one block has size $m=d-k$ with $0\le k\le3$. Denote the action on the other $k$ bits by $B$. Put $r=d-4$, $t=4-k$, $n=2^r$. The low $r$ bits $u$ of the large block are the counter. The high word $v$ consists of the remaining $t$ bits of that block followed by all $k$ bits for $B$. Put $f(v)=v_{t-1}$. Let $W$ shift the first $t$ bits of $v$ upward, discarding the last of them, and act by $B$ on the others. Split the feedback vector of $p$ into a low word $a$ and a high word $w$ padded by $k$ zeros. Then

$$
L(u,v)=\left((2u\bmod n)\oplus f(v)a,\quad
Wv\oplus u_{r-1}e_0\oplus f(v)w\right),
$$

where $e_0$ denotes the unit bit in position zero.

The [decoder table](decoders.txt) supplies a binary functional $h$ and permutations $A,G,P$ on four bits with the following properties.

1. $h(e_0)=h(w)=0$.
2. For $T=A,G,P$, the map $D_T(v)=T(v)\oplus Wv$ is bijective and $h(D_T(v))=f(v)$.
3. $P^{2^r-2}GA$ is a sixteen-cycle for every integer $r\ge1$.

Use the same successor $S$ as in Section 1. Property 3 gives one cycle. Applying $h$ to the high label gives $f(v)$. After subtracting $f(v)a$ from the low label, invert $H_r$ to recover $u$. Subtract the two known terms from the high label and invert $D_{T_u}$ to recover $v$.

**Checking the table.** Each row gives the hexadecimal columns of $B$ (a dash for the empty block), the decimal mask for $h$ (dot product over $\mathbb F_2$), and the three permutations in the order $A,G,P$. There are $1,1,3,6$ possible rational canonical forms in dimensions $0,1,2,3$ respectively. For $k>0$ the functional uses only an extra bit outside the feedback word. For $k=0$ the masks $2,4,6$ suffice, since among two bits and their sum at least one vanishes. Each row has $P$ of order $2,3$ or $4$. Modulo that order the exponent $2^r-2$ starts at zero and advances by $j\mapsto 2j+2$. Its only possible residues are zero and two. The verifier checks the orbit of zero for every attained residue. This finite check proves property 3 for unbounded $r$.

## 3. Combining two summands

Suppose the result is known for all invertible nonidentity operators in smaller dimensions at least four. Let $L=U\oplus B$ on $E\oplus W$, where both dimensions are at least four and $U\ne I$. There is no restriction on $B$ beyond invertibility. Let $S_E$ be the successor given by induction for $U$, and list the resulting cycle as $e_0,\ldots,e_{N-1}$, $N=|E|$.

Call a permutation $C$ of $W$ **complete** if $C+I$ is a permutation. Completeness is preserved by conjugation by a linear automorphism. For any complete $C_i$ take

$$
S(e_i,y)=(e_{i+1},T_i(y)),\qquad T_i=C_i B .
$$

The first label identifies $e_i$, and the second equals $(C_i+I)By$, so labels are bijective. The return on $W$ after $N$ steps is

$$
T_{N-1}\cdots T_0
=C_{N-1}(BC_{N-2}B^{-1})\cdots
(B^{N-1}C_0B^{-(N-1)})B^N.
$$

Thus the return can be **any product of $N$ complete permutations followed on the right by $M=B^N$**. Each conjugated factor is independently selectable by undoing its conjugation.

If $M\ne I$, induction on $W$ supplies a single cycle $R$ with $R+M$ bijective. Then $RM^{-1}$ is complete since $RM^{-1}+I=(R+M)M^{-1}$. One complete factor suffices to produce the desired return before padding.

If $M=I$, identify $W$ additively with its field of $|W|$ elements and choose a primitive multiplier $D$. Both $D$ and $I+D$ are invertible. Induction for $D$ supplies a cycle $R$ with $R+D$ bijective. Now $R=(RD^{-1})D$ is a product of two complete permutations.

In either case fill the remaining positions with identity products of lengths two or three. Using a primitive multiplier $D$, these are $DD^{-1}$ and $DDD^{-2}$, whose factors are all complete since $|W|-1\ge15$. With $N\ge16$ the required lengths $N-1$ and $N-2$ are sums of twos and threes. This constructs a single-cycle return. A point over $e_0$ can return only after a multiple of $N$ steps, so its period is exactly $N|W|$.

## 4. Exhausting the block sizes

Let $m$ be the largest invariant-factor degree. For invertible $L\ne I$ one has $m\ge2$, since $X+1$ is the only monic linear polynomial with nonzero constant term.

- At $d=4$ use the direct certificates below. For $d\ge5$ and $m\ge d-3$, Section 2 applies.
- For $4\le m\le d-4$, take the largest block alone as $E$ in Section 3.
- With $m=2$ and $d\ge8$, take two size-two blocks or one such block and two size-one blocks, giving $\dim E=4$.
- With $m=3$ and $d\ge8$, take a size-three block and a size-one block if available. Otherwise, if there is a size-two block, take sizes three and two when $d\ge9$. At $d=8$ the only possible partition using just twos and threes with maximum three is $3+3+2$. Its two possible invariant-factor lists have direct certificates.
- With all blocks of size three take two blocks when $d\ge12$. At $d=9$ all three polynomials coincide by divisibility and equal degree.

Every choice of $E$ above contains a block of size at least two, so its operator differs from the identity. Each split leaves at least four dimensions in the complementary summand.

The residual cases are checked by [circles.txt](circles.txt). Each line starts with comma-separated **decimal** encodings of the invariant factors, where bit $i$ is the coefficient of $X^i$. The remaining entries are a circle in the same least-significant-bit convention, with the first block occupying the lowest positions. For each row, apply the indicated companion blocks to every entry, add its cyclic successor, and check that both the vertices and labels exhaust the vector space.

| Dimension | Invertible nonidentity types needing direct witnesses | Count |
|---|---|---:|
| 4 | All | 13 |
| 6 | Largest degree 2 | 4 |
| 7 | Largest degree at most 3 | 10 |
| 8 | Degrees $(3,3,2)$ | 2 |
| 9 | Degrees $(3,3,3)$ | 4 |

To check coverage, start with any odd monic binary polynomial of the allowed degree and append only monic divisors of positive degree, stopping when the degrees sum to $d$. Omit the identity. The verifier generates this list and tests exact agreement with the supplied keys. The induction in Sections 2–4 now proves Theorem 1.

## Reproduction and scope

Run `python3 -B check.py` with Python 3.9 or later. No external packages are needed. [Recorded output](checks.txt) · [Verifier](check.py) · [Four-bit permutations](decoders.txt) · [Direct witnesses](circles.txt).

The finite proof obligations are the short-field counts, four-bit tables, inverse-pair count and residual circles. Additional tests build 3,024 constructions using the counter through dimension ten, check rotations through dimension eighteen, and exercise both return-map cases on 256 elements. The arguments above establish the unbounded claims. The verification here is executable Python, without a new proof-assistant formalization.

The main obstacle to a direct product is that a product of two even-length cycles splits into multiple cycles. Varying the fiber permutation makes the full return controllable. A natural next question is whether the lower bound for squaring can be improved to an asymptotic count, or extended uniformly to all nonidentity invertible $L$.

**Sources and relation to previous work.** Sun recorded the finite-field assertion in [OEIS A229827](https://oeis.org/A229827) and [his lecture, slide 36](https://www.mathnet.ru/PresentFiles/21090/sun.pdf#page=36). The unrestricted polynomial assertion already fails over eight elements. The [earlier project](../Sun-polynomial-cycles/README.md) covers that obstruction, odd fields and singular affine maps. The [affine-16 project](../Sun-affine16/README.md) proved dimension four and gave squaring examples at orders 32 and 64. Bors and Wang study the groups [generated by complete mappings](https://arxiv.org/abs/2207.09642). The return calculation here uses a prescribed number of factors and an explicit cycle target. This note claims no resolution for general nonlinear functions or historical priority.
