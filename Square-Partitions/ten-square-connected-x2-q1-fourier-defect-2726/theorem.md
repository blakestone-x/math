# Reflected isoperimetric deficit rules out two corner components and one interior chamber (2726)

In the unit square, prescribe ten labels of area \(a=1/10\). Minimize internal interface length \(L\) among all labeled BV partitions; count each internal interface once and no wall length. A chamber is a connected geometric component of the regular representative. Assume that every label is connected, so there are ten geometric chambers. In the terminology of [2700][top], \(x\) counts the corner interface components (equivalently the special chambers that contact two adjacent sides without owning their corner), and \(q\) counts the interior chambers.

**Theorem.** A global minimizer with connected labels has \(x\le2\). If \(x=2\), the two corner components lie at distinct corners and \(q=0\). The new exclusion is the borderline \(x=2,\ q=1\) case. No claim is made that all minimizers have connected labels, or that a specified remaining branch minimizes perimeter.

The argument uses the perimeter lost through the positive tangent turns at the triples. The analytic estimate below uses the classical Fourier approach to planar isoperimetry ([Hurwitz][hurwitz]); no priority claim is made for the estimate or method.

## 1. A planar deficit from tangent-angle jumps

Consider the counterclockwise arclength parametrization \(\gamma:[0,\ell]\to\mathbb C\) of a simple closed Jordan curve, smooth between finitely many corners. Assume the signed turn at each corner is a positive \(\alpha_j<\pi\), and the signed curvature satisfies \(\kappa\ge-K\) on the open smooth pieces for some \(K\ge0\). Write \(A\) for its enclosed area. Then
\[
                 1-\frac{4\pi A}{\ell^2}
                  \ \ge\ \frac{t}{2}-\frac{t^2}{8},
       \quad
       t=\frac{\sum_j(2\alpha_j-4\sin(\alpha_j/2))}
                   {K\ell+2\pi}.                                       \tag{1}
\]

Here is the proof, including the treatment of corners. The complex unit tangent \(T(s)\) has Fourier coefficients
\[
                 a_k=\ell^{-1}\int_0^\ell T(s)e^{-2\pi i k s/\ell}\,ds.
\]
Closure gives \(a_0=0\), and Parseval gives \(\sum_k|a_k|^2=1\). The complex position coefficient for \(k\ne0\) is \(\ell a_k/(2\pi i k)\), by integration by parts for the periodic Lipschitz function \(\gamma\). Green's formula \(A=\frac12\operatorname{Im}\int_0^\ell\bar\gamma T\,ds\) and the Fourier inner-product identity give
\[
                  \frac{4\pi A}{\ell^2}=\sum_{k\ne0}\frac{|a_k|^2}{k}
                       \ \le\ |a_1|^2+\frac{1-|a_1|^2}{2}.               \tag{2}
\]
The series is absolutely convergent, and the coefficient inequality also includes the negative modes.

Lift the tangent angle \(\phi(s)\) starting at a smooth point, with the actual signed turns at the corners. The turning theorem for positively oriented simple closed piecewise smooth curves gives \(\phi(\ell)-\phi(0)=2\pi\). Put \(e(s)=\phi(s)-2\pi s/\ell-c\), choosing \(c=\arg(a_1)\) if \(a_1\ne0\) and arbitrary otherwise. Then \(e(\ell)=e(0)\) and
\[
             \ell^{-1}\int_0^\ell (2-2\cos e(s))\,ds=2(1-|a_1|).
\]
For the primitive \(G(x)=2x-2\sin x\), a corner jump of size \(\alpha\) increases \(G(e)\) by at least \(2\alpha-4\sin(\alpha/2)\), using the sine subtraction formula and \(\sin(\alpha/2)>0\). On a smooth piece, \(e'\ge-K-2\pi/\ell\), while \(G'(e)=2-2\cos e\ge0\). Thus integrating on the smooth pieces and adding the finitely many jumps, with \(G(e(\ell))=G(e(0))\), gives \(2(1-|a_1|)\ge t\). In particular \(0\le t\le2\). Combining with (2) proves (1). The right side of (1) is increasing on \([0,2]\); this will allow rational lower bounds on \(t\).

## 2. Ordinary corner charges and the borderline row

By [2673][reg], [2681][holes] and [2700][top], the regular geometric chambers are Jordan, do not touch opposite walls, have at most one positive trace interval on each side, and have four distinct corner owners. Let \(p_0=\sqrt{\pi a},\ o_0=\sqrt{2\pi a},\ i_0=\sqrt{4\pi a}\). Reflection plus plane isoperimetry gives a relative perimeter floor \(p_0\) for each owner and \(o_0\) for each ordinary one-wall chamber. An interior chamber has floor \(i_0\). For the \(j\)-th special chamber at a given corner, counting outward starting at \(j=1\), the nested crosscut and area sum in [2700, Section 3][top] give at least
\[
                              p_0(\sqrt j+\sqrt{j+1}).
\]
Indeed the innermost filled corner area contains the corner owner of area \(a\), and all preceding special chambers also have full area \(a\) under the connected-label hypothesis. Their area does not need to be inferred from an approximation. The first special chamber adds \(p_0\) over the ordinary baseline \(o_0\); a second at that same corner adds \(p_0\sqrt3\) over that baseline. Additional specials at that corner have at least as large a debit. Relative chamber perimeters sum to \(2L<8.46\) by the exact rational construction of [2543][upper]. The baseline \(4p_0+6o_0\) plus \(3p_0\), or plus \(p_0+p_0\sqrt3\), already exceeds \(8.46\) (both exact checks below). Thus \(x\le2\), and two special chambers must be at distinct corners. The additional interior debit is \(i_0-o_0>0\) per interior chamber. In particular when \(x=2,\ q\ge2\), the resulting lower bound is also \(>8.46\).

It remains to exclude \(x=2,\ q=1\). There are four owners, two special chambers, three ordinary one-wall chambers and one interior chamber. The perimeter baseline is
\[
                  S_0=4p_0+3o_0+i_0+2(p_0+o_0)
                      >8.4473202707.
\]
Individually every chamber's perimeter is at most its own stated baseline plus \(8.46-S_0\), otherwise the other chambers' lower bounds would violate the total upper bound. The exact checker uses an upward slack bound \(<.01268\) computed from the outward-rounded values of the baseline. The exact Euler count \(m=N+x+2-q\) from [2700, (1)][top] now gives \(N=7\). Its equal-mass stationary pressure bound at \(N=7\) is **strictly less than \(10.07\)**. Therefore each circular or straight interface has \(|\kappa|<10.07\). We use \(K=10.07\) as a closed safe bound in (1).

## 3. Triple lower bounds and the reflections

A one-wall chamber has its unique Jordan wall interval between two tips on one open side. If it had no interior triple on its off-wall path, it would be a one-arc one-wall cap excluded in [2683][caps]. Thus each of the three ordinary one-wall chambers in the row has at least one triple. Of the four owning chambers, consider the two at corners without a special chamber. If one such owner had no triple, its off-wall path would be a single edge between the two adjacent walls. Its endpoints have graph degree one, so this edge would itself be a corner component, whose exterior chamber is special at that very corner by [2700, Section 1][top]. This is impossible. These two owners each have at least one triple, without a claim about how many triples the other two owners have.

The interior Jordan chamber has at least three interior triples. Without triples its boundary would be an isolated circle, excluded by [2681][holes]. With exactly one triple the boundary would consist of a single circular arc returning to that vertex, and its two outgoing tangents would be opposite rather than at \(120^\circ\). A straight edge cannot return to the same vertex and have positive length. With two triples it would be the interior Jordan lens excluded by [2683][caps]. There is no extra degree-two partition vertex counted in these cases. Every triple used here contributes a positive exterior turn \(\pi/3\) to the counterclockwise boundary of its chamber, which occupies one \(120^\circ\) sector.

For an ordinary one-wall chamber, its off-wall boundary is one simple proper path between the two tips, since it is Jordan and has only that wall run. Reflect in its wall; the two paths lie in opposite halfplanes, join only at their tips, and form a simple closed curve with area \(2a\) and perimeter \(2P\), where \(P\) was the relative chamber perimeter. At the joins perpendicularity makes the reflected curve \(C^1\) in arclength, so they create no extra corner turns. For either of the two owning chambers under consideration, reflect in both adjacent supporting lines. The one proper off-wall path from one tip to the other reflects into four paths in the four quadrants. Their corresponding adjacent endpoint joins give one simple closed curve, with area \(4a\) and perimeter \(4P\). The square corner is inside, not on that reflected boundary. The tip joins are again \(C^1\), and no other joins occur. In both constructions there are no additional contacts on the reflecting lines: the regular free-wall interfaces have only their stated perpendicular tip contacts and no corner contact, and the chamber's trace run is unique. Reorienting each reflected boundary counterclockwise makes the reflected triple turns positive as before, and keeps the curvature bound. An interior chamber requires no reflection.

Thus in (1) we can use reflected area \(fa\), reflected perimeter \(fP\), and at least \(fn\) positive jumps of size \(\pi/3\), with the following values:
\[
        (f,n)=(4,1)\quad\text{at either selected owner},\qquad
        (2,1)\quad\text{at any of the three ordinary wall chambers},\qquad
        (1,3)\quad\text{at the interior chamber}.
\]
If \(P_{\rm max}\) is the stated individual perimeter bound for that class, then
\[
        t\ \ge\ \frac{fn(2\pi/3-2)}{KfP_{\rm max}+2\pi}.
\]
Any lower enclosure \(t_0\) of this positive number yields the new relative perimeter floor
\[
                        P\ge
                    \sqrt{\frac{4\pi a}{f(1-t_0/2+t_0^2/8)}}.             \tag{3}
\]
This follows directly by rearranging (1) for the reflected area and perimeter; the factor of \(f\) in the denominator is not an additional perimeter debit.

## 4. Exact numerical contradiction

The reproducer uses rational endpoints \(3.141592653589<\pi<3.141592653590\), checked by Machin's formula with alternating arctangent terms. For each square root on scale \(10^{12}\), compute the integer floor and its next integer endpoint and check squares. Give each class the upper perimeter \(P_{\rm max}\) from its rounded-up baseline plus the rounded-up total slack. Round the positive jump numerator down, and the positive denominator up, in \(t_0\); apply (3) using the lower bound for \(\pi\) and a downward square-root endpoint. The resulting exact floors are
\[
\begin{array}{c|c|c}
\text{chamber class}&\text{number strengthened}&\text{new lower relative perimeter}\\ \hline
\text{owning corner without a special chamber}&2&.562303398814\\
\text{ordinary one-wall}&3&.794329739406\\
\text{interior}&1&1.125491106652
\end{array}
\]
Use the unchanged lower bounds for the other two owners and the two special chambers. Their sum with the six new floors is strictly greater than \(8.46041452\), contrary to \(2L<8.46\). This proves the stated borderline exclusion.

Replay with `python3 -IB verify.py` and compare `replay.txt`. The checker verifies the scalar strict inequalities only; the Jordan, turning and reflection arguments are analytic. This proof leaves the \(x=2,\ q=0\) branch for separate analysis and does not infer label connectivity or global optimality.

[hurwitz]: https://www.numdam.org/articles/10.24033/asens.514/
[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[top]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[caps]: https://github.com/blakestone-x/math/blob/18addc857476e8b2c40e340d1244f04a681bb61e/Square-Partitions/rectangle-lens-cap-sliding-2683/theorem.md
