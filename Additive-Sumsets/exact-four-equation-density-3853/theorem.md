# Exact four- and five-equation densities and the median for projective monomial curves

December 19, 2026 UTC. Independently cold-audited. Let \(G_b\) be the number of minimal ideal generators of the projective monomial curve with exponents \(0<p<q<b\), uniformly chosen subject to \(\gcd(p,q,b)=1\), as in [the fixed-degree Betti law](../fixed-degree-monomial-curve-betti-law-3835/theorem.md). For every sequence of integer degrees tending to infinity and every coefficient field,
\[
 \lim_{b\to\infty}\Pr(G_b=4)=\frac{\log 2-1/2}{\zeta(2)}
       =0.1174194057\ldots .
\]
This evaluates \(p_4\), estimated at \(0.12\) in [Roberts's 2015 seminar abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf). The previously evaluated \(p_3\) is [\(3/\pi^2\)](../four-mark-cohen-macaulay-density-3830/theorem.md). The five-generator density is \(p_5=(\log 3-\tfrac43\log 2)/\zeta(2)=0.1060\ldots\). Thus the median is exactly five for all sufficiently large integer degrees. No rate or effective first degree is asserted.

## Quadrangles in the real limiting model

By 3835 the limiting random model uses \((x,y)\) of density 2 on \(0<x<y<1\), independently of a Haar-random unimodular planar lattice. Its four coordinate forms are \(f_1(u)=u_1,\ f_2(u)=u_2,\ f_0=-(1-x)f_1-(1-y)f_2,\ f_3=-xf_1-yf_2\). We omit the null set on which a nonzero lattice label is killed by a form. By the [Peeva–Sturmfels resolution](https://doi.org/10.1007/PL00004645) and the explicit graph counts in [Hà–Morales, Definition 1.12 and Lemmas 1.14, 2.4](https://doi.org/10.1080/00927870701353662), a rank-two integral lattice ideal with \(G\) minimal binomial generators has \(G-3\) syzygy quadrangles. Indeed, the dual tree has \(G-2\) triangles as vertices, and its \(G-3\) edges are precisely the interior edges corresponding to quadrangles. A quadrangle is given by a unimodular pair \((u,v)\) up to independent signs and exchange, with one row of \((f_i(u),f_i(v))\) in each open quadrant. The adjacent quadrangles are exactly the quadrangle pairs among \((u,u\pm v),(v,u\pm v)\), since the two triangles incident to \(\langle u,v\rangle\) have third labels \(u+v,u-v\). Interior-edge adjacency is connected when that set is nonempty, as it is the edge adjacency of a tree. Thus an isolated quadrangle exists if and only if \(G=4\), and then it is unique.

Here the integral theory transfers by local constancy, not by applying an integral-ideal theorem to real exponents. At a generic limiting pair \((x,y),L\), choose local basis labels; the bounded label set from 3835 contains all minimal generator differences of nearby degree models, and \(G\) is constant there at sufficiently close arithmetic inputs. The finite list of possible quadrangles has its strict coordinate signs stable; unimodularity is an integer label test. Nearby arithmetic inputs exist by full-support joint equidistribution. Conversely, each fixed real candidate pair and its four potential neighbors have stable signs and the same lattice labels along a converging sequence. This gives the same isolated-quadrangle criterion, including uniqueness, in the limiting model.

## Unfolding the unique chart

In a quadrangle, the independent rows \(f_1,f_2\) must be in adjacent quadrants: if they were opposite, their positive cone could meet at most one of the other two quadrants, whereas \(-f_0,-f_3\) would have to meet both. Give the basis determinant \(+1\). Among its four orientation-preserving sign/exchange choices exactly one has \(f_1=(a,b)\) in quadrant I and \(f_2=(-c,d)\) in quadrant II. Here \(a,b,c,d>0\) and \(ad+bc=1\). The endpoint ratios \(x/y<(1-x)/(1-y)\) imply \(-f_0\) is in quadrant I and \(-f_3\) in quadrant II (their first coordinate has the sign of the ratio minus \(c/a\)).

Write \(s=a/b,\ t=c/d,\ z=b/d\) and define
\[
 u_0=xz/y,\qquad v_0=(1-x)z/(1-y).
\]
The quadrant conditions are \(u_0<t/s<v_0\). Checking the four neighboring pairs gives the following simple rule: each opposite-quadrant pair of rows must have absolute first-to-second ratios straddling 1 strictly if there is no neighbor. For the same-sign rows, replacing the second basis vector by \(u-v\) tests which ratio exceeds 1, and replacing the first by \(u-v\) tests which is below 1; keeping all four occupied forbids both ratios on the same side. For the opposite-sign rows, use \(u+v\) instead, with the same two tests. The two ratios for the other rows in the normalized chart are \((s v_0-t)/(1+v_0)\) and \((t-s u_0)/(1+u_0)\), strictly below \(s,t\) respectively. Therefore the isolated chart is exactly
\[
 s,t>1,\qquad
 \frac{t-1}{s+1}<u_0<\frac ts<v_0<\frac{t+1}{s-1}.
\]

For Gauss coordinates on the determinant-one matrix, Haar measure before probability normalization is \(da\,db\,dc/a\) on \(a>0\). To normalize, write the first row in polar coordinates \((r,\theta)\) and the second as \((-b,a)/r^2\) plus \(\lambda\) times the first row, obtaining \(r\,dr\,d\theta\,d\lambda\). With \(\tau=\lambda+i/r^2\), the modular area is \(\pi/3\), the rotation fiber has length \(\pi\) modulo the central sign, and the radial substitution gives the factor \(1/2\); thus the lattice-space volume is \(\zeta(2)\). In the positive chart the raw measure in \(s,t,z\) is \(ds\,dt\,dz/[2z(s+t)^2]\), by \(a=s z d,\ b=z d,\ c=t d,\ d=(z(s+t))^{-1/2}\). The marked-basis integral unfolds the Haar quotient with multiplicity exactly one on the \(G=4\) event, zero otherwise. At fixed \(y\), \(dx\,dz=y(1-y)du_0\,dv_0/z\), where \(z=y u_0+(1-y)v_0\); the inverse has \(0<x<y\) exactly when \(0<u_0<v_0\). The density 2 for \(x,y\) cancels the Haar factor \(1/2\). Hence \(\zeta(2)p_4\) equals
\[
 \int_{s,t>1}\frac{ds\,dt}{(s+t)^2}
 \int_{(t-1)/(s+1)}^{t/s}\int_{t/s}^{(t+1)/(s-1)}
 \int_0^1\frac{y(1-y)}{(y u_0+(1-y)v_0)^2}\,dy\,dv_0\,du_0 .
\]

## Exact integration

Put \(X=1/s,\ Y=1/t,\ w=X+Y\), and divide both inner interval endpoints by their common split \(t/s\), which leaves their integral unchanged. The normalized lower and upper endpoints are \(A=(1-Y)/(1+X)\) and \(B=(1+Y)/(1-X)\), with split 1. Integrating first in the two interval variables gives the log combination \(F=J(A,B)-J(A,1)-J(1,B)\), where
\[
 J(a,b)=\int_0^1\log(ya+(1-y)b)\,dy
       =\frac{b\log b-a\log a}{b-a}-1
\]
with continuous interpretation at equality. The outer measure is \(dX\,dY/w^2\); substitution gives
\[
 F=1-\frac{(1-Y)(1+X)\log((1+X)/(1-Y))+
                 (1+Y)(1-X)\log((1+Y)/(1-X))}{2w}.
\]
Swapping \(X,Y\) interchanges the two logarithmic terms, so the integral is that of \(1/w^2-(1-Y)(1+X)\log((1+X)/(1-Y))/w^3\). This combined integrand is absolutely integrable: it is \(O(1/w)\) at the origin by Taylor expansion, and the product \(b\log b\) at \(b=1-Y=0\) is bounded. Use \(a=1+X,\ b=1-Y,\ r=b/a\). Then \(0<r<1\), \(1<a<M=\min(2,1/r)\), and integrating \(a\) first yields
\[
 \int_0^1\left[\frac{\log M}{(1-r)^2}
     +\frac{(M-1)r\log r}{(1-r)^3}\right]dr.
\]
The two terms cancel for \(r\ge1/2\). On \(0<r<1/2\), \(M=2\), the first term integrates to \(\log 2\). For the second, \(d[r^2/(2(1-r)^2)]=r\,dr/(1-r)^3\); integration by parts gives
\(-\tfrac12\log 2-\tfrac12\int_0^{1/2}r/(1-r)^2\,dr=-1/2\).
This proves the stated exact constant. The prior geometric and algebraic ingredients above are credited; the targeted search found the numerical prediction, not this evaluation.

The numerical identities in **check-integral.cjs** are regression checks, not the proof or a bound on the degreewise error.

## Five equations: exactly two quadrangles

Let \(h=(s v_0-t)/(1+v_0)\in(0,s)\) and \(k=(t-s u_0)/(1+u_0)\in(0,t)\), the two endpoint row ratios. Each of the two opposite-row pairs \((h,s)\) and \((k,t)\) yields at most one adjacency: at a strict straddle it yields none, otherwise its side of 1 fixes the unique neighbor. The connected graph of quadrangles therefore has maximum degree two; in particular, it has exactly two vertices if and only if a degree-one vertex has a degree-one neighbor. Count such leaves and divide by two. The two kinds of leaf (which pair straddles) have equal integrated measure: exchange the coordinates \(f_1,f_2\), send \((x,y)\) to \((1-y,1-x)\), and restore basis orientation by flipping its first vector. This preserves the joint measure and swaps the pairs. The factor two for the kinds of leaf thus cancels the endpoint divisor.

Use leaves with \(h<1<s\). If \(k<t<1\), the only neighbor has basis \((u,u+v)\) and remains in the normalized orientation. The first pair is sent by \(r\mapsto r/(1+r)\) below 1; its neighbor leads back. The second pair becomes \(k/(1-k),t/(1-t)\); it straddles if and only if \(k<1/2<t\). If \(1<k<t\), the neighbor has basis \((u+v,v)\) and the first pair is sent by \(r\mapsto r+1\) above 1, giving the back neighbor. The second pair becomes \(k-1,t-1\); the straddle criterion is \(k<2<t\). This exhausts the two-leaf situation. Boundary equalities are null by strict linear sign tests.

As before, scale \(u_0,v_0\) by their common split \(t/s\), and use \(X=1/s,\ Y=1/t,\ w=X+Y\). Define \(A_K=(1-KY)/(1+KX)\), \(B=(1+Y)/(1-X)\), and \(\Phi(A,B)=J(A,B)-J(A,1)-J(1,B)\). The first straddle requires \(1<v_0/(t/s)<B\). The two cases just proved give, for the scaled \(u_0\), the intervals \((A_{1/2},1)\) when \(1<Y<2\), and \((A_2,A_1)\) when \(0<Y<1/2\). Hence \(\zeta(2)p_5=I_1+I_2\), where all \(X\) ranges are \((0,1)\) and
\[
 I_1=\int_{1<Y<2}\frac{\Phi(A_{1/2},B)}{w^2}\,dX\,dY,\qquad
 I_2=\int_{0<Y<1/2}\frac{\Phi(A_2,B)-\Phi(A_1,B)}{w^2}\,dX\,dY .
\]
For the integrations below the direct identity is
\[
 \Phi(A_K,B)=1-\frac{(1-KY)(1+KX)\log(1/A_K)}{K(K+1)w}
 -\frac{K(1+Y)(1-X)\log B}{(K+1)w}.
\]
Each log term is integrated by \(a=1+KX,\ b=1-KY\) or \(a=1+Y,\ b=1-X\), respectively. The first log term transforms, including its coefficient and Jacobian, to \(1/(K+1)\) times
\(f(a,b)=ab\log(a/b)/(a-b)^3\); the second becomes \(K/(K+1)\) times the same kernel. For \(a>1\), its integral over \(0<b<1\) is \(H(1/a)\) with
\[
 H(\xi)=\int_0^\xi\frac{r(-\log r)}{(1-r)^3}\,dr,\qquad
 D(a)=-\frac{\log a}{a-1}+(a+1)\log\frac{a-1}{a},
 \qquad D'(a)=2H(1/a).
\]
The first change of variables for \(I_1\) maps to \(1<a<3/2,\ 0<b<1/2\); rescale both by 2, which doubles the integral because the kernel is homogeneous of degree `-1`, to reach the same rectangle \(2<a<3,\ 0<b<1\) as the second term. After rescaling their weights add to \((2/3)/2+1/3=2/3\). Thus
\[
 I_1=\log(4/3)-[D(3)-D(2)]/3
     =\tfrac12\log 3-\tfrac23\log 2.
\]

For \(I_2\), momentarily impose \(w\ge\epsilon>0\). Write \(K_L(\delta)\) for the integral of \(f(a,b)\) over \(1<a<L,\ 0<b<1,\ a-b\ge\delta\). The three terms of \(\Phi(A_2,B)-\Phi(A_1,B)\), after the same changes of variables, yield
\[
 I_2=\lim_{\epsilon\downarrow0}
 \big[\tfrac12 K_2(\epsilon)-\tfrac16 K_{3/2}(\epsilon)
                         -\tfrac13 K_3(2\epsilon)\big]
          -[D(4)-D(2)]/8.
\]
Indeed the positive log term for \(K=1\) omits \(b\in(0,1/2)\); its omitted integral, before multiplying by the term's weight \(1/2\), rescales to \(2<a<4,\ 0<b<1\). The \(B\)-coefficient difference is \(-1/6\), and the \(K=2\) term rescales \(a-b=2w\). The mixed rectangle integral defining \(I_2\) is nonnegative, so the cutoff converges monotonically to that integral before expansion.

For fixed \(L>1\),
\[
 K_L(\delta)=-\log\delta+\tfrac12 D(L)+\tfrac32+o(1).
\]
For \(a\ge1+\delta\) integrate \(D'/2\) and use \(D(1+\delta)=-1+2\log\delta+o(1)\). On \(1<a<1+\delta,\ 0<b<a-\delta\) the remaining integral tends to 1: near the singular corner \(f(a,b)=(a-b)^{-2}+O((a-b)^{-1})\) there, and the principal kernel integrates to \(1-\log(1+\delta)\); away from the corner the error integrates to \(o(1)\). The logarithms in the cutoff cancel except for \(+\tfrac13\log2\). Using
\[
 D(2)=-4\log2,\quad D(3/2)=2\log2-\tfrac92\log3,\quad
 D(3)=4\log2-\tfrac92\log3,\quad
 D(4)=5\log3-\tfrac{32}{3}\log2
\]
gives \(I_2=\tfrac12\log3-\tfrac23\log2=I_1\), proving \(p_5\).

Finally \(p_2=0\), \(p_3+p_4<1/2<p_3+p_4+p_5\). For example \(\log 2\in(.693,.694),\ \log 3\in(1.098,1.099)\) and \(\pi\in(3.141,3.142)\) give strict margins (the cumulative probabilities are about \(0.4214\) and \(0.5274\)). Together with total-variation convergence from 3835 this proves the exact eventual median. [Li–Roberts's slides, §3(5), Table 1](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf) give the numerical small-generator proportions and forecast median five.
