# Disjoint cosets through seven

**INFORMAL PROOF** · 23 December 2026 · [Finite check](seven_check.py) · [Output](seven_output.txt)

**Theorem.** Suppose $2\le k\le7$ and $a_iH_i$ are pairwise disjoint left cosets of finite-index subgroups of any group $G$. There are distinct $i,j$ with
$$\gcd([G:H_i],[G:H_j])\ge k.$$

This is the full seven-coset case of [Sun, Conjecture 1.2](https://arxiv.org/pdf/math/0501451#page=7). [Zhu](https://arxiv.org/abs/0807.2207) treats $k\le4$. The [December 22 weighted proof](https://github.com/zianyan233/sun-disjoint-cosets-k6/blob/84eec6ed2391696d49057358afc625817e523d5f/PROOF.md) treats $k\le6$. Its double-coset inequality and stabilizer intersections are useful here. The proof below includes its own argument for five and six. It uses [Margolis and Schnabel, Theorem B](https://arxiv.org/pdf/1803.03569#page=2) for traces of at most four cosets. The general conjecture beyond seven remains outside the scope of this argument.

## 1. Restrictions at a pivot

As usual, quotient by the kernel of the action on the disjoint union of the seven or fewer coset spaces. This preserves indices and disjointness because the kernel lies in every subgroup. Henceforth $G$ is finite and $\mu$ is uniform probability. Let $C_i=a_iH_i$, $K_i=a_iH_i a_i^{-1}$, $n_i=[G:H_i]$. Inverting the family exchanges the right stabilizers $H_i$ and the left stabilizers $K_i$. For $i\ne j$ let

$$f_{ij}=\mu(H_iH_j),\qquad g_{ij}=\mu(K_iK_j),\qquad h_{ij}=\gcd(n_i,n_j).$$

Both $f,g$ are positive multiples of $1/h_{ij}$, since $[G:H_i\cap H_j]=n_i n_j f_{ij}$ is divisible by both indices, and similarly for the $K$'s. Also $f_{ij}+g_{ij}\le1$. Indeed $H_iH_j$ and $H_i a_i^{-1}a_j H_j$ are distinct double cosets, and the second has measure $g_{ij}$. In particular $h_{ij}\ge2$.

Fix pivot $i$. Call the left cosets of $H_i$ slices. The proportion meeting $C_j$ is $f_{ij}$. In a meeting slice the trace is, after translation to $H_i$, a left coset of $H_i\cap H_j$ of index $n_j f_{ij}$. The pivot slice $C_i$ misses all the others. These facts apply again within a translated slice.

We use two elementary counting rules. If $Y\le G$ and $L$ has index $n$, then $[Y:Y\cap L]$ is divisible by $n/\gcd(n,[G:Y])$ by the tower formula. Also, if $Y\le M$, this relative index is at most $[M:M\cap L]$, by injection on cosets. In particular, when intersecting some $K_j$ successively, after using $K_l$ the cost of adding $K_j$ as a factor in the index is at most $n_j g_{lj}$.

## 2. Finite reduction

Proceed by induction. Suppose the theorem fails at $k=D+1$, $D=4,5,6$. Every proper subfamily satisfies the assertion. The maximum pairwise gcd equals $D$, and at least three indices are divisible by $D$ because deleting one label must leave a pair with gcd $D$.

Write $b_i=\operatorname{lcm}_{j\ne i} h_{ij}$ and $n_i=b_i t_i$. The $b_i$ have exactly the original pairwise gcds. The tails $t_i$ are pairwise coprime. In fact a prime occurs in a tail only when its exponent in that index strictly exceeds the exponents in every other index. That label has maximal exponent for the prime among the $b_i$, possibly tied. The checker enumerates sorted profiles $b$ from all least common multiples of subsets of $\{2,\ldots,D\}$, enforcing these conditions on gcds and on proper subfamilies. The full list is in [the output](seven_output.txt).

If all $b_i\mid D$, we may replace each index by $Dt_i$. Take the product of $G$ with one cyclic group of order $D/b_i$ per label. In the new coset for label $i$, fix its own new coordinate and leave all other extra coordinates free. Disjointness persists and all pairwise gcds become $D$. In this case we work with the new profile $b_i=D$ throughout.

For each prime $p<D$ choose one *owner* with maximal $p$-valuation in $b_i$, choosing the unique label with $p\mid t_i$ if present. If no tail contains $p$, any maximizing label suffices. The checker enumerates these choices up to reordering. Call an unassigned label with $b_i=D$ an ordinary pivot. In all profiles retained, at least one exists. At such a pivot $h_{ij}=\gcd(D,b_j)$ since its tail has no prime below $D$ and no prime in common with any other tail. For $D=4,5$ we have already reduced to common gcd. For $D=6$ all primes of $b_j$ are below 6.

Write $d_j=D f_{ij}$. Thus $d_j$ ranges over the positive multiples of $D/\gcd(D,b_j)$ below $D$. Local trace indices are $m_j=b_j d_j t_j/D$. In testing **only pairwise gcds** of these indices we may increase the tails at the owners of $2,3,5$ (when below $D$) to the proxy factors $16,9,25$, respectively, dropping other tail factors. More precisely, every actual local gcd divides the corresponding proxy gcd. The exponent in a shared prime cannot exceed the largest exponent in the cofactors $b_j d_j/D$, at most $4,2,2$ for these three primes. No other prime can be shared. This also follows directly by writing $b_j d_j/D=(b_j/\gcd(D,b_j))a$ with $1\le a<\gcd(D,b_j)$. The proxy factors only affect the tests in the next paragraph. They do not replace actual group indices in any tower.

A *mask* lists the labels meeting one slice. On each submask of at most four, the trace indices must admit disjoint integer residue classes by Margolis and Schnabel. That property depends only on pairwise gcds and is preserved upon enlarging each gcd by divisibility, since residues must differ modulo the corresponding gcd. The checker searches residues modulo the least common multiple of incident gcds, translating the first to zero. On larger submasks the inductive gcd condition must hold, since there are at most $D$ nonpivot labels. All tests are necessary. Two further checks use these masks.

* **Weights.** For any nonnegative integer vector $z\ne0$ we need $\sum_j d_jz_j < D\max_M \sum_{j\in M} z_j$, by averaging over the slices including the empty pivot slice. For the two profiles involving 10 or 15 this test in both orientations suffices. The finite list of weights in the script is explicit.
* **Slots.** Let $Y_i=\bigcap_{j\ne i}K_j$. If $\gcd([G:Y_i],n_i)\mid D$, every $Y_i$-orbit of slices has size divisible by $t_i$ by the counting rule, since a slice has stabilizer conjugate to $H_i$. Each orbit has constant mask because $Y_i$ fixes every nonpivot coset setwise. We may therefore group slices into $D$ slots of $t_i$ slices with a common mask. There are at most $D-1$ nonempty slots and the column sums of their masks are $d_j$. The checker tests this by recursion. Since the tests on masks are hereditary, one can use maximal masks while discarding any excess memberships.

Where both orientations are used, for corresponding labels we require $d_j+d'_j\le D$. Inside any block of identical proxy indices a matching is possible exactly when increasing order on one side pairs with decreasing order on the other. Exchanging two aligned entries to reverse their pairing cannot increase the maximum sum. The checker uses this necessary test.

## 3. Justifying the slot counts

**Common gcd for $D=4,5$.** Begin the intersection defining $Y_i$ with the owners of 2 and 3. If distinct their joint index is $D c t_j t_l$ with $1\le c<D$ by the exact pair formula. If identical, start with that one subgroup. For each remaining label $j$, its tail has all primes at least $D$, so the next factor is a multiple of $t_j$ by the counting rule and has quotient at most $D-1$. This preserves the property that the index so far is $D$ times the processed tails times a product of integers below $D$. In particular the required gcd condition holds, in both orientations. The checker finds no compatible vectors.

**Profiles containing 4.** They contain only labels of base 4, 6 and possibly one 12. We refer here to the bases $b_i$. Select a base-4 label $F$, taking the owner of 2 if it is a 4. Start the intersection with $K_F$ and, if present, the subgroup of the 12 label $L$. This includes the owner of 2. With $L$ present, the index is $12c t_Ft_L$, $1\le c\le3$. We can choose the orientation so $c\le2$. Without $L$ the initial index is $4t_F$. If the owner of 3 is still unprocessed, it is a 6. Its tail divides the next factor, whose quotient is at most 3 by comparison with $F$, since gcd 2 forces support $1/2$. The owner of 5, if still unprocessed, has its tail dividing the next factor with quotient at most 3 by comparison with $F$. Further labels have no small primes in their tails, and the same bound applies. Thus all ordinary pivots have the requisite slot counts in this orientation. With at least two base-4 labels the checker rules out every vector already.

**A single 4 and a 12.** The checker uses both orientations, so we must also handle $c=3$. The only difficulty is an owner $T$ of 3 of base 6. If there is none, add any unprocessed owner of 5 and proceed as above. For the triple $F,L,T$ write

$$[G:K_F\cap K_L\cap K_T]=12\lambda t_Ft_Lt_T,\qquad 1\le\lambda\le9.$$

Indeed the factor on adding $T$ is a multiple of $t_T/\gcd(3,t_T)$ and at most $3t_T$. We show how to avoid any new prime at least five in the index apart from the processed tails.

In the **inverted family**, slice at $F$. The five 6 labels meet half of the slices each and $L$ meets three quarters. The mean number of traces is $13/4$. Some slice contains at least four traces. Their indices are $3t_j$ for the 6 labels and $9t_L$ for $L$. Without both $L,T$ all pairwise gcds would be 3, contradicting the four-coset case. Thus the slice contains $L,T$ and at least two other 6 labels.

Within that slice, take its $L$-trace as the next pivot. The support of the $T$-trace is $\lambda/9$ by the triple index formula. Each of the two other labels $j$ has support $e_j/3$, $e_j=1,2$. For $\lambda=5$ or $7$ the resulting trace indices are $\lambda t_T/3$ and $e_jt_j$, respectively. Here $3\mid t_T$ by integrality, and $t_T$ and all the $t_j$ for 6 labels are odd because of $F$. At most one of the two $t_j$ is divisible by $\lambda$. For a label without this divisor the two indices are coprime. Its support and that of $T$ must be disjoint and miss the pivot, forcing $\lambda/9+e_j/3<1$. This excludes 7 and forces $e_j=1$ for 5.

For $\lambda=5$, the two other labels themselves then have coprime new indices, so their supports are disjoint. The strict sum bound forces the second $e$ to be 1 as well. They cannot both miss the support of $T$, since $5/9+2/3>1$. Thus one is the owner $J$ of 5, distinct from $F,L,T$. Its index relative to $K_F\cap K_L$ is exactly $t_J$ by the second pivot calculation. On adding $J$ after the triple the relative index is therefore at most $t_J$ and is divisible by $t_J/5$. The fourfold index has the form $12h t_Ft_Lt_Tt_J$ with $1\le h\le5$. All labels still to be added have tails with primes at least 7. In every other surviving case $\lambda$ has only primes 2 and 3, so an unprocessed owner of 5 can be added by the earlier argument. This verifies the slot counts in both orientations and finishes the mixed profiles.

## 4. The common gcd 6

If 2 and 3 have the same owner there are at most two owners. Starting the intersection with them as in the $D=4,5$ case suffices in both orientations. The checker rules this out.

Write $B,C$ for the **cosets** of the distinct owners of 2 and 3, using subscripts $B,C$ for their indices and stabilizers. Call the other five labels regular. Their tails have primes at least five, and at most one is assigned 5. Choose the orientation with $6g_{BC}\le3$. Begin with $K_B\cap K_C$, of index $6c t_B t_C$ with $1\le c\le3$. For an ordinary pivot (regular and unassigned), add the owner of 5 next if it is regular, then the other nonpivot labels. Every step has relative index a multiple of the added tail with quotient at most 5, since the possible regular owner of 5 was added first. This gives six slots at each ordinary pivot.

For these ordinary pivots the one-orientation computation in the script shows that either all entries are at most four with $d_B=3$, or exactly five entries are five. The latter is impossible. Invert and consider the same pivot. Five supports now have width $1/6$ with pairwise coprime trace indices (their own tails), so are disjoint. The remaining support has width $d/6$ and trace index $d$ times its own tail, $1\le d\le5$. It can meet at most as many of the five supports as there are distinct prime divisors of $d$, at most $d-1$. The union therefore has measure at least one, despite missing the pivot slice.

Consequently $6g_{Bj}\le3$ for every ordinary pivot $j$. When omitting **any one or two** regular labels we can now take the intersection of the remaining left stabilizers, starting with $K_B,K_C$, then any included regular owner of 5, then the rest. Each regular addition has index a multiple of its tail with quotient at most 3 for ordinary labels, by comparison with $B$, and at most 5 for the possible regular owner of 5. If that owner is omitted, every quotient is at most 3. Thus for each omitted label $i$ the resulting index is coprime to $t_i$. In particular slots are available also for the regular owner of 5.

Put $d_{ij}=6f_{ij}$. For a pivot that owns 5, its entries to other regular labels are already at most four by symmetry. For entries to $B,C$, the nonpivot tails are all prime to 5, so any common five-factor comes solely from the support entries and is retained by the proxy. Thus at every regular pivot we can now omit the private factor 5 in testing gcds. It suffices to use proxy indices
$$(6,6,6,6,18,24)$$
for the four remaining regulars, $C$, $B$. In fact the largest 2-part of any other raw cofactor $d_j$ is four and the largest 3-part is three. For distinct owners the only relevant enlargement for the 2-owner is by four, and for the 3-owner by three.

Here are the only surviving regular support vectors. The first four entries are sorted. The two final entries belong to $C,B$, respectively.

| First four | Last two | Counts of unordered configurations of five masks |
| --- | --- | --- |
| 1133, 1333, 2233, 3333 | 23 | 1, 3, 1, 60 |
| 1224, 1444, 2224, 2444, 4444 | 43 | 2, 1, 9, 6, 4 |

No vector fits in four nonempty slots. In the first row call $B$ the designated coset, in the second row call $C$ designated. In **every** surviving configuration the only singleton masks are regular labels of width 1. A mask missing the designated label also misses the other exceptional label. Furthermore, each nonempty mask missing the designated label satisfies

$$\sum_{\text{regular } j\text{ present}}\frac1{d_{ij}}=1.$$

This is checked directly for all configurations by the function `slots`. To check that the two rows cannot coexist, consider a triangle of regular labels with edge values $x,y,z$. The index of the intersection of their three right stabilizers is a multiple of $6t_it_jt_l$ and is at least this number times $\operatorname{lcm}(x,y,z)$ by pair-index divisibility. The omitted tails have no factors 2 or 3 and $x,y,z\le4$. The index is at most the same number times $\min(xy,yz,zx)$ by the relative-index bound. Hence an edge of value 1 forces the other two values equal, and the triangle $2,2,3$ is impossible. A vertex from the second row can have no edge of value 1 to a first-row vertex, since the latter has a neighbor of value 3 and the former has none. It can have no edge of value 3 or 4 to a first-row vertex either. If both rows occur, the second-row vertex thus has edges of value 2 to the endpoints of any edge of value 3, a contradiction. There is one common designated coset $P\in\{B,C\}$.

## 5. Expanding the five regular cosets

The relation $i=j$ or $d_{ij}=1$ on regular labels is an equivalence relation by the triangle bound. Choose a representative $i$ of each class $I$. We will construct a set $W_i$ of measure $|I|/6$ consisting of $H_i$-slices that miss both exceptional cosets. The construction treats the whole class together.

Let $U_i=Y_i C_i$. It is a union of $H_i$-slices missing every other original coset. Since its number of slices is a positive multiple of $t_i$ and there is exactly one empty slot, $U_i$ comprises all $t_i$ empty slices. For $a\in I$ define the block

$$V_{ia}=\begin{cases} U_i & a=i,\\ C_aH_i & a\ne i.\end{cases}$$

When $a\ne i$, the trace index of $a$ at $i$ is $t_a$, coprime to every other trace index by the bound $d\le4$ and pairwise coprimality of tails. Hence its $t_i$ slices have singleton mask. These blocks are disjoint and each has measure $1/6$. Put $W_i=\bigcup_{a\in I} V_{ia}$.

To compare distinct classes with representatives $i,k$, let $Y_{ik}$ be the intersection of the left stabilizers except $K_i,K_k$. It has index coprime to $t_i,t_k$ as shown in Section 4. It preserves **each** block $V_{ia}$. For $a\ne i$ it fixes $C_a$ setwise. For $a=i$ we use the singleton check: $d_{ik}>1$, so there is no mask consisting only of $k$ at pivot $i$. Thus $U_i$ is exactly the collection of $H_i$-slices avoiding all $C_l$ with $l\ne i,k$. This description is preserved by $Y_{ik}$.

Fix an $H_k$-slice $S$. Its orbit under $Y_{ik}$ has size divisible by $t_k$. The orbit lies either in the support of $B$ or outside it, since $Y_{ik}$ fixes $B$. Both regions have $3t_k$ slices by the table. Thus the stabilizer $Z$ of $S$ in $Y_{ik}$ satisfies $[G:Z]=[G:Y_{ik}]\,b t_k$ for some $1\le b\le3$. This index is coprime to $t_i$.

The group $Z$ acts on the $t_i$ slices comprising $V_{ia}$. Each orbit has size divisible by $t_i$ by the counting rule, so the action is transitive. Therefore $S$ meets all these slices or none. In the former case the fraction of $S$ covered by the block is $t_i/(n_i f_{ik})=1/d_{ik}$. Hence the fraction of $H_k$-slices meeting $V_{ia}$ is exactly $d_{ik}/6$, since the block has measure $1/6$. But $C_a\subseteq V_{ia}$ already meets the fraction $d_{ak}/6=d_{ik}/6$ by the triangle bound. Thus the block meets **exactly** the same $H_k$-slices as $C_a$. In particular it misses $W_k$, whose slices meet no regular coset from outside the class of $k$. This proves pairwise disjointness of the $W_i$.

The set $X=\bigcap_i P H_i$ over the representatives has measure at most $1/6$ since it misses all the $W_i$, whose measures sum to $5/6$. By the mask check $X$ contains both $P$ and the other exceptional coset $Q$. It is invariant under the left stabilizer $K_P$, so the disjoint sets $P$ and $K_P Q$ lie in $X$. But $\mu(K_P Q)=\mu(K_P K_Q)\ge1/\gcd(n_P,n_Q)=1/6$. Adding the positive measure of $P$ is impossible.

This finishes the induction, subject to the finite enumeration and the cited theorem. No assumption of a normal subgroup or a cyclic realization of five or more traces is used.
