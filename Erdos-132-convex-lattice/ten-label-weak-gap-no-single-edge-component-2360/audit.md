# Independent audit: weak gap with no single-edge component

**PASS** on [the exact theorem](theorem.md), SHA-256
`902a710b435c412105113275c290cdf28b5548e56b54e5973c9ec97c1b74df6a`.
This is an internal nonauthor AI audit, not formalization or external
peer review. I also independently checked the earlier 2341 and 2342
inputs. I matched the nine cited theorem identities and checked their
precise interfaces; I did not repeat every prior proof.

## Reduction

Failure gives a forest by 2199, so $D$ already has multiplicity
at most $n-1$ and every lower length has at least $n+1$ pairs.
There is at least one nontrivial component. The one-component
split is in **edges**, not vertices: 2244 part 2 covers a connected
active graph of graph diameter at most four at $n\ge19$ even
when branched, and 2265 covers a tree of graph diameter at least
five with this weak bound. In the no-cut two-component case
the residual in 2342 explicitly requires a single edge, excluded
here. No supposition about a minimal counterexample is needed.

## Three or more components without cuts

For $h\ge3$, one diameter per component gives $h$ distinct
projective directions. Each consecutive gap costs at least
$2\arccos(1/D)$ because the exchanged lengths are cross-component.
Thus $D^2\le4/3$. The bounding-box center gives a strict interior
point for the active unit disks since $D/\sqrt2<1$. The hypotheses
for positive arcs and absence of triple contacts in 2255 §2 are
therefore satisfied. The active-unit portion of 1964 §2 needs
no lower bound on the number of isolates.

In a forest on $a$ active vertices the half-period has $a-h$
entries; its total coordinate advance is $a$. Thus exactly $h$
steps are simultaneous and $a-2h$ are single. Every block has
at least one single because no component is a single edge.
Removing the first single of each run of steps within a component
and the $u$ repeats from the count of single steps leaves
$a-3h-u$ possible switches. Marking at most one actual unit
per switch and two per jump gives the exact active count after
the slacks $k$ and $b_J$ are subtracted. Different components
meet only once in the cycle of jumps, including when $h=3$.
A same-component unit can use only an internal mark.

The intermediate fan leaves are suppressed only to identify
visible centers, not for the mark count or measured sites.
Every seam span is below one: a diameter from another component
separates the pivot from both mates, and the two cross-component
diagonals would otherwise have sum greater than $D+1$.
The admissible unit junction has pivot distance strictly less
than $w$ by monotonicity, so no seam is occupied even at $m=w$.
The only doubles select ordinary jump sides. With no cuts there
are exactly $n-a-i$ baseline active-isolate unit pairs, plus
one extra for each actual double. Hence
$$
 n-\mu(1)=u+k+i+\sum_J(1-j_J+b_J).
$$

The sole negative local possibility is $j_J=2,b_J=0$. In
the original two final cells and next first cell, the previous
single can be put in the first coordinate even at the wrap
by exchanging the rows. The five letters retain exactly the
three specified diameters, two marked legs, low sibling chord
and four remaining lows of 2341. In particular $ZN,ZS$ are
not the marks of this jump or of any other jump. The two
actual doubles have only their four indicated unit contacts.
All $n-7\ge14$ remaining sites are low to both by no cuts
and absence of triple contacts. Any fourteen suffice: their
mutual distances may include diameters, the selected subset
still contains the two upper ranks, and its minimum cannot
decrease. Any missing low labels are harmless by palette
containment. This uses 2341 in its local form only. Thus
every summand is nonnegative, contradicting richness of one.

## Cuts and population

I checked 2356 separately: its cut assumption is **presence**
of at least one cut, and its scope is a forest on $n\ge21$,
all nontrivial components having at least two edges, weak
minimum and at most ten labels. Those are exactly the remaining
conditions. Its occupied-jump ledger retains all $c-g$ actual
cuts; a vacant obstruction uses a preceding single and the
same two actual low-to-auxiliary doubles. Its exceptional
two-star case needs only existence of two rare distances,
not rarity at the unit rank.

Under failure the strict pair inequality permits at most
nine nondiameter lengths; equality in that budget would not
give the same inference. At orders 21 and 22 the diameter has
at least two pairs, so the two relevant comparisons are
$208<220$ and $229<230$. Thus these two orders require no
separate palette assumption. The minimum restriction remains
$m\ge w$ and isolated vertices are allowed, but a component
isomorphic to a single edge is not. This gives no assertion
for $m<w$ or an unrestricted order-21 or order-22 theorem.
