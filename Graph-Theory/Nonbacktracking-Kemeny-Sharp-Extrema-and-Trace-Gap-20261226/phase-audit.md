# Independent review of the interpolation

26 December 2026. I checked the resistance and rigidity argument for the
entire parameter interval and replayed the rational bounds in
`check_phase.py`. The minimum slack among the finite budget checks in
that file is $1/900$. The equality motifs must be handled separately,
since taking tangents need not preserve their exact costs.

## Parameter and walk

If an incoming edge is forgotten with probability $s$, then
$q_i=(1-s)/(d_i-1)$ in the arc equation. Thus
$\alpha_i=(1-s)/(d_i-s)$ and $1-2\alpha_i=t_{d_i}(x)$ with
$x=s/(2-s)$ and
$$
t_d(x)=\frac{t_d(0)+x}{1+x t_d(0)},\qquad t_d(0)=1-2/d.
$$
For $d\ge2$ this is increasing and concave in $x$. Its tangent at zero
has slope $1-t_d(0)^2$. In addition $t_{d+h}(x)-t_d(x)$ is the
corresponding difference at zero multiplied by
$(1-x^2)/[(1+x t_{d+h}(0))(1+x t_d(0))]\le1$.

The local term of the projected trace becomes
$\sum_i\alpha_i(1-\pi_i)$. Switching just the target to full forgetting
multiplies the unweighted inflow variance in the target comparison by
$d_t\alpha_t\le1$. For the arc-trace correction, all edge resistances
dominate their values at zero. On a connected noncycle, a divergence-free
current on a degree-two run propagates to a positive-resistance edge of
the zero-parameter network. This retains the universal bound on the
circulation diagonal throughout $[0,1]$. The noncycle hypothesis matters
for uniformity. A pure cycle at $x>0$ admits a constant circulation with
diagonal $1/(nx)$, which diverges for fixed $n$ as $x$ decreases to zero.
At $s=1$ the variance multiplier vanishes, so a converse deduced from
strictly positive variance multipliers should remain restricted to $s<1$.

## Sharp budgets and transitions

Let $a=t_3(x), b=t_4(x)$ and $c=\max\{x,T,Q\}$. In a triangle with
one additional bridge end at each terminal the two paths have resistances
$a,a+x$, giving direct share $(a+x)/(2a+x)\in[1/2,2/3]$. In $K_4$
the three paths have resistances $b,a+b,a+b$, giving direct share
$(a+b)/(a+3b)\le1/2$, and each indirect share $b/(a+3b)$. The two
middle vertices have equal voltage. Hence the two respective efficiencies
are
$$
T=\frac{a+a(a+x)/(2a+x)}3,\qquad
Q=\frac{b+b(a+b)/(a+3b)}4 .
$$
Both are concave since taking the infimum over fixed flows preserves
concavity. Both optimal splits have sum of squared incident currents
inside the block at most $5/9$ at every vertex. For the missing middle
edge of $K_4$ use the same flow with $x$ in place of $a$ in the two
indirect path resistances. The upper bound improves strictly for $x<1$.
At $x=1$, $Q=3/8<1$, still giving a strict gap.

Clearing positive denominators, the signs of $T-Q$ and $x-T$ are the
signs of
$$
66x^6+747x^5+2467x^4+2953x^3+1171x^2+96x-12,
\qquad 3x^4+30x^3+40x^2-6x-3.
$$
There is one positive root of each by Descartes' rule. The first belongs
to $(0,1/15)$, the second to $(1/15,1/3)$. Thus the maximizing order is
$K_4$, triangle, degree-two bridge chain, with adjacent ties at the roots.

A piecewise linear minorant of $c$ joins
$(0,2/11),(1/15,1/5),(1/3,37/115),(1,1)$.
The first segment is covered by concavity of $Q$, the second by that
of $T$. Indeed $Q(1/15)=18037/90024$, $T(1/15)=1353/6739$, both
above $1/5$, and $T(1/3)=37/115$. The last segment lies below $x$.
Every affine upper estimate below is therefore checked by evaluating
only those four endpoints against this minorant.

## Other two-terminal blocks

Write $M$ for the number of internal vertices on the two arms of the
shortest terminal cycle, $u$ for the number outside it, $e$ for the
total outside neighbor count at the two terminals, and $H$ for energy
including the two terminal bridge ends. The cross-edge and neighbor
span counts use only simplicity and a shortest cycle, so remain valid.
For $M\ge3$ the half-flow bound at zero and the tangent slopes give
$$
H\le .42+.15M-.02\mathbf1_{M=3}+.155u+.05\min(u,2)
   +(M/4+4/3)x .
$$
The terminal slope is at most $2(3/4)(1-1/9)=4/3$. The internal slope
is at most $M/4$. Compare with $c(M+u+2)$ at $M=3,4$, $u=0,2$
and check positive residual increments beyond these points. This gives
a positive margin proportional to order, including when either parameter
tends to infinity.

For $M=1,2$ with $e\le u$, the zero-parameter half-flow cost is bounded
by
$$
\tfrac34[t_{3+\lfloor u/2\rfloor}(0)+t_{3+\lceil u/2\rceil}(0)]
+\tfrac M4t_{1+M+u}(0)
$$
by concavity in degree. Use the same slope as above and test $u=0,1,2$
for $M=2$ and $u=2$ for $M=1$. Subsequent increments are nonincreasing.
For $M=1,u=1$, splitting $2/3$ directly and $1/3$ through the middle
gives $H\le(8a+7b)/9$, verified by its tangent. The case $M=1,u=0$
is exactly the triangle.

For $e>u$ there is another common neighbor. If $M=2$ this forces two
length-two arms on the cycle, since otherwise the direct edge gives a
triangle. The thirds split gives $H\le5t_{3+u}(x)/3$, slope at most
$5/4$ for $u\ge1$. If $M=1,u\ge2$, the $5/11,3/11,3/11$ split gives
$H\le(164t_{3+u}(x)+18t_{2+u}(x))/121$, slope below $117/100$.
In each case the first value and first increment suffice. The case
$M=1,u=1$ was treated with $K_4$ above.

## Contacts, attachments and rigidity

The savings for touching nontrivial blocks are minimized by setting both
terminal square sums to $5/9$, then using the smallest two internal
degrees by concavity in degree. This yields $(14a-5b)/9$. Since
$b/a\le3/2$, the saving is at least $13a/18$, strictly above
$T\le5a/9$ and $Q\le3b/8\le9a/16$. Also
$$
14a-5b-9x=(1-x^2)\left(\frac{14}{3+x}-\frac5{2+x}\right)\ge0.
$$
Equality against the degree-two budget is possible at $x=1$. There
all nontrivial blocks are already charged a strict deficit per vertex.

For $h$ hanging vertices the degree-increase bound still gives at most
$h/6$ for path degree at least three. At internal degree two one can use
$5h/[18(2+h)]$ by the $5/9$ square-sum bound. A meeting of two bridges,
including a fictitious endpoint bridge, with $h\ge1$ has average cost at
most $t_{2+h}(x)/(1+h)\le a/2$. This follows first at zero by
$(h-1)(h-2)\ge0$, then for all $x$ because $t_d(x)/t_d(0)$ decreases
with $d\ge3$. Here $a/2<c$, since $T-a/2=ax/[6(2a+x)]$ is positive
for $x>0$, while $Q(0)>a(0)/2$. A bare bridge junction has cost $x$.

For each fixed parameter the losing motifs have strict deficit per vertex,
and the other block estimates above have positive linear margins. Hence
only $O_x(1+cn-R)$ vertices need be excluded after deleting blocks incident
to contacts, decorations or endpoints. A good degree-two vertex is a
bridge junction with both incident bridges on the terminal path. In the
core replacement graph a marked triangle cannot contain such a vertex,
and each triangle can meet only a bounded number of the ordered chain
bridges. Discarding the affected neighboring motifs therefore costs
$O(k)$ vertices for $k$ centers. Outside bridges still separate the dense
cores after lifting. The quantitative cluster estimates apply unchanged
because $c\ge2/11$. A near-tie does not give a uniform-in-parameter
bound on the number of losing motifs as the phase boundary is approached.
