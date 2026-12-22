# Crown routing with topological complexity rather than edge count

New extension of repository 4239 (short-crown-routing-4239/theorem.md), checked alongside 4151 and 4243. Primary forest criterion Behague–Crudele–Noel–Simbaqueba arXiv:2305.16542v2, https://arxiv.org/html/2305.16542v2, Lemma 2.6. The new feature is an exact segment excursion which makes cost independent of arbitrary crown subdivisions. No external novelty claim.

## Theorem (linear criterion for large subdivided terminal crowns)

Let H be a tree with E edges, m≥3 odd. Choose disjoint pendant modules comprising a bare stem of length l_j≥1 (all internal vertices degree two) from an outside attachment to a crown root, and an arbitrary crown tree with no other incidence to the remaining source. Attachments may coincide but do not move. In every crown suppress all vertices of original degree two except the root, and let S_j count resulting skeleton edges (maximal segment count, zero for singleton crown). Choose integers 1≤d_j≤min(l_j,m−1). Write
\[
 D=\sum_j d_j,\quad d_*=\max_j d_j,\quad
 \overline S=\sum_j d_j S_j/D,\quad B=1+2\overline S.
\]
If
\[
 E\ge12Bm,\qquad D\ge\frac83(m+d_*-2),
\]
then H dominates the m-edge path in normalized homomorphism density. The crown segment lengths are unrestricted. In particular uniform subdivision of a bounded-topology crown no longer increases the required linear edge ratio; prior 4239 grows with total crown size.

## Exact segment excursion

Map the source bipartitely to a launch edge e (index of lower endpoint), choosing a fair global parity orientation. A module move shifts the crown skeleton vertices to both endpoints of a destination edge e' at actual displacement d'≤d_j towards the sink for its negative class. This gives prescribed colors x,y∈{e',e'+1} at the ends of every crown segment of length l. They have parity difference l.

For a rightward move e'>e, put
\[
 t=\max\{e+1,(x+y-l)/2\}.
\]
The second term is integral by parity and ≤min(x,y), since l≥|x−y|. Also e+1≤min(x,y), hence t≤min(x,y). Use the monotone walk x→t→y; its length x+y−2t≤l. If spare steps remain, t=e+1 and their number is even, so insert all as backtracking along the launch edge at t. This produces a legal length-l path. It uses each off-launch edge at most twice, and every off-launch edge is between launch and destination inclusive, excluding launch. For leftward moves reflect the target about its midpoint; the exact parity argument is invariant. Source segment interior vertices have original charge zero; only skeleton vertices matter for charge. Crown segments have disjoint interiors and compatible prescribed endpoints, so all excursions fit together.

The stem connects its unchanged attachment (on launch edge) to its new root (on destination edge), by the standard monotone route with spare backtracks on launch. When actual displacement d'<l_j, distance≤d'+1≤l_j. When d'=l_j, parity forces the two launch/destination endpoint offsets equal, so distance exactly l_j. All distances have the required parity. Each off-launch row is between launch and destination excluding launch, traversed ≤1 on the stem.

The entire moved module thus contributes positive edge correction at most 1+2S_j per off-launch row, and loses at most (1+2S_j)d' copies on launch (all other changes are zero). Correction columns sum to zero. This holds for arbitrary crown edge count, including segments much longer than target.

## Exact transport schedule (adapted from 4239)

Charge is deg_H−2. Crown class totals are a_j≥0 and −b_j=−1−a_j; their sum is −1 (one external edge). The negative charge magnitude b_j≤number of original leaves in that crown, since each negative individual charge is −1. Every such leaf is a skeleton endpoint unless the crown singleton root is the unique leaf. Hence b_j≤S_j+1.

For each fixed orientation and module, arrows send launch index e to max(0,e−d_j) if negative class has even parity, or min(m−1,e+d_j) otherwise. Its sink boundary edge puts negative class at the true target boundary vertex; do not move at sink.

Let k_{j,e} count nonsink starting indices whose repeated jumps reach nonsink e, including e. For leftward arrows k=1+floor((m−1−e)/d_j), rightward k=1+floor(e/d_j). Therefore d_j k≤m+d_*−2. Put A=6/5 and alpha_j=A d_j/(D m). Prescribe unconditional activation mass t_{j,e}=alpha_j k_{j,e} for each orientation. Net outgoing mass alpha_j at every nonsink and incoming (m−1)alpha_j at sink follows by predecessor telescoping.

Let C_f be summed signed edge correction on target row f. For module j, positive contributions in units alpha_j have total ≤(m−1)(1+2S_j): each starting index's arrow itinerary crosses row f off-launch at most once, because successive crossing intervals are disjoint, and opposite directions use disjoint starts (above f vs below f). Launch loss ≤2(m−1)(1+2S_j) in units alpha_j. Indeed the two directional predecessor-weighted displacements are ≤2(m−1): if both full and 2d_j≤m−1 then d_j(k_L+k_R)≤2d_j+m−1; if 2d_j>m−1 both full impossible; if one clips, e.g. f<d_j and right full, right predecessor count one, and weighted sum ≤f+d_j+f(m−1−f)/d_j≤d_j+m−1; both clipping gives ≤m−1, with inactive directions counted zero. Thus summing over j,
\[
 -2A B\le C_f\le AB,\qquad \sum_f C_f=0.
\]
Set q_f=1/m−C_f/E. The edge guard gives 9/(10m)≤q_f≤6/(5m)=A/m and sum q_f=1. Start with launch probability q_f and fair orientation. Each t_{j,e}≤A(m+d_*-2)/(D m)≤9/(20m)≤q_e/2, so conditional activation probability 2t_{j,e}/q_e fits. Activate modules jointly with their specified marginals (e.g. independently) since modified vertex sets disjoint and shared attachments fixed. Expected edge loads Eq_f+C_f=E/m.

Baseline expected charge at a color is minus the sum of incident launch probabilities: original source class charges sum −2 and orientation fair. Crown net removals from each nonsink edge-state alpha_j and sink additions (m−1)alpha_j telescope. On each interior launch edge its two endpoints see both orientations nonsink and total removed class charge a_j−b_j=−1; hence net increase alpha_j at either endpoint. On a boundary edge the inner endpoint sees sink orientation receiving (m−1)alpha_j a_j and nonsink orientation losing alpha_j(−b_j), total increase alpha_j((m−1)a_j+b_j)≥alpha_j. Every target interior vertex gains at least 2Σalpha_j=2A/m, enough to cancel baseline 2A/m.

At either endpoint the sink-orientation loss is (m−1)alpha_j b_j; the other orientation removes positive a_j (at most alpha_j S_j). Hence total endpoint negative charge from all moves and baseline is at most
\[
 q_{\rm end}+\sum_j\alpha_j[(m-1)(1+S_j)+S_j]
 \le A/m+A(1+\overline S)
 < E/m.
\]
All charge and occupancy inequalities in the forest LP certificate hold. QED.

## Scope and potential use

The crown cost is now topological (number of segments) rather than total edges. For example every terminal module may have a fixed binary crown skeleton whose individual edge subdivision lengths are arbitrarily many times the stem length; the new linear ratio condition remains fixed while prior 4239 requires a ratio growing proportionally to the crown lengths. This distinction concerns those sufficient conditions, not nondomination.

A possible global route is to use a weighted contraction/pruning of the source tree to find many disjoint stems whose crowns have modest skeleton complexity. The improved theorem avoids paying for long internal crown segments, which previously blocked applying a logarithmic terminal-layer selection; however an arbitrary tree can still have most length in a chain of internal segments with many nonneutral side branches, so no universal subquadratic/linear threshold is asserted here. Independent cold mathematical audit passed.