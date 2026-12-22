# Complete equality-size classification of spiders against paths (both parities)

**Theorem.** Let S be a tree with one center of degree w≥3 and w pendant chains (arms) of positive integral lengths a_1,…,a_w. Let m=Σ a_i be arbitrary. Then
\[
 \boxed{\,S\succcurlyeq P_{m+1}
 \quad\Longleftrightarrow\quad
 \text{at least }w-1\text{ of the arm lengths are equal}.\,}
\]
Here domination is the normalized density comparison against every finite nonempty host graph. This is a complete arbitrary-degree, arbitrary-arm-length equality-size classification, not merely tripods, pairwise-distinct arms, or restricted certificate architectures. Universal linear threshold for arbitrary trees remains open.

Primary order and forest LP: Behague–Crudele–Noel–Simbaqueba arXiv:2305.16542v2, https://arxiv.org/html/2305.16542v2. Necessary equality core-shell theorem: repository 4343 Tree-Homomorphisms/equality-core-shells-4343/theorem.md, already independently checked. New sufficiency: commuting-kernel walk bound in [commuting-kernel walk bound](commuting-walk.md) (independently reconstructed and audited). This classification supersedes the tripod-only and distinct-arm partial result; they remain direct corollaries.

## Sufficiency

If w−1 arms have common length a and remaining arm length b, put p=w−1, B=A^a and C=A^b on the probability-normalized host adjacency operator A. These kernels are symmetric nonnegative and commute. The commuting-kernel walk inequality
\[
 \langle1,C B^p1\rangle\le\int (C1)(B1)^p
\]
is exactly t(P_{m+1},G)≤t(S,G), since m=pa+b and conditional arm integration gives the right-hand side. This proof gives equality-size dominance regardless of m parity. It also covers all shorter odd paths by the ordinary spectral comparison for even source path length or the odd-to-odd padded-sweep comparison for odd source path length. No restriction on whether b exceeds a.

## Necessary folded structure

Assume S dominates its m-edge path. Put H=floor(m/2), let c≥b be largest and second-largest arm lengths counting multiplicity, and D=c+b their diameter. Set q=ceil(D/2)≤H: if D even, D≤m−1; if D odd and m even, D+1≤m; if D odd and m odd, the sum of other arms is a positive even integer, so D+1≤m−1.

By the equality core-shell theorem 4343, the exact folded certificate gives a random folded homomorphism f into levels 0,…,H (top loop at H when m odd, no loop when m even), with
\[
 C=\{x:f(x)\ge q\}
\]
a nonempty connected q-dominating subtree. For each exterior vertex,
\(f(x)=q-\operatorname{dist}(x,C)\).
Writing S_j(C) for its distance-j shell, we have
\[
 \mathbb E|S_j(C)|=2 \quad(1\le j\le q).
\]
For every fixed cut i<H of the folded target, the number of connected components of the high preimage {f>i} has expectation1: deletion of edges crossing this cut cuts a tree into the disjoint low and high components. Expected low component count equals expected low vertex count 2(i+1) minus expected low internal edges 2i, hence2; expected cross count2 gives expected total components3. Consequently expected high count1. This Euler identity applies even for i≥q where connectedness of high preimage is not assumed. At equality, every folded vertex occupancy except the top in the even-m case, and every nonloop edge load, equals2 in expectation. The even-m top has expected occupancy1; the odd-m top has occupancy2 and a loop. This follows because every original vertex occupancy and edge load is1 and reflection-fold gives two preimages except that the center is a single preimage for even m. The 4343 shell argument uses only levels below q≤H, so applies verbatim for even m: all such levels have occupancy2 and no loop, high-component expectation1, and the diametral-path unimodality induction establishes connectivity/nonemptiness below q. Exterior labels strictly increase toward the core and hence shell distance j corresponds to folded level q−j<H, always occupancy2.

A connected q-dominating core missing the hub lies entirely in one arm, with its closest vertex at integer distance s≥1 from hub. Any other arm of length L then has leaf distance s+L from the core. A core containing the hub intersects every arm in an initial segment (possibly just the hub or the entire arm), with exterior tail length t_i between 0 and a_i. Such a core has nonincreasing shell profile |S_j(C)|= #{i:t_i≥j}.

## Case I: the maximum arm length c is repeated

Here b=c and q=c. A q-dominating core cannot miss the hub: if it lay in any arm, another c-arm would have tip distance c+s>q. Thus every core contains the hub. Its shell profile is nonincreasing, and the expectations of all q shells equal2. Consequently for each 1≤j<q, the nonnegative random drop |S_j|−|S_{j+1}| has expectation zero and is zero almost surely. Every exterior tail is therefore either length0 or length c. (If c=1 this is automatic.) Only arms of length c can have a length-c tail, and that happens exactly when their nonhub vertices are entirely outside C. Every other arm, including any retained maximal arm, is contained entirely in C.

Let M be the multiplicity of c, and s the number of omitted maximal arms (random). Then 0≤s≤M and E s=2 by shell expectations. If w=3, M≥2=w−1 automatically, so we are done in this case. For w≥4, at least two further arms outside the chosen diameter contribute positive lengths, hence H≥q+1 for either parity. (When m even this also holds for w=3, though not needed.) In particular q<H and level q has no loop.

On s>0, an omitted arm's first nonhub vertex is exterior and has label q−1. Its neighbor the hub lies in C, so f(hub)=q. Each of the w−s retained arms has its first nonhub vertex in C adjacent to hub; absence of loop at q forces it to map to q+1. These first vertices are in pairwise different components of {f>q}, since their unique connecting paths go through the hub at q. Thus the number of high components is at least w−s.

On s=0 the core equals the whole tree. Every source vertex has label≥q and some label is >q, because the source has an edge and no loop exists at level q. Thus there is at least one high component. Applying the expectation-one Euler identity at cut q gives, with P=Pr(s>0),
\[
 1\ge \mathbb E[(w-s)\mathbf1_{s>0}]+\Pr(s=0)
 =wP-2+1-P.
\]
Therefore P≤2/(w−1). On the other hand 2=E s≤MP, so P≥2/M. Combining yields M≥w−1. This is the claimed necessary multiplicity.

## Case II: a unique maximal arm c>b

Now q>b and h=q−b≥1. If a core misses the hub, it must lie in the unique maximal arm: otherwise the tip of that arm has distance c+s>q. (c≥q.) In that maximal arm its closest vertex's distance s from hub satisfies 1≤s≤h because a second-largest b-tip is s+b from C. Its intersection with the maximal arm is an interval, say at depths [s,t] from hub. The shell profile consists of one vertex at each distance 1,…,s toward the hub (hub at s), one per distance from s+1 to s+a_i for every nonmaximal arm a_i, and separately one per distance from1 to c−t on the outward maximal-arm tail. This follows from unique paths in a tree. The only possible positive jump of shell counts |S_{j+1}|−|S_j| occurs at j=s, when the inward path branches at the hub. In particular for every j>h the shell profiles of all such off-hub cores are nonincreasing. Cores that contain the hub have nonincreasing profiles at all j.

For j=h+1,…,q−1, each random drop |S_j|−|S_{j+1}| is therefore nonnegative, with expectation zero by the shell theorem. Thus no positive-probability core has a shell drop in this index range.

On any hub-containing core, at most one leaf can lie in shell q, namely the unique maximal-arm leaf (each nonmaximal arm length≤b<q). On any off-hub core with s<h, again only the maximal tip can lie in shell q, because all other tips have distance ≤s+b<q. (A vertex at maximal distance q from a connected q-dominating core must be an original leaf, since another edge away from the core would yield distance q+1.) Since expected shell q size equals2, there must be positive probability of an off-hub core with s=h. On that event, each nonmaximal arm of length a_i contributes one vertex at distances h+1,…,h+a_i. If any such arm has a_i<b, its contribution disappears between shells h+a_i and h+a_i+1, where h+1≤h+a_i≤h+b−1=q−1. All other contributions are nonincreasing in this range, so there is a positive drop there on a positive-probability event. This contradicts the zero-drop property. Therefore every nonmaximal arm has length b. Exactly w−1 arms are equal, as desired.

Combining the two cases and the commuting sufficiency proves the theorem. The entire necessity uses only equality-shell structure and an elementary Euler count; no enumeration, approximate LP witness, or probabilistic assumption beyond the exact forest certificate.

## Prior and finite exploratory checks

The earlier 4346 classifies near-maximal diameter (within two edges), not arbitrary spiders. 4343 supplies the shell necessity; the two-case multiplicity argument above is the new general source-side use. The positive commuting bound contains the elementary repeated-arm tripod Laplacian comparison as p=2.

An exploratory numerical folded LP checked all spiders (w=3,…,6) of E=2m for m∈{3,5,7,9,11}, 686 profiles, all feasible; also all small equality-size spider profiles far below that cutoff and discovered the all-but-one multiplicity pattern. These approximate experiments are not used in the proof and do not establish a universal ratio-two threshold. Pairwise-distinct odd-arm tripods through the tested range were infeasible numerically, consistent with the theorem. No full unequal-size classification or global upper threshold claimed. No external priority claim. Independent internal audit passed for both parities, including the folded-core induction and all geometric cases.