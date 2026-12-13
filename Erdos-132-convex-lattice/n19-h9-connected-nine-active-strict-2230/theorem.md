# Nine active letters exclude a connected diameter tree in the strict gap

**Theorem.** Let a set of nineteen distinct planar points determine exactly nine distinct positive lengths and have exactly nine strict hull vertices, **all nine diameter endpoints**. Suppose the diameter graph consists of one tree on those nine vertices and ten isolates. Normalize the second-largest length to one and write $D$ for the diameter, $m$ for the minimum. If
$$
                 m<w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two distinct realized lengths occur on at most nineteen unordered pairs each.

The proof depends on [2226](../n19-h9-connected-high-occupancy-strict-2226/theorem.md), specifically its nonvertex double bound and its four-turn obstruction, and on the [local minimum-path analysis](mixed.md) proved separately here. We do not exclude the eight-active case by this theorem.

## 1. Labels, ordinary gaps and a tight budget

Suppose otherwise. The diameter occurs on eight pairs. Of the $171$ total pairs, this leaves exactly three surplus occurrences above twenty per length over the other eight lengths. In particular every nondiameter length occurs on between twenty and twenty-three pairs.

Use the [2218](../strict-gap-connected-nonagon-single-level-2218/theorem.md) notation and the [2226 §§1–2](../n19-h9-connected-high-occupancy-strict-2226/theorem.md) mark and turn tests. We restate the conventions carefully.

* The $a=9$ active sites are the strict vertices. Exactly seven are centers, i.e. support a nonvertex at unit distance. Of the ten nonvertices let $B$ have a unit support, $I$ have none, and $b=|B|=10-i$, $i=|I|$. Among the $B$ sites let $j$ have two unit supports (doubles), with the others having one. By 2226, $j\le5$ and $i\le2$.
* There are $e$ marks (unit pairs of active sites). Pruning intermediate fan leaves retains a path $P_1,\ldots,P_r$ in path order with $7\le r\le9$, all centers retained, $u=9-r$ leaves pruned. The retained hull order is odd indices followed by even indices, each increasing. Write $g,h$ for the last odd and last even indices.
* Among the doubles let $o$ count occupied **ordinary transitions**, those on $(g,2)$ and $(h,1)$. The remaining $s=j-o$ occupy **seam transitions**, each on $(k-1,k+1)$ for some selected pivot $k$. In contrast the two possible **ordinary marks** are on $(g,1)$ and $(h,2)$. All other possible marks are the $r-3$ actual hinge candidates, one for each pair of successive retained turns, accounting for the fan splits. Thus
$$
 e\le\min(7,r-1),\qquad 20\le\mu(1)=e+10-i+j,\qquad
                   s\ge10-e+i-o .                         \tag{1}
$$
If $o=2$ and one of $2,3,r-2,r-1$ is selected, the ordinary test in 2226 §2 forbids both ordinary marks, so $e\le r-3$.
* At a selected pivot $k$ the seam site $X_k$ has distance $m$ from $P_k$; all selected turns are the same $\lambda$, and their seam chord is $z=2D\sin(\lambda/2)$. By 2226 §3.1 no four consecutive turns are selected.

Call an edge of length $m$ a minimum edge. Use the [local conclusions (1)–(2)](mixed.md). The minimum graph on $B$ is a union of $k\ge1$ paths. There are $F$ minimum edges from active sites to $B$, forming a matching; the $F$ matched $B$ sites are called attached. Write $\alpha=9-F$ and $\varepsilon$ for the number of active minimum pairs. Let $v$ count split pivots among indices $3,\ldots,r-2$. The number $L$ of incidences from seam sites to attached minimum neighbors in $B$ satisfies
$$
 \begin{split}
  2s&\le2k+2(b-F)+L,\qquad \alpha+k\le2i+\varepsilon-1,\\
  L&\le2+2v,\qquad \varepsilon+v\le u .
 \end{split}
$$
In fact each counted incidence uses a **slot** $(X,U)$: the neighbor attaches to a leaf at a common diameter mate $U$ of that leaf and the pivot of $X$. There is at most one incidence per slot. The two terminal slots are at $U=P_2,P_{r-1}$ and require the respective pivots $3,r-2$ selected. An interior split at $U=P_\ell$ gives at most two more, requiring $\ell-1,\ell+1$ selected respectively.

Substitution of $b-F=1-i+\alpha$ gives
$$
      10-e+i-o\le s\le i+\varepsilon+L/2\le i+1+u,
                 \qquad e+o\ge r.                          \tag{2}
$$
If $e+o=r$, all inequalities in (2) and their contributing incidence inequalities are equalities. In particular $\varepsilon+v=u$, every slot including both terminal ones is used, and **every unattached $B$ site has two distinct seam neighbors** by the last equality criterion of the local proof. Ordinary doubles are unattached: their two supports do not share a diameter mate, whereas both would have to be mates of the attachment. Indeed their retained path difference exceeds two. In particular $F\le b-o$, an extra relaxation check used in the integer ledger.

## 2. Two tests for a used slot

Write $\sigma=D-1$, $p=D^2-1$ and
$$
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2).
$$
As in 2226 §1, the squared length across a hinge with turns $x,y$ is $D^2-H(x,y)$; $H$ is strictly increasing in each turn and equals $p$ at a marked hinge. At a split the two adjacent actual hinges use respectively the first and the last subturn. A terminal slot with pivot $P$ and leaf $Q$ must satisfy
$$
                  PQ/m\le D+z                              \tag{3}
$$
by [mixed §5](mixed.md).

**Equal-turn test.** If $H(\lambda,\lambda)=p$ then $D(2\cos\lambda-1)=1$, or $z^2=D\sigma$. In this case (3) cannot hold if $PQ\ge z$, since
$$
 \frac zm>\frac{\sqrt3}2\sqrt{D/\sigma}>2.24
                 >D+z
$$
using $D<1.174$, $m<2\sigma/\sqrt3$, $z<1$.

**Bisected split test.** Suppose an interior split at $U=P_\ell$ has exactly one pruned leaf $Q$, neither neighboring pivot is split, both neighboring pivots are selected, and both adjacent actual hinges are marked. Then the subturns of the split are equal: either with $\lambda$ gives $H=p$. The two seam sites at $\ell-1,\ell+1$ are mirror images across $UQ$. Indeed the rays to their pivots from $U$ are symmetric, both radial lengths are $D$, and the next outer mate on each side is determined by the turn $\lambda$ toward the other side (the retained fan and hull order fix the signs). Equivalently, the forward vectors of the four retained diameter edges rotate by $\pi+\lambda,\pi+\theta_\ell,\pi+\lambda$ up to reflection, yielding the symmetry of this five-letter path and its two junctions.

Both slots at $U$ cannot be used. Their neighbors would both attach to $Q$, the only leaf at $U$. The matching forces these neighbors to coincide at some $Y$ on the unit circle of $U$. Being at distance $m$ from the two distinct seam sites, $Y$ lies on their perpendicular bisector $UQ$. Then $QY$ is $\sigma$ or $D+1$, neither equal to $m$.

## 3. Nine or eight retained letters

For $r=9$, (2) forces $e=7,\ o=2$ with both terminal slots used, so the ordinary test gives $e\le6$, impossible.

Let $r=8$. If $o=2$, we need $e\ge6$, so the ordinary test leaves only pivots 4 and 5 available for seam selection. There is at most one usable interior slot since the indices on its two sides differ by two, and no usable terminal slot. More precisely if the single split is interior then $L\le1,\ \varepsilon=0$; if terminal then $L=0,\ \varepsilon\le1$. Thus $s\le i+1$, requiring $e=7$. We have $i\ge1$, for otherwise $\alpha+k\le\varepsilon-1\le0$. Hence $s=2$ by (1). But ordinary supports $(7,2),(8,1)$ together with seam supports $(3,5),(4,6)$ would give eight centers.

Otherwise $o=1,\ e=7$ by (2), so both ordinary marks and all five actual hinge marks occur. All slots are used. An interior split violates the bisected split test. If the split is terminal, reverse if needed so it is at 2. The five turns at $3,\ldots,7$ alternate between at most two values since each successive pair has $H=p$. Pivots 3 and 6 are selected, so the two values coincide at $\lambda$. In particular $H(\lambda,\lambda)=p$. At the unsplit terminal fan at 7 the leaf $P_8$ has separation $z$ from $P_6$, violating the equal-turn test for its slot.

## 4. Seven retained letters

For $r=7$, (2) requires $e+o\ge7$ with $e\le6$. If $o=2$ then $s\ge2$ by (1), hence at least one of $2,3,5,6$ is selected. Both ordinary marks are forbidden, leaving $e\le4$, impossible. Consequently
$$
                  e=6,\quad o=1,\quad s=3+i.
$$
There are two pruned leaves. Both ordinary legs and all four actual hinges are marked, independently of which single ordinary transition is occupied. Every slot is used, including the terminal slots requiring pivots 3 and 5.

An interior split at 3 would require both 2 and 4 selected, making the four-run $2,3,4,5$; similarly a split at 5 makes $3,4,5,6$. Thus the only possible interior split is at 4. If it has one leaf, the bisected split test applies. If it has both leaves then the unsplit turns at 2 and 6 are equal to some $\rho$ since $H(\rho,\lambda)=p$ at both ends. If either 2 or 6 is selected then $\rho=\lambda$ and the equal-turn test precludes a terminal slot. Otherwise the only selected pivots are $3,4,5$ since $s\ge3$. Each of the seam sites at 3 and 5 has its two minimum incidences in $B$ already taken by the two slots at its two respective supports (a leaf has only one support for its attachment). Thus neither can neighbor the unattached ordinary double. This leaves just one possible seam neighbor for that double, contrary to the equality requirement of two.

It remains that there is no interior split; both pruned leaves lie in the terminal fans, with no assumption about their distribution. Write $\rho=\theta_4$. The ordinary mark $P_2P_6=1$ has the exact value
$$
       1=2z\cos((\lambda+\rho)/2).
$$
Indeed $P_2P_4$ and $P_4P_6$ each have length $z$ and their forward vectors make angle $\lambda+\rho$ by adding the three retained turns $\lambda,\rho,\lambda$ in the alternating diameter representation. The marked interior hinge gives
$$
 p=H(\lambda,\rho)=2z\,(2D\sin(\rho/2))\cos((\lambda+\rho)/2),
 \qquad 2D\sin(\rho/2)=p.
$$
At the left terminal fan the last subturn (or its entire unsplit turn) with $\lambda$ gives $H=p$, hence it equals $\rho$. So every leaf there is separated from $P_3$ by at least $p$. A used slot there would imply
$$
    D+z\ge p/m=m+2\sqrt{1-z^2/4}.
$$
Here $\sqrt{1-z^2/4}=(p-m^2)/(2m)$ at the occupied seam, as in mixed §5. Since $D-m<1$, this requires $z>(\sqrt7-1)/2>.82$. But $\rho<.4$ since $p<.38$ and $2D\sin(\rho/2)=p$. Then $\lambda<\pi/3$ gives $\cos((\lambda+\rho)/2)>.74$, so the ordinary mark requires $z<.68$, impossible.

The three retained orders exhaust the possibilities. $\square$

The [checker](verify.py) verifies the coarse integer ledger and rational scalar guards, not geometric realizability. Run `python3 -B verify.py` with assertions and compare to [replay.txt](replay.txt).
