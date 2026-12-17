# No residual caps: complete concentration of three interacting exceptional labels

## 1. The result

Consider a free-wall rectangle \((0,W)\times(0,1)\) and minimize its internal interface length \(L\), counted once, over labeled finite-perimeter partitions modulo null sets. Prescribe \(r\ge3\) ordinary areas \(b_j\ge3\), and three exceptional areas all equal to \(v\), where
\[
                     .109\le v\le .151,\qquad W=\sum_j b_j+3v .
\]
No connectedness condition is imposed. In the regular representative of a minimizer [2673][R], join open exceptional chambers whenever they have a positive-length shared interface. This graph uses **chambers**, not labels. Its connected components are called contact components.

**Theorem.** In every minimizer **all the exceptional material belongs to a single contact component**, which reaches both long walls. In particular there is no residual exceptional cap anywhere else. The component either lies between two distinct ordinary collars or touches a free short end opposite an ordinary collar. All other blocks of the ordinary-cut decomposition of [3413][C] are empty of exceptions and have only the ordinary baseline interfaces.

This resolves the remaining cap alternative of [3421][S]. It does **not** prove that each exceptional label separately is connected, or determine the topology or optimal length of the spanning component.

The proof uses a highest-pressure label. A variation bounds its number of chambers. Removing that entire label in auxiliary two-exception comparisons bounds its interface length with **each** neighbor. Summing the turning equations gives a second bound that charges the positive neighboring pressures only once. A two-variable inequality then rules out the required area of the highest-pressure label.

## 2. Assume a residual cap

Suppose a minimizer has exceptional material outside its spanning component. By [3413][C] and [3421][S] there is a single residual cap of a label \(A\), with area \(v s^2\) for some \(0<s<1/\sqrt2\). In the isolated drawing of [3413, §§4–6][C] the exceptional labels \(A,B,N\) have areas
\[
                   a_A=v(1-s^2),\qquad a_B=a_N=v .
\]
There are \(n=2\) ordinary colors with pure collars on opposite sides, or \(n=1\) ordinary color with a pure collar opposite the free short end. Denote its internal length by \(\ell\). Set
\[
 K=\sqrt{4\pi/3-\sqrt3},\qquad P=K\sqrt v<.610,\qquad
 \theta=\min\bigl(P,\;v+(\pi/3+\sqrt3/2-1)/2\bigr).
\]
Equations (7)–(9) of [3413][C] and Theorem 1 of [3407][I] give
\[
      n\le\ell,\qquad \ell-(n-1)+Ps=L-(r-1)<3\theta\le3P.              \tag{1}
\]

The drawing locally minimizes
\[
                           \ell+K\sqrt{v-a_A}                          \tag{2}
\]
subject only to \(a_B=a_N=v\), with variations away from the artificial short sides. Indeed [3413, §§4–5][C] provides a spare cut and positive width slack: trim the isolated drawing to width \(<2.74\), use a different ordinary cut for the cap of offset \(<.25\), and restore the ordinary areas in pure strips of the required widths. Since each \(b_j\ge3\) and the cap has strictly positive area \(<v\), small changes in either direction are allowed. This construction gives (2) plus a fixed baseline, with equality at the original drawing by (1).

Consequently the ordinary pressures are zero, and the signed curvature of an edge with label \(i\) on its left and \(j\) on its right is \(p_i-p_j\), where
\[
     p_A=K/(2s\sqrt v),\qquad
     I=\int \tau_x^2\,d\mathcal H^1
        =p_A a_A+v(p_B+p_N)\le\ell-n^2/\ell.                          \tag{3}
\]
Here \(\tau\) denotes an interface unit tangent. This is the horizontal dilation test and the horizontal jump bound from [3413, §§4,6][C]. We make no sign assumption on \(p_B,p_N\).

### The other positive pressures

Choose \(H\) of highest pressure among the exceptional labels; ties may be broken arbitrarily. Then \(p_H\ge p_A>0\). Let
\[
       q=\sum_{j\in\{A,B,N\}\setminus\{H\}}\frac{\max(0,p_j)}{p_H}.
\]
If at most one summand is positive then \(q\le1\). If both are positive, the sum of their numerators is at most \(p_B+p_N\), because \(p_H\ge p_A\). Thus (3) gives
\[
                      q\le\max(1,2sI/P-1+s^2).
\]
For \(d=.610(3-s)-1\) we obtain the explicit bound
\[
          q\le\max\left(1,\frac{2s d(4+d)}{.610(2+d)}-1+s^2\right)
             \le Q(s):=
             \begin{cases}1&s\le .57,\\1.23&s>.57.\end{cases}           \tag{4}
\]
In fact (1) gives \(\ell-n\le u=P(3-s)-1\); hence \(I\le u(1+2/(2+u))\), since \(n\le2\). Dividing this last expression by \(P\) gives an increasing function of \(P\) here: its derivative times \(P^2\) is \((-t^2+6t+3)/(1+t)^2>0\) with \(t=P(3-s)\in[1,1.83]\). The last inequality in (4) is checked on closed intervals in §6.

## 3. Recoloring bounds with two surviving labels

Write \(X=a_H/v\). Define \(D,g\) by
\[
 \begin{array}{c|cc}
       & X & D\\ \hline
 H=A & 1-s^2 & 1-s\\
 H\ne A & 1 & 2-s-\sqrt{1-s^2}
 \end{array}
                 \qquad g=.131X .
\]
In both rows \(D>g>0\). Write \(L_{Hj}\) for the entire interface length between \(H\) and a color \(j\) in this drawing. Then
\[
         L_{Hj}/P\le
             \begin{cases}
                  D & j\text{ ordinary},\\
                  D-g & j\text{ exceptional},\ j\ne H.
              \end{cases}                                             \tag{5}
\]

To show this, **remove all of \(H\)** by painting it color \(j\). Only the isolated drawing is altered, not the residual cap used in (1). The exact saving is \(L_{Hj}\). This is an auxiliary lower-bound argument, not a competitor at the original volumes. After the removal, pad each existing collar with an arbitrarily large width of its color. If \(n=1\), append a further ordinary strip with a new color at the collar side, adding one interface of length one. Choose both resulting ordinary areas at least \(166\). The two ordinary labels now meet the large-area hypothesis of [3388][T]. The recolored excess over the ordinary baseline, \(\ell-(n-1)-L_{Hj}\), is therefore bounded below by the exact two-exception price \(T\) of the **resulting** surviving amounts. No original ordinary width or exceptional capacity is needed for this auxiliary problem.

At the two original surviving amounts the price is at least \(2\theta\) if \(H=A\), and at least \(\theta(1+\sqrt{1-s^2})\) otherwise, by [3407, (9)][I]. Combining either bound with (1) and \(\theta\le P\) gives \(L_{Hj}/P\le D\) for an ordinary recipient.

For an exceptional recipient we claim an **additional** lower price of at least \((5/8)vX\) as its amount increases by \(vX\). Throughout the increase, the smaller and larger amounts \(a\le b\) lie between \(.0545\) and \(.302\). Each coordinate derivative on every active branch in this window is at least \(5/8\):

* On the independent branch both are cap derivatives since \(.302<K^{-2}\).
* For the paired chart in [3388, §2, (2)][T] the smaller of the derivatives is \(\sin(\pi/6+\delta)/y\), with \(1/2\le y<1,\ z=1-y,\ 0\le\delta<\pi/6\). This suffices at once for \(y\le .8\). If \(y>.8\), the chart equations give
  \[
   .02725\le a/2=xz+z^2 M(\pi/6-\delta)+x^2 M(\delta)
                  \le .2x+.182(.2)^2+.182x^2 ,
  \]
  since \(M\) is increasing up to \(M(\pi/6)<.182\). Hence \(x>.075\). Now
  \[
                    \tan\delta=\frac{2y-1}{\sqrt3+2yz/x}
  \]
  exceeds \(.09\) if \(.8<y\le .9\) and \(.18\) if \(y>.9\), using \(2yz\le.32\) and \(.18\) respectively. The sine in the numerator of the derivative is therefore \(>.57\) and \(>.64\) respectively, by \((1+\sqrt3\tan\delta)/(2\sqrt{1+\tan^2\delta})\).

The continuing branches and local Lipschitz property in [3388, §2][T] allow integration across diagonal crossings and ties. Finally \((5/8)vX/P>.131X\), proving (5). The coarsening argument uses the price at enlarged exceptional amounts, not a fractional bound outside its range.

## 4. There are at most two chambers of \(H\)

Each such chamber has an incident edge of strictly positive curvature when traversed with the chamber on the left. Indeed, otherwise all its neighbors would have pressure \(p_H\). By (4) there is at most one such other color, so there could be no triple incident to the chamber (the three sectors have distinct labels). A straight interface without triples or corners runs perpendicularly between opposite walls. Only the two long walls are possible, since at least one short side is a pure collar, and its length would then be one, violating (5) since \(PD\le P<.610\). A closed straight edge is impossible. Every chamber has some interior interface, since the ordinary collar is nonempty.

If there were at least three \(H\)-chambers, vary only their chamber potentials, setting all other potentials to zero, as in [3421, §3][S]. Choose a nonzero vector of these potentials satisfying the two homogeneous equations \(\delta a_B=\delta a_N=0\). These are actual variations: constant normal speeds are potential differences, the triple velocities agree, and wall tips slide along the flat walls. Two interior bump corrections preserve \(a_B,a_N\) exactly with no change of first derivatives. For the rank assertion, after identifying ordinary labels as one background, the label adjacency graph is connected; interior bumps along a spanning tree span all exceptional area differentials, hence also the two required ones.

For clarity, the constrained second derivative in the sign convention of [3421, (3)–(5)][S] is
\[
 -\sum_e(p_i-p_j)^2(\phi_i-\phi_j)^2 |e|
 -\sum_{\text{triples incident to }H}
         \frac{2p_H-p_j-p_k}{\sqrt3}\,\phi_H^2
 -\frac{K(\delta a_A)^2}{4(v-a_A)^{3/2}} .                              \tag{6}
\]
Here potentials are chamber-specific and \(j,k\) denote the two other sectors in the triple sum. In the edge sum \(i,j\) are its two sectors. Indeed the fixed-pressure second variation is unchanged, while the cap compensation in (2) contributes only the last term; both other exceptional areas are fixed. No two \(H\)-sectors occur at one triple. All terms are nonpositive, and the first is strictly negative by the preceding paragraph. This contradicts (2), proving the chamber bound.

## 5. Turning and the common interface budget

For each chamber of \(H\), let \(x_i\) be its area divided by \(v\), and \(b_i'\) its relative perimeter divided by \(P\) (only interior interfaces). The boundary oriented with the chamber on the left has nonnegative curvature on every edge. It has turn \(\pi/3\) at a triple and \(\pi/2\) at a wall tip or occupied corner. The finite regular network gives simple, disjoint boundary cycles: at every boundary vertex there is just one chamber sector locally. No inner cycle can occur since its turn would be \(-2\pi\). Thus total turn is \(2\pi\). Write \(d_i\) for the number of triples and \(w_i\) for the total number of wall tips and occupied corners. We have
\[
   p_H P b_i'-\sum_{j\ne H} p_j L_{ij}
            =\frac{\pi}{3}\left(6-d_i-\frac32 w_i\right)>0,             \tag{7}
\]
where \(L_{ij}\) denotes the length from this chamber to color \(j\). Positivity uses §4.

Here are all needed upper and lower bounds. In each row \(h\sqrt{x_i}\le b_i'\), there are at most \(c\) distinct neighboring colors, and \(6-d_i-3w_i/2\le z\).
\[
\begin{array}{c|l|rrr}
 &\text{chamber type}&h&c&z\\\hline
 I0&\text{no wall, }d_i\le2&2.260&2&6\\
 I3&\text{no wall, }d_i\ge3&2.260&4&3\\
 W0&\text{one wall, }d_i=0&1.598&1&3\\
 W1&\text{one wall, }d_i=1&1.598&2&2\\
 W2&\text{one wall, }d_i\ge2&1.598&4&1\\
 C0&\text{corner, }d_i=0&1.130&1&1.5\\
 C1&\text{corner, }d_i=1&1.130&2&.5
\end{array}                                                            \tag{8}
\]
A chamber meeting the boundary has at least two tips because it cannot cover the whole rectangle boundary. From (7), \(w_i<4\); thus it has just one wall interval, possibly running through one corner (only if \(n=1\)). The interface then has \(d_i+1\) arcs. Without wall contact there are \(d_i\) arcs, or one circle when \(d_i=0\). There are at most \(n+2\) possible neighbors in all. These facts prove the two upper-bound columns. The lower perimeter bounds are ordinary isoperimetry in the plane after zero, one or two perpendicular reflections, respectively, with constants \(2\sqrt\pi/K,\sqrt{2\pi}/K,\sqrt\pi/K\) rounded down. Reflections make no seam because the traces match. All used numerical roundings follow using \(3.14159<\pi<3.14160,\ 1.73205<\sqrt3<1.73206\).

In particular, set \(k_i=\min(c_i,n+2)\), and put \(R=Q(s)(D-g)\). Then
\[
 \begin{aligned}
 b_i' &\le \min\{k_iD-\max(1,k_i-n)g,\quad .853 z_i s+R\},\\
 \sum_i b_i' &\le \min\{(n+2)D-2g,\quad .853 s\sum_i z_i+R\}.           \tag{9}
 \end{aligned}
\]
For the first bound in each minimum use (5). Each chamber touches some exceptional neighbor since it is a vertex of the connected exceptional graph with all three labels. The bound with \(k_i\) neighbors is nondecreasing in that count since \(D>g\). For the other bounds divide (7) by \(p_HP\) and use \(\pi/(3p_HP)\le 2\pi s/(3K^2)<.853s\). Discard negative-pressure terms; the ordinary terms vanish. For each positive exceptional neighbor \(j\), the length **summed over all chambers** is \(L_{Hj}\le P(D-g)\). Hence (4) pays for all these terms together by just \(R\), also in the second line.

## 6. The final inequality and exact certificate

There are at most two rows, and their areas must satisfy
\[
                    X=\sum_i x_i\le\sum_i (b_i'/h_i)^2 .                \tag{10}
\]
The right side allowed by (9) is strictly smaller than \(X\). We give the complete finite reduction and [integer checker](check.mjs).

Use closed panels \([a,b]=[j/1000,(j+1)/1000]\) for \(0\le j<708\), intersected with \(0<s<1/\sqrt2\). In each panel:

1. Bound (4) by substituting \(b\) for the positive factors \(s\) and for \(s^2\), and using \(d=.610(3-a)-1\) in the increasing function \(d(4+d)/(2+d)\). Check the result against \(Q=1\) when \(b\le .57\), or \(1.23\) otherwise. The two panels meeting at the switch cover it with the sharper value on the left.
2. Use the lower \(X_0=1-b^2\) if split (\(H=A\)), one otherwise, and the lower \(g_0=.131 X_0\). Bound \(D\) from above at \(a\), since \(2-s-\sqrt{1-s^2}\) is decreasing up to \(1/\sqrt2\). Round \(\sqrt{1-a^2}\) down to a multiple of \(10^{-10}\). Replace \(s\) by \(b\) in the positive turn terms. These substitutions enlarge every allowed perimeter set in (9).
3. Run all ordered pairs of eligible rows, with a further zero-perimeter, zero-turn padding row of positive \(h\) allowed for a missing chamber. Write \(u_1,u_2\) for the first-line bounds in (9) and \(T_0\) for the second-line bound. For this order take
   \[
        B_1=\min(u_1,T_0),\qquad B_2=\min(u_2,T_0-B_1).
   \]
   Both orders suffice: maximize a coordinatewise nondecreasing convex quadratic on the nonnegative box clipped by \(B_1+B_2\le T_0\). One may fill to the largest possible sum, and on that segment convexity puts the maximum at an endpoint. These are precisely the two filling orders.
4. Check \(X_0-(B_1/h_1)^2-(B_2/h_2)^2>0\) by integer cross multiplication. All decimal constants are rational. The scale is \(10^{12}\); the checker asserts exact division except for the explicit downward root rounding, bisection, and reporting of the final margin.

With Node, run `node check.mjs`. The minimum gaps, rounded **down** in units of \(10^{-12}\), are:
\[
 \begin{array}{c|lrr}
 n&H&\text{ordered panel checks}&\text{minimum gap units}\\\hline
 1&A&45312&151410433221\\
 1&\ne A&45312&178262977120\\
 2&A&25488&22647221854\\
 2&\ne A&25488&7537913128
 \end{array}
\]
This contradicts (10) throughout. The residual assumption is impossible, proving the theorem by [3413][C] and [3421][S].

The certificate concerns only the scalar inequalities; the variational and geometric reduction is analytic. The result is for the stated interval and sufficient ordinary widths. No assertion of a sharp threshold, external peer review, formal verification or priority is intended.

[S]: https://github.com/blakestone-x/math/blob/3cead6312f8ee55d3be7afb49b61f2c3c7802fef/Square-Partitions/rectangle-at-most-one-residual-cap-3421/theorem.md
[C]: https://github.com/blakestone-x/math/blob/7e490cacff0ed18ec43be2f817eb354527cc01df/Square-Partitions/rectangle-spanning-contact-core-3413/theorem.md
[I]: https://github.com/blakestone-x/math/blob/6fd94dcd40ece491489a6468cf389d6ff638b1c8/Square-Partitions/rectangle-three-way-interactions-3407/theorem.md
[T]: https://github.com/blakestone-x/math/blob/9f109d4ccca648c8322b1ff8096c75bed8c8e0df/Square-Partitions/rectangle-two-arbitrary-exceptional-areas-3388/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
