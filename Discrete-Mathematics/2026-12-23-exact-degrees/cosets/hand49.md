# Checking the 49-coset table by hand

This gives a second way to verify all rows in [the table](paper49.md), using the same labels and the same sets.

Identify the letters $0,1,2,3$ with $V=C_2^2$, using XOR for addition. Let $\alpha=(1\,2\,3)$ and $\beta=(2\,3)$ fix zero. Every permutation $p$ has the form
$$
p(x)=h+\alpha^u\beta^s(x),\qquad h\in V,\quad u\in\mathbb F_3,\quad s\in\{0,1\}.
$$
Indeed, subtracting $p(0)$ leaves a permutation fixing zero, and the six possibilities are precisely $\alpha^u\beta^s$. Here $s$ is its parity since translations are even. In particular $u=(p(0)\mathbin{\mathrm{XOR}}p(1))-1$ with ordinary subtraction on the right. Write a point of $G$ as $(p,z,c)$ with $r(j)=z+(-1)^s j$ on $\mathbb F_3$. Its layer is $E_c$ for even $p$ or $O_c$ for odd $p$.

## The first 22 rows

For any $m\in\mathbb F_3$, the map
$$
(p,z,c)\longmapsto(p,z-mu,c)
$$
is an automorphism. The coordinates $z$ and $u$ obey the same product law $w(gg')=w(g)+(-1)^{s(g)}w(g')$ since $\beta\alpha\beta=\alpha^{-1}$.

An entry $L:t$ in the next table means all three points in layer $L$ with $p(a)=b$ and $z=mu+t$. Each line except the last gives one six-element coset, by taking both entries.

* Within a single layer the three points are a coset. Apply the automorphism, which makes $z$ constant. Translating by the inverse of one member now gives all even permutations fixing $a$, with $z=c=0$.
* For two layers of the same parity, both entries have the same $t$. After the same translation the only change is that the tag runs through a subgroup of order two.
* For opposite parities, translate the transformed set by the inverse of an even member. We get all six permutations fixing $a$. The even ones have $z=c=0$, and all odd ones have the same coordinates $z=d,c=f$. These points form a subgroup, since $d-d=0$ and $f+f=0$.

| $a$ | $b$ | $m$ | First entry | Second entry |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | $O_2:1$ | $O_3:1$ |
| 0 | 1 | 0 | $O_2:1$ | $O_3:1$ |
| 0 | 2 | 1 | $O_2:1$ | $O_3:1$ |
| 1 | 0 | 1 | $E_0:1$ | $O_2:2$ |
| 1 | 0 | 1 | $E_0:2$ | $O_3:2$ |
| 1 | 1 | 2 | $E_0:0$ | $E_3:0$ |
| 1 | 1 | 2 | $E_3:1$ | $O_2:0$ |
| 1 | 1 | 2 | $E_3:2$ | $O_3:0$ |
| 1 | 2 | 1 | $E_2:2$ | $E_3:2$ |
| 1 | 2 | 1 | $E_2:0$ | $E_3:0$ |
| 1 | 2 | 1 | $E_2:1$ | $E_3:1$ |
| 1 | 2 | 0 | $O_2:2$ | $O_3:2$ |
| 2 | 0 | 2 | $E_0:1$ | $O_2:1$ |
| 2 | 0 | 2 | $E_0:2$ | $O_3:1$ |
| 2 | 1 | 0 | $O_2:0$ | $O_3:0$ |
| 2 | 2 | 0 | $E_0:2$ | $E_2:2$ |
| 2 | 2 | 0 | $E_2:1$ | $O_2:0$ |
| 2 | 2 | 0 | $E_2:0$ | $O_3:0$ |
| 3 | 0 | 2 | $E_0:1$ | $O_2:2$ |
| 3 | 0 | 2 | $E_0:2$ | $O_3:2$ |
| 3 | 1 | 1 | $O_2:0$ | $O_3:0$ |
| 3 | 2 | 0 | $O_2:2$ | $O_3:2$ |
| 3 | 3 | 0 | $E_0:1$ | |

To expand an entry, take $u=0,1,2$ in turn. The condition $p(a)=b$ gives $h=b+\alpha^u\beta^s(a)$, fixing $p$ completely. This recovers the first 22 rows of the numerical table and the separate triple $\{4,100,148\}$.

## The last 25 rows

Each half-row fixes $p,c$ and takes all $z$. Such a triple is the full inverse image of $(p,c)$ in the quotient $S_4\times V$. The union of two such triples for distinct $(p,c),(q,d)$ is a coset precisely when $(p^{-1}q,c+d)$ has order two. For rows 23 through 47 the image lists of $p^{-1}q$ are as follows, five per line.

```
3120 3210 3120 1023 1023
0132 0213 2103 2103 3210
3210 3120 3120 0213 0132
0123 3210 3210 0123 1023
1023 3120 3120 2301 2301
```

These all square to the identity, including the two identity lists for which the tags differ. Finally, the extra pair $\{84,192\}$ consists of distinct translations on $V$, with $z=c=0$, so its quotient has order two. The disjointness and index count are as in [the proof](paper49.md).
