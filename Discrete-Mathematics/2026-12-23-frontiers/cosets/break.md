# Adversarial audit of the seven-coset argument

I found one substantive gap in the original §5. The revision using representatives of the classes with $d_{ij}=1$ resolves it. I find no outstanding mathematical gap in the revised proof, conditional on the cited results of Zhu and Margolis–Schnabel and the finite computations. This is an independent mathematical and computational review, without formal proof verification.

I reviewed `seven_proof.md` at SHA-256 prefix `ab25fb5c9c397041`, `seven_check.py` at `171d239dda4dc1c1`, and `seven_output.txt` at `f10f66ea1d212062`.

## Defect and repair

The previous claim $Y_{ij}\le Y_j$ reversed the inclusion. In fact $Y_j=Y_{ij}\cap K_i$. A stabilizer of an arbitrary $H_i$-slice in $Y_{ij}$ need not preserve the empty $H_j$-slices on those grounds. The prior transitivity and pairwise-disjointness claims therefore lacked justification.

The revised $W_i$ proof works. The triangle bound makes width-one edges into equivalence classes and gives $d_{ak}=d_{ik}$ for a classmate $a$ of $i$ and an outsider $k$. At pivot $i$, a classmate's trace index $t_a$ is coprime to every other trace index, so its support has only singleton masks. Conversely every singleton mask has regular entry $d=1$ by the revised computation. Thus $U_i$ consists precisely of the slices avoiding all labels except $i,k$ for an outsider $k$. This description proves $Y_{ik}$-invariance. The other blocks are invariant because $Y_{ik}$ fixes their defining cosets.

The $H_k$-slice stabilizer in $Y_{ik}$ has index in $G$ coprime to $t_i$ because the $B$ support and its complement each contain $3t_k$ slices. Its action on each block of $t_i$ slices must be transitive. The conditional fraction of each meeting slice given by the block is $1/d_{ik}$. Its measure $1/6$ forces support on exactly a fraction $d_{ik}/6$ of $H_k$-slices. The contained coset already has that support size, proving the claimed equality. Hence distinct representative sets are disjoint.

The common designated label and nesting check are important. They give $Q\subseteq\bigcap_i P H_i$ in the final contradiction. Merely showing that every $W_i$ avoids the two exceptional cosets would not prove this inclusion. The proof that the two table rows cannot coexist is valid since a triangle with edge 1 forces its other edges equal and a triangle with edges $2,2,3$ violates the upper and lower index bounds.

### Alternative short disjointness proof

Keep the representative sets and the nested-support conclusion. With representatives $i,k$ of different classes, apply the revised stabilizer argument to $U_i$ only. A slice comprising $W_k$ misses $C_i$, hence misses $U_i$ by transitivity. For $a$ a different member of the class of $i$, put $d=d_{ik}=d_{ak}$. The triangle has entries $1,d,d$, so the index bounds give
$$[G:H_i\cap H_a\cap H_k]=6 d t_i t_a t_k.$$
Inside an $H_i$-slice, the two partitions induced by $H_a,H_k$ have indices $t_a$ and $d t_k$, and the joint partition has index their product. Every pair of parts meets, by injectivity of the map from joint parts to ordered pairs and equality of the two counts. Therefore any $H_k$-slice meeting $C_aH_i$ meets $C_a$. This rules out intersection with $W_k$ and proves the desired disjointness for every block.

## Other checks

* The kernel reduction, inversion, double-coset inequality, and counting rules apply to arbitrary finite-index subgroups. Translation of a trace inside a slice produces a left coset of the intersection of the two right stabilizers. This lets the second pivot in §3 use the actual triple index.
* Zhu, Theorem 1.1, covers three and four, and the double-coset inequality gives two. Margolis–Schnabel, Theorem B, gives integer residue-class realizability for any group with up to four disjoint cosets. I checked these theorem statements against the local copies of arXiv 0807.2207 and 1803.03569. The proof does not rely on the separate December 22 proof for five and six.
* Pairwise gcd normalization preserves every pair. A private prime's owner is uniquely maximal in the original indices and maximal in the normalized bases. The independent direct-product coordinates for the profiles covering only divisors of $D$ preserve disjointness and make gcds exactly $D$. A proxy need only dominate shared prime exponents, which are bounded by the raw cofactors because tails are pairwise coprime. The matching test for the two orientations is necessary by exchanging any aligned pair. No actual group indices use the proxies.
* In the common-gcd $D=5$ case a regular tail may contain 5. The initial factor $D$ contributes at most the single 5 allowed by the gcd condition, and all later quotients are below 5. The slot argument requires $\gcd([G:Y_i],n_i)\mid D$, which holds.
* For the single 4 and 12 profile with $c=3$, the second pivot support $\lambda/9$ comes from the local triple index $3\lambda t_Lt_T$ divided by $(9t_L)(3t_T)$. For $\lambda=5,7$, the trace $\lambda t_T/3$ is integral and odd. Among two other 6 labels at least one has tail prime to $\lambda$. Disjointness with this support excludes 7 and forces its $e=1$ for 5. The other $e$ must then be 1 by strict disjointness of the two other supports. One of these two tails must contain 5. Adding its subgroup contributes a multiple of $t_J/5$ at most $t_J$. This validates the claimed $h\le5$ and excludes any new prime at least 7. Other mixed cases have the specified small quotients.
* For common gcd 6, orienting $g_{BC}\le1/2$ lets one process a potential regular owner of 5 before a quotient of 5 appears. Five support entries of 5 are impossible in the inverted family by the union bound using at most $d-1$ overlaps. Once $d_B=3$ for every ordinary pivot, the same tower works omitting any one or two regulars, including the owner of 5. Dropping the private factor 5 keeps any 5 arising from the support entries. The revised text correctly distinguishes these.

## Independent computation

I ran the revised checker and compared stdout byte for byte to `seven_output.txt`. I also ran a separate scratch verifier now included as [independent.py](independent.py). It enumerated divisors of $\mathrm{lcm}(1,\dots,D)$ as candidate bases, without the three-multiples shortcut. It used tenth powers for owner proxies, lifted residue choices through the incident gcds, assigned support columns directly to subsets of slots with sorted partial rows, evaluated the weights by integer matrix products, and tried all index-preserving permutations in the matching test. This avoids reliance on the maximal-mask recursion or the reverse matching rule.

It found the same 2, 1, 11 normalized profiles for $D=4,5,6$, respectively. After the direct-product reduction there were 85 owner cases covering 41,129 sorted initial support vectors. The mixed and smaller common-gcd cases were excluded as claimed. The final regular computation gave exactly the nine support vectors and 87 unordered five-mask configurations listed by the author, with no empty mask in those five positions. I checked singleton, nesting, and reciprocal conditions independently on all of them.

One editorial suggestion is to write “a regular label with $d_{ij}=1$” in place of “width 1” since the actual fraction is $1/6$. The reciprocal condition is true and appears unnecessary in the revised proof.
