# A unified maximal-height compensation theorem

We use additive notation, indexed sequences, and $\Sigma^*(S)$ for subsequence sums including the empty sum. All groups below are finite abelian. The result extends the [exact doubled-subgroup omission criterion](../../Number-Theory/Kelvin-Doubled-Subgroup-Obstruction-20261228/README.md), with prior atom classification and extraction credited to Schmid and [Geroldinger–Yang, Part I](https://arxiv.org/html/2608.19090v1), [Geroldinger–Wang–Yang, Part II](https://arxiv.org/html/2609.17127v2).

## 1. Theorem

Let $H\le G$ be cyclic of order $m\ge2$, with generator $h$, quotient $Q=G/H=C_2^2\oplus C_c$ for even $c\ge4$, and $\exp G\mid c$. Choose a quotient basis with cyclic generator $\gamma$ and binary component $C_2^2$. Let $T$ have $c-1$ indexed terms $Z_1,\ldots,Z_{c-1}$ projecting to $\gamma$ and three special terms $L_i$ projecting to $w_i+a_i\gamma$, where $w_i$ are the three distinct nonzero binary labels and $\sum a_i\equiv1\pmod c$. Suppose $\sigma(T)=h$. Set $P=h^{m-2}$. Then $G\setminus\Sigma^*(PT)$ is contained in a nonzero coset of an index-two subgroup.

In fact its exact omissions in each quotient fibre can be determined as below.

The projected $T$ is automatically a minimal zero-sum sequence: a binary-zero subset uses none or all three specials. In the former case only the empty choice of at most $c-1$ repeats projects to zero; in the latter case all $c-1$ repeats are needed. Thus $PT$ itself is zero-sum-free, as the only nonempty $T$ subsequence projecting to zero is all $T$ with lift sum $h$, which cannot cancel against at most $m-2$ copies of $h$. 

## 2. Compensating the one hole

For $q=w+j\gamma\in Q$, $0\le j<c$, there are exactly two choices of the special subsequence with binary part $w$: empty/all three for $w=0$, and singleton $i$/complement for $w=w_i$. Each requires a unique number $r\in[0,c-1]$ of repeats to reach $q$. Both representations exist.

Since $\Sigma^*(P)=H\setminus\{-h\}$, two distinct lifts $x,x'$ of a quotient point occurring as sums of $T$ give translates of this near-complete subgroup with different missing points. Their union is the whole fibre. If exactly one lift $x$ occurs then the omitted point is exactly $x-h$. Write $Y=\sum Z_j$.

### Uniform repeats

Suppose all repeats equal $Z$. Then $cZ=0$ because of the exponent hypothesis. Set $C_i=L_i-a_i Z$; $\sum C_i=h$ by $\sum a_i\equiv1$ and $Y=(c-1)Z=-Z$. A lifted $T$ representation with specials indexed by $I$ and quotient cyclic coordinate $j$ is $jZ+\sum_{i\in I}C_i$. Complementary representations differ by $h-2\sum_{i\in I}C_i$.

For binary label zero, the two lifts are $jZ$ and $h+jZ$, distinct. For label $w_i$, every fibre is covered unless $2C_i=h$. In that case at each $j$ the exact omitted point is $C_i+jZ-h$. All three labels cannot satisfy this equation because summing gives $2h=3h$, contrary to $h\ne0$.

### Nonuniform repeats

If two repeated lifts differ then any required count between 1 and $c-2$ has two choices differing by exchanging those terms; their lifts differ by a nonzero element of $H$. Hence omission requires both complementary repeat counts to be endpoints 0 or $c-1$. Their difference modulo $c$ is $2a-1$, where $a$ is the cyclic exponent of the first special subset, and this is odd, so the two endpoints must be opposite. For binary label zero only $j=0$ is possible; the two lifts 0 and $h$ are distinct and cover it.

For singleton $i$, let $r\equiv j-a_i$ and $r'\equiv j-(1-a_i)$, so $r'-r\equiv2a_i-1$. Thus the exact possible holes are:
- If $2a_i\equiv0\pmod c$, the endpoint counts are $r=0,r'=c-1$, $j=a_i$. The two lifts are $L_i$ and $h-L_i$. There is one omitted point $L_i-h$ precisely if $2L_i=h$.
- If $2a_i\equiv2\pmod c$, the endpoint counts are $r=c-1,r'=0$, $j=a_i-1$. The lifts are $L_i+Y$ and $h-L_i-Y$. There is one omitted point $L_i+Y-h$ precisely if $2(L_i+Y)=h$.
- Otherwise, or when the respective equality fails, the fibre is covered. All other $j$ in that label are covered.

Suppose all three nonzero labels have an omission. Put $n=c/2$ and let $k$ count the specials of the second type. Each $a_i$ is 0 or 1 modulo $n$ according to type; hence $k\equiv1\bmod n$. For $n\ge3$ this forces $k=1$. For $n=2$ it forces $k=1$ or 3. Sum the three hole equalities to obtain
$$2\sum_i L_i+2kY=3h,\qquad 2(k-1)Y=h.$$
The first case forces $h=0$; the exceptional $c=4,k=3$ case forces $4Y=h$, also impossible since $\exp G\mid4$. Thus at most two nonzero binary labels can contain omissions.

In either repeated-lift case, any such set of at most two nonzero labels in $C_2^2$ lies in the value-one set of a nonzero linear functional. Pull back this functional through $Q$ to obtain the required coset. The exact description above yields at most two omitted points for unequal repeats and all $c$ omitted fibres for each qualifying binary label for uniform repeats.

## 3. Every maximal atom of height $c-1$

Let a maximal atom of length $c+2$ in $Q=C_2^2\oplus C_c$ have some $\gamma$ repeated $c-1$ times. Its order is $c$ (otherwise those repeats contain a proper nonempty zero sum). Then $\langle2\gamma\rangle=2Q$, of order $c/2$, so $Q/\langle\gamma\rangle$ is elementary of order four. Since $Q[2]$ has order eight and intersects $\langle\gamma\rangle$ in precisely two elements, representatives $\alpha,\beta$ of order two can be selected to form a complementary basis. Each of the three remaining specials has nonzero image in $Q/\langle\gamma\rangle$, else it could be canceled by available repeats in a proper subsequence. Their binary sum is zero, hence the three labels are distinct nonzero vectors; their cyclic exponents sum to 1 modulo $c$. This proves the theorem applies to every maximal atom of height $c-1$ without invoking further classification. It does not cover lower-height atoms. This fits Schmid's maximal-atom classification as reproduced in Part I, Proposition 4.2, credited explicitly.

## 4. The rank-three flag application and a genuine extraction barrier

Let original $G_0=C_a\oplus C_b\oplus C_c$ with $2\mid a\mid b\mid c$ and $b=2m\ge4$. Use cyclic line $E$ and first-two plane $F$. Let zero-free $S$ have length at least $a+b+c-4=d^*(G_0)-1$, and disjoint subsequences $U,V$ of lengths $a-2,b-2$ supported on $E,F$. The preceding local theorem shows that $U$ covers $2E$ and, if the image $W$ of $V$ in $F/2E$ is not exceptional, $UV$ covers $2F$, so ordinary subgroup lifting solves this flag class.

In the exceptional case take a maximal same-coset pairing of $W$ with all block sums $h$ generating $H=2(F/2E)$. It leaves two singleton terms $X,Y$; contraction gives $P=h^{m-2}$ and residual $T=XYR$, where $R$ is the remaining sequence. The quotient group $G'=G_0/2E$ has exponent $c$, and $Q=G'/H=C_2^2\oplus C_c$. The contracted $PT$ is zero-free by disjoint block expansion. Every nonempty subsequence of $T$ whose sum is in $H$ must sum to $h$, since any other element can cancel with $P$. If the projected sequence of $T$ is a maximal atom of height $c-1$, its total lift is therefore $h$ and the unified theorem applies. Expanding blocks and lifting through $U$ yields the same index-two coset conclusion for original $S$; the exact omission formulas are only for the contracted sequence.

There can be a genuine barrier to instead covering the fixed subgroup $2F$. The explicit infinite family
$$S=e_1^{a-1}e_2^{b-3}e_3^{c-1}(e_1+e_2+e_3)$$
is zero-free of length $d^*(G_0)-1$; the last term, if used, leaves second coordinate $1,\ldots,b-2$ and cannot sum to zero. All subset sums have precisely second coordinates $0,\ldots,b-2$, with all first and third coordinates attainable. Thus the omissions lie in the odd second-coordinate coset $x_2=b-1$. But the target $(b-2)e_2\in2F$ requires the last term, all $b-3$ copies of $e_2$, and all $a-1,c-1$ copies in the first and third coordinates to cancel. It uses the entire sequence, so no proper subsequence covers this fixed subgroup. This is not a counterexample to the Emde–Boas conjecture; it shows why compensation rather than insisting on full coverage can be essential.

No assumption $d(G_0)=d^*(G_0)$ has been made. Existence of the flag for general near-extremal sequences, lower-height maximal atoms, and nonminimal projected sequences remain open in this approach.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
