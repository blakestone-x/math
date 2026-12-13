# Two induced diameters: where the previous cap argument can fail

This supplementary lemma is a necessary-condition classification only.
It is not an assertion that any of the listed exceptions is realizable.
We retain the notation of [the main theorem](theorem.md), but replace
its (1) by
$$
                     \rho\ge2,\qquad D\le2/\sqrt3,\qquad m\le w . \tag{E}
$$
In particular the scale bound on $D$ is now an explicit assumption.

**Proposition.** Under (E) the active conclusions of the support
theorem hold whenever $\delta\ge F(m)$. For $X,Y\in B$ with
$x=XY\le2m$ and $\delta\ge F(x)$, a failure of the common single
support conclusion requires $\rho=2$ and the following structure.
After interchanging $X,Y$ as necessary, $X$ has a support $P$ not
supporting $Y$, and $X,Y$ share a support $T$. We have
$PT=PX=TX=1$, both $P,T$ are active, and after deleting all
isolates the whole diameter graph has one of these forms:

1. Two disjoint stars centered at $P,T$, allowing a single edge.
2. A path $P-C-T$ with any extra leaves attached only at $P,C,T$.
3. A path $P-U-V-T$ with any extra leaves attached only at $P,T$.
4. A five-cycle $P-C-T-V-U-P$ with any extra leaves attached
   only at $P,C,T$.

Thus if the diameter graph does not have any of these forms, the
counting conclusions (3)–(4) and the optional $F(q)$ transfer of
the main theorem hold under (E) and the same respective gap tests.
The test is by the existence of a displayed representation, not by
any particular advance choice of the two centers.

## 1. Adjacent blockers can be handled directly

The triangle exclusion, crossing rule and extreme-neighbor argument
in §2 of the main proof require only $\rho\ge2$. We first rule out
the same two triples there, without using the three-edge blocking
bound. For either one, take $PT=D$; the unit-disk intersection has
diameter at most one. Consequently every diameter edge avoiding
$P,T$ has a diameter contact to one of them. If there are no edges
avoiding $P,T$, all edges meet this adjacent pair and $\rho\le1$.

First let $Z$ be inactive with $ZP=ZT=1$. For a diameter edge
$UV$ avoiding $P,T$, write $PU=UV=D$ by exchanging ends and
centers if needed. By the triangle exclusion $TU\le1$. The
diameters $PT,UV$ cross. Orient $PT$ at angle zero and $PZ$ at
$\theta=\arccos(D/2)$ about $P$. Then the ray $PU$ is strictly
inside this angle. Indeed $ZU\le1$ keeps it within $\theta$ of
$PZ$, while
$$
         0<\angle TPU\le 2\arcsin(1/(2D))<\arccos(D/2).
$$
The strict upper comparison is equivalent to $D^2(2-D)>1$,
true for $1<D\le2/\sqrt3$ by monotonicity up to $4/3$.
The crossing puts $V$ across line $PT$, and $ZV\le1$ places
$PV$ within $\arccos(PV/2)<\pi/2$ of $PZ$, hence at a negative
angle in this lift. This gives the impossibility
$$
      \angle UPV<\angle ZPV\le\arccos(PV/2)
             <\arccos(PV/(2D))=\angle UPV .
$$

Now take $PZ=PT=D$ and $ZT=1$ with $Z$ a leaf. The two extreme
mates of $P$ are $Z,T$: the mate span is at most
$2\arcsin(1/(2D))$ since any two of them are at distance at most
one, and $ZT$ attains it. Therefore $P$ has no nonleaf neighbor
other than possibly $T$. A diameter $UV$ avoiding $P,T$ must
accordingly satisfy $TU=UV=D$ in an appropriate order. Neither
end is $Z$. We have $PU\le1$ by absence of a triangle, and
$ZU,ZV\le1$ by the leaf property. Thus $ZT$ and $UV$ cross:
strict diagonal sum rules out a noncrossing pair since one
diagonal would meet $Z$.

At $T$ use angle zero for $TZ$ and positive angle
$\arccos(1/(2D))\in(\pi/3,\pi/2)$ for $TP$. The ray $TU$
lies strictly between these two rays, because
$$
       \angle ZTU\le\arccos(D/2)<\pi/3,\qquad
       \angle UTP\le2\arcsin(1/(2D))<\pi/3.
$$
The crossing puts $V$ across $TZ$; $ZV\le1$ places $TV$
within $\arccos(TV/2)<\pi/2$ of $TZ$. Thus
$\angle VTP>\angle VTU$ and both are less than $\pi$.
Since $TP=TU$, this would imply $VP>VU=D$, impossible.

This proves both exclusions. Hence §4 of the main proof gives the
active conclusions intact. It also shows that any failed support
comparison within $B$ requires **proper containment** of support
sets, with an exclusive support $P$ and a shared support $T$
satisfying $PT=1$, not $D$.

## 2. Classification at the equilateral cap

Use §3 of the main proof with the inactive equilateral apex $X$.
It proves, before invoking three induced diameters, that every edge
avoiding $P,T$ is blocked by **both** centers. In particular both
centers are active, since if one were inactive all edges would meet
the other. By that same section $\rho=2$.

There is at most one common diameter neighbor $C$ of $P,T$ by
absence of a four-cycle. An edge avoiding $P,T$ either meets $C$,
or joins a neighbor $U$ of $P$ to a neighbor $V$ of $T$.
In the second case neither is common, and there is at most one
such edge. Indeed two such three-edge paths with the same first
or last interior vertex would give a four-cycle. Sharing one in
opposite roles would give a common neighbor. With disjoint interiors
there would be a six-cycle, also impossible. To see the latter
directly, fix one edge of a six-cycle. The four other vertices,
in their path order, must alternate sides of the line of that edge,
since the three edges among them cross it. But the first and last
of these vertices must be on the same side for their two disjoint
closing edges to cross each other.

When present, the two interior vertices $U,V$ of this second type
have no further incident edges: an edge to $C$ would give a triangle,
and any other edge avoiding $P,T$ would require a second path.
Likewise any neighbor of $C$ other than $P,T$ cannot meet either
center by a diameter, by triangle exclusion; it can only be a leaf
by the two-blocker property and uniqueness of $C$. All other
vertices outside $P,T$ that are neither isolated nor already
specified are leaves of $P$ or $T$. The four possibilities follow
by the presence or absence of $C$ and of the three-edge path.
There is no sufficiency claim about these graphs.
