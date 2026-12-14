# A two-smallest-area bound for strip onset in prescribed-area rectangles (3037)

## Abstract

For any \(k\ge3\) and prescribed positive area fractions, the sum of the two smallest fractions gives a lower bound on the aspect at which full-height strips minimize. An explicit additional term is quadratic in the relative difference of those fractions. The argument places one or two bowed interfaces around the two small chambers, varies a horizontal seam to meet the exact areas, and uses a corner disk for small ratios. The asymmetric bowed drawings are comparison partitions, not stationary candidates.

## 1. Problem and result

In \((0,W)\times(0,1)\), \(W\ge1\), give the \(k\) labels prescribed areas \(W\alpha_i\), where each fraction is positive and \(\sum_i\alpha_i=1\). Allow all labeled finite-perimeter partitions, including disconnected labels, up to null sets. Count internal interfaces once and omit the rectangle walls. Let \(J(W)\) be the minimum and let \(W_*\) be the first aspect at which \(J(W)=k-1\), the cost of the full-height strips. By [2940], \(W_*>1\) exists, the minimum is strictly smaller before it, and every minimizer strictly beyond it consists of full-height strips, one per label in some order. Nonstrip minimizers coexist with strips at onset. We make no further classification of the minimizers.

Let \(p\le q\) be the smallest two fractions with multiplicity. Put
\[
 \rho=\frac{p}{p+q},\qquad \sigma=\frac{q-p}{q+p}=1-2\rho,\qquad
 d=\min\{k-2,2\},\qquad g=\frac{\pi}{6}+\frac{\sqrt3}{4}.
\]
Define the constants
\[
 T_0=1+d(1-g),\qquad C=\frac{5\sqrt3}{12}-\frac{\pi}{6},\qquad
 \Gamma_d=\frac{d}{4\sqrt3}\left(\frac{T_0}{T_0+dC}\right)^2 .
\]

**Theorem.** With height normalized to one,
\[
 \boxed{\displaystyle W_*\ge
       \max\left\{\frac{1}{\pi p},
        \frac{T_0+\Gamma_d\sigma^2}{p+q}\right\}.}                 \tag{1}
\]
If \(p<q\), the inequality against the **second** entry is strict. We do not assert strictness against the first. Here \(\Gamma_1>1/10,\ \Gamma_2>3/20\). For \(1/4\le\rho\le1/2\) a sharper scalar comparison is given in (5) below; \(\Gamma_d\) is the exact quadratic coefficient of that comparison near \(\sigma=0\), not a claim of sharpness for the true onset.

If the rectangle has height \(H\) and width \(B\ge H\), use \(W=B/H\): areas in the proof are physical areas divided by \(H^2\), and lengths are physical lengths divided by \(H\). In particular \(p,q\) are fractions, not physical areas.

The earlier bound [2940, Theorem (1)][2940] was \(W_*>1/(p+q)\). At equal fractions our second entry is \(k(2-g)/2\) for \(k=3\), agreeing with [2940, Theorem (2)][2940], and \(k(3/2-g)\) for \(k\ge4\), agreeing with [2972]. The contribution here is a prescribed-fraction comparison, with a strict and quantitative improvement over the symmetric formula when the two smallest fractions differ. No historical priority claim is made.

## 2. Corner comparison

Set \(W_c=1/(\pi p)\). If \(W_c\le1\) the bound is automatic. Otherwise place the two small labels together at one end in a block of width \(W_c(p+q)\ge2/\pi\). Give the first a quarter disk at the outer corner of radius \(2/\pi<1\); its area is \(1/\pi=W_c p\) and its circular boundary costs one. The remaining part of the block has area \(W_c q\). Place the other \(k-2\) labels in full-height strips beside this block. The added \(k-2\) vertical interfaces include the block boundary; the cost is \(k-1\). The construction is valid also if the circular tip meets the block boundary at a wall point: that point has zero perimeter measure. A nonstrip partition of cost \(k-1\) gives \(W_*\ge W_c\), since strictly beyond onset it would be a nonstrip minimizer, impossible by [2940].

If \(\rho<1/4\), this suffices for both conclusions of (1), since
\[
       W_c(p+q)=\frac1{\pi\rho}>\frac4\pi>T_0+\Gamma_d .
\]
The last strict comparison for both \(d\) is among the rational checks below.

## 3. Tuning a bowed comparison block

Henceforth \(1/4\le\rho\le1/2\). For \(0\le t<1\) define
\[
 \begin{aligned}
 I(t)&=\int_0^t\sqrt{1-z^2}\,dz
       =\tfrac12(\arcsin t+t\sqrt{1-t^2}),\\
 M(t)&=I(t)-t\sqrt{1-t^2}
       =\tfrac12(\arcsin t-t\sqrt{1-t^2}).
 \end{aligned}
\]
Thus \(I+M=\arcsin\), \(M'(t)=t^2/\sqrt{1-t^2}\), and \(M\) is increasing and strictly convex. For \(1/4\le v\le1/2\) set
\[
 \begin{aligned}
 G(v)&=I(v)+I(1-v), &N(v)&=M(v)+M(1-v),\\
 D(v)&=1+d\{1-\arcsin v-\arcsin(1-v)\},&
 T(v)&=D(v)+dN(v)=1+d\{1-G(v)\},\\
 m(v)&=vD(v)+d M(v). &&
 \end{aligned}                                                     \tag{2}
\]
Here \(D(v)\) will be the length of the horizontal seam and \(T(v)\) the combined area of the two middle labels. The function \(D\) is positive and nondecreasing: the sum of the two inverse sines decreases on this interval, and at \(1/4\) it is less than \(1/\sqrt{15}+\pi/3<3/2\), by integrating the derivative of the inverse sine up to \(1/4\) and using \(3/4<\sin(\pi/3)\). Also \(G\) is strictly increasing up to \(1/2\), with \(G(1/2)=g<1\), so \(T\) decreases and \(T\ge T_0>1\).

The ratio \(m(v)/T(v)\) increases strictly and continuously because its numerator increases strictly and its denominator decreases. At \(v=1/2\) it is \(1/2\). At \(v=1/4\) it is less than \(1/4\), since \(M(3/4)>3M(1/4)\) by strict convexity and \(M(0)=0\). There is consequently a unique solution
\[
             v\in[1/4,1/2],\qquad \frac{m(v)}{T(v)}=\rho.         \tag{3}
\]

Work at \(W_b=T(v)/(p+q)>1\). Choose \(d\) distinct other labels as flanks. Each has area \(a_i=W_b\alpha_i\ge W_b q\ge T(v)/2>1/2\). Form a block of width \(T(v)+\sum_{\rm flanks} a_i\) at one end of the rectangle, with ordinary strips for the remaining \(k-d-2\) labels beside it. For \(k=3\), \(d=1\) and the block is the entire rectangle: the two middle labels meet the left wall and there is just one flank, on the right. Their seam thus runs from a free wall to a single bowed interface. For \(k\ge4\), \(d=2\) and there is a flank on each side of the block, with the seam joining the two bowed interfaces.

The inward width of each flank, measured from its own vertical block boundary at height \(y\), is
\[
 a_i+N(v)-f_v(y),\qquad
 f_v(y)=
 \begin{cases}
   \sqrt{1-y^2}-\sqrt{1-v^2}, &0\le y\le v,\\
   \sqrt{1-(1-y)^2}-\sqrt{1-(1-v)^2}, &v\le y\le1 .
 \end{cases}                                                       \tag{4}
\]
Indeed \(0\le f_v\le1-\sqrt7/4<1/2\), \(f_v(v)=0\), and its integrals on the two subintervals are \(M(v),M(1-v)\). The flank widths are positive with the required integrals. The remaining horizontal width between them, or between the wall and the sole flank, is \(D(v)+d f_v(y)>0\). Split this middle region horizontally at \(y=v\). Its lower area is \(m(v)=W_b p\) and its upper area is \(T(v)-m(v)=W_b q\). The quantities in (4) are horizontal widths, so there is no graph-arclength factor in these area calculations.

Each flank interface consists of two radius-one circular arcs of total length \(\arcsin v+\arcsin(1-v)\), obtained by integrating \(1/\sqrt{1-z^2}\) over the corresponding heights. The seam costs \(D(v)\), so the internal cost of the block is exactly \(1+d\). Each remaining strip adds one interface, for total \(k-1\). This nonstrip comparison proves
\[
                      W_*\ge W_b=\frac{T(v)}{p+q}.                \tag{5}
\]
For \(p<q\), \(v<1/2\). At a right-flank seam endpoint, one outgoing tangent is \((-1,0)\) along the seam and another is \((v,-\sqrt{1-v^2})\) along the lower arc. Their dot product is \(-v\ne-1/2\). This genuine interior junction of three different labels does not have the required \(120^\circ\) angles of [2673]. In particular no change on null sets can repair its three distinct positive-angle sectors. Therefore the competitor cannot minimize, so \(J(W_b)<k-1\) and **(5) is strict**. At \(p=q\) this obstruction disappears, which is not itself an optimality argument.

## 4. Explicit imbalance correction

At fixed \(T=T(v)\) define the lower mass function
\[
             B_T(z)=z[T-dN(z)]+d M(z),\qquad v\le z\le1/2.
\]
Only the argument varies here, not \(T\). Then \(B_T(1/2)=T/2,\ B_T(v)=\rho T\), and
\[
 B_T'(z)=T+d[-N(z)+(1-z)M'(z)+zM'(1-z)] .
\]
Convexity gives \(N(z)\ge 2M(1/2)=\pi/6-\sqrt3/4\). Put \(a=z,\ b=1-z,\ t=ab\) temporarily. The remaining two terms equal
\[
   \sqrt{t}\left[a\sqrt{\frac{a}{1+a}}+
                        b\sqrt{\frac{b}{1+b}}\right].
\]
By weighted Cauchy their square is at most
\[
   t\left(\frac{a^2}{1+a}+\frac{b^2}{1+b}\right)
      =\frac{t(1-t)}{2+t}\le\frac1{12}.
\]
The last function increases for \(0\le t\le1/4\) as its derivative has numerator \(2-4t-t^2>0\). Hence \(B_T'(z)\le T+dC\), with equality at \(1/2\). Writing \(\delta=1/2-v\), we have
\[
       \frac{\sigma T}{2}\le (T+dC)\delta,\qquad
       \delta\ge\frac{\sigma}{2}\frac{T_0}{T_0+dC} ,
\]
since \(C>0\). Moreover
\[
     -G''(z)=\frac z{\sqrt{1-z^2}}
            +\frac{1-z}{\sqrt{1-(1-z)^2}}\ \ge\ \frac2{\sqrt3}
\]
by convexity of \(x/\sqrt{1-x^2}\) on \([0,1)\). Integrate twice from the symmetric point, where \(G'=0\), to get \(g-G(v)\ge\delta^2/\sqrt3\). Thus
\[
          T(v)-T_0=d(g-G(v))\ge\Gamma_d\sigma^2,
\]
which with §§2–3 proves (1).

Finally, as \(\sigma\downarrow0\), the unique \(v\) tends to \(1/2\). The mean value theorem on \(B_T\), with \(T=T(v)\to T_0\), gives \(\sigma T/(2\delta)\to T_0+dC\) by continuity of the displayed derivative in both variables. Taylor's formula gives \((g-G(v))/\delta^2\to1/\sqrt3\). Hence
\[
          \lim_{\sigma\downarrow0}
          \frac{T(v)-T_0}{\sigma^2}=\Gamma_d.
\]
This is an expansion of the explicit **tie-width comparison** \(W_b(p+q)\), not of \(W_*(p+q)\).

## Reproduction and references

The included standard-library Python checker uses rational bounds for \(\pi,\sqrt3,\sqrt{15}\) to verify the stated numerical comparisons. Run `python3 -IB verify.py | diff -u replay.txt -`. It is not a replacement for the geometric construction, the fixed-mass differentiation or the cited minimizer theory. See [sources.tsv](sources.tsv) for primary source sizes and SHA-256 digests.

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2940]: https://github.com/blakestone-x/math/blob/d076a9ea92d367d9c4101561c5ba7a5e1ee56ede/Square-Partitions/rectangle-metric-concavity-strip-transition-2940/theorem.md
[2972]: https://github.com/blakestone-x/math/blob/95eb0a50c86d70161e5b070769928e0e0a550bf0/Square-Partitions/four-block-strip-onset-junction-gate-2972/theorem.md
