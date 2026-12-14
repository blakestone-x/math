# Planar distance sets beyond the first prime-square boundary

Write $n$ for the number of distinct sites in a finite planar set
$P$, $d$ for the number of distinct positive distances and
$\lambda=(\lambda_j)_{j=1}^d$ for the list of their **squares**.
Put
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_j\},\qquad
 s=\dim_{\mathbb Q}L,\qquad r=d-s .
$$
There is no coefficient-sum restriction on these rational relations.

**2955. Theorem.** Suppose
$$
       n\ge10,\qquad n\ge2d,\qquad
                    n>\max(3r^2-r+6,\ 52r+5).                      \tag{1}
$$
Then the sites form, up to similarity, a regular polygon of odd
prime or odd prime-square order, with *at most one* of these
changes: delete one vertex, or add its center.

The converse counts for each of these configurations at $n\ge10$
are $d=\lfloor n/2\rfloor$ and the following defects:

| Order | Unchanged or one vertex deleted | Center added |
|---|---:|---:|
| $p$, odd prime | $0$ | $1$ |
| $p^2$, odd prime $p$ | $(p-1)/2$ | $(p+1)/2$ |

These counts do not require (1). Every realized distance in the table
occurs on at most $n$ unordered pairs. In particular, for $n\ge10$
any failure of [Erdős–Pach #132][ep] requires
$$
                    n\le\max(3r^2-r+6,\ 52r+5).
$$
Indeed failure implies $n\ge2d$ by the planar diameter count and
pair counting as in [2488, §5][2488]. This is not a solution for
unrestricted defect.

Compared with [2947] the leading coefficient in the sufficient
quadratic order bound drops from four to three; one may of course
use either sufficient bound. The prime-square polygon **with**
center cannot be omitted here: at $p\ge29$, $r=(p+1)/2\ge15$
and $n=p^2+1=4r^2-4r+2$ satisfies all of (1). No optimality of the
coefficient three or historical priority is claimed. The approach
uses [2496, §§1–2][2496] and the compression, marked-block and
circular arguments of [2947]. The polynomial identity, three-variable
field alternative, and small cluster analyses below are needed
because those earlier numerical hypotheses need not hold. For
different arithmetic conditions compare [Nozaki](https://arxiv.org/abs/2203.04492).
Literature check: December 14, 2026.

## 1. The low-degree reduction

For $r\le13$ use [2947] directly: (1) implies its numerical bounds,
including at $r=0$. Assume henceforth $r\ge14$. Set
$$
 V=\operatorname{span}_{\mathbb Q}(P-P),\qquad v=\dim_{\mathbb Q}V,
 \qquad \mathcal H=\mathbf1^\perp\subset\mathbb Q^n,\quad
 W=\{w\in\mathcal H:\ \sum_a w_a p_a=0\},\qquad
 q=n-1-v,\qquad e=2s-v .
$$
Here $q=\dim W$, $V\cdot V\subset L$ by polarization and $e\ge0$
by pairing with a real basis. By [2496, §1][2496],
$q\le r(r+1)+1$, and therefore
$$
        v\ge n-r(r+1)-2>2r^2-2r+4,\qquad
        s>r^2-r+2\ge184,\qquad s>10r,\qquad e<2s/3.                 \tag{2}
$$
For the last bound, $3e-2s\le4s-3n+3r^2+3r+6\le
-n+3r^2-r+6<0$. In particular $v>4s/3$.

Use the notation of [2947]: $C(f)$ restricts the symmetric
zero-diagonal matrix, with entries $f_j$ on pairs of label $j$,
to $\mathcal H$ in both slots. Let $\mathcal F$ be the $s$-dimensional
space of rows obtained by applying rational-linear functionals to
$\lambda$. The full action $T(f)$ on $W\times\mathcal H$ and
compression $R(f)$ on $W\times W$ factor through the label quotient
$\mathcal B=\mathbb Q^d/\mathcal F$ of dimension $r$, by applying
these functionals to the second-power identity on rational inputs.
Similarities preserve $W$, $v$, $s$, $r$ and $\mathcal F$; use the
normalized labels in each field argument. We use scalar extension
as needed and identify evaluations modulo
constants with covectors on $\mathcal H$. Support of a symmetric
form means its image in the covectors.

Once the squared labels after a similarity are in a number field,
consider all its embeddings, indexed by $\alpha$, the first physical.
Put
$$
    f_\alpha=\sigma_\alpha(\lambda),\quad
    B_\alpha=[f_\alpha^{\circ2}]\in\mathcal B_{\mathbb C},\quad
    H_\alpha=C(f_\alpha^{\circ2}),\quad
    h=\dim\langle B_\alpha\rangle,\quad
    D=\dim\sum_\alpha\operatorname{supp}R(B_\alpha).
$$
Powers are entrywise, and complex forms bilinear, not Hermitian.
The following estimates of [2947, §§1–2][2947] need only the
algebraic labels and $v-s>r$, which follows from (2):
$$
              D\le3h,\qquad q-D\le(r-h)(r-h+1)+1 .                \tag{3}
$$
Here is the argument to specify its scope. Each compression has rank
at most three by the physical fourth-power formula on weights of
zero sum and zero first moment, then conjugation. The common
compression kernel $N$ of dimension $q-D$ is rationally defined.
On a rational input of $N$ the physical full output is a centered
real linear projection of the sites by [2947, (6)][2947]. Its
entries have rational rank at most $h$ by the embedding matrix.
But any nonzero projection has rational affine rank at least $v-s$
by pairing its kernel line section in $V$ with a nonzero member.
Thus the full output is zero. Conjugate on a rational basis to see
all $T(B_\alpha)$ kill $N$. Consequently the number of independent
full power actions on $N$ is at most $r-h$. The pivot bound of
[2496, §1][2496] on this real subspace as in [2947, §2][2947]
proves (3).

Suppose first that **some nonzero polynomial of total degree at
most twelve vanishes on the sites**, allowing complex coefficients.
Then $q\le12r$. In the moment filtration of [2496, §1][2496] on
$W$, each nonzero jump requires a pivot, so there are at most $r$
such jumps. Each jump is at most twelve: if the vanishing polynomial
has degree $l$, then in degree $k\ge l$ its products by homogeneous
monomials of degree $k-l$ supply $k-l+1$ independent constraints on
the $k+1$ degree-$k$ moments for weights annihilating lower degrees.
For $k<l$ the bound is immediate. One may take a nonzero real or
imaginary part first. The filtration ends by interpolation.

We get $e\le10r+1$ and $s\ge(n-1-12r)/2>20r+2$. Hence $v>3s/2$;
the field reconstruction of [2496, §2][2496] applies and we can
use (3). On the common kernel $N$ the same polynomial argument
sharpens (3) to $q-D\le12(r-h)$. Thus
$$
        e+6h-D\le 2s-n+1+12(r-h)+6h\le10r+1<s/2 .
$$
We may now use [2947, §§3–5][2947] to obtain the rank conclusion
$b+2g\le4$ there. To be explicit, those sections use $s>2(e+6h-D)$,
$D\le3h$, the field representation, and the geometric inputs
$v>6$, $s-e>r$, $n\ge23$ in the exceptional triple case; all hold
here. In particular two-line coverage is impossible by the line
dimension argument of [2947, §1][2947]. The first part of
[2947, §6][2947] gives a circle through at least $n-1$ sites.
We finish this case in §7 below.

It remains to disprove the alternative
$$
        \text{no nonzero polynomial of degree at most twelve
                      vanishes on all the sites}.                  \tag{4}
$$
This is evaluated in any physical affine coordinates; an invertible
affine change over $\mathbb C$ preserves it.

## 2. The field or three-variable alternative

The strict field threshold $v>3s/2$ is not available. We prove
what is needed from $v>4s/3$.

Choose perpendicular axes represented by two nonzero members of
$V$: after choosing the first, its dot product has rank at most $s$.
Write $X,Y$ for the two real coordinate projections of $V$, of
rational dimensions $x\ge y$, and $X_0,Y_0$ for the pure-axis
sections of dimensions $v-y,v-x$. They obey $x,y\le s$ by pairing
with axis members and $X_0 X,Y_0 Y\subset L$. Scale to $1\in X_0$.
Choose rational subspaces
$$
   0\ne A\subset X_0,\quad B\supset X,\quad AB\subset L,\quad
                 \dim A+\dim B=v+x-y
$$
maximizing $b=\dim B$; the initial choice is $X_0,X$. By
[2496, §2][2496], the multiplicative stabilizer
$E=\{t\in\mathbb R:tB\subset B\}$ is a field of degree
$k\mid b$ with $k\ge\dim A\ge v-b$. Indeed for nonzero $a\in A$,
$b'\in B$ one may replace $A,B$ by
$A\cap z^{-1}B,B+zA$ with $z=b'/a$ preserving the dimension sum
and conditions. Maximality forces $A/a\subset E$.
Since $b\le s$ and $k>s/3$, either $b=k$ or $b=2k$.

When $b=k$, $B=E$ since $1\in B$, and $E\subset L$ since
$0\ne a\in A\subset E$ gives $aB\subset L$. For nonzero
$u,u'\in Y$, some $0\ne w\in Y_0$ has $wu,wu'\in E$ since
$\dim Y_0\ge v-b>2(s-b)$, using $b\ge x\ge v/2$.
It follows that $Y\subset uE$ and $u^2\in E$. Thus $L=E$,
the field alternative.

Suppose $b=2k$. Then $k\ge v/3>4s/9$. For $0\ne a\in A$,
$B\cap aB$ contains $X\cap aB$ of dimension at least $x+2k-s>k$
inside $L$. The intersection is an $E$-space, so $B=aB\subset L$.
For $0\ne a'\in X_0$ similarly $a'X\cap B$ has dimension greater
than $k$, giving $a'B=B$, hence $X_0\subset E$.

Fix $0\ne u\in Y_0$. For $0\ne u'\in Y_0$, the space of $z\in Y$
with $uz,u'z\in B$ has dimension at least
$$
             y-2(s-2k)\ge v-k-2s+4k>k .
$$
Therefore $B\cap(u'/u)B$ has dimension greater than $k$, so
$Y_0\subset uE$. Also $uY\subset B$: for each nonzero $y'\in Y$
the space $y'Y_0\subset L$ has dimension at least $v-2k>s-2k$,
hence meets $B$ nontrivially.

Write $B=E+E\tau$ and $u^{-1}B=uE+E\eta$, using $u^2\in B$.
Then $\tau^2,\eta^2$ are both outside $B$. Otherwise either
$\tau$ stabilizes $B$, or $E+E(\eta/u)=u^{-2}B$ is a field
and $\eta/u$ stabilizes $B$. Each contradicts the choice of $E$.
Let $Z\subset E^2$ be the rational image of $V$ taking the
coefficients of $\tau,\eta$. Then $\dim_{\mathbb Q} Z\ge v-2k$.
Both projections are nonzero by $x\ge y\ge v-k>k$. For
$(a,b'),(c,d')\in Z$,
$$
                         ac\tau^2+b'd'\eta^2\in L ,
$$
because all other terms of the dot product lie in $B$.
If the two square classes were independent over $E$ modulo $B$,
fixing a vector with both coordinates nonzero would inject $Z$
into $L/B$, impossible. Thus $\eta^2-\gamma\tau^2\in B$ with
$\gamma\in E^\times$. If $Z$ spanned $E^2$ over $E$, pairing with two
independent members would inject it into $(L/B)^2$ since the form
$ac+\gamma b'd'$ is nonsingular. But $v-2k>2(s-2k)$.
Hence $Z$ lies on a line $b'=\beta a$ over $E$. Pairing with
one nonzero member now forces $1+\gamma\beta^2=0$, again by
dimension. All dot products therefore lie in $B$, proving $L=B$.

In this alternative $s=2k$ and $V$ is contained in the $E$-space
on the three basis vectors $(1,0),(0,u),(\tau,\beta\eta)$.
The physical Gram on this basis is $J_0+\tau J_1$ with entries
of both matrices in $E$. It has rank two and is positive
semidefinite. The polynomial $\det(J_0+tJ_1)$ is not identically
zero: in a real basis splitting off the physical positive two-block
$P_0$, the Schur complement at $t=\tau+z$ would otherwise vanish
for small $z$:
$$
                         zc-z^2 w^\top(P_0+zD')^{-1}w=0 .
$$
Then $c=0,w=0$ by positivity, so the two matrices would have a
common kernel, hence a nonzero common kernel vector over $E$.
This contradicts independence of the three vectors over $E$.
As $\tau^2\notin E+E\tau$, the determinant must be irreducible
cubic over $E$. Thus $K=E(\tau)$ has three embeddings over each
embedding of $E$. Every nonzero member of each conjugate complex
Gram pencil has rank at least two: rank at most one would give
a multiple determinant root, and the leading matrix is invertible.

## 3. Block and row budgets

We now assume (4). In the field alternative, take $K=E=L$,
$k=s$, and place $V$ in $E^2$ by using two site differences as
a physical basis and solving with their invertible Gram over $E$.
In the three-variable alternative use $E,K$ from §2. The block
parameters are
$$
\begin{array}{c|cccc}
 &\text{blocks }k&\text{variables per block }p&
          \text{embeddings per block }m& e_0=pk-v\\\hline
 \text{field}&s&2&1&e\\
 \text{three variables}&s/2&3&3&e-s/2 .
\end{array}
$$
Embeddings of $E$ index the blocks, and each embedding $\alpha$
of $K$ gives a row above its block $i=i(\alpha)$. The formal
coordinate blocks $U_i$ in the covectors are obtained by applying
the $i$th embedding of $E$ to all $p$ site-coordinate lists in
$E^p$, modulo constants. Their formal sum maps onto the annihilator
of $W$:
$$
       \Pi:\bigoplus_{i=1}^k U_i\longrightarrow
                         \operatorname{ann}W,\qquad\dim\ker\Pi=e_0 .
$$
Indeed the rational site differences span $V$ and hence $E^p$
over $E$ because $v>(p-1)k$. Thus each $U_i$ has dimension $p$;
the embedding matrix on a power basis shows that the combined
equations cut out $W$.

The space $\mathcal F_{\mathbb C}$ of linear labels is also grouped
by blocks. Resolve $\lambda$ in the $E$-basis of $L$ ($1$ or
$1,\tau$) and apply the embeddings of $E$ to the coefficients.
The resulting rows give a basis of $\mathcal F_{\mathbb C}$ by the
same embedding matrix. The corresponding forms $C(f)$ are supported
within each block, given up to the factor $-2$ by the embedded Gram
or the two members of its pencil. This follows by polarization.
Every nonzero combination **within** a block has rank at least two
by §2. All Galois assertions below use the normal closure, extended
to complex scalars; rank identities transfer and no positivity
at nonphysical embeddings is assumed.

At every row we have
$$
   \operatorname{rank} H_\alpha=7,\qquad
   \operatorname{rank}(H_\alpha|_{\operatorname{ann}U_i})\le3.
                                                                    \tag{5}
$$
Physically the two independent linear coordinates, their three
quadratics and the two linear coordinates times the positive binary
metric norm are independent modulo constants by (4). They span the
support of the fourth-power form: the expansion gives the upper
bound, and [2947, (5)–(7)][2947] gives $b=3,g=2$ there and the lower
bound $b+2g=7$. The lower bound stays seven after subtracting any
multiple of the second-power form. Deleting the physical block
imposes zero first moment, so the restriction has rank at most
three. Conjugation proves (5). In the field alternative we will
also use, with the unique row indexed by $i$,
$$
 V_i=\operatorname{supp}H_i,\qquad
 U_i\subset V_i,\qquad
         \operatorname{rank}(H_i-cG_i)=7\quad(c\in\mathbb C),       \tag{6}
$$
where $G_i=C(f_i)$ and $V_i$ is exactly the seven-dimensional
space just described in the embedded coordinates and norm form.

From (3) we have
$$
                s> \tfrac32(e+7h-D).                               \tag{7}
$$
Indeed $e+7h-D\le2s-n+2+(r-h)(r-h+1)+7h$. It suffices that
$n>3(r-h)(r-h+1)+21h+6-4r$ by $2s\le n-2r$.
The right side is convex in $h$ with endpoint values
$3r^2-r+6$ and $17r+6$, both covered by (1). Equivalently,
$$
        e_0+7h-D<
          \begin{cases}2k/3&\text{field},\\ k/3&\text{three variables}.
          \end{cases}                                               \tag{8}
$$

### The marked-block argument with several rows per block

We give the details to track the changed thresholds from [2947, §3][2947].
Let $\mathcal C=\langle B_\alpha\rangle$. Choose $h$ basis rows,
and a linear lift of $\mathcal C$ to label rows taking the chosen
classes to their actual fourth powers $f_\alpha^{\circ2}$.
Subtracting the lift from each fourth-power row leaves a row of
$\mathcal F_{\mathbb C}$; write its coefficients grouped by the $k$
blocks. The supports of the lifted forms are contained in a common
space $S$ of dimension at most $7h$ (sum the supports at the basis
rows). Its restriction to $W$ contains the compression supports,
so $F=\Pi^{-1}(S\cap\operatorname{ann}W)$ has dimension at most
$e_0+7h-D$.

For a subspace of the formal sum its supported dimension on $I$
means the dimension of its intersection with the partial sum
on $I$. For $F$ denote this by $d_F(I)$. It is supermodular,
by adding and intersecting the supported subspaces. Choose $J$
maximizing $d_F(J)-|J|$; the maximum is nonnegative. Remove all
variables of $J$. Then $d_0(I)=d_F(I\cup J)-d_F(J)$ on remaining
blocks counts relations after quotienting covectors by $S$ and
all the $U_j$ in $J$. It is supermodular and $d_0(I)\le|I|$.
Choose an inclusion-minimal subset $B$ of the remaining blocks
with $d_0(I)\le |I\cap B|$ for all $I$, starting with all.
Every member of $B$ lies in some tight set by integrality;
tight unions are tight by supermodularity. Hence
$|B|=d_0(J^c)$, so $l:=|B|+|J|\le\dim F$.

For row $\alpha$ above $i$ let $I$ be the nonzero coefficient
blocks outside $J\cup\{i\}$. Restrict to the annihilator of
$S$, the blocks of $J$ and $U_i$. Only the forms in $I$ remain.
Their rank is at least
$$
                   2|I|-2d_0(I\cup(\{i\}\setminus J)).
$$
Indeed the variables have at most this supported dimension of
relations (allowing also block $i$) and projection of both tensor
factors loses at most twice the kernel dimension in ranks. By (5)
the rank is at most three. Thus $|I\setminus B|\le1+\mathbf1_{i\in B}$.

Outside $J\cup B$ the mean number of nonzero entries per column
block off its own rows is at most $m(k+l)/(k-l)$. By (8) this is
strictly less than five in the field case and six in the other.
So in some column block a linear map on $\mathcal C$ (zero for
the chosen lift) matches its coefficient vectors outside its own
rows with at most four or five exceptions, respectively.
Changing the lift adds a linear map in each column, so existence
holds in every column by transitivity. The map is unique:
a nonzero linear map on $\mathcal C$ is nonzero on at least
$mk/h$ rows if $h>0$, by averaging over translates of a basis.
But two candidates can disagree on at most $1+2\cdot4=9$ rows or
$3+2\cdot5=13$ rows respectively, fewer than $mk/h$ by $s>10r$.
At $h=0$ uniqueness is automatic.

Adding the matching maps in their respective columns to the lift
gives a canonical equivariant lift. Put $A_\alpha$ for its forms,
of common rank $a$. The residual decomposition has the form
$$
          H_\alpha=A_\alpha+G_{\alpha,i}
                         +\sum_{j\in E_\alpha}G_{\alpha,j}.          \tag{9}
$$
Here $G_{\alpha,j}$ belongs to the linear label space of block $j$;
$i=i(\alpha)$, $i\notin E_\alpha$, and each displayed summand
in the sum is nonzero. By transitivity $u=|E_\alpha|$ is common.
Each column has $mu$ exceptional rows outside its own, so $u\le4$
in the field case and $u\le1$ in the other.

### A second count

Write $S_*=\sum_\alpha\operatorname{supp} A_\alpha$,
$F_*=\Pi^{-1}(S_*\cap\operatorname{ann}W)$, and $\delta(I)$ for the
supported dimension of $F_*$. We have
$$
          \dim F_*\le e_0+ah-D,\qquad
          \delta(I)\le |I|\dim F_*/k .                              \tag{10}
$$
For the first inequality use a basis of the $B_\alpha$ and restrict
the lift supports to $W$. The second uses Galois invariance:
choose $\dim F_*$ scalar coordinates giving an injection on $F_*$
and count these coordinates in a translate of $I$, averaging over
the transitive group of blocks.

Let $T_\alpha=E_\alpha\cup\{i\}$. Denote the sum of ranks of the
off-block terms of (9) by $w_\alpha$. On deleting $i$, the variables
of $A_\alpha$ and those off-block terms have a kernel of dimension
at most $\delta(T_\alpha)$. Indeed a covector in the support of
$A_\alpha$ combining with the off-block variables to land in $U_i$
gives a formal vector supported on $T_\alpha$ mapping into that
support: subtract the resulting member of $U_i$ on its own block.
The original covector is recoverable, giving an injection. This
also works if we replace $S_*$ by the **individual** support
of $A_\alpha$ in the preimage. Projecting both tensor factors thus gives
$$
  \left\lceil\frac{a+w_\alpha-3}{2}\right\rceil
          \le\delta(T_\alpha)\le (1+u)(e_0+ah-D)/k,                \tag{11}
$$
and the lower bound holds also for the individual preimage.

## 4. Eliminating the three-variable case and reducing the field case

In the three-variable case $w_\alpha\ge2u$ and $a+w_\alpha\ge4$
by (5), since the own block contributes at most three. If $a\le3$
then $\delta(T_\alpha)\le2(e_0+3h-D)/k<1$ by (8), impossible.
For $a\ge4$ use $w_\alpha\ge2u$ in (11): at $a=4$ the lower
bound is at least one, the upper at most $2(e_0+4h-D)/k<1$.
The unrounded lower bound at $a=4$ is already larger than the
upper for $u=1$; for $u=0$ it is $1/2>1/3$.
The lower slope $1/2$ exceeds $2h/k$ by (8) and $D\le3h$.
This disposes of that case.

We now have only the field case, so index the unique row at a
block by $i$. Here $w_i=2u$ and $a+2u\ge7$ by (6).
For $u\le2$ the smallest possible $a$ is $7-2u$, at which
(11) has lower bound two and upper strictly below two by (8).
Thereafter the lower slope $1/2$ exceeds $(1+u)h/k$ since $k=s>10r$.
For $u=3$ or $4$, no $a\ge2$ works: at $a=2,3$ the lower bounds
are at least three for $u=3$, four for $u=4$, against respective
upper bounds below $8/3,10/3$. Beyond $a=3$ use the same slopes
starting at three, where the lower expression is integral.
We are left with
$$
      (u,a)=(3,1),\ (4,0),\ (4,1),\qquad
      \delta(T_i)=2\ \text{or }3
$$
according as $|T_i|=4$ or $5$. These dimensions follow from
(8), (10), (11) and integrality. In particular they are unchanged
using the individual preimage in (11).

## 5. Overlap and the four-block obstruction

For each nonempty index set $I$, define
$$
                      f(I)=2|I|-3\delta(I)\ge1 .                   \tag{12}
$$
Positivity follows from (8), (10) and $a\le1$. The function is
submodular since supported dimension is supermodular. Call sets
with $f=1$ tight. Two intersecting tight sets have tight union
and tight intersection. Thus tight pairs, if any, partition all
blocks: they have disjoint or identical translates since a
singleton is not tight, and the action is transitive. They are
incompatible with any tight five-set, which would have to be a
union of pairs. Conversely, if a tight five-set exists, the
translates partition all blocks into five-sets. Indeed a proper
nonempty intersection of two would be a tight pair by (12),
since tight sizes are $2$ modulo $3$.

Suppose $u=3,a=1$. Then (6) and (9) show that after omitting
the own block the seven variables (the support line of $A_i$
and the three planes of $E_i$) are independent and span the
support of the corrected form. In particular
$$
                            U_j\subset V_i \quad (j\in E_i).
$$
No tight pair can occur. Otherwise every $T_i$ must be a union
of two tight pairs: a singleton intersection with a tight pair
would give a five-set with supported dimension at least $2+1=3$,
hence tight. But one of the pairs would then lie in $E_i$.
Its nonzero supported relation in $F_*$ also belongs to the
individual preimage for $A_i$ by the equality of supported
dimensions on $T_i$ in §4. Its image is therefore either zero or
on the support line of $A_i$, contradicting independence of the
seven variables.

**No mutual edges.** If $j\in E_i$ and $i\in E_j$, the two
coordinate pairs are polynomial functions of each other of degree
at most three on the sites. Conjugate first to put $i$ physical;
these inclusions are algebraic. Use physical orthonormal coordinates.
The forward map $F=(F_1,F_2)$ has polynomials of degree at most
three with cubic parts divisible by $\rho=x^2+y^2$, by definition
of $V_i$. Its degree-at-most-three inverse on the sites gives a
left inverse as a polynomial identity by (4), since the composition
has degree at most nine. The chain rule makes the Jacobian
determinant of $F$ a nonzero constant.

But no nonzero linear combination of the two polynomials can be
affine: $\delta(\{i,j\})=0$, so $U_i,U_j$ are independent.
By taking linear combinations we may assume degrees two or three,
with independent leading forms when the degrees are equal.
The Jacobian of the leading forms must vanish. For homogeneous
forms $P,Q$ of degrees $l,m>0$ this forces $P^m/Q^l$ constant,
by Euler's identities and differentiation in characteristic zero.
Equal degrees would give proportional forms. For degrees two and
three the cubic must be a scalar times a cube of a linear form by
unique factorization. This is impossible since $\rho$ has two
distinct complex factors. Thus no mutual edge exists.

The four-sets $T_i$ are therefore distinct. Two cannot meet in
three indices: supermodularity and $\delta(\text{three-set})\le1$
would make their union a tight five-set. Its translates would
partition the blocks; by transitivity each $T_i$ would lie in the
part of $i$. The directed graph on five vertices with three
outgoing edges at each vertex would have a mutual edge. Nor can
two meet in two indices, since the pair supports no relation and
the six-set union would have supported dimension at least four.

We would now have a simple four-uniform hypergraph with four edges
through each block (one own and three exceptional) and any two
edges meeting in at most one block. Its incidence graph has a
cycle, since all degrees are four. Take a shortest cycle, with
$l\ge3$ hyperedges. Consecutive hyperedges on it meet in exactly
their common cycle block; nonconsecutive hyperedges are disjoint.
Indeed any additional incidence chord, or a two-edge path between
nonconsecutive hyperedges through a block outside the cycle, would
shorten it. Thus the union has size $3l$. Adding the hyperedges
successively gives supported dimension at least $2l$: each contributes
two dimensions with no overlap even at the last step, where the intersection is a
pair supporting no relation. This contradicts (12), finishing
the four-block case.

## 6. The five-block obstruction

Suppose $u=4,a\le1$. The $T_i$ are tight five-sets. They partition
the indices up to repetition, with no tight pairs. Fix a part
$T$ and write $S_T=\sum_{j\in T}U_j$ in the actual covectors.
Its dimension is seven or eight: the individual preimage of
$\operatorname{supp}A_i$ on $T$ has dimension three, so the kernel
of $\Pi$ there has dimension at least two and at most three.

If $\operatorname{supp} A_i\subset S_T$ for one $i\in T$, the same
holds for all by transitivity and the canonical partition.
In that case (6), (9) put the quadratic evaluations of each
plane in $S_T$ modulo constants. Choose a basis of $S_T$ from the
planes. Each basis element squared is affine in the list on the
sites, so all products reduce to squarefree ones by induction on
degree. But the functions generate all evaluations since even a
single plane separates the sites (conjugate the physical coordinate
lists), and polynomial interpolation is possible. Hence $n\le2^8$,
contrary to (1) with $r\ge14$.

Thus $a=1$ and every such support line lies outside $S_T$.
In particular $\dim S_T=7$, since on the part the preimage of
the line is just the kernel of $\Pi$. Also $V_i$ meets $S_T$ in
dimension six for every $i\in T$: the rank-one term of (9) maps
nontrivially modulo $S_T$ and all remaining terms are supported
in $S_T$. Take the physical part and put $i=1$.

### 6.1. One coordinate in the physical polynomial space

For $j\in T\setminus\{1\}$, the plane $U_j$ meets $V_1$ in
at least a line. It cannot be entirely contained. For if both
its coordinates were in $V_1$, some nonzero homogeneous quadratic
combination of the two would be in $V_1$ modulo constants:
the three quadratics lie in $V_j$, of which at least five
dimensions lie in $V_1$ by the two six-spaces in $S_T$.
Represent the coordinates by polynomials of degree at most three
in physical coordinates. No nonzero linear combination is affine
since there is no pair relation. Change their basis to get either
independent leading terms of the same degree, or degrees two
and three. In the former case any nonzero homogeneous quadratic
combination has degree at least four, since the ratio of the leading
forms is nonconstant. In the latter case the products have distinct
degrees four, five and six. Either way we obtain a nonzero vanishing
polynomial of degree at most six, contrary to (4).

Take centered coordinates $X,Y$ of $U_j$ with just $X$ in $V_1$
up to scale. Use the same symbol $X$ for its physical polynomial
representative, of degree two or three. Any element of $S_T$ modulo
constants is a multiple of $Y$ plus a physical representative in
$V_1$, since $V_1\cap S_T$ has codimension one there.

At least two independent homogeneous quadratic combinations of $X,Y$
belong to $S_T$ modulo constants, because the three quadratics
belong to $V_j\subset S_T+\operatorname{supp} A_j$.
They cannot include $X^2$. Otherwise
$X^2=cY+P$ on the sites for some scalar $c$ and physical polynomial
$P$ of degree at most three. If $c=0$, this contradicts (4);
otherwise $Y$ has a representative of degree exactly $2\deg X$.
An independent second quadratic combination involving $XY$ or $Y^2$
would then contrast a degree of at least $3\deg X$ and at most
twelve with a polynomial of degree at most $2\deg X$, again
contrary to (4).

Projection onto the coefficients of $XY,Y^2$ is therefore an
isomorphism from the two-dimensional subspace of such combinations.
Use first a member $XY+b'X^2$ and replace $Y$ by $Y+b'X$.
Eliminating $XY$ from the other member now gives equations
$$
               (X-c)Y=P,\qquad Y^2=d'Y+a'X^2+Q,                   \tag{13}
$$
where $P,Q$ have physical degree at most three. All scalar terms
from centering may be included in them. Substituting yields
$$
        P^2-d'P(X-c)-(a'X^2+Q)(X-c)^2=0
$$
as a polynomial identity by (4), since the degree is at most
twelve. The rational function $Y_0=P/(X-c)$ is thus a polynomial:
it satisfies a monic quadratic over the polynomial ring, or one
can clear a reduced denominator in that equation. It has degree
at most one. The second equation as an identity for $Y_0$ then
forces $a'=0$ by degree.

### 6.2. A common discrepancy on a line

On the actual sites put $\Delta_j=Y-Y_0$ using (13), **not**
assuming $X-c$ is always nonzero. We have
$$
        (X-c)\Delta_j=0,\qquad
                     \Delta_j(2Y_0+\Delta_j-d')=0 .                \tag{14}
$$
Modulo constants this discrepancy is in $S_T$ but outside $V_1$.
Repeat for all four $j$, indexing the polynomials and scalars
accordingly. For instance $Y_{0j}$ denotes the affine function
$Y_0$ from the calculation for $j$. Fix one of the four discrepancies $Z$. Each
$\Delta_j$ equals $\alpha_j Z+P_j$ on the sites, where $\alpha_j$
is nonzero and $P_j$ has degree at most three, because
$S_T/(S_T\cap V_1)$ has dimension one. Multiply by the two
corresponding factors $X-c$ from (14). The product with $P_j$
vanishes on the sites and has degree at most nine. Hence (4)
implies $P_j=0$ identically, as neither factor is the zero
polynomial. The discrepancies are proportional as actual site
vectors, not just modulo constants.

On their common nonempty support $A$, (14) gives
$$
                 2Y_{0j}/\alpha_j+Z=d'_j/\alpha_j .
$$
Subtract two such equations. The difference of the two affine
terms cannot be constant: then $Y_j/\alpha_j-Y_k/\alpha_k$
would be constant on all the sites, contrary to pair independence
for the corresponding two indices $j\ne k$. Thus $A$ lies on
one physical line (a complex affine equation also suffices by taking
a nonconstant real or imaginary part).

The part $S_T$ has a nonzero covector vanishing on the complement
of $A$ modulo constants. The same holds for every translated part:
the restriction rank is algebraic, and conjugation fixes the
site indices. Thus the restricted rank of $\operatorname{ann}W$
off $A$ is at most $6s/5$. On $A$ itself this rank is at most
the rational affine dimension $z$ of those collinear sites,
by the rational coordinate description of $\Pi$. We have
$z(z+1)/2\le d$: take $z+1$ rationally affinely independent
sites there. Two distinct unordered pairs among them with the
same length would give a rational affine dependence by signed
subtraction along the line. Accounting for the difference of
constants between the two lists gives
$$
                     4s/3<v\le 6s/5+\sqrt{2d}+1 .
$$
But $d=s+r<11s/10$ and $2s/15-1>\sqrt{11s/5}$ for $s\ge184$,
a contradiction. This finishes the five-block case and disproves (4).

## 7. Orders and converse

We have a circle through at least $n-1$ sites by §1. The circular
part of [2947, §6][2947] up to and including the rank calculation
uses only $n\ge10$, $n\ge2d$, $d\ge5$ and $s>2r$ here.
Briefly, the angular difference set of all sites on the circle
has size less than $3/2$ times their count, hence is a subgroup
by intersecting translates. All chords of a regular $N$-gon then
occur, with $2d-1\le N\le2d+1$. Even $N=2d$ would give
$s=\varphi(N)/2\le d/2$. For odd $N$ an off-circle site must
be central: otherwise at least $d-1$ distinct distances from it
are chords, whereas the doubling-automorphism calculation of
[2654, §5][2654] as used in [2947, §6][2947] allows at most
two matches, also with missing vertices. Thus either $N=2d+1$
without a center and at most one vertex missing, or $N=2d-1$
with every vertex and the center. In both cases $s=\varphi(N)/2$.

If $N$ is composite let $p$ be its least prime divisor and write
$N=pm$. Counting multiples of $p$ gives
$p\le m\le N-\varphi(N)\le2r+1$. If $p\nmid m$,
$\varphi(N)\le(p-1)(m-1)$ gives $p+m\le2r+2$, and hence
$N\le(r+1)^2$. If $p\mid m$ and $m>p$, oddness gives $m\ge3p$
so $N\le(2r+1)^2/3$. Both bounds are below $3r^2-r+5<N$
by (1), leaving $N=p^2$. This time neither the centered nor
the uncentered prime-square possibility can be discarded.

Conversely, each positive chord length occurs on exactly $N$
unordered pairs on the full odd polygon; a single deletion leaves
$N-2$. Adding the center adds
$N$ pairs of a new length, the radius, because $6\nmid N$.
The squared chords on the unit scale span the real cyclotomic
subfield, including $1$ by summing over all nonzero offsets,
so the optional radius does not change the rank. This gives
the table and all assertions. $\square$

## Reproduction

The proof is analytic and the checks are optional. Run **python3 -IB verify.py** with assertions enabled and compare with
[replay.txt](replay.txt). The diagnostics test dimension margins,
the exceptional block roster, finite overlap inequalities, actual
discrepancy equations including nonzero discrepancies, and the
polygon counts. They are not an exhaustive search of site sets.
See [antecedents.sha256](antecedents.sha256) for pinned repository inputs.

[ep]: https://www.erdosproblems.com/132
[2488]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md
[2496]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2654]: https://github.com/blakestone-x/math/blob/853d3430947474cc3d8e99266de98f65e1845573/Planar-Distance-Sets/wei-cycle-two-spare-distances-2654/theorem.md
[2947]: https://github.com/blakestone-x/math/blob/1f608ebbec994b417d09547ee565b4c1bae8242f/Planar-Distance-Sets/square-root-rational-defect-2947/theorem.md
