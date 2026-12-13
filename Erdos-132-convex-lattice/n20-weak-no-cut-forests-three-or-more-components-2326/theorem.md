# Twenty sites: weak minimum gap, no cuts and at least three diameter trees

**Theorem.** Let a set of twenty distinct planar points have a
diameter graph which is a forest with $h\ge3$ nontrivial components.
Normalize the second-largest distance to one, and denote the diameter
by $D$ and the minimum distance by $m$. Suppose
$$
 m\ge\sqrt{D^2-1/4}-\sqrt3/2
$$
and no two diameter isolates are at distance one. Then two distinct
distances each occur on at most twenty unordered pairs.

This is a transport of the **local** obstructions in
[2322 §§1–3](../n19-weak-no-cut-diameter-forests-three-or-more-components-2322/theorem.md),
not of its order-nineteen conclusion. There is a new terminal mask,
handled by the all-order theorem
[2157](https://github.com/blakestone-x/math/blob/aba48fd0e2ff545e300c8642578a03cc3da7b5e1/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md).

## 1. Original measurements

If all components with edges are stars, use
[2183](../three-diameter-stars-low-deficit-2183/theorem.md) at $h=3$
and [2086](../diameter-star-forests-all-deficits-2086/theorem.md)
at $h\ge4$. Suppose otherwise and assume a counterexample.
The diameter occurs at most nineteen times. All smaller lengths
therefore have at least twenty-one pairs. Ten or more distinct
lengths require at least $9\cdot21+3=192$ pairs, since there are
at least three diameter edges, whereas only $190$ pairs exist.
All distances are thus contained in
$$
 0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
 \lambda_{j+1}\le2\lambda_j\quad(1\le j\le7).
$$
Indeed each actual subunit length is rich, so
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
applies. If necessary append successively halved values below the
actual minimum and sort. These additional values are **not**
sites or measured distances. In particular the lower bound
$1/128$ holds for every measured distance. Call subunit pairs low.

Use the rolling word of the original twenty sites with notation
as in 2322 §1. A block is a nontrivial diameter tree, of graph
diameter $t_s$ in edges. There is one jump per block, to the next
block cyclically; each advances both coordinates. Write $a$ for
the number of diameter endpoints, $u$ for the number of omitted
intermediate fan mates in the word, and $\beta$ for the number of
blocks having $t_s\ge2$. Write $b$ for missed internal unit
positions (at changes of single-advance type) and $b_s$ for
the number of missing crossed legs on jump $s$. Write $j_s$ for
the number of ordinary sides selected at this jump, that is, with
a common unit partner among the isolates. Set $J=\sum j_s$,
$B=\sum b_s$; write $i$ for the number of isolates without a unit
partner.

The scale and visibility steps of 2322 §1 are size independent:
one edge per component gives projective gaps at least
$2\arccos(1/D)$, and a second disjoint edge in a nonstar gives
the four-direction test there. Thus $D<1.12$, $p=D^2-1<.255$,
and $p<.106$ at $h\ge5$. Mates at the same pivot are low by
crossing against a different component. Intermediate fan mates
are leaves. The retained positive arcs of the unit-disk intersection
meet in pairs. An isolate can have at most two active unit partners,
and a double selects a distinct ordinary side: a seam of length
$x<1$ has its only possible double at pivot distance
$\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<m$, including at the weak
threshold. None of this depends on the number of isolates.
Counting on the original set exactly as in 2322 gives
$$
 a=\sum_s(t_s+1)+u,\quad
 e=a-\beta-u-b-B,\quad
 21\le\mu(1)=e+20-a-i+J ,
$$
where $e$ counts active unit pairs. In particular
$$
 J\le20-a,\qquad J-B\ge\beta+1+u+b+i.                     \tag{1}
$$
The word suppression does not delete sites in these counts.

## 2. Local test transfer

The states $F_j,A_j,B_j$ have $j$ selections and respectively
zero, one, two missing crossed legs. The following table gives
the measured and **required** auxiliary counts, not an assumed
number of new unit supports. In every row except 2291, any
further sites in the original palette suffice as auxiliaries.

| test | measured | required | available before any exclusions |
|---|---:|---:|---:|
| [2302 §1](../n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md) | 7 | 12 | 13 |
| [2309 §1](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) | 7 | 12 | 13 |
| [2291 §1](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md) | 9 | 6 | 11 |
| 2322 FH, FF and both modes of LAST | 7 | 12 | 13 |
| 2322 HF and both modes of TWO | 8 | 11 | 12 |

In the 2322 charts the choices are respectively five active
letters plus two doubles (FH, LAST), six plus one (FF), or six
plus two (HF, TWO). An unmeasured terminal, when present, is
still available as an auxiliary. All local slots are measured
on the given configuration. Choose just the required number of
remaining sites: palette membership, separation, the measured
diameters and the measured cyclic order hold unchanged. The
original direction bounds are imposed on the charts **before**
choosing the auxiliaries. In particular FF retains the two
consecutive measured gaps and at least three further gaps in the
original matching at $h\ge5$. Neither a richness condition nor
a nineteen-point diameter graph is required of this witness subset.

At any jump incident to a block of length at least two,
2302 forbids $F_2$, using the actual preceding diameter, even at
an inserted leaf. At an end of a tree of length at least three,
$F_1$ forces an insertion at the terminal pivot or a missed first
change inwards by 2309. Indeed otherwise the actual consecutive
edges there are $(Z,V),(Z,R),(W,R),(N,S)$ with $WV=1$ and
$WS=NR=1$, and all other nondiameter pairs among these six low:
the two components meet only once. The seventh site is the
selected double. This works in both orientations. Thus if $f_s$
counts incident $F_1$ ends then
$$
 C=\sum_{t_s=3}\min(1,f_s)+\sum_{t_s\ge4} f_s\le u+b,\qquad
 J-B\ge\beta+1+\max(u,C).                                   \tag{2}
$$
The cap at one protects the shared change at length three;
at length four and above even the changes are distinct.

Across a single-edge block the measured edges in order are
$(Z,T),(W,R),(N,S)$, cyclic letters $W,N,T,R,S,Z$ up to
reflection. The outer pairs between $ZT$ and $NS$ are low:
at $h=3$ a nonstar among the outer blocks has disjoint terminal
edges at its two ends, and for $h>3$ these blocks are nonadjacent.
Thus the following exclusions of 2322 §§2–3 hold in either reading:

* FH: $F_2$ next to any marked jump; HF: $A_2$ next to a full jump.
* TWO: two full jumps with a selection on each.
* For $h\ge5$, FF: adjacent full jumps carrying any selection;
  LAST: a selected full right jump together with a selected $WZ$
  and low $RZ$, also after exchanging rows.

With at least three selections across the two jumps, a jump
with two selections cannot have a mark if $u\le3$. Indeed the
six active letters and three doubles have exactly the contacts of
2291, rotating or reversing so the twice-selected jump is first.
Among the **eleven** others remove all diameter mates of the six:
at most two further retained mates, one inward from each outer
terminal, plus at most $u$ omitted leaves. At least
$11-2-3=6$ remain. These are within one of the six and low to
all three doubles by exact contacts and absence of cuts; between
themselves even diameter pairs are permitted. No such exclusion
is applied for $u>3$.

## 3. Complete finite ledger

Use **python3 -IB verify.py** and compare [replay.txt](replay.txt).
The [checker](verify.py) rotates a maximal symbol to the front
and uses $T_s=\min(t_s,4)$. Since $a\ge2h+2$, the range
$3\le h\le9$ is exhaustive. For $0\le u\le20$ set
$C_0=20-\sum_s(T_s+1)-u\ge20-a$. Discard only when
$C_0<\beta+u+1$. During the nine-state search reject partial
counts $J>C_0$ or $C_0-B<\beta+u+1$, then impose the local
tests as their endpoints become available. The initial block
is not a single edge; the final jump still checks both endpoint
blocks, and (2) is computed cyclically. The LAST test is used
only for a selected jump missing a leg between two single-edge
blocks and flanked by $F_1$ on both sides. A missing leg has one
endpoint on a chosen selected side. Direct the reading through
the other endpoint of that side, so the missing leg is $RZ$
and the selected side is $WZ$.

There are $84,126,99,40,9,1,0$ starts at $h=3,\dots,9$,
respectively. Exactly one word passes the necessary tests:
$$
 T=(3,1,1,1,1,1),\quad u=0,\qquad
 A_1\,F_1\,A_1\,A_1\,F_1\,A_1 .
$$
A surviving word is not a realization claim. Its $3$ is literal
since only lengths at least four are truncated. With $u=0$ no
fan contains an intermediate mate, so every nonleaf has degree
two. The actual forest is a bare three-edge path and five
single edges, plus isolates. This has $h=6\ge4$ and fits 2157,
which allows all isolate and mark choices and supplies the
desired two rare lengths. This final contradiction proves the
theorem. $\square$
