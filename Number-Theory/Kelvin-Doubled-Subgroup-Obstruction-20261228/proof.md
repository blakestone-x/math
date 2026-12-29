# Proof

Let $\Sigma^*(W)$ denote sums of all indexed subsequences, including the empty sum. Zero-sum-free means no nonempty indexed subsequence sums to zero. Repeated values are allowed, and all pairs and triples below involve distinct indices. We prove the exact omission criterion in the README.

## 1. An elementary sumset lemma

For any zero-sum-free sequence in a finite abelian group of order $m$, appending a term $a$ strictly increases the previous subset-sum set $X$: the translate $X+a$ has the same size as $X$ but does not contain $0$, which belongs to $X$. Thus its union with $X$ has size at least $|X|+1$. At length $m-1$ all group elements are covered.

At length $m-2$, for $m\ge4$, if there are two distinct terms $a,b$, order them first. The four sums $0,a,b,a+b$ are distinct; each additional term increases the sumset, so it covers the group. Hence incomplete coverage at this length requires a constant sequence $h^{m-2}$. Zero-sum-freeness forces $\operatorname{ord}(h)\ge m-1$, so by Lagrange it is $m$. The group is cyclic, and the only omitted point is $-h$. For $m=3$ the single nonzero term generates; for $m=2$ the empty sequence omits the unique nonzero element of the order-two group.

## 2. Exact local obstruction

If disjoint nonempty subsequences of $W$ sum into $H$, their block sums give a zero-sum-free sequence in $H$ and every subset sum of these block sums is realized in $W$.

Let $z$ count terms in $H$, and let $t$ be the number of odd multiplicities in the three nonzero quotient cosets of $G/H\simeq C_2^2$. Pack all $H$ terms as singletons and same-coset terms in pairs. Their sums belong to $H$. There are $m-1+(z-t)/2$ blocks since $|W|=2m-2$ and $z\equiv t\bmod2$. If $z\ge t$ we cover $H$ by §1. The only remaining cases are $(z,t)=(0,2),(1,3)$. In the latter, combine the three unmatched terms into one cross-coset triple, obtaining $m-1$ blocks and covering $H$. Thus failure forces $(z,t)=(0,2)$.

Now every maximal same-coset pairing leaves two singletons and gives exactly $m-2$ blocks. Any specified same-coset pair can be extended to such a packing. If $m\ge3$, any specified triple in the three different nonzero cosets can also be extended to a packing with $m-2$ total blocks: after removing its three terms, exactly one remaining coset multiplicity is odd, so the rest gives $m-3$ pairs. If $H$ is not covered, §1 forces the block sequence of every such packing to be constant with some generator $h$, with sole omission $-h$. Any genuinely missing point of $W$ belongs to every packing's omission, so all packings have the same $h$. In particular every specified pair or triple sums to this $h$. For $m=2$, failure means the two terms are in distinct nonzero cosets; the pair/triple conditions are vacuous and $h$ is the unique nonzero element of $H$.

Conversely impose the stated conditions, including a generator $h$ of $H$. Any nonempty subsequence with sum in $H$ has equal parities in the three quotient multiplicities, hence decomposes into same-coset pairs and at most one triple across different cosets. It has at most $m-2$ blocks: $m-1$ would require at least $2m-2$ terms, with equality only for an all-pair packing of all $W$, inconsistent with two odd multiplicities. Its sum is $rh$ for $1\le r\le m-2$, which is nonzero. Hence the conditions themselves also imply zero-sum-freeness. A maximal pairing realizes every $0,h,\ldots,(m-2)h$ while $-h$ is impossible. This proves the iff for arbitrary finite abelian $G$ with quotient $C_2^2$, including failure forcing $H$ cyclic. For $m=1$ the trivial subgroup is always covered.

## 3. Exact enumeration for $C_2\oplus C_{2m}$, $H=2G$

Fix the uniquely determined generator $h=(0,2r)$, $\gcd(r,m)=1$. Let $r_i$ count roots $x$ of $2x=h$ in each of the three nonzero $H$-cosets (not in $H$). The possible second coordinates are $r,r+m$, with both first coordinates allowed. If $m$ is odd, the two possible second coordinates have opposite parity and the root counts are $(1,1,1)$ across the nonzero cosets. If $m$ is even, $r$ is odd and both coordinates are odd; the counts, in some order, are $(2,2,0)$. Set $R=\sum_i r_i$ and $B=\sum_{i<j}r_ir_j$; both are 3 for odd $m$ and 4 for even $m$.

For $m\ge3$, a populated coset of size at least three is constant by comparing two indexed pairs sharing one index. If all three cosets are occupied, the triple rule forces constancy in each populated coset; every repeated value is a root of $2x=h$. All three counts cannot be at least two, since doubling their triple sum would give $3h=2h$. The following four cases exhaust the possibilities for fixed $h$.

1. Two occupied cosets, one singleton and one odd repeated coset. Choose the repeated value ($R$ options), the other coset (two choices), and singleton ($m$ options): $2mR$.
2. Two occupied cosets, both odd counts at least three. Choose the two roots in different cosets ($B$ choices), then use fixed coset ordering and choose first count $3,5,\ldots,2m-5$ ($m-3$ choices): $(m-3)B$.
3. Three occupied cosets, both odd counts one, third even count $2m-4$. Choose its root $c$ ($R$ choices), then choose the value in one fixed named singleton coset ($m$ choices); the other is fixed by the required triple sum $h=2c$: $mR$.
4. Three occupied cosets, exactly one singleton odd count. Choose ordered roots for odd repeated and even repeated cosets ($2B$ choices), the repeated odd count ($m-3$ choices), and the singleton is determined by the triple sum: $2(m-3)B$.

Each described multiset has exactly the required pair/triple properties, so is zero-sum-free by the converse in §2. Categories and generators are disjoint, yielding $\varphi(m)[3mR+3(m-3)B]$. This is the displayed formula since $R=B$. For $m=2$ the two singleton cosets can be chosen in three ways and each value in two ways, producing 12, which also agrees with the formula.

## 4. Restricted application to the rank-three Emde–Boas problem

Let $G'=C_a\oplus C_b\oplus C_c$ with $2\mid a\mid b\mid c$, and use a direct-summand basis $e_1,e_2,e_3$. Write $E=\langle e_1\rangle,F=\langle e_1,e_2\rangle$. Let $S$ be zero-sum-free of length at least $a+b+c-4=d^*(G')-1$. Suppose it has disjoint components $U,V$ of lengths $a-2,b-2$ supported on $E,F$, respectively. By §1, the subset sums of $U$ contain $2E$: if any element of $E$ is omitted, it is the negative of a generator and hence outside $2E$; for $a=2$ the claim is trivial. Consequently the image $W$ of $V$ in $F/2E\simeq C_2\oplus C_b$ is zero-sum-free; any projected zero would cancel with a sum of $U$.

If $W$ is not exceptional under §2 with subgroup $2(F/2E)$, its subset sums cover that subgroup and thus $U V$ covers $2F$. When $b=2$ this subgroup is trivial. The remaining terms project to a zero-sum-free sequence in $G'/2F\simeq C_2^2\oplus C_c$, with at least $c$ terms. The prior [Geroldinger–Yang Theorem 4.7](https://arxiv.org/html/2608.19090v1) and [Part II Theorem B](https://arxiv.org/html/2609.17127v2) give $\nu_2=c=d(C_2^2\oplus C_c)-1$. All missing nonzero sums of the projected residual therefore lie in a nonzero index-two coset. Since $UV$ covers $2F$, all preimages of realized projected sums are realized in $S$; the same coset conclusion lifts. This is an application of the established subgroup lifting mechanism in Part II Lemma 3.4.

No equality $d(G')=d^*(G')$ is assumed. The flag imposes an actual structural hypothesis on $S$; it has not been shown that an arbitrary near-extremal $S$ has it. The exceptional local case challenges this extraction and is not a counterexample to the global assertion. The unrestricted rank-three question is not resolved by this local result; see the updated homocyclic status below.

## 5. Prior and checks

The pair/triple factorization of elementary-two quotients and long rank-two sequence structure are strongly anticipated by [Savchev–Chen, INTEGERS 12 (2012), A51](https://math.colgate.edu/~integers/m51/m51.pdf), particularly §3. The new scope here is the exact elementary subset-sum-omission predicate and count, not a new classification of all long zero-sum-free sequences; the broader prior classification can be applied to their minimal zero-sum completions. See [audit](audit.md) for additional source comparisons and finite evidence.

**Literature status clarification (29 December 2026).** A later preprint by Gao–Geroldinger–Wang–Zeng, [arXiv:2611.24775v6](https://arxiv.org/html/2611.24775v6), revised December 20, proves exact Davenport constants for fixed-rank homocyclic groups at all sufficiently large exponents (Theorem 1.2). The first part of its Proposition 9.1 proof in §9.1 directly implies that, for any fixed rank s, sufficiently large n satisfies ν(C_n^s)=s(n−1)−1, including rank three. The general nonhomocyclic rank-three question and cases not covered by that eventual result are distinct. This manuscript concerns its particular lifted configurations, exact index-two subset-sum coverage and/or selected-flag obstruction, not a proof of the already established eventual homocyclic result. Its scoped mathematical statements are unchanged. We checked the updated primary implication, not independently replayed the entirety of Theorem 1.2.
