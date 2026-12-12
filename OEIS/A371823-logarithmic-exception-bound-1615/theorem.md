# A logarithmic exception bound for greedy permutation insertion

Consider a fixed nonempty permutation seed and successive insertions of the next maximum. At each step maximize the number of distinct standardized subsequences of all lengths, either allowing arbitrary cyclic shifts or disallowing them throughout. Ties may be broken arbitrarily. Write $p_m$ for the **actual chosen linear row**, and $D(p_m)$ for its score including the empty pattern.

**Theorem.** Fix a positive integer k. Through row m, the number of rows of length n>k with fewer than $\binom nk$ different patterns after deleting k entries is
$$
 O_k\big(m/\log(2+m)\big).
$$
The constant can depend on the path. More precisely, apart from a set E with
$$
 \sum_{m\in E}\frac{1}{m^{3/4}(1+\log_2m)^4}<\infty,
$$
there are $O_k(T/\log(2+T))$ such failures in **every** interval of T rows.

Thus the conclusion concerns, in particular, the actual two-deletion counts of [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq) for the [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) process. It allows infinitely many failures. It neither proves the all-row conjecture nor establishes eventual prolificity.

## 1. Inputs

Use the directed circle of a row. The length of an arc from x to y is the number of clockwise edges, with x and y distinct. Inserting the next maximum subdivides exactly one edge; changing the cut does not change this circle. Directed lengths between old endpoints never decrease. Call an arc M-short if its length plus the absolute label difference is at most M, and visible if it does not cross the actual cut.

Use the following consequences of the companion proof *Stable prescriptions and a common recut in greedy maximum insertion*, §3 (frozen theorem SHA-256 `188118a120c483c01e420f649b3cac55e4f9b13f23a9ca2a7bc0e172c590e05a`):

1. The densities $2^{-m}D(p_m)$ are eventually bounded below by a positive constant. At every row the number of L-short directed arcs, hidden ones included, is at most
   $$
   J_L\le C(1+L)^3 2^L \qquad(L\ge2).
   $$
   Indeed, in a late row of size bigger than 2L, at most (L^2) cross the cut; among visible ones a greedy matching loses a factor at most 4L, and the disjoint-endpoint bound (13) there is (O(L^2 2^L)). For smaller rows count all ordered pairs; enlarge C for the finite early segment.
2. For each fixed M there are fixed positive integers B,R and a set E as above such that any visible M-short arc outside E has an endpoint at circular distance at most R from some top-B label. We may enlarge E by finitely many rows.

The first input alone suffices for the birth bound below. For the final theorem take $M=k+1$: by [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25) the forbidden linear position-plus-value distances are exactly the integers at most M. The argument sharpens the qualitative branching method of the companion *Density-one prolificity of the actual greedy rows* (frozen theorem SHA-256 `7c02a5286e6056ab516ede348b6caa7ae557369a66d137e235f796bdad7d0450`).

## 2. Prune the insertion forest by final lengths

Fix an interval $I=[a,b]$ of T rows. We can work past a fixed initial segment, since the omitted number is bounded and the final estimates hold uniformly for shorter intervals too. In particular take $a-1$ at least the seed size and bigger than twice every fixed neighborhood length used below. Assume T sufficiently large. Put
$$
 H=\lfloor(\log_2 T)/6\rfloor,\qquad N=b+H.
$$
For any fixed positive integer P, put $S=\lfloor H/P\rfloor\ge2$. In rows $a-1,\ldots,N$ call an edge **heavy** if its directed interval in row N has at least S edges. Its final length is the number of leaves descended from it in the binary forest of edge subdivisions rooted at row $a-1$. A light edge has two light children. A split of a heavy edge can have two, one, or zero heavy children, called a branch, a continuation, or a death, respectively.

A death spans at least $S-1$ insertion nodes, including the split itself. The subtrees of different deaths are disjoint, since a death has no heavy descendants. Thus the number D of deaths is at most $(T+H)/(S-1)$. There are no heavy edges at the end, so there are at most D branches and at most D initially heavy edges. In particular
$$
 D=O_P(T/\log T).
$$

## 3. A uniform bound for births

Fix positive integers K and l. Count directed arcs of length exactly l with endpoint label difference at most K **at the time their later endpoint is inserted**. There are at most two per step. We claim that the number born in I is
$$
 O_{K,l}(T/\log T). \tag{1}
$$
For this section use $P=l$.

If no edge in the arc splits in the next H steps, charge H rows of unchanged occupancy. Distinct births do not charge the same row-arc because the endpoint labels determine the birth time. By the first input such slow births number at most $J_{K+l}(T+H)/H$.

For any other birth let t be its first split, within H steps. The new letter t divides the old arc into two positive directed arcs, each of length at most l, with label differences at most $K+H$. If either of them has length at most H even in row N, it gives a $(K+2H)$-short arc there. Such an ordered pair determines its birth time t, the old endpoint that survived and whether it was the start or end. In row $t-1$ there is just one directed length-l arc with this specified start or end. Thus the number of these exceptional parent births is at most
$$
 J_{K+2H}=O_K\big(T^{1/3}(1+\log T)^3\big).
$$

In all remaining cases each side of the split at t contains a heavy edge immediately after the split, since at most l light edges have total final length below or equal to H. We bound the number of such splits by a potential on the whole circle.

For each pair of consecutive heavy edges in clockwise order let d be one plus the number of intervening light edges. If only one heavy edge is present take the full turn to itself. Sum $\min(d,l+1)$ over the heavy edges, using zero when none are present. At a branch the old gaps retain their counts and a gap of size one appears. At a death at most two former summands disappear, so the decrease is at most $2(l+1)$. At a continuation or a light split with heavy edges present, one gap gains one intervening light edge and the others do not change. Without heavy edges the potential stays zero.

At a nonbranch, nondeath split of the remaining kind, the nearest heavy edges on either side of the new letter are distinct and lie within the old arc, now of length $l+1$. The gap between those heavy edges contains the new vertex and has post-split d at most l. This is precisely the gap that grew by one: contracting the new vertex either merges two light edges or merges a heavy child with its light sibling. There is therefore a unit increase even after truncation. The potential ends at zero and starts nonnegative, so there are at most $2(l+1)D$ such increases. Counting branches and deaths separately adds at most $2D$ steps. At any step at most l directed arcs of length l contained the split edge in the preceding row. This proves (1).

Summing over $l<M$ with $K=M$ bounds all M-short births. In I, each ordered pair is short for an initial part of its time alive, possibly empty. Call a nonempty such interval, intersected with I, a lifetime. There are $O_M(T/\log T)$ lifetimes, counting also at most $J_M$ present before I. Their total duration is at most $J_M T$.

## 4. Quantitative witness counts over all lifetimes

Use a fresh heavy classification for the same I and N, now with $P=R$. For each lifetime separately, each of its two endpoints x and each direction, consider steps after the first row of the lifetime and through its last. Call these four directed histories. Any step lies in at most $4J_M$ histories, whose total duration is at most $4J_M T$. A hit in a history is an insertion at one of the first R positions from x on the indicated side, measured at the birth of the inserted label.

Mark branch and death steps in each history. There are $O_{M,R}(T/\log T)$ marked steps with multiplicity; cutting there leaves that many pieces at most up to the number of histories. In any piece consider the slots $1,\ldots,R$ of the first R edges from x in that direction, using the same heavy status if read in reverse. During a step each heavy edge has one heavy successor, and its slot stays the same or increases by one, possibly passing beyond R. No heavy edge enters from farther away. Thus the integer
$$
 \sum_{i\le R:\ \text{slot }i\text{ heavy}}(R+1-i)
$$
never increases and drops at least once per change of the heavy slot set. It starts at most $R(R+1)/2$. Mark those changes as well and subdivide at them. In total we have $O_{M,R}(T/\log T)$ marked steps and constant-slot pieces, including the cost of starting histories.

Within such a piece let r be the largest heavy slot, or zero if absent. A hit must split a slot strictly after r, or slot r itself with its nearer child heavy: otherwise the heavy slot set would change. Consider two successive hits at times $t<u$ in this piece. Between the hits there is no insertion into the first R edges. Just after u the two labels are at positions between $\max(1,r)$ and $R+1$, and **all edges between them are light**. Indeed slots strictly after r up to R are light, and the displaced slot $R+1$ is light as well: it is the former light last edge or a light child when the last edge split. The interval between the two labels thus contains at most R light edges. In row N it has length at most H in this direction.

If $u-t\le H$, the two labels therefore give a $2H$-short directed arc in row N, reversing their order if the history reads counterclockwise. Each such final pair is charged at most $4J_M$ times since it fixes both insertion times and the second belongs to at most that many histories. This costs at most $4J_M J_{2H}$. Pairs with $u-t>H$ cost at most $4J_M T/H$ by summing the elapsed times in each piece. Including the first hit per piece and every marked step bounds the number of hits with multiplicity by $O_{M,R}(T/\log T)$.

For a lifetime starting at row s, ignore its first B rows. At any later visible row $n\notin E$, one of the top-B labels lies within R of an endpoint. That label was born at some $t\in[n-B+1,n]$ with $t>s$. It was within R on the same side already at its birth by monotonicity, hence was a hit. Each hit serves at most B rows. The ignored rows cost at most B per lifetime. This proves the asserted interval bound outside E.

Finally the reciprocal-weight condition gives $|E\cap[1,m]|=o(m^{3/4}(1+\log_2m)^4)=o(m/\log m)$ by monotonicity and splitting off a finite head. This proves the prefix estimate.

**Checks and scope.** Run `python3 -I -B verify.py` and compare with `replay.txt`. The finite checks exercise the pruning, gap potential and slot bookkeeping; the asymptotic conclusion uses the proof, not enumeration. No external review or historical priority is claimed.
