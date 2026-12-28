# Bounded heights at the pin-sum threshold with unknown local scales

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Local scales](local-scales.md) · [Common scale](length-fields.md) · [Checks](check_local_heights.py) · [Output](local-heights-results.txt)

## 1. Statement

Let $P$ consist of $n\ge3$ distinct planar sites. For each $x\in P$ write $D_x$ for the number of positive distances from $x$ into $P$. Put
$$
          \rho=n^{-2}\sum_x D_x,\qquad B=\{x:D_x\le n/10\}.
$$
Assume $\rho$ is sufficiently small. Choose arbitrary positive real scales $\lambda_x$, one for each pin. On a set of $\delta n^2$ ordered pairs of distinct sites we are given the values
$$
                  d_{xy}=\lambda_x|x-y|^2.
$$
The scale values themselves need not be supplied. Fix any two distinct $p,q\in B$.

**Claim.** For a sufficiently large absolute $C$, suppose
$$
                              \delta\ge C\rho .                            \tag{1}
$$
If all the supplied values are algebraic of absolute multiplicative height at most $H\ge2$, then every
$$
                 L_{ab}=\frac{|a-b|^2}{|p-q|^2},\qquad a,b\in B,
$$
is algebraic of height $H^{O(1)}$ with absolute exponent. The same holds for the complex sites $(a-p)/(q-p)$ in $B$. Where $x,y\in B$ and $d_{xy}$ was supplied, it follows also for $\lambda_x|p-q|^2=d_{xy}/L_{xy}$.

This proves the **height** assertion of [Local scales](local-scales.md) at the same threshold as [Length fields §7](length-fields.md) for a common scale. For instance, taking $\lambda_x=|x-z_x|^{-2}$ uses ratios at a pin with any chosen reference $z_x\ne x$. For random references independent of the target given the pin, one can fix a reference maximizing the successful count at each pin. The conclusion concerns individual heights. It gives no common denominator bound of that order.

Each $L_{ab}$ uses at most 9120 supplied values, a bounded number of field operations and boundedly many square roots. The choices of equations, labels and signs can use the actual configuration. The small tables alone can leave ambiguous outputs. Agreement on the full data is treated separately in [Scale agreement §6](scale-agreement.md). The degree estimate in [Local scales (1)](local-scales.md) uses a different argument in [Scale agreement](scale-agreement.md).

The proof starts with three anchors and their common targets. Five targets on one circle give the scales up to an inversion ambiguity. Five on a line allow direct interpolation. When neither occurs, other pins can read their own linear forms on the three observed coordinates. We fit a quadratic form to those **pins**, using different sets of targets for different pins.

## 2. Finding the anchor triples

The observations form a bipartite graph with pins on the first side and targets on the second. Drop all sites outside $B$ on both sides. Since $|P\setminus B|\le10\rho n$, at least $\delta n^2/2$ edges remain by (1). Prune vertices on either side with current degree below $\Delta=\delta n/8$. This costs at most $2n\Delta$ edges. The surviving graph has at least $\delta n^2/4$ edges and minimum degree at least $\Delta$.

Here are two size estimates used throughout.

* Each nonzero real polynomial of degree at most four vanishes on at most $16\rho n+1$ of the sites. Indeed at least $n/2$ pins have $D_x\le2\rho n$. Choose one avoiding the centers of any positive circle components of the polynomial. There are at most two such centers, and we can assume $n$ large by taking $\rho$ small. Each positive circle about this pin has at most eight intersections with the zero set by Bézout, since a positive circle is irreducible over $\mathbb C$. Add one for the center. For a line the simpler bound $2\rho n+1$ follows from a pin with $D_x\le\rho n$.
* We have $\rho\gg n^{-1/5}$ by [Consecutive chords §2](arcs.md), as explained in [Length fields §5](length-fields.md). In particular $\delta^4 n$ can be made larger than any required absolute constant under (1).

For a surviving target $y$ let $h_y$ denote its current degree. Count ordered triples of its incident anchors, allowing repetitions for the count. The total over targets satisfies
$$
                   \sum_y h_y^3\ge\Delta^2\sum_y h_y\gg\delta^3n^4.
$$
Call a triple good if it is noncollinear and has at least $100/\delta$ common targets in the surviving graph. Occurrences of triples with too few common targets cost at most $100n^3/\delta$. At each $y$, repetitions or collinear triples cost $O(h_y^2(\rho n+1))$, by fixing the first two anchors and using the line bound when they differ. Thus, increasing $C$ in (1), some target has at least $99$ percent of its ordered anchor triples good.

In §§3–4 we show that **any good triple** $a_1,a_2,a_3$ gives, from at most 80 supplied values, the quantities
$$
        \lambda_{a_j}/\lambda_{a_i},\qquad
                     \lambda_{a_i}|a_i-a_j|^2\qquad(i\ne j).              \tag{2}
$$
Only boundedly many field operations and square roots are needed. Write $Y$ for the common targets and abbreviate $\lambda_{a_i}$ by $\lambda_i$ and $d_{a_i y}$ by $d_i(y)$.

## 3. Five targets on a line or circle

### A line

Parameterize the line by signed arclength $v$. On it the three observations have the form
$$
                  d_i(v)=\lambda_i\big((v-u_i)^2+h_i^2\big)
$$
with $u_i$ the projected coordinate and $h_i$ the transverse coordinate of the anchor. Some two projections $u_i,u_j$ differ, since the anchors are noncollinear. Thus $1,d_i,d_j$ span the polynomials of degree at most two in $v$. The five target images $(d_i,d_j)$ lie on a nonsingular parabola, an invertible affine image of $(v,v^2)$. Its equation is recoverable up to scalar by linear elimination. Indeed quadratic polynomials in these two coordinates restrict to the full space of degree at most four in $v$, so evaluation at the five distinct parameters has rank five. The homogeneous degree-two part of this equation is a nonzero multiple of
$$
                      (d_j-(\lambda_j/\lambda_i)d_i)^2 ,
$$
as seen by expressing $v$ as an affine function of $d_i,d_j$. This gives the scale ratio by dividing coefficients. Expressing the third observation as a linear combination of $1,d_i,d_j$ and comparing quadratic coefficients in $v$ gives its scale relative to $i$ as well.

Convert all observations to units of $a_i$ using these ratios. The difference of the two converted functions at the selected indices is a nonconstant affine function of $v$. Thus we know affine parameters with the first two targets at 0 and 1. The leading coefficient of the converted $i$th squared distance in this parameter gives $L$, the squared separation of those targets in these units. If $D_{j1},D_{j2}$ are the converted observations from any anchor $a_j$ to those targets, then in coordinates with the targets at $(0,0),(1,0)$ the anchor has coordinates
$$
           U_j=(D_{j1}-D_{j2}+L)/(2L),\qquad
           V_j=\pm\sqrt{D_{j1}/L-U_j^2}.
$$
Use the actual signs. This recovers every mutual length in squared form as $L((U_j-U_l)^2+(V_j-V_l)^2)$ in the chosen units, giving (2).

### A circle

Let the circle have center $o$ and radius $R>0$. For the proof write
$$
          z=(y-o)/R,\qquad p_i=(a_i-o)/R,\qquad \mu_i=\lambda_i R^2 .
$$
The three observations on this circle are affine in $z$ since $|z|=1$,
$$
             d_i(y)=\mu_i(1+|p_i|^2)-2\mu_i p_i\cdot z.                  \tag{3}
$$
The $p_i$ span the plane by noncollinearity. Choose two of the observations so their pair of values $t$ is an invertible affine image $t=m+Uz$ of $z$.

The five known $t$-values determine a nonsingular ellipse. Indeed two independent conics through these five distinct points would contradict Bézout since the actual ellipse is irreducible. Fit its coefficients by linear equations. Find its center $m$ by setting the gradient equal to zero, then normalize the equation to
$$
                       (t-m)^{\mathsf T}G(t-m)=1 .
$$
Here $G=U^{-\mathsf T}U^{-1}$, so $G^{-1}=UU^{\mathsf T}$. Write each observation as $c_i+l_i^{\mathsf T}(t-m)$ by affine interpolation. Equation (3) gives
$$
              c_i=\mu_i(1+|p_i|^2),\qquad
              l_i^{\mathsf T}G^{-1}l_j=4\mu_i\mu_j\,p_i\cdot p_j.
$$
Thus each $\mu_i$ is a root of
$$
                 X^2-c_i X+\tfrac14 l_i^{\mathsf T}G^{-1}l_i=0 .        \tag{4}
$$
The other root is $\mu_i|p_i|^2$. Choose the actual positive root, including when the other root is zero or the roots coincide. The dot products now give (2) by $\lambda_j/\lambda_i=\mu_j/\mu_i$ and $\lambda_i|a_i-a_j|^2=\mu_i|p_i-p_j|^2$. This case also costs only fifteen observations.

## 4. Interpolation on extra pins

Assume no five sites of $Y$ lie on a common line or a common circle. At least $\Delta/2$ pins have observations to at least five sites of $Y$. Indeed at least $\Delta|Y|$ edges end there, and those pins with fewer than five can account for at most $4n\le\Delta |Y|/2$. Each remaining pin contributes at most $|Y|$ edges.

For a site $y=(s,t)$ put
$$
          w_y=(1,s,t,s^2+t^2)^{\mathsf T},\qquad
          w_\infty=(0,0,0,1)^{\mathsf T}.
$$
Use the symmetric matrix $J$ given by $w^{\mathsf T}Jw=w_1^2+w_2^2-w_0w_3$, with indices starting at zero. Then
$$
        w_y^{\mathsf T}Jw_z=-|y-z|^2/2,\qquad
        w_\infty^{\mathsf T}Jw_y=-1/2 .
$$
For $y\in Y$ the observed vector $v_y=(1,d_1(y),d_2(y),d_3(y))^{\mathsf T}$ equals $Aw_y$, with
$$
           A^{\mathsf T}e_0=-2Jw_\infty,\qquad
           A^{\mathsf T}e_i=-2\lambda_i Jw_{a_i}\quad(1\le i\le3).
$$
The four vectors $w_\infty,w_{a_1},w_{a_2},w_{a_3}$ are independent by noncollinearity. Hence $A$ is invertible.

For each pin $x$ with five or more observations into $Y$ (including the three anchors), there is a unique vector $r_x$ such that
$$
                       d_{xy}=r_x^{\mathsf T}v_y
$$
on its observed targets there. In fact $r_x=-2\lambda_x A^{-\mathsf T}Jw_x$. To find $r_x$, any five such $w_y$ span four dimensions. A nonzero linear equation on $w_y$ would put the five targets on a line or a circle, by completing the square. Thus four suitably chosen $v_y$ suffice to determine $r_x$.

Consider the symmetric matrix
$$
                         K=AJ^{-1}A^{\mathsf T}.
$$
It has zero diagonal and $r_x^{\mathsf T}K r_x=0$ for every such pin. We claim that up to overall scalar it is the only symmetric zero-diagonal matrix satisfying these conditions. Indeed, for any candidate matrix $K'$ the polynomial
$$
                w_x^{\mathsf T}J A^{-1}K' A^{-\mathsf T}J w_x
$$
of degree at most four vanishes on these pins. Their number is at least $\delta n/16>16\rho n+1$ for $C$ large, so the polynomial is identically zero by §2. The only quadratic forms vanishing identically on $w_x=(1,s,t,s^2+t^2)^{\mathsf T}$ are multiples of $J$. This follows by comparing the degree-four and degree-three terms, then the lower degrees. Therefore $K'$ is proportional to $K$.

There are six off-diagonal variables. Five independent linear equations from the extra pins suffice to find $K$ up to scalar. Each equation uses four targets with observations from that pin and the three original anchors, so at most $5\cdot4\cdot4=80$ supplied values are needed. Before rescaling,
$$
        K_{0i}=-2\lambda_i,\qquad
        K_{ij}=-2\lambda_i\lambda_j |a_i-a_j|^2\quad(1\le i\ne j\le3).
$$
In particular $K_{0j}/K_{0i}=\lambda_j/\lambda_i$ and $K_{ij}/K_{0j}=\lambda_i|a_i-a_j|^2$. This gives (2) with no square roots in this case.

## 5. Aligning the local units

Return to the target from §2 with at least $99$ percent good triples in its neighborhood of size $h\ge\Delta$. On this neighborhood join two distinct anchors whenever they belong to a good triple there. Each good triple supplies one ordered pair by taking its first two members. Since there are at most $h$ choices for the last member, at least $0.99h^2$ ordered pairs are joined.

At least half the neighborhood has degree at least $0.9h$. Choose three such anchors $x_1,x_2,x_3$ mutually joined and noncollinear. Indeed after choosing the first two the union of their missing neighbors has size at most $0.2h$, and the line through them costs at most $2\rho n+1$, so a third can be chosen among the high-degree sites. At least $0.7h>8\rho n+2$ anchors are common neighbors of these three.

Take units of $x_1$. All three mutual squared lengths in these units follow from (2) for the three edges, converting with the scale ratios along the edges from $x_1$. Likewise for each common neighbor we can read its squared lengths to the three anchors in the same units from its three edges. To see explicitly how this suffices, take $x_1$ as origin and the two displacement vectors to $x_2,x_3$ as basis. The Gram matrix $G$ in these units is known by polarization, and is positive definite. The coordinate column $c_y$ of each common neighbor is determined by
$$
       2(G c_y)_{i-1}=G_{i-1,i-1}
                +\lambda_{x_1}(|y-x_1|^2-|y-x_i|^2),\qquad i=2,3 .
$$

Every pin $x\in B$ with $D_x\le4\rho n$ sees three such neighbors on a common positive circle, after omitting the pin itself if needed. Their labels can be chosen using the actual equalities. If the neighbors are $y,z,w$, solve
$$
           2(c_y-c_z)^{\mathsf T}G c_x
                   =c_y^{\mathsf T}G c_y-c_z^{\mathsf T}G c_z
$$
and the analogous equation with $w$ in place of $z$. The three distinct sites are noncollinear on their circle, so this determines $c_x$. At least $3n/4$ pins have this distance bound and they lie in $B$ for small $\rho$. Repeating once on those pins gives the coordinates of every site of $B$ because $D_x\le n/10$ there.

Now compute the ratio of the two quadratic forms on $c_a-c_b$ and $c_p-c_q$ to obtain $L_{ab}$. The denominator is positive. Each scaled squared length in the ratio uses at most $3+2\cdot3^2\cdot3=57$ joined pairs, allowing two rounds of circumcenters for both endpoints. Thus $2\cdot57\cdot80=9120$ supplied values suffice. All systems in the construction have bounded size. The usual inequalities
$$
    \mathrm H(uv)\le\mathrm H(u)\mathrm H(v),\qquad
    \mathrm H(u+v)\le 2\mathrm H(u)\mathrm H(v),\qquad
    \mathrm H(1/u)=\mathrm H(u)\ (u\ne0),\qquad
    \mathrm H(\sqrt u)=\mathrm H(u)^{1/2}
$$
for absolute heights now give $H^{O(1)}$, with no dependence on the degree of a joint field. See [Length fields §7](length-fields.md) for the product formula argument. In normalized complex coordinates the real part of $(a-p)/(q-p)$ is $(L_{pa}+1-L_{qa})/2$ and the squared imaginary part is $L_{pa}$ minus the square of that real part. This finishes the proof.

## 6. Checks and limitations

Run [the exact diagnostic](check_local_heights.py) with Python 3.10 or later and compare the [recorded output](local-heights-results.txt). It tests the three local constructions with unequal scales, including zero and repeated alternative roots in (4), selection of different targets for the extra pins, and a recovery through two circumcenter steps. These finite calculations do not establish the asymptotic threshold or supply a useful numerical value for $C$.

The argument leaves open how to avoid the square-root choices in the degenerate target cases. In particular the circle equations allow inversion of individual anchors. A further question is whether comparisons using overlapping triples can resolve these choices by rational operations. The unrestricted sharp pin bound in [Erdős 604](https://www.erdosproblems.com/604) remains open.
