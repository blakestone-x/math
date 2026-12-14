# Batch 3097: balancing and directional concavity of the three-area rectangle profile

Fix a rectangle and prescribe three positive label areas summing to its area. Its profile is the least total internal interface length, counting each interface once and walls not at all, with disconnected competitors allowed. Then:
1. A transfer between any two labels that makes their areas more equal, without changing the third, cannot lower the profile. In particular the profile is Schur-concave, and equal thirds are a maximizer.
2. With the largest area fixed and the other two remaining the two smallest, the profile is concave as a function of the exchanged area.
3. The profile is not jointly concave on the area simplex. This already fails strictly inside one minimizing phase in the \(2\times1\) rectangle.

No uniqueness of the equal-thirds maximizer or concavity for exchanges involving the largest area is asserted.

## Ordered pressures and concavity along the two-smallest slice

Normalize the short side to one. Sort the areas as \(m\le n\le l\), and set \(S=m+n\). Use the exact value selection of [3079], with the corner convention of [3084]. Its baseline \(U(m)=\min(2,1+K\sqrt m)\) is nondecreasing and concave, where \(K=\sqrt{4\pi/3-\sqrt3}\). On an ordered fixed-\(S\) slice the two-quarters expression \(\sqrt\pi(\sqrt m+\sqrt{S-m})\) is nondecreasing and concave. The formal corner score switches between the two-quarters expression and the adjacent-wall Y at \(m/n=\tau\). For \(n\ge 1/\pi\), the formal corner score is strictly above the baseline, as verified in [3084]; it may still be included in the minimum without asserting feasibility.

For the adjacent-wall Y, use the angle \(\theta\), radius \(r\), and functions \(a,b,M\) of [3079, §3]. On its used part \(\theta<\beta=\pi/6\). At fixed sum \(S\) its slope with respect to the smaller area is
\[
 F_B-F_A=\frac{h(\theta)}r,\qquad h(\theta)=\frac{\sqrt3\cot\theta-1}{2}>0,\qquad r^2=\frac{S}{a+b}.
\]
Here \(\theta\) strictly increases with \(m\), because \(m/(S-m)=b/a\). With \(j=\pi/3+\theta\), the expression
\[
 a+b=\frac{\pi/2-\theta+\sin\theta\cos\theta}{2}+\sin^2\theta\,M(j)
\]
has derivative at most \(\pi/4\): the first derivative term is \(-\sin^2\theta\), \(M'(j)\le M'(\pi/2)=1\), and \(2\sin\theta\cos\theta\,M(j)\le\pi/4\). Also \(a+b\ge a(\beta)=\pi/12+\sqrt3/4>1/2\). Thus the logarithmic derivative of \(\sqrt{a+b}\) is less than 1, while
\[
 -h'/h=\frac{\sqrt3\csc^2\theta}{\sqrt3\cot\theta-1}>2
\]
by \(1+\cot^2\theta\ge2\cot\theta\). Its slope as a function of \(m\) is therefore strictly decreasing. At the corner crossover the derivative of the selected score can only drop: the two smooth scores agree, the adjacent score is smaller on the lower-\(m\) side, and the quarters score is smaller on the upper side. This establishes concavity of the entire formal corner score on the ordered slice.

For the three-wall Y, write \(y\ge1/2,\ z=1-y,\ t=2y-1\), and use \(x,\delta,A,B,T,D\) from [3079, (7)–(8)]. The two smallest areas are \(A=n,B=m\). At fixed \(S=T\), its derivative with respect to \(m\) is \(p_B-p_A=\sin\delta/x\ge0\). The inverse has \(B\) strictly decreasing with \(y\) at fixed \(T\), and \(x\) nondecreasing with \(m\), by \(T_x>0,T_y\ge0\). At fixed \(x\) the slope \(\sin\delta/x\) is increasing in \(y\); at fixed \(y\) it is nonincreasing in \(x\), since it is
\[
 \frac{t}{\sqrt{(\sqrt3 x+2yz)^2+t^2x^2}}.
\]
Thus the slope decreases along the chosen ordered slice.

To glue: in the chart interior the cost is locally the minimum of the baseline, corner and three-wall scores. The formal Y is not an issue where it disappears. The positive-area excluded chart endpoints of [3079, §5] have limiting length strictly larger than the baseline or the quarter comparison. If the latter is not used because \(n\ge1/\pi\), the baseline is even smaller than the quarter comparison; otherwise the corner score is at most the quarter comparison. The excluded \(y\to1,\ x\to0\) endpoint has a zero smaller area and cannot occur here. Thus at every positive-area excluded endpoint the disappearing or entering score is strictly irrelevant in a neighborhood. The symmetric chart point \(y=1/2\) is included when it lies in the inverse and is an ordered-slice endpoint. The minimum of concave functions is concave (its hypograph is the intersection), so the continuous profile is locally concave throughout the positive ordered slice and consequently concave on it. If the two identities exchange their order, label symmetry reflects this nondecreasing half-slice and keeps the slopes in the concave order at equality.

For balancing along a segment not necessarily at fixed \(S\), each locally eligible smooth score has its area pressures ordered \(p_m\ge p_n\ge p_l=0\), since none depends on \(l\) in the ordered domain. For the three-wall score this is (8); for the adjacent score it follows from \(F_B-F_A=h/r>0\) and \(F_A=1/r>0\). For the baseline and quarters it follows directly from their formulas, including either smooth continuation at a tie. Thus along a transfer from a larger label to a smaller one each such score is locally nondecreasing. A minimum preserves this monotonicity even at a score tie, and the same strict-domination argument handles excluded chart endpoints. Subdivide at the finitely many potential changes in area order, then use continuity and symmetry. This proves balancing monotonicity on the full positive simplex, hence Schur-concavity by successive balancing transfers. In particular at most two transfers to an area still below the mean bring a triple to equal thirds, or one first brings the middle or an extreme entry to the mean and then balances the other two; this gives the claimed maximizer without any uniqueness conclusion.

## Strict joint nonconcavity in the three-wall phase

Now use affine coordinates \(S=m+n\) and \(d=n-m\). Put \(\mu=M(\beta)\) and \(x_0=S-\mu/2\). At \(d=0\), \(x=x_0,t=0\), with \(D_Y=x_0+J(\beta)=S+g\) and \(g=\pi/6+\sqrt3/4\). The analytic inverse extends through \(t=0\) locally: \(T_x=1\) there and the fixed-\(T\) derivative of \(B\) in \(y\) is strictly negative by [3079, §4]. Reflection swaps \(A,B\) and sends \(t,d\) to their negatives, fixing \(T,D_Y\). Consequently \(x=x_0+O(t^2)\), and directly from (7),
\[
 \delta=\frac{x_0\,t}{\sqrt3 x_0+1/2}+O(t^3),\qquad
 d=(x_0+\mu)t+
     \big(M'(\beta)/2-2x_0^2/3\big)\delta+O(t^3).
\]
The second formula uses \(y^2-z^2=t,\ y^2+z^2=(1+t^2)/2\), and \(M'(0)=1/3\). Define
\[
 B_*(x)=(\sqrt3 x+1/2)(x+\mu)+x\big(M'(\beta)/2-2x^2/3\big).
\]
It is positive near \(x=1/2\) by the direct formula (or the fixed-\(T\) inverse). The pressure identity gives \((\partial_d D_Y)_S=-\sin\delta/(2x)\). Substitute the preceding expansions and integrate at fixed \(S\):
\[
 D_Y(S,d)=S+g-\frac{d^2}{4B_*(x_0)}+O(d^4).
\]
The remainder is analytic and even in \(d\), so the necessary derivatives with respect to both affine variables are justified. For \(C=-1/(4B_*)\), the leading Hessian determinant is \((2CC''-4(C')^2)d^2\). The terms involving \((B_*')^2\) cancel, giving
\[
 \det\nabla^2 D_Y(S,d)=-\frac{B_*''(x_0)}{8B_*(x_0)^3}\,d^2+O(d^4),
 \qquad B_*''(x)=2\sqrt3-4x.
\]

At \(x_0=1/2,d=0\) use \(W=2\). Then \(m=n=(1/2+\mu/2)/2>1/4\), \(l=2-S>n\), and the chart is strictly inside its \(x\)-domain. Its length is \(1/2+\pi/3<1.55\), below the baseline \(>1.75\). At \(q=1\) the corner entry, if used, is two quarters and exceeds \(\sqrt\pi>1.55\). Therefore this is a strict winning phase, and nearby small \(d>0\) remain strictly in the same phase with all three areas positive and distinct. Since \(B_*''(1/2)>0\), the Hessian determinant is negative there. The positive Hessian direction gives an arbitrarily small midpoint violation entirely inside that unique minimizing phase. Thus joint nonconcavity is not an artifact of sorting or phase switching.

This proof makes no novelty claim and does not concern convex/smooth bodies outside rectangles or more labels.

[3079]: https://github.com/blakestone-x/math/blob/d8ea520ce19bb4e64b811c26f945bd78655b7c9d/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[3084]: https://github.com/blakestone-x/math/blob/6d7ddc98332c5f32b97ea34ddc58d1034e511f3f/equal-area-square-partitions/three-label-rectangle-ray-phase-diagram-3084/theorem.md
