# Hue multiplicities on four isolated anchors

Use the eight-mono-hue, full binary affine-span, split all-root residue-\(\mathbb F_{64}\) setting of the [zero-intercept pair-isolate theorem](erdos132-f64-eight-hue-zero-intercept-pair-isolates.md). Thus \(G\) is the union graph of the diameter hue \(d\) and a shorter hue \(s\), with affine indicator of intercept zero. Assume \(G\) has four isolates. The binary direction space \(W\) of the seventeen sites has dimension nine by the [four-isolate dimension theorem](erdos132-f64-eight-hue-pair-four-isolates-dimension-nine.md), and their directions span its three-dimensional traced polar radical \(R\). All unordered pair steps of the 17 occupied sites are distinct by the pinned [eight-hue Sidon theorem](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md).

**Theorem.** The four isolates use at least three and at most five hues on their six edges. The following are the only multiplicity partitions **not ruled out by this argument**:
\[
 (4,1,1),\quad(3,2,1),\quad(3,1,1,1),\quad
 (2,2,2),\quad(2,2,1,1),\quad(2,1,1,1,1).
\]
These are necessary possibilities, not realizations of a counterexample. The \((2,2,2)\) case forces all thirteen outside sites into distinct quotient classes of \(W/R\), and a \(5+6\) split of the two coordinate projection dimensions of \(W\).

The upper bound of five uses only the previous [rainbow exclusion](erdos132-f64-eight-hue-four-isolates-rainbow-exclusion.md). Everything else here is analytic; no nonrainbow palette or extension search is used.

## Two hues are impossible

A monochromatic four-cycle would contradict binary Sidon. Indeed, for opposite digit sites \(0,z\), the common neighbors of hue \(a\) lie on the affine \(E\)-line \(\beta(p,z)=q(z)\), where \(\beta\) is the untraced polar form of \(q(x,y)=xy\). The restriction of \(q\) to that line has quadratic leading coefficient \(q(z)\ne0\) by all-root. Any solution of \(q(p)=a\) is paired with \(p+z\), so two common neighbors would have binary sum \(z\), giving a forbidden binary parallelogram. Thus each hue appears at most four times on the six edges, and the only possible two-hue partitions are \((4,2)\) and \((3,3)\).

**Multiplicity \(4+2\).** The four-edge color class without a four-cycle is a triangle plus a leaf. Label the digit anchors \(0,u,v,w\), with triangle \(0,u,v\) and leaf edge \(0w\), all of hue \(a\); the other two edges have hue \(b\ne a\). Then \(\beta(u,v)=a\) and \(\beta(w,u)=\beta(w,v)=b\). The vectors \(u,v\) are an \(E\)-basis, so \(w=(b/a)(u+v)\). Hence \(q(w)=b^2/a\), which cannot equal \(a\) unless \(b=a\).

**Multiplicity \(3+3\).** If one class is a triangle, the other is the complementary star. Put triangle vertices at \(0,u,v\), in hue \(a\), and let \(w\) be the fourth vertex. Its three edges to the triangle have the same hue \(b\), so \(\beta(w,u)=\beta(w,v)=a=\beta(u,v)\). This gives \(w=u+v\), contradicting Sidon. The other possibility is two complementary three-edge paths. Follow one path and write its successive digit steps \(u,v,w\), all of hue \(a\). The complementary steps \(u+v,v+w,u+v+w\) all have hue \(b\ne a\). Thus
\[
            \beta(u,v)=\beta(v,w)=b,\qquad \beta(u,w)=a+b.
\]
It follows that \(u+w=t v\) for some \(t\in E\), and \(tb=a+b,\ t^2a=a+b\). Thus \(r=b/a\) satisfies \(r^2+r+1=0\). Normalize the two coordinates of \(u\) to \((1,1)\), so \(v\) has product 1 and coordinate sum \(r\). Its first coordinate \(x\) solves \(x^2+rx+1=0\), or \((x/r)^2+x/r=1/r^2=r\). But the absolute binary trace of \(r\) is one, because \(r\in\mathbb F_4\setminus\mathbb F_2\) and \(E/\mathbb F_4\) has odd degree three. The trace of any \(t^2+t\) is zero. This is impossible.

These exclusions give the six displayed partitions.

## The unused radical step and the \((2,2,2)\) geometry

Translate an isolate to zero and write the other three isolate digits as \(u,v,w\). By Sidon these are binary-independent (otherwise the four sites sum to zero), so \(R=\langle u,v,w\rangle_{\mathbb F_2}\). Put \(\tau=u+v+w\). The six isolate pair steps exhaust exactly \(R\setminus\{0,\tau\}\), all distinct. Summing the seven product values of a binary quadratic on a 3-space gives zero: in a binary basis each monomial of degree at most two occurs an even number of times over the eight arguments. Therefore
\[
                          q(\tau)=\sum_{\text{six isolate edges}}\text{hue}.
\]
These six hues lie in the affinely independent nonselected subpalette (the unique homogeneous kernel relation of all eight hues contains the two selected hues). The parity support of any sum of six hues is even, so that sum is zero only if every hue occurs an even number of times. Given the partitions just proved, \(q(\tau)=0\) holds precisely in the \((2,2,2)\) case.

In that case any repeated occupied quotient class in \(W/R\) would give a nonzero difference in \(R\). The six root differences are already used by the isolate pairs and cannot be reused under global Sidon; the remaining difference \(\tau\) has zero hue and cannot occur under all-root. Thus all thirteen nonisolates occupy distinct nonzero quotient classes.

More specifically, the three opposite pairs of edge steps differ by \(\tau\). If \(q(\tau)=0\), it lies on a coordinate axis, say \((0,t)\) with \(t\ne0\). For any of the six root steps \(z=(x,y)\), the opposite pair differs in hue by \(\beta(z,\tau)=t x\ne0\). Hence **every repeated hue pair is adjacent**, not opposite. Each color class in \((2,2,2)\) is a two-edge angle, with a different center because a vertex has only three incident edges. At the fourth vertex the three incident hues are all distinct. Relabeling this fourth vertex as origin and cycling the three others, one may write
\[
                   q(u)=q(u+v)=a,\quad
                   q(v)=q(v+w)=b,\quad
                   q(w)=q(w+u)=c .
\]
The orientation indeed cycles: at each of \(u,v,w\), the color of its edge to the origin must be repeated on one of the remaining triangle edges, and each triangle edge is so used exactly once. Then \(\beta(u,v)=b,\ \beta(v,w)=c,\ \beta(w,u)=a\). Expressing \(w=(c/b)u+(a/b)v\) and using \(q(w)=c\), the hue ratios \(r=b/a,\ t=c/a\) satisfy
\[
                         t^2+(r^2+r)t+r=0 .
\]
In particular if these three hues themselves sum to zero, \(t=1+r\) and \(r^3+r^2+1=0\), so their scaled values are in \(\mathbb F_8\).

Also \(R\) meets the vertical coordinate axis in precisely \(\langle\tau\rangle_{\mathbb F_2}\) and has trivial horizontal-axis intersection. Since \(W=R^{\perp_{b_\lambda}}\) for the mask's traced polar form, the first coordinate projection of \(W\) is a binary trace hyperplane of dimension five and the second has dimension six. To see the ranks directly, the first projection has kernel on the vertical axis of dimension \(6-\dim\pi_x(R)=6-2=4\), hence rank \(9-4=5\); the second has kernel dimension \(6-\dim\pi_y(R)=6-3=3\), hence rank six. The roles of coordinates exchange if \(\tau\) is horizontal.

## Two additional local restrictions

1. In \((4,1,1)\), the four-edge hue \(a\) is a triangle plus a leaf as above. Write the other two hues as \(b=q(w+u)\) and \(c=q(w+v)\), each different from \(a\). Then \(w=(c/a)u+(b/a)v\) and
\[
                            b^2+bc+c^2=a^2 .
\]
Here the unused step hue is \(q(\tau)=b+c\), which is different from both \(b,c\). It is also different from \(a\): \(b+c=a\) in the displayed equation would force \(bc=0\). Thus all seven nonzero radical directions are root in this case, and the unused direction requires a fourth hue not present on the isolate edges if it is ever realized outside them.

2. Whenever two opposite pairs match within their hues, \(\tau\) is a root step direction, \(R\cap E\tau\) has binary dimension two, and the remaining opposite pair does not match. Indeed \(q(\tau)=0\) already precludes any matched opposite pair. For \(q(\tau)\ne0\), the equation for an opposite-pair match, \(\beta(z,\tau)=q(\tau)\), gives an affine \(E\)-line parallel to \(E\tau\). Distinct matched pairs give four solutions of that equation in \(R\), forcing \(\dim(R\cap E\tau)\ge2\). The dimension-nine [trace-pencil theorem](erdos132-f64-eight-hue-dimension-nine-trace-pencil.md) rules out \(R\) lying in an \(E\)-line (its scaled copy is \(W^\perp\)), so the intersection has exactly dimension two. This gives exactly four solutions in \(R\) and precludes a third match. The two matched hues are different, because otherwise those four edges would give a monochromatic four-cycle.
