# Finding the 49-coset packing

The search used the group $G$ and numbering in [the proof](paper49.md). Its normal subgroup $A_4\times C_3$ has eight cosets, determined by the parity of $p$ and the two-bit tag $c$. Call these the layers. The four even layers have numbers $0,1,2,3$ and the odd layers have numbers $4,5,6,7$, with the tag in the last two bits. All triples, meaning cosets of order-three subgroups, lie in one layer. Reserve labels $84,192,276$ in layer zero. These are the three nonidentity double transpositions with $r=1$ and $c=0$, so the first two form a coset of order two.

A triple projects onto a single permutation $p$ or three distinct permutations with $p(a)=b$ for one fixed pair $(a,b)$. This follows because a 3-cycle on four letters fixes a unique letter. Call the first kind vertical. In the second kind the three permutations are determined by $(a,b)$ and the layer's parity. A six-element coset is the union of two triples. If the triples are nonvertical they have the same $(a,b)$ and lie in different layers. In fact the unique subgroup of order three in a group of order six is normal, so the projected subgroup fixes $a$. If both triples lay in the same layer, their order-six subgroup would lie in $A_4\times C_3$ with zero tag. Its involution would project to a double transposition in $A_4$, contradicting the fixed letter.

For one layer, let $t_{ab}$ count the nonvertical triples with $p(a)=b$. Count the extra triple that will be used on its own as part of these counts. For each permutation $p$ in the layer,
$$
\sum_a t_{a,p(a)}\in\{0,3\}
$$
except that the sum must be two for each of the three permutations with a reserved label. A zero leaves one vertical triple. A search over the 16 counts, each in $\{0,1,2,3\}$, gave 12 profiles for layer zero and 249 for each ordinary layer. For each $(a,b)$ the total over the layers must be even, except for the one extra nonvertical triple. No layer may contain more occurrences than all other layers combined, with allowance one for the exceptional pair. These are necessary conditions for the pairing step.

We tried combinations of profiles with five layers containing nonvertical triples. The following choice worked. Each entry lists four successive rows of the matrix $(t_{ab})$ in order $a=0,1,2,3$ and columns $b=0,1,2,3$.

| Layer | Matrix rows |
| --- | --- |
| 0 | 0000 2100 2010 2001 |
| 1, 4, 5 | 0000 0000 0000 0000 |
| 2 | 0000 0030 0030 0000 |
| 3 | 0000 0330 0000 0000 |
| 6, 7 | 1110 1110 1110 1110 |

The extra triple has $(a,b)=(3,3)$. To fill in the choices of $r$, we enumerated the cosets of order-six subgroups, retaining those compatible with the indicated nonvertical positions. A Boolean exact cover over these positions chose 22 six-element cosets and the extra triple. A graph on the 50 vertical triples joined two whenever their union was a six-element coset. Backtracking found a matching of 25 pairs. This yielded the table. The proof and its independent checker require no search software.

The same projection test with four layers gave no admissible profiles for the corresponding reserved set in $S_4\times S_3$ and in the equal-sign subgroup of $S_4\times S_3$ times $C_2$. This was an exploratory search with a particular hole pattern. No general lower bound is claimed.

## Further exploratory searches

For groups of order $6D$, the main pattern used $D-1$ six-element cosets, one pair and one triple. We also tried three exceptional sizes $2,3,5$ and $D-2$ six-element cosets on selected groups containing 5-cycles. These tests included $A_5$, $S_5$ and $S_5\times C_2$. In the last group many candidates remained unresolved when the search reached its conflict limits.

Within the 288-element group we also tested order-12 cosets with two exceptional sizes 4 and 6, aiming for 25 cosets. One trial reserved two copies of the same three missing labels, in the layers with tags zero and one. The restricted projection searches gave no witness. The searches were incomplete, and the least possible number of cosets is open here.
