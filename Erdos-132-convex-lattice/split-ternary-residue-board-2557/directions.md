# Leading directions on a split ternary board

The notation is that of the [main theorem](theorem.md): a point $P$ has
integral split coordinates $U_P,V_P$ in a discretely valued field $K$
with residue field $\mathbb F_3$. The scaled squared length of a pair
is $(U_P-U_Q)(V_P-V_Q)=\Lambda |P-Q|^2$, with the embedding of the
real squared lengths understood. Cells are indexed by
$(\bar U,\bar V)$. For a cell $A$, its **neighbors of slope $m$** are
the other two cells on its line of slope $m$, where $m=1$ or $-1$.
All lengths between distinct cells on that line belong to the
single root color $m$. The number of labels of a color is the number
of distinct physical lengths in it over the **entire** board.

## 1. A signed leading difference

For distinct $P,Q$ in the same cell define $g>0$ by
$$
 g=\min\{\nu(U_Q-U_P),\nu(V_Q-V_P)\},\qquad
 U_Q-U_P=\pi^g a,\quad V_Q-V_P=\pi^g b ,
$$
with uniformizer $\pi$ and normalized valuation $\nu$. At least one
of $\bar a,\bar b$ is nonzero. For any site $R$ in a neighboring
cell of slope $m$ put $\xi=\bar U_R-\bar U_P\ne0$. Expanding gives
$$
 \frac{\Lambda (|P-R|^2-|Q-R|^2)}{\pi^g}
   = a(V_R-V_P)+b(U_R-U_P)-\pi^g ab
   \equiv \xi(m\bar a+\bar b).
$$
Call the pair **critical** for $m$ if $m\bar a+\bar b=0$. This holds
for at most one of the two slopes. Parallel real pairs within cells
have the same criticality: the ratio of parallel nonzero differences
in real coordinates is a scalar in the coefficient field, for example
by division of a scalar product by a squared length. In the two split
coordinates that common scalar is embedded in $K$, so after removing
the minimum valuation its unit factor merely rescales both residues.

For a noncritical pair the displayed difference has valuation exactly
$g$ before division. Its leading residue is nonzero and constant for
**every** $R$ in a given neighboring cell. It is negated in the other
neighboring cell since the two possible $\xi$ are opposites. In
particular every such $R$ sees $P,Q$ at distinct distances. In a
two-label color the **ordered** assignments to $P,Q$ are constant
within each neighboring cell and reversed between the two: there are
just two unequal ordered assignments and they give negatives of one
another, distinguishable in residue characteristic three. No assumption
is made about the valuations of differences of the physical labels
in advance.

This uses the sign in odd characteristic. A different argument that
would distinguish the two roots of a circle-intersection quadratic
modulo the maximal ideal is not valid here: for two distinct anchor
cells in a block and equal reduced distance ratios one obtains
$T^2-T+1=(T+1)^2$ over $\mathbb F_3$.

## 2. A cell against a two-label slope

Let $A$ have $x\ge3$ sites and let its neighboring cells of a
two-label slope $m$ have sizes $a\ge b$. Write $u\ge v$ for the
sizes in the opposite slope $-m$, whose label count is $k$.
The conclusions below using observers on both slopes are needed
only when $a,u\ge1$.

**Critical block test.** If $a\ge3$ or $b\ge2$, every pair in $A$
is critical for $m$.

Indeed suppose $P,Q$ in $A$ are noncritical. Within one neighboring
cell the ordered distances to $P,Q$ are fixed by §1, giving at most
two sites by circle intersection. This excludes $a\ge3$, including
the case of just one occupied neighboring cell.

If $b\ge2$, each neighboring cell now has exactly two sites. They use
opposite ordered assignments. Take coordinates
$P=(-p,0), Q=(p,0)$ with $p>0$. The two cells must be
$(z,\pm y)$ and $(-z,\pm y)$ where $z,y>0$: the radii are distinct,
and each two-circle intersection supplies both points. The four
cross pairs **between these two cells** have squared lengths
$$
                   s=4z^2,\qquad t=4(z^2+y^2).
$$
They exhaust the two labels of the slope, writing the labels as
squares. The squares from $P$ also use both values, so their gap and
average give
$$
           4pz=t-s=4y^2,\qquad
           p^2+z^2+y^2=(s+t)/2,\qquad
           p^2=3z^2+y^2 .
$$
In particular $p>z$ and $y>z$.

A third site $(h,l)$ in $A$ must see the four rectangle vertices
with these two squares. The four expressions are a common constant
plus $\pm2hz\pm2ly$, with independent signs. If both $h,l$ are
nonzero there are at least three distinct values. At the origin the
single square $z^2+y^2=t/4$ would have to equal $s$, forcing
$y^2=3z^2$ and $p=3z$, contrary to $p^2=3z^2+y^2$. On either axis
away from the origin both values occur, and their average forces
$h^2+l^2=p^2$. The horizontal choices repeat $P,Q$; the vertical
choices give gap $4py>4pz$. This exhausts the possibilities and
proves the test.

Consequently if $u>0$, in this test each opposite observer sees all
$x$ sites at different lengths, since no pair can be critical for
both slopes. Thus $x\le k$. In the case $x=k=3$ this forces every
opposite observer to use **all three** of the opposite labels once
each, with no noncollinearity requirement. We call such an $A$
**marked** for the count in §4.

**Bisector test.** Suppose $a\ge2,\ u\ge1,\ x\ge k+1$. Then
$$
                  x=k+1,\qquad u+v\le2.
$$
If $k=2$, also $u\le1$.

There must be an $m$-noncritical pair $P,Q$ in $A$,
since otherwise a single opposite observer would distinguish all
$x>k$ sites. Fix two sites in the same neighboring cell of size $a$.
By §1 every $m$-noncritical pair in $A$ lies on the perpendicular
bisector $L$ of these two fixed sites. Conversely all pairs in
$A\cap L$ are noncritical, since they are parallel to $PQ$. The
two-label observer at either fixed site gives $|A\cap L|\le2$,
so these are exactly $P,Q$.

Every pair in $A$ involving a point off $L$ is critical for $m$
and therefore distinguished by every opposite observer. At each
opposite observer the $x-2$ points off $L$ need different labels,
none used for $P,Q$. Thus $x\le k+1$, with equality necessary;
$P,Q$ must tie. All opposite observers lie on the perpendicular
bisector of $PQ$. Each also sees the same set of $k$ points
$A\setminus\{Q\}$ with each of the $k$ labels once, so the sum of
squared distances to those points is fixed. Subtracting its value
at their centroid leaves $k$ times the squared distance to that
centroid. This is a circle condition (possibly a singleton or
empty), meeting the bisector in at most two points, **combined**
over both opposite cells. This uses no independence of the centers.

If $k=2$ and $u=2$, choose the two observers in this same opposite
cell. Write $R$ for the point of $A$ off $L$. Both pairs $PR,QR$
are noncritical for $-m$. Constant ordered assignment within the
opposite cell puts $P,Q,R$ on the perpendicular bisector of the
chosen observers. But $P,Q$ determine $L$ and $R$ is off it, a
contradiction. This last exclusion does not discard $u=v=1$.

## 3. The parity test

If $a\ge1$, $x\ge5$, and $k=3$, then $u\le3$.

Fix a site in the neighboring cell of size $a$. It sees three
sites $P_1,P_2,P_3$ in $A$ at the same distance by pigeonhole.
They are noncollinear since they lie on a circle of positive radius.
Each pair is critical for $m$ by §1, so the opposite observers see
the triple using three distinct labels. Within a single opposite
cell these assignments all have the same parity: two assignments of
different parity would differ by a transposition of two entries.
For the corresponding ordered pair this would negate the nonzero
leading difference in §1 while keeping the neighboring cell fixed.
There are only three permutations of either parity. Each assignment
determines at most one point, since subtraction of the squared
distance equations gives two independent linear equations for a
noncollinear triple. This gives the asserted bound per cell. No
trilateration is invoked for arbitrary, possibly collinear triples.

## 4. Multiplicity forced by marked cells

Suppose the opposite slope has three labels and contains the diameter
$D$. On any line of that slope let $W$ be the sum of its cell sizes
and $h$ its number of marked cells from §2. By definition each
marked cell has three sites. Each of its $W-3$ observers in the
other cells gives exactly one $D$ pair to it. Between two marked
cells there are precisely three such pairs, each counted twice in
this summation. There are no other repetitions. Hence the line
has at least
$$
                         h(W-3)-3\binom h2
$$
diameter pairs. Lines of this slope partition the sites, so the
bounds add. The other two labels in the color must each supply at
least $n+1$ additional pairs under failure of the two-rare conclusion.
This is an actual multiplicity bound, not a claim that the labeled
blocks can be realized.
