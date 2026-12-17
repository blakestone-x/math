# Nonuniqueness of standard chains on a flat rectangular two-torus

## Statement

Corneli, Holt, Lee, Leger, Schoenfeld and Steinhurst, [*The double bubble problem on the flat two-torus*][C], Definition 15 and Remark 2.3.1 (see also Figure 4), propose that a **standard chain** is determined up to torus isometry by the enclosed areas and homology. Here “standard chain” has the meaning of their definition, with no global minimality requirement. We give a counterexample to that general uniqueness statement.

On the torus \(\mathbb R^2/(10\mathbb Z\times\mathbb Z)\), fix the primitive vertical homology. For each
\[
3.19999\le S\le3.20001,\qquad 0\le d\le0.001,
\]
prescribe the two areas \((S-d)/2,(S+d)/2\). If \(d>0\) there are **at least three noncongruent standard chains** with these areas and this homology. For \(d=0\) there are at least two, one with equal and one with unequal enclosed pressures. Thus the equal areas \(8/5,8/5\) already furnish a counterexample. Distinctness holds even allowing the two labels to be exchanged.

All the examples here have perimeter greater than 3 and are not perimeter minimizers, since a double band costs 3. This result does not contradict the classification of minimizing bubbles in [C, Theorem 6.1][C], resolve its Conjecture 8.1, or disprove uniqueness restricted to minimizing chains. No historical-priority claim is intended.

## 1. The chain family

Use the unequal-pressure standard chain on the circumference-one cylinder from [C, Proposition 7.2.1][C] and its equal-pressure limit from [C, Proposition 7.2.2][C]. Work on the parameter rectangle
\[
2.7\le x\le3.3,\qquad 1/2\le y\le 13/20.
\]
Put \(z=1-y\), \(t=2y-1\), \(\beta=\pi/6\), and
\[
\delta=\arctan\frac{t}{\sqrt3+2yz/x}.
\]
In the notation of those propositions, \(C_1=z,C_2=y,C_3=x\), and the chord angles are \(\theta_1=\beta-\delta,\theta_2=\beta+\delta,\theta_3=\delta\). For \(t>0\) the formula for \(C_3\) in that paper is precisely the defining equation for \(\delta\), since
\[
y\sin(\beta-\delta)-z\sin(\beta+\delta)
=(t\cos\delta-\sqrt3\sin\delta)/2.
\]

The cylinder existence condition is strict for \(t>0\). Indeed \(0<z<1/2\), \(0<\delta<\beta\), and
\[
\sin(\beta-\delta)
=z\frac{\sqrt3+y/x}{\sqrt{(\sqrt3+2yz/x)^2+t^2}}>z.
\]
For the final inequality subtract the squared denominator from the squared numerator of the fraction: the difference is
\[
t\left(2\sqrt3\,y/x+y^2(1+2z)/x^2-t\right)>0
\]
because \(2\sqrt3\,y/x\ge\sqrt3/3.3>0.3\ge t\). Thus \(\arcsin z<\theta_1<\pi/6\). For \(t=0\) use the equal-pressure chain directly.

All chains embed on the same rectangular torus: the two vertex columns are distance \(x\) apart, and each outer arc has overhang at most \((C_i/2)\tan(\theta_i/2)<1/2\). Both separating arcs are graphs over the interval between columns. The total horizontal extent is less than \(4.3<10\), so quotienting by the horizontal period introduces no intersections. The two enclosed components are disks with four sides each, forming the symmetric chain of the cited construction; its vertical winding is primitive. The two separating arcs each have length at least \(x\), so the total length exceeds 3.

## 2. Inverting the total area, not the ordered pair

Define \(M(0)=0\) and, for \(0<v\le\pi/3\),
\[
M(v)=\frac{v-\sin v\cos v}{2\sin^2v}.
\]
An arc with chord length \(C\) and chord angle \(v\) cuts off segment area \(C^2M(v)/2\). The two enclosed areas from [C, §7.2][C], writing \(A\) for region 2 and \(B\) for region 1, are therefore
\[
A=xy+y^2M(\beta+\delta)-x^2M(\delta),\qquad
B=xz+z^2M(\beta-\delta)+x^2M(\delta).
\]
In particular, the **signed** difference \(F=A-B\) does not prescribe which area is greater. Set
\[
T=A+B=x+y^2M(\beta+\delta)+z^2M(\beta-\delta).
\]

On this angle interval \(M\) is strictly increasing and convex. In fact \(M'=(\sin v-v\cos v)/\sin^3v>0\); the numerator of \(M''\) over \(\sin^4v\) is \(v(1+2\cos^2v)-3\sin v\cos v\), vanishing at zero with derivative \(4\sin v(\sin v-v\cos v)>0\). Thus \(T\) is strictly increasing in \(x\): the angle \(\delta\) is nondecreasing in \(x\), and
\[
y^2M'(\beta+\delta)-z^2M'(\beta-\delta)\ge0.
\]
Since \(M(\pi/3)<0.41\), one has \(T(2.7,y)<3.11\) and \(T(3.3,y)>3.3\). For each stated \(S\), the equation \(T(x,y)=S\) has a unique solution \(x_S(y)\) on the parameter rectangle, continuous in \(y\) by uniqueness and compactness.

## 3. Two changes of sign

For every stated \(S\), the following strict enclosures hold; all table decimals are exact rationals.

| \(y\) | Interval containing \(x_S(y)\) | \(F(x_S(y),y)\) |
| --- | --- | --- |
| \(11/20\) | \((3.10640,3.10645)\) | \(<-0.001\) |
| \(13/20\) | \((3.08239,3.08243)\) | \(>0.001\) |

Here are complete instructions for checking the two small interval calculations; [verify.py](verify.py) performs them using only rational arithmetic. Bound \(\sqrt3\) between \(1.7320508075688772\) and \(1.7320508075688773\) by squaring. Use Machin's identity for \(\pi\), and for all arctangents (arguments \(\le1/5\)) bracket by the 14-term and 15-term alternating series. At each endpoint \(x_i\) of an interval, with \(q=\tan\delta\), use
\[
\tan(\beta\pm\delta)=\frac{1\pm\sqrt3 q}{\sqrt3\mp q},
\qquad M(v)=\frac{(1+\tan^2v)v-\tan v}{2\tan^2v}.
\]
This gives \(T(x_0,y)<3.19999\) and \(T(x_1,y)>3.20001\). To enclose \(F\) on the whole bracket, use
\[
F=tx+y^2M(\beta+\delta)-z^2M(\beta-\delta)-2x^2M(\delta).
\]
The first three signed terms increase in \(x\); the last decreases. Evaluating the first three at \(x_0\) and the last at \(x_1\) bounds \(F\) from below, and exchanging endpoints bounds it from above.

Now \(F(x_S(1/2),1/2)=0\). For \(0<d\le0.001\), continuity gives one occurrence of \(-d\) in \((1/2,11/20)\) and occurrences of both \(-d\) and \(+d\) in \((11/20,13/20)\). The latter two points are distinct. The three chains have the same unordered areas; relabel to the desired order. For \(d=0\), the equal-pressure point and a zero in \((11/20,13/20)\) suffice.

These are genuinely different shapes. Among the four triple vertices, the smallest pairwise torus distance equals \(z=1-y\): the two vertices in either column have that distance, while vertices from distinct columns are at least \(x\) apart because \(x<5\). This invariant distinguishes all the selected \(y\)'s. It proves the assertion even under unlabeled isometry.

[C]: https://arxiv.org/abs/math/0308262
