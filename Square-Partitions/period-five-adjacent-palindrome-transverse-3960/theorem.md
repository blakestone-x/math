# Adjacent repeats in five-fence cores force palindromes and are transverse

December 19, 2026. Independently internally audited.

Let a marked period-five cycle have proper positive-pressure orthogonal circular fences of common length \(L\), consecutive forward normal turns \(u_i\in(0,\pi)\), and winding \(p=1\) or \(2\). Its endpoint position and normal satisfy
\[
X_{i+1}-X_i=A(u_i)(n_{i+1}-n_i),\quad
 A(u)=\frac{L}{(\pi-u)\tan(u/2)}.
\]
This is the contact law of batches 3752/3763. If it has an adjacent equal pair, its turn word is \(r,r,s,t,s\) up to rotation. Unless all turns are equal, the three turns \(r,s,t\) are distinct, by the earlier no-three-repeats result of 3784. If all nodes are non-isolated actual sources in a smooth increasing extension, both pair equalities are transverse: the difference between the corresponding two turn functions along the local orbit of the extension has nonzero derivative at the mark. Consequently all other exact five-cycles with basepoints sufficiently near a marked unequal palindrome have five distinct turns. On a nonround wall with a global proper successor satisfying the regularity, positive radius and global chord hypotheses of [3686](../continuous-fence-successor-rigidity-3686/theorem.md), there are only finitely many period-five orbit points with an adjacent repeated turn, even if not all points of the wall have period five. In particular a global exact-five successor with an adjacent repeat on every orbit forces the disk. This does not exclude all-distinct words, or a word with only a nonadjacent repeat.

## Geometry: an adjacent pair forces the palindrome

Write the original word as \(r,r,s,t,v\). Merge the two equal adjacent coefficients into a single chord joining normal angles \(-r\) and \(r\), leaving four normals at \(-r,r,r+s,-(r+v)\) modulo \(2\pi\). The other three directed chords have coefficients \(A(s),A(t),A(v)\). Subtract the telescoping normal chord sum times \(A(t)\) and take real parts. This gives \(H(s)=H(v)\), where
\[
H(u)=(A(u)-A(t))[\cos r-\cos(r+u)].
\]

**Winding one.** The four normals are distinct and in the displayed spatial order, since all collapsed gap lengths are positive and sum to \(2\pi\). The affine dependence of 3763, with coefficients the successive differences of the edge factors, must strictly alternate on all four normals unless the factors are constant. The argument is that the signed affine sum annihilates 1 and the two coordinate functions; with at most two cyclic sign changes an affine secant strictly separates signs, which is impossible. Thus the two factors \(A(s),A(v)\) both exceed the two \(A(r),A(t)\), or both are smaller. As \(A\) is strictly decreasing, either \(s,v>\max(r,t)\) or \(s,v<\min(r,t)\).

In the first case, if \(s>v\), \(\cos r-\cos(r+s)>\cos r-\cos(r+v)>0\), because \(r+s+r+v=2\pi-t\) and \(r+s>r+v\); explicitly \(\cos(r+v)-\cos(r+s)=2\sin(\pi-t/2)\sin((s-v)/2)>0\). Also \(A(t)-A(s)>A(t)-A(v)>0\), contradicting \(H(s)=H(v)\). The reverse strict ordering follows by swap. In the second case write \(H(u)=2J(u)\sin(r+u/2)\) on the interval between \(s,v\), where
\[
J(u)=\frac{L\cos(u/2)}{\pi-u}-A(t)\sin(u/2)>0 .
\]
The derivative ratio of \(A(u)\sin(u/2)\) to \(\sin(u/2)\) is \(L(1-b\cot b)/(2b^2)<L/4\) for \(b=(\pi-u)/2\), by the integral \(\sin b-b\cos b=\int_0^b z\sin z\,dz<\sin(b)b^2/2\). As \(A(t)>L/2\), this gives \(-J'(u)>(L/8)\cos(u/2)\). Furthermore \(J(u)\le L\cos(u/2)/\pi\), since \(1/(\pi-u)-(1/2)\tan(u/2)\) is decreasing from \(1/\pi\) (differentiate and use \(2\cos(u/2)\le\pi-u\)). Hence \(-J'/J>\pi/8\). Here \(\min(s,v)>\pi-3r\) follows from \(t<\pi\), \(\max(s,v)<r\) and \(2r+s+t+v=2\pi\). Thus \(r+u/2>\max(r,(\pi-r)/2)\ge\pi/3\); also \(r+u/2<\pi\) by positive remaining gaps. Its sine logarithmic derivative is at most \(1/(2\sqrt3)<\pi/8\). So \(H\) is strictly decreasing and forces \(s=v\).

**Winding two.** Put \(x=\pi-r, y=(\pi-s)/2, z=(\pi-v)/2, w=(\pi-t)/2\), positive with \(x+y+z+w=\pi/2\), and \(T(a)=\tan(a)/a\). The real closure, by \(\cos r-\cos(r+s)=-2\cos(x+y)\cos y\), becomes \(G_w(y)=G_w(z)\), where
\[
G_w(a)=\frac{\sin a/a-T(w)\cos a}{\sin(a+w)}.
\]
Indeed \(\cos(x+y)=\sin(z+w)\) and \(\cos(x+z)=\sin(y+w)\). This function is strictly increasing for \(0<a<\pi/2\). Write it as
\[
(1/a-\cot a)\frac{\sin a}{\sin(a+w)}
 -(T(w)-1)\frac{\cos a}{\sin(a+w)}.
\]
The first two factors are positive strictly increasing, by derivatives \(\csc^2a-1/a^2>0\) and \(\sin w/\sin^2(a+w)>0\); the final ratio is strictly decreasing with derivative \(-\cos w/\sin^2(a+w)<0\). So \(s=v\).

## Both paired equalities split to first order

Rotate to the word \(t,s,r,r,s\). For the smooth local arclength extension evaluated at the marked starting point, use angular derivatives \(b_i\ge0\) and arclength derivatives \(x_i>0\) as in 3752. An edge of turn \(u\) has equations
\[
x_i=C_u b_i+D_u b_{i+1},\qquad x_{i+1}=D_u b_i+C_u b_{i+1}.
\]
Here \(C_u+D_u=A(u)\), \(D_u>0\), and the transfer of state \((b_i,x_i)\) is a linear involution. The full transfer is just the involution of edge \(t\), so the positive return multiplier equals 1 and the states of nodes 0 and 1 coincide: \(b_0=b_1>0\), \(x_0=x_1=A(t)b_0\). The two consecutive \(r\) edges also give equality of states 2 and 4. Write \(\beta=b_2/b_0=b_4/b_0\), \(\gamma=b_3/b_0\), and \(A_u=A(u)\). The first \(s\) equation gives \(\beta=1+(A_t-A_s)/D_s\ne1\). Thus the difference between the two \(s\)-turn functions has derivative \(2(\beta-1)b_0\ne0\) because the derivative of turn \(i\) is \(b_{i+1}-b_i\).

The analogous derivative on the adjacent pair of \(r\) edges is \(2(\gamma-\beta)b_0\). If \(\gamma=\beta\), the second endpoint equation on the initial \(s\)-edge implies \((A_r-A_s)\beta=A_s-A_t\). Chord closure for the palindrome (3792), obtained by subtracting \(A_s\) times the telescoping sum and comparing the combined \(r\) chord with the singleton \(t\) chord, is \((A_r-A_s)\sin r=(-1)^{p+1}(A_t-A_s)\sin(t/2)\). Hence \(\beta=(-1)^p\sin r/\sin(t/2)\). This is impossible for winding one by positivity. For winding two, put \(x=\pi-r, y=\pi-s, z=\pi-t\), so \(2x+2y+z=\pi\) and \(t/2=x+y<\pi/2\). Then \(\sin r/\sin(t/2)=\sin x/\sin(x+y)<\cos y\), by expanding \(\sin x=\sin(x+y)\cos y-\cos(x+y)\sin y\). But \(\beta>\cos y\): with \(v=y/2<\pi/4\),
\[
A_s-A_t < A_s-L/2=(L/2)(\tan v/v-1)<(L/6)(1-\cos 2v)\le D_s(1-\cos 2v).
\]
The strict middle bound uses convexity of \(\tan\), giving \(\tan v/v-1=v^{-1}\int_0^v\tan^2 z\,dz\le \tan^2 v/3<2\sin^2 v/3\). The final inequality uses \(D_s\ge L/6\) from \(D_s=(L/4)(2v\csc(2v)-1)/v^2\) and its positive sine-product series. This contradiction proves full splitting.

Surviving different turn values stay separated by continuity, so all five are distinct at nearby other basepoints. For the global successor, the edge law can be differentiated directly when it holds globally; for a global actual-minimizer successor all its sources are non-isolated. In either case the adjacent-repeated period-five locus is a closed finite union of simultaneous equalities on the compact circle. An order dividing five is exactly five since advances lie in \((0,\pi)\), and a single equal-turn orbit forces a round wall by 3686. On a nonround wall each point of the locus is therefore isolated by the splitting result. A compact discrete set is finite.

Primary problem backdrop: [Bogosel–Oudet](https://ems.press/content/serial-article-files/36673) and the separate [half-area theorem](https://arxiv.org/abs/1011.6248). The internal dependencies are [3686](../continuous-fence-successor-rigidity-3686/theorem.md), [3752](../fence-periodic-stress-support-pressure-words-3752/theorem.md), [3763](../fence-periodic-core-circular-jets-3763/theorem.md), [3784](../fence-sparse-words-and-paired-rotation-3784/theorem.md), and [3792](../period-five-palindromic-local-minima-3792/theorem.md). No full period-five classification, no arbitrary-share disk comparison, and no priority assertion. No external verification.