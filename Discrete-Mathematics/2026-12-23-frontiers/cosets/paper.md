# A counterexample to Sun’s conjecture with 73 disjoint cosets

**LEAN-VERIFIED** · 23 December 2026 · [Formal statement and scope](README.md) · [Python verification](check.py)

**Theorem.** The group
$$
G=(S_3\times C_2)\times(A_4\times C_3)
$$
has 73 pairwise disjoint left cosets of subgroups. Every pair of their indices has greatest common divisor 72. The cosets cover all but one of the 432 group elements.

[Sun’s Conjecture 1.2](https://arxiv.org/pdf/math/0501451#page=7), dated 2004 and published in 2006, asks whether some pair must have gcd at least the number of cosets. Sun also posed the question on [MathOverflow](https://mathoverflow.net/questions/316709/). On 4 December 2026, **Ke Xiang** [reported a counterexample](https://doi.org/10.5281/zenodo.24818450) with 2,161 cosets in a group of order 12,960 and every pairwise gcd equal to 2,160. Those figures come from the public abstract. Knowing that result suggested looking for a smaller example with the same ratio of group order to gcd. The construction below is self-contained. We make no claim of priority or minimality. The case of the additive group of integers is separate.

The example has further restrictions. Both $S_3$ and $A_4$ have abelian derived subgroups, respectively $A_3$ and the Klein four group. Every element of the product has order dividing six, and a three-cycle paired with a nonidentity element of $C_2$ has order six. See [Structure.lean](lean/Structure.lean) for direct proofs of the corresponding laws.

## The construction

Write the two factors as $H$ and $K$, of orders 12 and 36. A *pair* or *triple* will mean a left coset of a subgroup of order two or three. Products of cosets are cosets in the direct product.

The idea is to tile almost the entire group by products of pairs and triples. Leave a small rectangle $P\times Q$ where $P$ is a triple plus one point and $Q$ is a pair plus one point. Splitting this rectangle along both coordinates gives cosets of sizes $6,3,2$ and a single unused point.

### Pairs in $H$

List the permutations of $0,1,2$ in lexicographic order of their image lists, starting at $s_0$. Label $(s_i,b)\in S_3\times C_2$ by $2i+b$. Set
$$
P=\{0,1,7,9\},\qquad R=\{2,3,4,5\},\qquad S=\{6,8,10,11\}.
$$
These partition $H$. Inside $P$, the triple $X=\{1,7,9\}$ is $A_3\times\{1\}$. Here are the four pair partitions we need.

| Set | Pairs |
| --- | --- |
| $R$ | $(2,3), (4,5)$ |
| $S$ | $(6,10), (8,11)$ |
| $P\cup R$ | $(0,1), (2,3), (4,9), (5,7)$ |
| $P\cup S$ | $(0,1), (6,7), (8,9), (10,11)$ |

Each pair has equal permutations or permutations of opposite parity. In both cases the quotient of the two distinct elements has order two.

### Triples in $K$

Identify the Klein four-group with $V=\{0,1,2,3\}$ under bitwise XOR, written $+$. Let $\alpha$ fix 0 and cycle $1,2,3$ in that order. The twelve affine maps $x\mapsto u+\alpha^i x$ form $A_4$ on $V$, since translations and $\alpha$ are even. In $K=A_4\times C_3$ use the label
$$
12i+3h+z\quad\longleftrightarrow\quad
(x\mapsto\alpha^{-i}h+\alpha^i x,\ z),
\qquad 0\le i,z<3,\quad h\in V.
$$
We call $i$ the row. Set $Q=\{3,6,9\}$. The two elements $Y=\{3,6\}$ form a pair, since they are distinct translations with $z=0$.

To check the triples below one only needs two rules.

* For fixed $i,h$, all three values of $z$ give a triple.
* Three entries in rows $0,1,2$, one per row, give a triple whenever their $h$ values sum to zero in $V$ and their $z$ values sum to zero modulo three.

For the second rule, write the entries as $a_0,a_1,a_2$ in row order. The element $g=a_0^{-1}a_1$ has affine part $x\mapsto b+\alpha x$. It has order three because $1+\alpha+\alpha^2=0$ as endomorphisms of $V$. The three elements $a_0,a_0g,a_0g^2$ have $h$ values
$$
h_0,\quad \alpha(h_0+b),\quad \alpha^2(h_0+b+\alpha b).
$$
Their sum is zero, and the $z$ values form an arithmetic progression modulo three. Thus the two sum conditions force $a_0g^2=a_2$.

Define $B,C$ by the first two lines of the table. They partition $K\setminus Q$. The last two lines repartition each of them after adjoining $Q$. All four lines can be checked by the two rules.

| Set | Triples |
| --- | --- |
| $B$ | $(0,15,27), (8,17,35), (2,19,30), (1,22,34)$ |
| $C$ | $(10,16,31), (11,18,28), (4,20,33), (7,21,29), (5,23,32), (12,13,14), (24,25,26)$ |
| $B\cup Q$ | $(3,19,35), (0,1,2), (6,17,34), (8,22,27), (9,15,30)$ |
| $C\cup Q$ | $(6,13,32), (7,18,26), (3,14,28), (5,21,31), (4,16,25), (9,12,33), (10,23,24), (11,20,29)$ |

### Putting the factors together

The following four disjoint rectangles partition $G\setminus(P\times Q)$.

| Rectangle | Products of pairs and triples |
| --- | ---: |
| $(P\cup R)\times B$ | $4\cdot4=16$ |
| $(P\cup S)\times C$ | $4\cdot7=28$ |
| $R\times(C\cup Q)$ | $2\cdot8=16$ |
| $S\times(B\cup Q)$ | $2\cdot5=10$ |

Indeed, over $B$ the first coordinates split as $(P\cup R)\sqcup S$, over $C$ as $(P\cup S)\sqcup R$, and over $Q$ as $R\sqcup S$. In each rectangle take all products of the indicated partitions. This gives 70 disjoint cosets of size six.

In the remaining rectangle take
$$
X\times Y,\qquad X\times\{9\},\qquad \{0\}\times Y.
$$
Only $(0,9)$ is left. We now have 71 cosets of index 72, one of index 144 and one of index 216. Every pair of indices has gcd $72<73$, as claimed. $\square$

The optional [checker](check.py) represents group elements by permutations. It translates each proposed coset back by one of its elements, verifies the subgroup laws directly, and checks all 2,628 pairs for disjointness and the gcd condition. It uses only the Python standard library.
