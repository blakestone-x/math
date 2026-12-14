# Appendix A. One projective direction

This is part of [2937](theorem.md), with the notation of (5)–(11)
there. In this appendix $h=1$, and all $s$ embeddings belong to $I$.
Write $U=\ker R_1$, with real form understood for physical moments.
By §2 this kernel is rationally defined, $T_1$ kills $U$ and
$$
         \dim U=6+e-r\le7,\qquad e\le r+1,\qquad e+p\le4 .           \tag{A1}
$$
We show that (2) in the main proof follows.

## 1. The seven-dimensional kernel with $r\le2$

Here we adapt [2565, §4][2565] and [2697, §7][2697], retaining a
support bound rather than just a rank. Assume $\dim U=7,r\le2$,
so $e=r+1\le3$. By the two-pivot test of the main proof the cubic
jump on $U$ is two and the quartic jump is five, because $T^{[2]}$
kills $U$. Let $W_4$ be the five-dimensional space annihilating
through degree three in $U$. The full cubic power action $T^{[3]}|_U$
is rational up to scale. It belongs to a rational space of actions
of dimension at most two, containing inclusion. Two independent
conjugates would span inclusion, impossible since their compressions
have rank two each. Thus the compression radical $W_4$ is rational.

Set
$$
       B=T_1(W)+T^{[3]}(W_4),\qquad B_0=B\cap Y .
$$
Both spaces are rationally defined. Restriction of $B$ to $W$ has
rank $r$: both summands vanish on $U$, the latter by the compression
radical, and the first already supplies rank $r$.

In each embedding $i$, the span of the linear and quadratic evaluations
modulo constants is $B+U_i$ of dimension five. Indeed physically the
five independent quartic moments on $W_4$ exclude any nonzero
quadratic relation modulo linears: multiply it by a nonzero homogeneous
quadratic. Both summands of $B$ have degree at most two by expansion.
For the second, the coefficients of $z^2,z\bar z,\bar z^2$ are
$3M_{1,3},9M_{2,2},3M_{3,1}$ in orthonormal complex coordinates,
where $M_{a,b}(w)=\sum_j w_jz_j^a\bar z_j^b$. This gives all three
quadratic directions. Transfer using the algebraic coordinates in
the main proof.

If $\dim B\ge4$, each $U_i$ meets $B_0$ in at least a line, so
$\dim B-r=\dim B_0\ge s-e$ by the formal direct sum. But
$5-r<s-e$ since $s\ge7,e=r+1$. Hence
$$
           \dim B=3,\qquad \dim B_0=p,\qquad B\cap U_i=0 .
$$
On $\Delta_i$, $M_i$ is supported on the image of $B_0$ modulo
$U_i$. Indeed (3) in the main proof puts the support on the deletion
in the restricted quadratic evaluations, the correction is supported
on $T_1(W)\subset B$, and $(B+U_i)\cap Y=B_0+U_i$.

For a pair of rows $i,j$ with $l$ outside disagreements, let $J$
contain these columns and $i,j$ only. On $\Delta_{ij}$ the difference
$M_i-M_j$ has rank at least $2l-2\delta(J)$ and support both in the
projected $B_0$ and in the projection of the disagreement planes.
Thus the preimage of $B_0$ in the formal plane sum, of dimension
$e+p=4$, has dimension at least $2l-\delta(J)$ supported on $J$.
In fact each independent covector in this support can be lifted to
a vector on $J$: use the disagreement planes and correct in $U_i,U_j$
to belong to $B_0$. Add the $\delta(J)$ independent relations
supported on $J$. Averaging on translates as in (9) now gives
$$
            2l\le\lfloor e(l+2)/s\rfloor+\lfloor4(l+2)/s\rfloor .
$$
Since $e\le3,s\ge7$, this implies $2l\le l+2$, and at $l=2$ the
right side with floors is at most $1+2=3$. Hence $l\le1$.
A nonconstant column off the diagonal would, by transitivity,
cost at least $s(s-2)>\binom s2$ disagreements. All are therefore
constant off the diagonal in this case.

## 2. The possible column patterns

In all other cases of (A1), (11) in the main proof gives at most
three outside disagreements per pair, and at most two except possibly
when $e=r=0$. Indeed if $\dim U=7,r=3$, we have $e=4,p=0$ and
$l\le4(l+2)/7$ gives $l\le2$. Otherwise $e\le r$ and
$l\le3-r+r(l+2)/7$ gives the bounds for $r=0,1,2,3$.

Since all columns have the same off-diagonal pattern up to permutations,
either all are constant there, or all have a single minority entry,
or each contributes at least $2(s-3)$ disagreements (the split
$(s-3)+2$ minimizes this last cost). The last case is impossible
with at most two per row pair, since $2(s-3)>s-1$, or with three
when $s\ge10$, since $2(s-3)>3(s-1)/2$. For $s=8,9$ with three
allowed the only possible last pattern is $(s-3)+2$:
splitting the two minorities contributes $2(s-3)+1>3(s-1)/2$,
and three or more minorities cost at least $3(s-4)>3(s-1)/2$.
Thus there are exactly two exceptional entries per row and column
by transitivity. Every row pair must have one row exceptional in
the other's column, or share a minority column. Otherwise the pair
has four outside disagreements. At most $2s+s=3s<\binom s2$ pairs
are covered, impossible.

It remains to examine $s=7,e=r=0$ when the pattern is neither
constant nor single minority. Here $Z$ is the full sum of planes,
$p=3$ and $M_i|_{\Delta_i}$ has rank at most three. Number the
indices modulo seven so a seven-cycle acts by translation.
The equality relation in column $k$ off its diagonal is given by
one partition of the six nonzero offsets $i-k$, the same for
every column. Numerical coefficients themselves need not be invariant.

For rows $0,j$ define
$$
 D_j=\{k\ne0,j:\ -k\text{ and }j-k
                 \text{ are in different parts}\},\qquad
 J_*=\{j\ne0:|D_j|=3\}.
$$
The following finite table retains only patterns with largest
part at most four and $|D_j|\le3$ for every $j$.

| Part sizes | Count | $\bigcap_{j\in J_*}(D_j\cup\{j\})$ |
|---|---:|---|
| $4,2$ | 6 | the two minority columns of row zero |
| $4,1,1$ | 6 | the two minority columns of row zero |
| $3,3$ | 1 | empty |

In each case $J_*$ is nonempty. Here is the complete enumeration
rule, implemented in [verify.py](verify.py). Begin the six-part-label
word with 0 and append each integer from 0 through one plus the maximum
of the preceding entries until the length is six. This visits all
203 partitions exactly once by numbering the parts in order of first
occurrence. For each retained word compute the displayed sets
directly, using modular subtraction. For a largest part of size
four compare the intersection with the set of $k\ne0$ whose offset
$-k$ is outside that part.

For $j\in J_*$, on the joint deletion the difference has rank six.
Both restricted forms therefore have rank three, with supports
contained in the sum of the three discrepancy planes: their supports
together have dimension at most six and already contain that
six-space. Restricting $M_0|_{\Delta_0}$ further by deleting $j$
has lost no rank, so its support before that further deletion is
contained in the planes of $D_j\cup\{j\}$ modulo $U_0$.
Intersecting gives an immediate contradiction for the empty case.
For the other two cases the support on each deletion lies in that
row's two minority planes, by translation. Absorb each column's
majority constant into a common $A$:
$$
         M_i=A+c_i G_i+\sum_{j\in D(i)}d_{ij}G_j ,
$$
where $D(i)$ is that row's two minority columns, with both $d_{ij}$
nonzero. The same support condition holds for $A|_{\Delta_i}$.
For any blocks $j,k$, possibly equal, choose $i$ different from
both with $j\notin D(i)$: at most four indices are excluded.
Thus the $j,k$ block of $A$ vanishes. Consequently $A=0$, but
then $M_i|_{\Delta_i}$ has rank four, impossible.

## 3. Support averaging for the two surviving patterns

We have either common columns ($u=0$) or single minorities ($u=1$).
In the latter case each row contains exactly one exception by
transitivity, giving a permutation $\pi$ with no fixed point.
Absorbing the common or majority values gives
$$
        M_i=A+c_iG_i+u d_iG_{\pi(i)},\qquad a=\operatorname{rank} A ,
$$
omitting the last term entirely for $u=0$, and $d_i\ne0$ for $u=1$.
If $a+2u\le p+1$, restoring the Schur term gives (2).

For each $i$ take the set of blocks $\{i\}$ if $u=0$, and
$\{i,\pi(i)\}$ otherwise. Let $b_i$ be the dimension supported on
this set in the **preimage** in the formal sum of the support of $A$.
That preimage has dimension $a+e$. We have
$$
     a+2u-2b_i\le\operatorname{rank}(M_i|_{\Delta_i})\le p,\qquad
                    \sum_i b_i\le(1+u)(a+e).
$$
For the lower bound use the formal nonsingular sum on the support
of $A$ and, when present, the extra two variables of $G_{\pi(i)}$.
On projection modulo $U_i$, the kernel dimension on these covector
variables is $b_i$: the extra variable must combine with a member
of the support to land in $U_i$, exactly a choice of formal vector
on the listed blocks mapping into that support. This counts even
a possible relation on two blocks. The sum bound is the coordinate
count of the main proof, since each block occurs $1+u$ times.

If $a+2u\ge p+2$, we therefore need
$$
               s(a+2u-p)\le 2(1+u)(a+e).
$$
For $u=0$ this fails already at $a=p+2$, since $e+p\le4$ and
$s\ge7$, and the left grows faster. For $u=1$ it fails at $a=p$
if $e+p\le3$ and again cannot recover. When $e+p=4$ we have
$\dim U=7$ and §1 has already excluded minorities for $r\le2$.
Thus $p=0,e=4$, and $7(a+2)\le4(a+4)$ forces $a=0$.
But $G_{\pi(i)}$ cannot vanish on deleting $i$, by the pair
independence or shared-line calculation of §4 of the main proof.
This contradicts $p=0$ and completes the one-direction argument.
$\square$

[2565]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/nineteen-site-two-defective-dimensions-2565/theorem.md
[2697]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/rational-defect-three-2697/theorem.md
