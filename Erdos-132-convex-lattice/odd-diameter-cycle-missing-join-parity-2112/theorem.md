# Global parity and endpoint rigidity of missing joins in odd diameter cycles

Let $h=2m+1\ge5$. In a strictly convex $h$-gon whose diameter
graph is a cycle through all vertices, write $D$ for the diameter
and scale the polygon's second-largest distinct distance to one.
In counterclockwise hull order $H_0,\ldots,H_{h-1}$ put
$T_j=H_{mj\bmod h}$. The $T_j$ follow the diameter cycle.
Use cyclic subscripts and put
$$
 \theta_j=\angle T_{j-1}T_jT_{j+1},\qquad
 \ell_j=|T_{j-1}T_{j+2}|.
$$
Call the join between $\theta_j$ and $\theta_{j+1}$ **missing**
if $\ell_j<1$. Write $M$ for this set of indices. For successive
members $i,j$ of $M$ lift $i<j\le i+h$ and call $j-i$ a gap.
It is the number of angles in the block
$\theta_{i+1},\ldots,\theta_j$.

**Theorem.** If $M$ is nonempty, at least three gaps are odd.
If $|M|=3$, all three gaps are therefore odd. Each block of
length $2r+1$ then has the form
$$
                  a,b,a,b,\ldots,b,a,\qquad a>b.             \tag{1}
$$
For a singleton, $b$ is the unique virtual alternate angle defined
in §1. If in addition the three missing lengths are equal, all
three blocks are identical and each has angle sum $\pi/3$.

This is a global **necessary** condition, not a realization or
rarity claim. It requires no closeness to a regular polygon.
[1549](../odd-diameter-cycle-sharp-chord-rigidity-1549/theorem.md)
already proves regularity if at most two joins are missing, and
classifies the possible triples locally near regularity. We use
its walk and winding description, not an extension by continuity
of its local classification. Reversing the traversal preserves
the conclusions, reversing the block order and the angle words.

## 1. Alternation and an exact closure residual

Identify the plane with the complex numbers, writing $\mathrm i$
for the imaginary unit. By 1549, “The walk and its winding,”
the second length occurs only among the $\ell_j$, and
$$
 E_j=(T_{j+1}-T_j)/D,\quad |E_j|=1,\quad
 E_j=-e^{-\mathrm i\theta_j}E_{j-1},\qquad
 0<\theta_j<\pi/3,\qquad\sum_j\theta_j=\pi.                   \tag{2}
$$
The sign follows because consecutive triples of this step-$m$
walk are counterclockwise: $2m=h-1$. Summing the three steps
for $\ell_j$ and expanding as in 1549 gives
$$
 D^2-\ell_j^2=F(\theta_j,\theta_{j+1})\ge p=D^2-1,\qquad
 F(v,w)=8D^2\sin(v/2)\sin(w/2)\cos((v+w)/2).
$$
Here $F$ is strictly increasing in each argument on
$(0,\pi/3)^2$; e.g. the derivative of the last two factors
in $w$ is $\frac12\cos(w+v/2)>0$.

For each **actual** angle $a$ define $g(a)$ by
$F(a,g(a))=p$, with $0<g(a)<\pi/3$. Existence follows since
$F(a,0)=0<p$ and any actual neighbor gives at least $p$;
uniqueness is strict monotonicity. Also define $g$ on these
partners: $g(g(a))=a$ by symmetry and the same uniqueness.
No definition on the rest of the interval is needed.
A nonmissing join takes $a$ to $g(a)$, proving alternation;
a missing join from $a$ to $b$ has $g(a)<b$ and $g(b)<a$.
This applies even to the two joins around a singleton.

Define, on this domain,
$$
 C(a)=\frac{1-e^{\mathrm i a}}{1-e^{\mathrm i(a+g(a))}}
     =\frac{\sin(a/2)}{\sin((a+g(a))/2)}
                         e^{-\mathrm i g(a)/2}.
$$
Then $1-C(b)=e^{\mathrm i b}C(g(b))$ and
$1-C(g(b))=\overline{C(b)}$. Consequently, writing
$a=\theta_j,\ b=\theta_{j+1}$, we obtain
$$
 \begin{aligned}
 E_{j+1}-(C(b)E_{j+1}-C(a)E_j)
   &=W_j E_j,\\
 W_j&=C(a)-C(g(b))=C(a)+\overline{C(b)}-1 .
 \end{aligned}
$$
At nonmissing joins $W_j=0$. The left side sums to zero by
telescoping and polygon closure, so
$$
                         \sum_{j\in M} W_j E_j=0.             \tag{3}
$$

At a missing join, $e^{\mathrm i b/2}C(g(b))$ is positive
real whereas $e^{\mathrm i b/2}C(a)$ has argument
$(b-g(a))/2\in(0,\pi/6)$. Hence
$\Im(e^{\mathrm i b/2}W_j)>0$. Swapping $a,b$ conjugates
$W_j$, giving $\Im(e^{-\mathrm i a/2}W_j)<0$.
In particular $W_j\ne0$, and intersecting the two open
half-planes gives the principal argument
$$
                   -\theta_{j+1}/2<\psi_j=\arg W_j
                                       <\theta_j/2 .          \tag{4}
$$

## 2. The parity restriction

For each gap from $i$ to $j$ put
$$
                \Delta_{ij}=\sum_{l=i+1}^j\theta_l
                                        +\psi_i-\psi_j .
$$
This is strictly positive by (4): at worst less than half
each endpoint angle is lost, even when both endpoints refer
to the same angle. These adjusted sums total $\pi$.
By (2) the direction increment from $W_i E_i$ to $W_j E_j$
is $(j-i)\pi-\Delta_{ij}$ modulo $2\pi$.

The number of odd gaps is odd since the gaps sum to $h$.
If just one were odd, start the list of residual vectors
immediately after it. All increments within this linear list
can be lifted as $-\Delta_{ij}$, with total absolute value
strictly less than $\pi$, the omitted gap having positive
adjusted sum. Thus the directions all fit in an open semicircle.
Projection onto its bisector is strictly positive for each
nonzero vector, contradicting (3). This also rules out a
one-vector list.

## 3. Three missing joins

Let the missing indices in cyclic order be $i_1,i_2,i_3$,
and number blocks by **ending** join, with block $b$ running
from $i_{b-1}+1$ through $i_b$ (block labels modulo three).
The blocks are odd by §2, with end angles $a_b$ at both ends
of block $b$, and alternates $g(a_b)$. Their angle sums $S_b$
satisfy $S_b\ge a_b>0$ and $\sum S_b=\pi$. Abbreviate
$$
 U_b=E_{i_b},\quad W^{[b]}=W_{i_b}
     =C(a_b)+\overline{C(a_{b+1})}-1,\quad
 \phi_b=\psi_{i_b},\quad x_b=\Re C(a_b)-1/2 .
$$
Thus $\Re W^{[b]}=x_b+x_{b+1}$ and
$-a_{b+1}/2<\phi_b<a_b/2$.

By (2), $U_b/U_{b-1}=e^{\mathrm i(\pi-S_b)}$.
Relative to $-U_2$, the signed directions of $U_1,U_3$
are $S_2,-S_3$. Projecting (3) onto $-U_2$ gives
$$
 \Re W^{[2]}=|W^{[1]}|\cos(S_2+\phi_1)
                    +|W^{[3]}|\cos(S_3-\phi_3).
$$
Here
$$
 |\phi_1|<S_2+\phi_1<\pi,\qquad
 |\phi_3|<S_3-\phi_3<\pi .
$$
Indeed $\phi_1>-a_2/2\ge-S_2/2$ gives the first lower
bound, and $\phi_1<a_1/2\le S_1/2$ gives the upper one.
For the second use $\phi_3<a_3/2\le S_3/2$ and
$\phi_3>-a_1/2\ge-S_1/2$.
Strict decrease of cosine on $[0,\pi]$ now gives
$$
 x_2+x_3<(x_1+x_2)+(x_3+x_1).
$$
Thus $x_1>0$ and cyclically all $x_b>0$. Since
$$
        2\Re C(a)-1=
          \frac{\sin((a-g(a))/2)}{\sin((a+g(a))/2)},
$$
we obtain (1), including its singleton convention.

Finally equal missing lengths give equal values of
$F(a_b,a_{b+1})$. By symmetry and strict monotonicity the
three $a_b$ coincide, say at $a$. The three residual
coefficients are then the *same positive real number*,
so (3) becomes $U_1+U_2+U_3=0$. Three unit vectors summing
to zero make pairwise angles $2\pi/3$ (square
$|U_1+U_2|=1$ and cycle). As $\pi-S_b\in(0,\pi)$,
each $S_b=\pi/3$. Its value
$(r_b+1)a+r_b g(a)$ strictly increases with the number
$r_b$ of alternate entries, proving identical lengths and
words. $\square$

The [exact diagnostic](verify.py) checks the sign and indexing
conventions on rational unit-circle fixtures and the gap rule
on finite words. It is not used to justify the global argument.
