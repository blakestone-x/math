# One shared probe per triangle changes the power law

## 1. Result

Keep the [component model](four.md), one channel per terminal, two fixed leads at temperatures 2 and 1, and the same heat $Q_*$, either exactly or as a positive cap. Write $\Delta=P_m-P$ for the loss from the matched ceiling. An internal component is a connected component on probes only, ignoring their connections to the leads.

**Proposed theorem with an interval calculation.** With at most $N$ probes,
$$
\begin{array}{c|c}
 \text{Allowed components} & \inf\Delta\\ \hline
 \text{pairs or singletons, either or both leads per probe}
          &\asymp N^{-1/2}\\
 \text{up to three probes, at most one lead per probe}
          &\asymp N^{-1/2}\\
 \text{triangles, one probe per triangle meeting both leads}
          &\asymp N^{-2}.
\end{array}
$$
The lower bounds include compactly supported invariant probability measures under instantaneous inventory dynamics. The last line uses steady, separately balanced probes. It needs only $O(N)$ consecutive energy bands of constant complete swaps and reflection. One vertex in each triangle meets both leads on disjoint intervals. One other vertex meets only the hot lead and the third meets only the cold lead. No claim is made about stability, controlled probe temperatures or the size of the remote internal energies.

The first two lines and the last lower bound are in [the averaged argument](active.md) and [the resource proof](four.md). The new issue is attaining the last line. The four-contact grouping there used one probe per signed contact share. We fit four shares into three probes by assigning two shares precisely the same limiting logit. Their energies can differ. We give an allocation matching all the contact weights simultaneously.

## 2. Signed bins and the two shared ranges

Use the matched voltage $v_m$, $x=E-v_m$, $F(z)=1/(1+e^z)$, lead logits $a_H=(x+v_m)/2$, $a_C=x$. Recall the two increasing optimal profiles $Z_l(x)$ outside the direct interval and the [cone geometry](../2026-12-19-disconnected/cone.md). **Reverse the cold sign** throughout the allocation. The hot current is $F(a_H)-F(z)$ and the reversed cold current is $F(z)-F(a_C)$. On each lead call its positive current on the **first** ray class $P$. Combine the negative current on that ray and the positive current on the **last** ray as class $S$. Only nonzero currents are counted.

### Contact approximation

Start with the [constant approximation](../2026-12-19-resource-rates/resources.md), Section 4, with large mesh parameter $k$ and strict reserve $\rho=k^{-2}$. Use the following extra mesh convention on the shared ranges
$$
         I_P=[-.5,2],\qquad I_S=[-5,-1.2]
$$
of the logit coordinate $z$. Their inverse images lie strictly inside the first contact ray for both leads, in the indicated classes, and the two inverse profiles have a uniform positive separation there. The [interval test](certify_triangles.py) below verifies these assertions directly.

On each shared range take a common mesh in $z$, splitting at the ten equal pieces specified in Section 4 below. Subdivide each piece into $k$ equal parts. On each lead use the inverse images under $Z_l$ as the physical bins and assign both corresponding bins the **same constant logit**, their common midpoint in $z$. Elsewhere keep the earlier mesh with these boundaries added. The four correcting controls of the constant approximation may all be taken outside the shared ranges, for example on compact subintervals of the last ray. The proof of independence there applies on any such open interval. The mesh has $O(k)$ bins since the shared ranges are compact and $Z_l'$ is bounded away from zero. Logit errors converge uniformly to zero on the retained sets, with the weighted first and second error bounds of that approximation. The control correction preserves both properties and leaves the shared bins unchanged.

Split each bin at its actual current zero if necessary. Every resulting label has one nonzero current sign almost everywhere. Use the positive first-ray sign for class $P$ and the rest for $S$. At shared bins no such split occurs for large $k$. Each label $i$ has data
$$
    (q_i,\ z_i q_i,\ x_i q_i)
$$
where $q_i\ne0$ is its signed current, $z_i$ its constant logit and $x_i$ its current-weighted mean energy in the relative coordinate. Thus $x_i$ lies strictly inside its interval. The three coordinates are ordered as particle, logit, energy. For each class $r=P,S$ let
$$
   (\Delta q_r,\Delta m_r,\Delta y_r)
$$
be the sums of these columns, **hot minus reversed cold**. The initial correction gives
$$
   \sum_r(\Delta q_r,\Delta m_r,\Delta y_r)=(0,-\rho,0),
           \qquad Q=Q_*,\qquad P_m-P=O(k^{-2}).               \tag{1}
$$
Here $P$ as a scalar still denotes power.

### Desired groups

A group has two shared labels from a single common mesh bin in class $r$, and one private label from each lead in the other class $s$. Shared labels must both be at the same logit $z$. Assign a private hot label the **accounting logit** $t_i=z_i+\delta\operatorname{sgn} q_i$ with $\delta>0$ to be chosen. All other accounting logits equal the actual constant logits. A single label may have both shared and private portions across groups. The adjustment applies only to its private hot portions.

For a fixed choice of the four labels there exists a unique positive ratio of shares balancing all three coordinates at the accounting logits for sufficiently large $k$ and small $\delta$. We spell out why the [four-bin rule](../2026-12-19-disconnected/cone.md), Lemma 5, still applies. On each lead the two selected points consist of a first-ray positive and a second point either first-ray negative or last-ray positive. They are separated by a fixed distance in energy since one lies in a shared compact range away from the current zeros. Near the current zeros, actual signs can disagree with optimal ones only at distance $o(1)$ from the corresponding zero. For the geometric comparison alone, replace any such point by the point at the zero. Otherwise use the exact curve value at its abscissa. These changes, including the logit accounting adjustment, cost $o(1)$ uniformly as $k\to\infty$, $\delta\to0$. The secant evaluations on $[2.86,15.2]$ change by $o(1)$ since one point stays bounded, the separation stays positive, and slopes stay bounded.

The exact comparison secants have hot value strictly above cold at $2.86$ and strictly below at $15.2$, with uniform margins by Lemmas 1, 3 and 5 there. At an endpoint equal to a current zero the same inequalities follow by continuity, using the strict numerical margins in Lemma 3. Hence the two actual accounting secants intersect uniquely inside this gap. Their affine interpolation weights at the crossing have the prescribed strict signs on both leads. This gives balanced signed shares on choosing the same net current on the two leads. The three equations have rank three because the shared labels have distinct energies with equal logit, while each private logit differs from the shared one. In particular specifying consistent private amounts fixes the shared ones uniquely.

Restoring the physical constants in any such balanced group gives a **strictly positive entropy reserve** equal to $\delta$ times the absolute hot private current in that group. We must still realize all labels exactly as sums of such groups.

## 3. A coupled allocation

Choose positive probabilities $p_r(z)$ on the shared mesh bins in each class, independently of the allocation. Write $a_r=\sum_z z p_r(z)$ for the mean and $x_H(z),x_C(z)$ for the two label energies. Only the shared bins are indexed by $z$ here. Choose constants
$$
 L_P=.14,\qquad L_S=L_P+\Delta y_P .
$$
Let $D_P,K_P,K_S,\delta$ be unknowns and set $D_S=D_P-\Delta q_P$. For each shared bin of class $r$ propose the shared amounts
$$
 \begin{split}
 A_C(z)&=p_r(z)\,
         \frac{L_r+D_r x_H(z)+(z-a_r)K_r}{x_C(z)-x_H(z)},\\
 A_H(z)&=A_C(z)+p_r(z)D_r .
 \end{split}                                                    \tag{2}
$$
These are signed, in particular negative in class $S$. They must be strict fractions of the label currents on both leads. Subtract them to obtain the remaining private amounts $b_i$ on all labels, with $b_i=q_i$ on labels not eligible for sharing.

For $l=H,C$ denote the private sums in class $r$ by
$$
 (Q_{lr},M_{lr},Y_{lr})=\sum_{i\ {\rm private\ portion\ on}\ l,r}
               b_i(1,t_i,x_i),\qquad
 B_r=\sum_{i\ {\rm on}\ H,r}|b_i| .
$$
Here $Q_{lr}$ is a signed particle amount. Summing (2) gives hot minus cold shared sums $(D_r,a_rD_r,-L_r)$. Seek a solution of
$$
 \begin{split}
 \delta&=\rho/(B_P+B_S),\\
 D_P&=(\Delta m_P-a_S\Delta q_P+\delta B_P)/(a_P-a_S),\\
 K_r&=\frac{-D_r Y_{Cs}-L_r Q_{Cs}}{M_{Cs}-a_r Q_{Cs}}
        \qquad(\{r,s\}=\{P,S\}).
 \end{split}                                                    \tag{3}
$$

Assume such a solution with admissible fractions. By (1)–(3), for opposite classes $r,s$ we have
$$
 (Q_{Hs}-Q_{Cs}, M_{Hs}-M_{Cs}, Y_{Hs}-Y_{Cs})
                =(-D_r,-a_rD_r,L_r).
$$
For example the private logit difference in $P$ is $\Delta m_P-a_P D_P+\delta B_P=-a_S D_S$. The first equation of (3) ensures the complementary logit equation. In particular
$$
 \gamma_r=M_{Cs}-a_r Q_{Cs}=M_{Hs}-a_r Q_{Hs}>0.
$$
Indeed each opposite private amount has the sign of its accounting logit minus any shared logit of class $r$, with a uniform gap between the logits. This follows from the two shared ranges and the locations of the current zeros and the last rays.

### Matching all shares

For each shared bin in $r$ and each pair of opposite-class private labels $i$ on the hot lead and $j$ on the cold, allot private signed amounts
$$
      \frac{p_r(z)b_i b_j}{\gamma_r}
                    (t_j-z,\ t_i-z)                              \tag{4}
$$
in that order. Both signs are correct. The logit moment after subtracting $z$ times particle moment agrees on the two sides, so the two amounts are in the ratio of the private terms of the positive dependence of Section 2. Complete the group by the unique signed amounts at the shared bin. All four amounts have the required signs.

Every private amount is exhausted by (4), since $\sum_{z,j} p_r(z)b_j(t_j-z)=\gamma_r$ on the cold side, and the corresponding identity holds on the hot side. To check the shared amounts, sum over all $i,j$ at fixed $z$. Dividing by $p_r(z)$, the private totals on the hot and cold sides equal their full private sums in $s$ multiplied respectively by
$$
       \lambda_H=1+(a_r-z)Q_{Cs}/\gamma_r,\qquad
       \lambda_C=1+(a_r-z)Q_{Hs}/\gamma_r .
$$
This applies to particle and energy separately. The private particle difference after dividing by $p_r(z)$ is $-D_r$. The energy difference is
$$
 L_r+(z-a_r)\frac{Q_{Hs}Y_{Cs}-Q_{Cs}Y_{Hs}}{\gamma_r}
                    =L_r+(z-a_r)K_r .
$$
Their negatives determine precisely the two shared amounts in (2), since $x_C(z)>x_H(z)$. This proves exact exhaustion, including both roles of every shared label.

## 4. Solving the allocation equations

On $I_P,I_S$ define probability **densities** $p_r$ proportional to continuous piecewise linear functions, with the following heights from left to right on the eleven equally spaced knots.
$$
 \begin{array}{c|rrrrrrrrrrr}
 P&15&26&36&43&47&47&45&41&35&29&22\\
 S&25&33&45&60&78&100&122&141&151&139&94
 \end{array}
$$
On the mesh take each probability to be the integral over its bin. The means, shared sums and total signed columns have well-defined limits. In those limits the columns are the optimal profile integrals, $x_l(z)$ is the inverse profile, and (2) defines signed densities. Indeed the logit and bin widths converge uniformly to zero in error and length respectively, and the weighted integrated targets converge by the mesh argument. The only possible changes of sign classification in the limit are at the isolated current zeros. On the shared ranges, division of each label amount by its logit bin length converges uniformly to
$$
 J_l(z)=\sigma_l\big(F(a_l(x_l(z)))-F(z)\big)x_l'(z),\qquad
            \sigma_H=1,\quad\sigma_C=-1 ,
$$
bounded away from zero there in absolute value. The label energies converge uniformly to $x_l(z)$. Consequently all quantities just described converge uniformly over bounded allocation parameters.

In the limit set
$$
 \delta=0,\qquad D_P=D_*=
   \frac{\Delta m_P-a_S\Delta q_P}{a_P-a_S},
 \qquad K_P\in[.032,.041],\qquad K_S\in[.021,.031] .
$$
The [interval calculation](certify_triangles.py) proves uniformly on this rectangle
$$
 \begin{aligned}
 .28&<A_l(z)/J_l(z)<.8,\\
 .0339&<\frac{-D_P Y_{CS}-L_P Q_{CS}}{M_{CS}-a_P Q_{CS}}<.0392,\\
 .0251&<\frac{-D_S Y_{CP}-L_S Q_{CP}}{M_{CP}-a_S Q_{CP}}<.0270 .
 \end{aligned}                                                   \tag{5}
$$
Both denominators are positive. Here $A_l$ in the first inequality is the density in (2).

Take a small closed interval about $D_*$ and $0\le\delta\le\delta_0$ for sufficiently small fixed $\delta_0$. By continuity, the fractions stay strictly between zero and one with uniform slack and the last two right sides in (3) stay strictly inside the $K$ intervals, also for all sufficiently fine meshes. The absolute hot private amounts stay bounded above and bounded away from zero in sum. Thus the first right side of (3) sends this box into $(0,\delta_0)$ for large $k$. After choosing the interval of $D_P$ one can make $\delta_0$ small enough to ensure that its right side lies in the chosen interval by uniform convergence. All four right sides are continuous. Brouwer's theorem gives the desired solution of (3). In particular $\delta=O(k^{-2})$ so all geometric signs of Section 2 apply.

### Certificate details

Run with Python 3 and assertions, using the [matched saddle](../2026-12-19-support/matched_saddle.md) fixed-point arithmetic.

~~~sh
PYTHONPATH=../2026-12-19-support python3 -B certify_triangles.py
~~~

The [transcript](certify_triangles.txt) prints rounded endpoints. The comparison tests use directed integer bounds. Here are the details needed to audit (5).

* The voltage and prices have radius $2\cdot10^{-7}$ around the central values in that certificate. The two direct endpoints are bracketed by score signs in $[2.84705,2.84708]$ and $[16.08,16.10]$ using its single-band property. To obtain the price displacement $\ell=Z-a$ at lead coordinate $a$, enclose its monotone residual as in [the inverse temperature certificate](../2026-12-19-pair/pair.md). It increases in $\ell$ and is nondecreasing in $a$ at fixed affine price. All floating proposals are verified by strict interval signs.
* Only three total moment columns are needed, hot and reversed cold in $P$, reversed cold in $S$. The first two integrate from the respective current zeros to the first direct endpoint. The last uses the negative and upper tails outside these limits and the direct interval. For $|x|\ge32$ both $|Z_C|\le |x|$ and $|j_C|\le e^{.276-.6645|x|}$ by the price bounds. The absolute error over both tails is at most $2\int_{32}^\infty x e^{.276-.6645x}dx<2\cdot10^{-7}$ for each coordinate.
* For each integration cell of length $b$ enclose the midpoint value and the first derivative over the cell. Add to the midpoint integral a radius $b^2/8$ times the derivative enclosure width, by integrating the deviation from a constant derivative on the two half cells. With price slope $r$ in the lead's own coordinate,
$$
        \frac{dZ}{da}=\frac{1+r+g(a)/g(Z)}
                       {1+(1-F(a))e^\ell+F(a)e^{-\ell}},
              \qquad g=F(1-F).
$$
* For shared bins work directly in $z$. The equation is $Z(a)=z$, strictly increasing in $a$. The code certifies the inverse by checking the displacement residual at opposite endpoint proposals. For fixed $z$, that residual with $\ell=z-a$ is $z-(1+r)a-\text{offset}+(F(a)-F(z))/g(z)$, strictly decreasing in $a$. Use the derivative formula above to enclose the inverse derivative and $J_l$. The means $a_P,a_S$ integrate the linear functions exactly. Each knot interval is divided into 200 cells. Interval rectangles give both the pointwise fraction tests and enclosures of the paired cold masses and moments used in (3). No inversion of a numerical linear program enters the certificate.

## 5. Realization by isolated triangles

Although the product allocation (4) may use many groups, each group defines a nonnegative vector of absolute particle amounts on the original labels. Their sum is the vector of absolute original demands. By conic elimination keep at most as many groups as labels, allowing each retained group a positive scaling. Indeed a linear dependence gives a coefficient adjustment along which some group first reaches zero. The total vector stays fixed, and the strict reserve, signs and three-column balance within each retained group survive scaling. Only the exhaustion of each label matters now. The intermediate totals of shared and private amounts need not be preserved separately.

Use the [two-piece allocation](four.md) to partition each physical label interval among its shares, keeping exactly proportional particle and energy moments. In each retained group use **one** physical probe for the two shared portions, initially at their common constant logit, and one probe each for the two private portions. The shared portions are disjoint by the uniform gap in inverse energies and the shrinking bin lengths. Opposite leads can exchange with different probes simultaneously. For these three probes the sums of particle and energy moments vanish and (after undoing the accounting adjustments) the reserve $-\sum z_i q_i$ is strictly positive, now with actual incoming particle amounts on the three probes, including the signs of both leads.

The two total moments can be continued exactly with small positive logit slopes $\theta c_i$, $1<c_i<2$. As in Section 4 of the four-probe construction, the derivatives with respect to any two intercepts are independent if the two Lebesgue centroids of their assigned sets differ. Compare the shared probe with the private **hot** probe when sharing in $P$. The shared pieces lie between $-3.5$ and $2.85$, while the private hot pieces are below $-3.7$ or above $16$ for sufficiently large mesh parameter. When sharing in $S$ compare with the private **cold** probe. The shared pieces are below $-1.1$ while the private cold pieces are above $-.9$. These inequalities follow from the current zero bounds, strict slope bounds and the shared ranges, or directly from the verified inverse profiles. Use the implicit function theorem with these two intercepts. Hold each physical interval fixed in this continuation. The strict reserve at zero slope need not have a uniform lower bound in the mesh.

### Internal closure even at zero net shared particle current

For fixed mesh and group repeat the circulation in Section 4 of [the four-probe proof](four.md) on three vertices, splitting the strict reserve into three positive summands. No nonzero particle assumption is required to choose distinct $c_i$, and the oriented scaled target moments at zero are $(J_i,\omega)$ with $J_i>1$. The occupation difference $D_i(s,0)$ is strictly positive at $s_i=\omega/J_i$. The scaled energy here is $s=\theta x$. A shared probe could have zero net particle current, causing equal adjacent target centers. We therefore give each edge two small windows.

Choose two fixed scaled points $s_i^-<s_i<s_i^+$ close enough that both occupation differences are strictly positive. Make all six points distinct and positive, possible by strict inequalities. At zero slope the desired vector is a strictly positive combination of the two independent columns
$$
           D_i(s_i^\pm,0)(1,s_i^\pm).
$$
For positive $\theta$ put physical swap intervals of full widths $w^\pm$ centered at $s_i^\pm/\theta$. Their scaled moments are the sum of the two integrals
$$
       \int_{-w^\pm/2}^{w^\pm/2}
       (1,s_i^\pm+\theta t)D_i(s_i^\pm+\theta t,\theta)\,dt .
$$
These expressions are smooth at zero. Their width derivatives there are the two displayed columns. The implicit function theorem therefore continues positive widths solving both target equations exactly. The centers separate and escape the exterior bands. The three edges meet all balances with two swap intervals each. Use independent groups simultaneously and take $\theta$ sufficiently small for the fixed finite mesh.

Finally make the same tiny direct-heat correction as in the four-probe construction. This preserves exact balance, gives the exact reference heat and maintains $O(k^{-2})$ power loss. The total probe and band counts are $O(k)$, so choose $k$ a small constant times $N$. This proves the claim.

This is an AI-assisted mathematical derivation for independent review.
