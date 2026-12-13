# A high-deficit bound from four induced diameter edges

Let $G$ be the diameter graph of $n$ distinct planar sites with largest two distinct distances $D>1$ and $1$. Assume $G$ is a **forest** with induced matching number $\rho\ge4$. That is, there exist four disjoint diameter edges whose eight endpoints span **no other diameter**. Extra diameter neighbors outside those eight and arbitrarily many isolated sites are allowed. Let $h$ be the number of nontrivial components; $h$ can be as small as one. Write $\mu$ for unordered distance multiplicities, $d$ for the third-largest distinct length (which exists), $p=D^2-1$ and $\delta=1-d^2$.

As in [Forests](../high-deficit-arbitrary-diameter-forests-2081/theorem.md), an active site is incident to a diameter, a cut is a unit pair with both ends inactive, and $\ell$ counts components of the cut graph on its participating sites minus the number of occupied pairs of opposed open gaps. This quantity is zero if there are no cuts. We justify the gap convention also for the connected case.

**Theorem.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
                    \mu(1)+\mu(d)\le2n-\ell .                 \tag{1}
\]
It follows that under the deficit and graph hypotheses two distinct distances occur on at most $n$ pairs each: the diameter, and either the unit length or $d$.

It is important here that the four edges be an induced matching. For instance the alternating four-edge matching of a seven-edge path retains all seven edges, and cannot by itself support a proof requiring a pure matching on the retained vertices. No claim is made about all matching numbers in place of the induced number, cycles, or the low-deficit regime.

## 1. The component ranges

Write the diameter edges in the monotone lifted staircase of [1964 §1](../diameter-matching-support-budget-1964/theorem.md), using $X,Y$ for the single steps and $Z$ for the simultaneous step. The convention in a half-period is important: the following half is the transpose, interchanging $X,Y$. There are $h$ steps $Z$ per half-period, since their number is the number of vertices less the number of edges on the active forest. Between consecutive $Z$ steps are two rows of a component, with all incident cells connected by single steps. To see the row assertion even for $h=1$, an occurrence of a vertex as first coordinate stays in one consecutive block, never across a $Z$ step. Its second-coordinate occurrences are precisely the transpose block one half-period away. In particular the two rows of a single string between simultaneous steps are disjoint: their coordinate occurrences, if equal modulo the active count, would place a single first-coordinate block in distinct strings. Different strings modulo a half-period have no common vertex for the same reason. Their paired ordinary gaps are the simultaneous steps. For $h=1$ these are the two gaps between the end of one row and the beginning of the other, a **single** ordinary jump.

Suppress only the mates strictly intermediate in a fan, leaving both extreme mates of every pivot. Each component on the retained vertices is a path of $t_j\ge1$ edges; we call this its **stripped path**. It has both original terminal leaves when $t_j\ge2$. This is not the usual removal of all leaves. In [anchors](anchors.md) we establish the replacement geometric tests and show, with $\rho_j$ the induced matching number of component $j$,
\[
  1\le t_j\le 3 \ \Longleftrightarrow\ \rho_j=1,\qquad
  t_j\ge2\ \Longrightarrow\ \rho_j\le \lfloor t_j/2\rfloor .    \tag{2}
\]

* For $h\ge4$ the result is Forests itself.
* For $h=3$ the condition $\rho\ge4$ is exactly that at least one stripped path has **four or more edges**. This includes the ordinary four-edge path without additional leaves. The proof for $h=3$ is §§2–3 below with [anchors](anchors.md).
* For $h=2$ or $1$, [the folded ends](folded.md) verify separately all additional identifications and ownership checks needed in §§2–3. In particular when the two ends of the same component must be tested at once, a separate compatibility argument is needed.

## 2. Geometry used in place of the component bound

We transfer the local proof of Forests; we do not invoke its global conclusion when $h<4$. In references below, **scan**, **turns**, **ends** denote its [rank scan](../high-deficit-arbitrary-diameter-forests-2081/scan.md), [inward charges](../high-deficit-arbitrary-diameter-forests-2081/turns.md), [interface proof](../high-deficit-arbitrary-diameter-forests-2081/ends.md). The following are the points where separation or matching size matters.

1. By anchors §§1–2 the full active polygon has sides $<d$ and two-step chords $\le d$, and the same is true after suppressing intermediate leaves. Distances between any two mates of one pivot are $<d$. All scale bounds are supplied by the induced polygon. Consequently the transverse-junction, support and reinsertion arguments of scan §§1–2 use these estimates in place of intervening component counts. In particular the active pin uses all original vertices at scale $D$. The pin with one or more unit supports uses the compressed polygon at scale one followed by the **strict no-skips** argument (S3), even for long fans. A cut crosses every diameter and cannot pass between consecutive mates. It therefore joins the opposed ordinary gaps of a single $Z$ by §1.
2. Every test imposing one facing edge or the opposing pair of facing edges uses anchors §§3–4. At $h=3$ the two edges are in different components. At a regular center (a one-edge component), its two neighboring facing choices are also in distinct components, so imposing all three works simultaneously. This supplies the full-jump collision exclusion of [M §§3,5,6](../high-deficit-diameter-matching-with-cuts-2008/theorem.md) as well as the separate empty-jump and retained-jump comparisons. At a star center with two ordinary ends **do not** impose both incident spokes simultaneously: use the indicated facing choices separately as in [Paths arms §3](../high-deficit-diameter-path-star-forests-2062/arms.md). The explicit bounds below, not a four-edge subconfiguration containing both spokes, are used to compare its two sides. Interior same-support locality comes directly from clipping, as proved in anchors §4.
3. The full augmented list in scan §3 is unchanged in form: insert the cuts in each occupied gap pair in increasing order and use simultaneous steps at its two ends. Every pair internal to the opposed closed lists is counted there; the other polygon pairs are still assigned by the two positive displacement counts in that proof. The local words at most two steps out of each basic block use only monotonicity and the full immediate-flank rule. In particular a mixed passing assignment is still at a terminal leaf with a degree-two facing pivot. A window diagonal is never an ordinary leg, because its row-to-column word is $XY$ instead of $Z$.
4. In the turn tests the local vertices occur on the two rows of a single component. A mark at a pivot of degree two needs the adjacent extra mates in those rows and both diagonal units. To see the full scan implication here, two consecutive mates $P,Q$ of $U$ cannot both be unit flanks at another active vertex: in the linear order starting just after that vertex and ending just before it they would have to enclose a nonempty mate block, despite being consecutive. With a diameter to one of the two, the flanking unit forces that vertex immediately next to $U$ on the other row, exactly as in turns §1. The needed chord between the two flanking extra mates is a full two-step chord. At a selected seam the remaining central singles are isolated in their own deficit pool; the selection test needs just the fan chords and clipping, with no reference to $h$. The dual inward charges, even on intersecting windows and at equality in the middle-height split, are local to the same ordered rows. The separation at a nonfacing extra support in (G4) is between opposite rows, not across an extra ordinary jump. At $h=3$ vertices on opposite rows of one component cannot be consecutive as supports; (S2) removes all intermediate-leaf alternatives. The reassignments to the unused outer directions at valences three and four have one owner precisely as in turns §4.

Here and below tests on an ordinary arc at an end use its actual neighboring components. In particular clipping at an intervening pivot or retaining a matching test never alters the labels of the endpoints of a cut.

## 3. Two-ended comparisons and the sum

For $h=3$ there is a possible difference from having four components: a two-block comparison around the other side of a jump could itself involve a leg. The following are the required **actual** inequalities, with no blanket assumption that every pair from separated components is short.

At a terminal arm write the rows in the orientation of ends §1 as
\[
             T,P,\ldots,Q,\ldots;\qquad T',U,\ldots,\qquad
             TT'=PU=QU=D,
\]
where $P,Q$ are the extreme mates of $U$ with $P$ terminal. Then $TQ\le d$ by the compressed two-step bound; $T'Q<T'P\le1$ by the scan passing $P$. The same inequalities hold with any intermediate leaf between $P,Q$. If $V$ is the next vertex after $U$ on the other row, $TV<TU\le1$. For $R$ immediately after $Q$ in the compressed row order, $TR\le d$ by anchors §2 item 3, and $T'R<T'Q$ by the scan starting at $T$. This last comparison is used for $R$ in that row or at the next component. Thus even the terminal leaf guard with a further extreme past $Q$ uses a genuine upper bound $d$: any such active $R$ with $UR=1$ is the first vertex after $Q$, and an inactive extreme there is unit at $U$ and not supported at $T$ by nonadjacency.

The two-ended star-pivot comparison, with $R,V$ the next facing pair after $Q,U$, needs $TV,RT'\le d$. They follow by passing $U$ at $T$ and $Q,P$ at $T'$ respectively, through the corresponding facing scans. In the displayed rows the supports $T,U$ and $Q,T'$ are nonadjacent across rows, and $Q,T$ have $P$ between them. These facts check both extra-support directions for the empty and retained end comparisons of ends §2, including the alternative extreme in the marked-junction guard. At a regular center, simultaneous retention in item 2 of §2 controls the neighboring active comparisons and rules out a double mark between full jumps. The two-arm single debit and the paired-junction cancellation thus use precisely the original slots. At a terminal pivot with one inward and one ordinary charge, reverse the above inequalities for ends §3; the additional $d$ bound from the first end of an inward slot to the next external vertex uses a two-step chord for a degree-two fan, and the one-sided scan through all mates for a higher-degree fan. No home-jump credit is used outside its two actual supports.

This verifies the inputs to the original ledger. More explicitly, using the notation of Forests, its count (2) still has $|A|=2h+l$ and its cut lists contribute $c-(h-v)-\ell$ cut pairs. The noninternal polygon slots and $I$ marks give (3), and the doubled upper target for its second line is
\[
   2(2v-f_{\rm tot}-\sum_{\rm vac} b-j)+2l-2\sigma-2(u+\chi).
\]
The ordinary terms are proved in ends by the just-checked comparisons. The turn, pool and leaf terms follow from turns with §2 item 4. Adding the two rank counts gives exactly (1). This proves the three-component case. The [folded-ends check](folded.md) completes the remaining two cases by the same sum. $\square$


For the supplementary diagnostics see [checks](checks.md).
