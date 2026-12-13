# Adjacent pendant insertions in long diameter paths: the two-rank cost

Use n distinct planar sites with greatest three distinct distances
D>1>d after scaling. Set p=D²−1, δ=1−d², w=√(D²−1/4)−√3/2,
and let μ count unordered pairs.

Start with h≥4 paths of positive edge counts t_j. An enlarged path
must have t_j≥4, thus at least three nonleaf vertices (its spine).
At a nonempty set of chosen vertices U strictly inside these spines,
add k_U≥1 pendant neighbors each, making no other change. Neither
end of a spine may be chosen; each chosen vertex has two nonleaf
neighbors in the original path. There are no spacing restrictions
on the insertions. Assume these are exactly the positive-edge
components of the diameter graph, with arbitrary isolates in addition.

Write M=Σ(t_j−2)₊ for the number of original spine edges. Let b_U
count original spine edges joining U to an unchosen spine vertex. Let ℓ count
the excess cut components as in [R §1–2](../path-forest-two-rank-sum-2171/theorem.md):
a cut is an inactive–inactive unit pair; at each ordinary jump with
cuts count the number of components of the cut graph on participating
sites minus one, and sum over those jumps.

**Theorem.** For δ≤p and μ(1)>n,

    μ(1)+μ(d) ≤ 2n+M−ℓ−Σ_{U chosen} [2(k_U−1)−b_U [k_U≥2]].       (1)

The correction at U is nonnegative since b_U≤2. This is a raw
two-rank inequality on the stated long-component enlargement class.
We draw no general rarity conclusion.

We use the local proofs in [I: nonadjacent insertion accounting](../internal-diameter-path-insertions-2189/theorem.md),
especially the retained path budget in §2. We do not apply its
nonadjacency theorem to adjacent pivots. Also use [R](../path-forest-two-rank-sum-2171/theorem.md)
and its local interface
[A §5](../adjacent-diameter-hinge-account-2146/theorem.md).
The row geometry uses the
[forest scan](../high-deficit-arbitrary-diameter-forests-2081/scan.md)
§1 through (S1), independently of deficit.

## 1. Simultaneously suppressing the inserted rows

Say a core vertex is an original vertex of the starting paths.
At an insertion U, all added leaves lie strictly between its core
mates P,Q on the short mate arc. This is the row order in the forest
scan: a nonleaf mate must be extreme since a diameter from it to
another mate of its own must cross all the other spokes. Thus suppressing
all added leaves preserves the two ordered core rows and the path
components of the specified sizes. The active block ends, ordinary
jumps, cuts and ℓ are unchanged. In particular same-row distances
are strictly below d in the original set, p<.172, D<1.084 and
D≤√2 d. Use q for the number of insertions (chosen vertices),
u=Σ k_U, and a prime for counts on the n′=n−u retained sites.

First count the pairs lost from a leaf of U to a site X which
is neither U nor a diameter mate of P or Q. We have XP,XQ≤1.
The argument of I §1, with precisely this hypothesis, gives
at most two losses per chosen U, both at d. Indeed strict angular
convexity puts a d contact at an end of the inserted row, with
a unit contact to the adjoining extreme mate. Each end has at most
one such witness by the signed two-circle calculation there.

All other lost pairs at ranks one and d belong to rectangular
arrays indexed by spine edges with at least one chosen end.
For a spine edge UP write the window as Q–U–P–W. On U's side
take the mates other than P, from the first after P through Q;
on P's side take the mates other than U, from the first after U
through W. An unchosen side has just its final member. Take all
pairs between the two lists. This accounts in particular for
an inserted leaf whose other endpoint is another inserted leaf
at the adjacent pivot. A core leaf has no additional mate beyond
its pivot, so no such exceptional array is needed there.

Distances in this array strictly decrease along either list.
For instance, if H is any member on P's side, PH crosses UQ,
and angle PUH equals π/2−∠UPH/2>π/3. Thus as a ray at U goes
from UP toward UQ, it approaches UH throughout. All entries
are at most one by the assumed graph. The bottom right entry
QW is retained. There are two types:

* Single insertion edge: exactly one chosen end U. The array
  is a line, QW≤d, with at most min(k_U,2) losses at one or d.
  QW=d permits one loss of length one (and requires k_U=1).
* Double insertion edge: both ends chosen. QW<d, since at
  least two strict steps separate it from the largest entry.
  There are at most three losses: the top left entry and its
  two immediate successors. An entry two steps away along a
  row or column, or one step down and one across, already
  lies below d.

Each array loses at most one unit. If B is the number of double
edges and b=Σ b_U the number of single edges, b+B≤M and
b+2B≤2q. Unit length survives because n≥2q and μ(1)>n.
The diameter survives. For Δ=μ(1)+μ(d)−μ′(1)−μ′(d) we have

    Δ ≤ 2q+Σ b_U min(k_U,2)+3B.                                 (2)

## 2. Which payments are needed

We claim

    μ′(1)+μ′(d) ≤ 2n′+M−ℓ−b−3B.                                  (3)

If no d pair survives, use the literal unit count of I §2.
With its l seams, o occupied jumps and v unit diagonals,

    2n′−ℓ−μ′(1) ≥ 2h+2l−o−v ≥ M+b+B,

since l≥M, o≤h and v≤M−b−B. This implies (3) by B≤M.
There is no change of rank label. Otherwise d is the retained
third distance. I §2's retained account applies: it requires
the core paths, their scale and order, and the actual ranks, not
retained unit richness. We recall its relevant resources:

* A window has a base of 3−[QW≥d], with the diagonal counted
  separately. Its other costs are the slots P→Q and U→W, one
  each, and at most one inner tie. There is one allowance per
  ordinary single. The terminal and regular accounts are unchanged.
* A tie involving a single can be charged to one such single in
  that window, since each central single belongs to a unique
  half-list. If an ordinary, undesignated overrun needs a single
  outside its own list to pay a seam-pair tie, R §3 ensures
  strictness in the other list's ties or gives the independent
  terminal payment. The different overrun payments are directed
  as in R §3. They never use another window's base.

On a single edge with QW<d keep one base unit unused by spending
at most two. On a single edge with QW=d spend at most one base
unit. On double edges leave the **entire** base of three unused.
Here is how to do this simultaneously.

For either type with U chosen, a use of P→Q has a retained
witness YP=1, YQ=d. Necessarily Y sees every inserted L at U
strictly below one, by (S1) with endpoints P,Q, so YL≤d.
Also UY≤1, since only P,Q are its mates on the core. Thus the
short-root proof I §3 applies **without** any restriction on
whether P is chosen. Writing α=∠PUQ, r=UY, ψ the angle at U
from UP to UY toward Q, that proof gives

    α/2<ψ<α,     r=p/(D cos ψ+√(1−D²sin²ψ))<p/D,
    δ<p−2w².                                                     (4)

Apply the reflection as well if P is chosen.

Suppose δ>p−2w². At every chosen U the seam J supported at P,Q
is absent by I §5: any inserted L would satisfy
0<1−JL²<.16p<δ. On a single edge the specified slot P→Q is
absent by (4); on a double edge **both** slots are absent.
Any tie in these windows therefore uses an ordinary single,
since the seam pair is unavailable. Pay the tie by that single.
At most the other slot remains on a single edge and there is
no remaining cost on a double edge. The directed overrun
payments in other windows cannot reuse a tie-paying single,
as recalled above.

Suppose instead δ≤p−2w². Now R §4 excludes every inner tie,
even at equality; there are no overrun payments. On a single
edge with QW<d, both slots already fit. On a single edge with
QW=d seek a separate single payment for P→Q if used; on a
double edge seek such a payment for **each** used slot. It
remains to verify these payments are available and distinct.

## 3. Availability

In either case QW=g≤d. Analyze P→Q, reflecting for the
other slot. As in R §§2–3 a passing use would require g=1.
The initial seam sees Q at one, while at an interior P the
other seam sees Q strictly closer than W does by projection
from W. If P is interior, these are its two arc endpoints. If P
is terminal on the spine, we must be on a **single** edge
with g=d (a terminal pivot is unchosen), and I §5's exact
before-radial argument excludes its outer junction.
Thus the slot use is by an ordinary single at P. If the
single is central it has an unused allowance even if owned
by the neighboring window: there are no inner ties.

The only other case is the terminal outer single on that
single edge with QW=d. Here use I §5 verbatim: the single is
strictly before PW, strict against the opposite W-list and the
actual next polygon neighbor N if WN=1, and has the independent
terminal saving of A §5. This comparison uses only the geometry
of the core; the additional leaves were used to obtain (4),
not to alter any arc. A terminal panel can only be asked by its
one window. Different terminal panels on a shared jump keep the
simultaneous mark and receipt payments of A §5 as in R §2.

## 4. No double payment at a shared pivot

Ordinary singles have unique supports, so the only possible
duplicate payer is a single Y at P paying both P→Q and P→T
on the path Q–U–P–W–T, where U and W are chosen. This case
works even when the two slots belong to double edges. We
give a version of the two-sine argument of I §4 using only
D<1.084 and p<.172.

Use coordinates

    P=(0,0), U=(D,0), W=D(cos β,sin β),
    Q=D(1−cos α,sin α),
    T=D(cos β−cos(β+α′),sin β−sin(β+α′)).

These follow from the crossing of UQ and PW, and WT and PU,
with β=∠UPW, α=∠PUQ and α′=∠PWT in (0,π/3). The ray PY
is between PU and PW by R §1. Write θ=∠UPY, θ′=∠YPW,
θ+θ′=β. With S=sin α+sin α′ and y=UW, (4) gives

    sin θ = r sin ψ < (p/D) sin α,
    sin θ′ < (p/D) sin α′,
    sin(β/2) < p√3/(2D),      cos(β/2)>.988,
    y = D(sin θ+sin θ′)/cos((θ−θ′)/2) < p S/.988.

Indeed both angles are acute and their sines satisfy the
same upper bound as the half-angle. Project Q−T onto
(−sin(β/2),cos(β/2)). As QT≤1 we obtain

    1 ≥ D[S cos(β/2)−(2−cos α−cos α′)sin(β/2)]
      > S [√(1+p−3p²/4)−p/2] > .985 S.

Here 1−cos α < sin α/√3 and similarly for α′. The bracket
differs from one by p²/(1+p/2+√(1+p−3p²/4))<.015.
Thus S<1.016. Since QW≤1,

    p ≤ 2·PQ·y cos((α+β)/2) ≤ 2Dy sin α,

and similarly for α′. Both sines exceed .988/(2·1.084·1.016)
>.448, hence both are less than .568. This improves (4) to
r<.63p since √(1−.568²)>.82 and √(1−1.084²·.568²)>.78;
the reflected root has the same bound. Consequently

    y < 1.084·.63p S/.988 < .705p,

forcing each sine above 1/(2·1.084·.705)>.65. This contradicts
S<1.016. The decimal guards are rational.

The payments are therefore simultaneous on every component.
This proves (3), and (2) plus (3) gives (1). The proof uses
no asymptotic estimate or computational search.
