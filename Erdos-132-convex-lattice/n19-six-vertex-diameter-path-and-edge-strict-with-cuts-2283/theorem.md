# A six-vertex diameter path and a disjoint edge: the strict gap with cuts

**Theorem.** Let nineteen distinct planar sites have at least nine
strict convex-hull vertices. Suppose their diameter graph is a
six-vertex path, a disjoint edge and eleven isolates. Scale the
second-largest distinct distance to one. Assume some two diameter
isolates are at unit distance (a **cut**), and the minimum $m$ and
diameter $D$ satisfy
$$
             m<w:=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then at least two distinct positive distances occur on at most
nineteen unordered pairs each.

We allow cuts in either or both jumps of the active polygon.
The minimum graph limits how many cut sites can occur in the
critical cases. With four cut sites we sometimes cannot select
ten mutually subunit isolates. Instead, one endpoint of the
disjoint diameter supplies a tenth site for the local obstruction.
This proof uses the existing computer-assisted six-letter lemma
of [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md)
with **all** its hypotheses, including mutual low distances.
It does not assert that the third-largest distance is rare or
address the weak gap or the full nineteen-point problem.

## 1. Geometry and the unit budget

Suppose otherwise. There are six diameter pairs, so every other
length occurs at least twenty times. Since $9\cdot20+6>171$,
at most seven lengths are **low**, meaning strictly below one.
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
successive lengths up to one have ratio at most two. Thus the
low lengths fit a list
$$
      0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                      \lambda_{j+1}\le2\lambda_j ;
$$
prepend successive halvings below the smallest length if needed.

Let $A$ be the active sites (diameter endpoints). Write $xy$ for
the pair of letters $x,y$. Label the diameter path $0,4,1,5,2,6$
and the remaining diameter $37$. All active sites are strict
vertices by their mates' diameter disks. Disjoint diameters cross
by strict diagonal sum. Thus $37$ separates $0,1,2$ from $4,5,6$;
the matching $04,15,26$ gives corresponding orders on these two
arcs, read in the same cyclic direction. Crossing of $14$ with $26$
excludes $2$ in the middle of the first triple, and crossing of
$25$ with $04$ excludes $0$. Up to reflection and interchanging
the names $3,7$, the active order is $0,1,2,3,4,5,6,7$.

**Scale.** The four diameters $04,15,26,37$ have two or more
cross-component gaps among their directions modulo $\pi$.
Orienting any two at their smaller line angle $\omega$ and
exchanging heads preserves the sum vector of length
$2D\cos(\omega/2)$. The exchanged lengths sum to at most two
between components and at most $D+1$ within a component (there
is no four-cycle). Thus
$$
 4\alpha+4\beta\le\pi,\qquad \alpha=\arccos(1/D),\quad
                         \beta=\arccos((1+1/D)/2).
$$
Indeed each cyclic gap is at least the corresponding smaller
angle and $\alpha\ge\beta$. At $D=28/25$ the cosine of
$\alpha+\beta$ is $(1325-\sqrt{159\cdot327})/1568<7/10<1/\sqrt2$,
and both angles increase with $D$. Hence
$$
                      D<1.12,\quad 7m<1,\quad 8m<D .           \tag{1}
$$
For the last two inequalities rationalize $w$ and use
$\sqrt{D^2-1/4}>\sqrt3 D/2$ to obtain $w<2(D-1)/\sqrt3$,
with $D-1<3/25$ and $1-1/D<3/28$.

**Gaps and jumps.** Active unit pairs are called marks. Before
testing the cuts the possible marks are
$$
                    03,\ 05,\ 16,\ 24,\ 27,\ 36,\ 47 .
$$
Indeed a mark not meeting some edge of the perfect matching forces
both crossing diagonals with that edge to be diameters by strict
diagonal sum. Its ends are then joined by a three-edge diameter
path, allowing $05,24,16$. A mark meeting all four matching edges
must cross two, hence has cyclic separation at least three. The
separation-four pairs and the separation-three pairs $14,25$ are
diameters, giving the displayed list.

Divide the eleven inactive sites into $C$ (cut endpoints), $E$
(sites with unit partners but no cut), and $I$ (sites without unit
partners). Set $c=|C|$, $i=|I|$, $B=C\cup E$ and $b=11-i$.
The following is the cut ledger of
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
in this order. A gap $xy$ is read from $x$ to its cyclic successor
$y$; thus $70$ denotes the same pair as $07$.

    jump     opposite gaps      marks lost if occupied
      R          23,67                  27,36
      L          34,70                  03,47

Every cut joins two sites in opposite gaps of one jump. In fact
cut sites are strict vertices by a cut partner's unit disk. A cut
crosses all diameters and all disjoint units by 1960. It must
therefore split all four matching pairs and not separate two
letters belonging to the same color class of the connected path.
The table follows, with the indicated lost marks not crossing the
cut. Call a jump occupied if it has a cut and let $r=1$ or $2$
count occupied jumps.

The two lists of cut sites in an occupied jump, each in forward
order, are its shores. Cuts within a jump occupy coordinatewise
ordered cells of the product of the two lists, since disjoint cuts
cross. Each row and column is used. In particular there are at most
the total number of sites of the jump minus one cuts; over both
jumps write the cut count as $c-r-\ell$, $\ell\ge0$, and note
$c\ge2r$. There are four possible active-to-cut units (arms) per
occupied jump: the first site of each shore to the start of the
opposite gap and the last site to its end. A singleton shore
permits both. Indeed a unit from a cut site must meet all
diameters (a noncrossing disjoint one would force a diameter
at the cut site), leaving only the two opposite letters. Crossing
all disjoint cuts then gives the extremal positions. In particular
each of $3,7$ can support at most one cut site per jump, on the
opposite shore only. Write the actual number of arms as $4r-f$
and the mark count as $7-2r-h$, with $f,h\ge0$.

A site of $E$ has one or two active unit supports by
[1030](../second-distance-local-degree2-1030/README.md).
A **double** in what follows is a site of $E$ with two supports.
Its supports are consecutive active letters and no pair is used
twice. To see this, intersect the eight active unit disks. A
midpoint of two inactive sites is strict in every disk. At each
letter $Z$ take a diameter mate $P$. If $P$ has no other mate,
it violates only the disk at $Z$. Otherwise, for its other mate
$V$, use $F=(1-t)P+tV$ with $t=1-1/D$. Then
$$
 FV=1,\quad FP=D-1,\quad FZ^2=1+tVZ^2>1,\quad
 FW^2\le 1-t+t^2D^2<1\quad(W\in A\setminus\{P,V,Z\}).
$$
These follow by expanding squared distances and $D(D-1)<1$.
Moving the violating point toward the strict midpoint gives
a positive boundary arc at $Z$. Each arc is connected by
short-arc clipping, and the negative outward normals on its
interior strictly expose its center among the active letters,
so the arcs occur in active order. A double is a transverse
transition between two arcs, strict in the other disks.

The possible gaps for doubles are therefore:
* four **seams** $01,45,12,56$ (ends have a common diameter mate);
* the two **ordinary** gaps of each vacant jump. The two unit
  edges of a double must cross any cut, so its supports cannot
  lie on opposite sides of that cut.

All these spans are low by the mark list. Let $s,o$ count
the occupied seams and ordinary gaps respectively, counting
only $E$ doubles. We have $o\le4-2r$, $s+o\le11-c-i$. Counting
the four types of unit pairs gives
$$
 \begin{aligned}
 20&\le (7-2r-h)+(4r-f)+(c-r-\ell)+(11-c-i+s+o),\\
 i+h+f+\ell &\le s+o+r-2,\qquad 2i\le9-c+r .                 \tag{2}
 \end{aligned}
$$

## 2. A seam penalty with actual extra sites

For now suppose $c\le3$, or $c=4,\ i=3,\ o=0,\ s\ge3$.
We claim
$$
               h\ge (s-2)_+,\qquad i+f+\ell\le o+r,           \tag{3}
$$
where $x_+=\max(x,0)$. The second inequality follows from
the first by (2). To prove the first use the six-letter
**local** claim in 1838, allowing extra diameters. In cyclic
order $U,P,K,F,Q,V$ (possibly reflected), with $UF,PQ,KV$
diameters, three actual doubles at the low gaps $UP,FQ,PK$
forbid marks $UQ,PF$ under the list and extra-site hypotheses
given there. Here are the four readings, showing only the
forbidden pairs from the possible mark list:

    UPKFQV     required seams    forbidden
    012456       01 45 12           05
    456012       01 45 56           05
    210654       12 56 01           16
    654210       12 56 45           16

The six letters in every row are precisely the six path vertices.
The three indicated $E$ sites have exactly these unit contacts
among the six. They must lie in a set of ten further sites that
are mutually low and at distance at most one from each of the
six. The low list and $D<6/5$ are already available.

* **Two or three cut sites.** There is only one occupied jump.
  Delete the single site on a singleton shore (either one if
  both are singletons). All cuts meet it. The ten remaining
  inactive sites are mutually low, include the indicated doubles
  and are at most one from all active sites.
* **Four cut sites in the specified case.** Here $|E|=4$ and at
  least three of them are seam doubles. Choose $T$ from $3,7$
  not supporting the at most one $E$ single. No seam uses either
  letter. Thus all seven sites of $E\cup I$ are low to $T$ and
  mutually low. Also $T$ is within one of all six letters since
  its only diameter mate is the other endpoint of $37$.

  We need two cut sites low to one another and to $T$. For a
  single occupied jump the two shore sizes in order are $1+3$,
  $2+2$ or $3+1$. The cut cells run from first-first to last-last
  by steps $(1,0),(0,1),(1,1)$: there are no inversions or
  skipped rows or columns. With three on one shore take two
  there, avoiding the at most one arm of $T$. With two on each
  shore take the two on the shore whose gap has $T$ as an end;
  only the opposite shore admits its arm. No cut joins sites on
  the same shore. With two occupied jumps each has a singleton
  on each shore and one cut. Take one site per jump avoiding
  the possible arm of $T$. There is no cut between different
  jumps. In every case the two selected sites are also low to
  $E\cup I$ by definition, and at most one from the six letters.
  Thus $E\cup I$, the two chosen cut sites and $T$ supply ten
  genuine further sites with all required inequalities.

Accordingly three occupied seams forbid at least one of $05,16$
and four forbid both. Neither mark is one already lost to cuts.
This proves (3), with no relaxation of mutual low distances.

## 3. The minimum graph selects the critical case

By (2), $c\ge2r$ gives $i\le4$. If $i=4$ then $r=1,c=2$,
so (3) gives $i\le o+1\le3$, a contradiction.

For $i\le3$ there are no active minimum pairs by
[2106, Theorem 1](../minimum-distance-rarity-supported-forests-2106/theorem.md):
$D<5/4$, $m<w$ and no two leaves share a diameter mate. Apply
[2221, mixed theorem](../strict-gap-matched-seam-geometry-2221/mixed.md),
case (a), by (1) and the two components. Its supports include
inactive unit partners. In particular:

* The $q$ minimum pairs between $A$ and $B$ form a matching.
  Every unit support of a matched site in $B$ must be a
  diameter mate of the matching active site. Thus no site in
  $C$ can be matched, nor can any ordinary $E$ double.
* The minimum graph on $B$ has degree at most two and no cycle
  of order at most eleven. It consists of $k\ge1$ paths with
  $b-k$ edges, counting individual sites as paths.
* There are at most $3i-\tau$ minimum pairs from $I$ to $A\cup B$,
  where $\tau$ is the minimum vertex-cover size on $I$. For a
  graph on $i\le3$ vertices the number of edges minus $\tau$
  is at most $[i=3]$, with a positive difference only for the
  two-edge path or triangle on three vertices.

The minimum occurs at least twenty times, so
$$
 20\le q+b-k+3i+[i=3],\qquad
 9-2i+k-[i=3]\le q\le\min(8,b-c-o).                          \tag{4}
$$
If two ends of a diameter are matched into the same path,
their positions differ by at least seven steps, since $8m<D$.
The ends of a cut on the same path must be at least eight
steps apart, since $7m<1$. These are actual path distances;
we need no assumption on the order of unobserved contacts.

* $i=0$ is impossible by (4). For $i=1$ it forces $k=1,q=8$.
  All four perfect-matching diameters have both ends matched.
  But on a ten-site path numbered $0$ through $9$, only six
  positions can be seven or more steps from another position:
  $0,1,2,7,8,9$. Eight distinct positions are needed.
* For $i=2$, $b=9$ and $5+k\le q\le9-c-o\le7$. With one
  path, at least six active sites are matched. At least two
  perfect-matching diameters have both ends matched, using
  the only four positions admitting separation at least seven:
  $0,1,7,8$. A cut needs positions $0,8$, both already matched,
  impossible. With two paths $q=7,c=2,o=0$, so $r=1$ and
  (3) gives $i\le1$. No larger $k$ fits.
* For $i=3$, $b=8$. One path could not accommodate a cut, so
  $k\ge2$ and $4\le2+k\le q\le8-c-o$. Thus $c+o\le4$.
  If $c=4$ then $o=0$ and (2) forces $s\ge5-r\ge3$.
  Consequently (3) is applicable in every remaining case.

Now $3\le o+r$ forces $r=1,o=2$ (two occupied jumps give
$o=0$), and $c=2$, $k=2$, $q=4$ follow. Equality in (2)–(3)
at the bound $i\le o+r$ gives $s\ge2$, $h=s-2$, $f=\ell=0$.
In particular all four arms are present, and any missing mark
beyond the two already lost to the cut is one of $05,16$,
as the first four readings account for the full deficit $h$.

## 4. One measured cut endpoint

The sole cut has singleton shores. In each of the following rows,
use the two ordinary $E$ doubles at the vacant jump and the cut
endpoint whose two active arms give the third indicated support
pair. The latter is a double **among the six letters**; it is not
counted as an $E$ site in (2).

    occupied   UPKFQV     E gaps     endpoint gap   its supports   forbidden
       R        432075    07 34           67            23          03 47
       L        234670    23 67           70            34          27 36

Again these are literal readings of 1838. All three spans are
low; the three measured sites have exactly the stated supports
among the six. Omit the **other** endpoint of the sole cut:
the remaining ten inactive sites are mutually low, include all
three measured sites and are at most one from all six letters.
The two forbidden marks in each row were both forced present,
since they are the vacant-jump legs. This contradiction proves
the theorem. $\square$

## Replay

Run `python3 -IB verify.py | cmp - replay.txt` in this directory.
The diagnostic checks the active order and mark superset,
jump and arm possibilities, rational guards for (1), six literal
readings, and the extra-site selection for every ordered cut strip
on up to four cut sites with maximal possible arms. It enumerates
the remaining integer budgets and path capacities. Three seam
counts $2,3,4$ enter §4, not three geometric realizations.
The script supplements the proof. It does not recertify the
interval computation of 1838 or constitute formal verification.

Inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
