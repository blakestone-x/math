# Closing the large-modulus gap of the Eulerian square

Let \(P_n(x)\) be the row polynomial of the ordinary Eulerian matrix square and let \(Q_n(y)=y^nP_n(1/y)\). The preceding [two-pole barrier](two-pole-barrier.md) shows that absolute two-pole dominance cannot reach the [moving large-modulus edge](moving-large-edge.md). We instead use a coupled saddle for the reversed coefficients.

**Theorem.** For any fixed \(K>0\), for all sufficiently large \(n\), every zero of \(Q_n\) in
\[
 e^{-K\sqrt{n\log n}}\le |y|\le e^{-4\sqrt n}
\]
is simple, real and negative. In particular, combined with the [moving large-modulus edge](moving-large-edge.md), all zeros of \(P_n\) of modulus at least \(e^{4\sqrt n}\) are simple, real and negative. This closes the intervening large-modulus gap, but does not establish the absence of nonreal roots in the interior bulk.

The mechanism is important: where two uncoupled real roots nearly coincide, the first saddle interaction makes the intervening normalized value **negative**, so the complex conjugate alternative is excluded by two real sign changes.

## The coupled saddle expansion

Fix \(4\sqrt n\le v\le K\sqrt{n\log n}\), and write \(y=e^{-v}w\). Eulerian symmetry gives
\[
 [y^j]Q_n=\sum_{\ell+m=j}A(n,\ell+1)A(n-\ell,m+1),\qquad 0\le j<n .
\]
Use the smooth logarithmic model
\[
 \Phi(x,z)=n\log(x+1)+(n-x)\log(z+1)-v(x+z).
\]
Take a critical point \((x_*,z_*)\) with
\[
 \frac{n}{x_*+1}=v+\log(z_*+1),\qquad
 \frac{n-x_*}{z_*+1}=v
\]
and round the coordinates to nearest integers \(L,M\). Such a point exists: the continuous map \(Z\mapsto(n+1-n/(v+\log Z))/v\) sends \([n/(2v),n/v]\) into itself for large \(n\); put \(Z=z_*+1\). Both \(x_*+1,z_*+1=(1+o(1))n/v\) uniformly, since \(v\gg\log n\). Put \(\delta=(M+1)^{-1}\) and define
\[
 \begin{split}
 A_a&=\left(1+\frac{a}{L+1}\right)^n e^{-va}(M+1)^{-a},\quad a\ge-L,\\
 B_b&=\left(1+\frac{b}{M+1}\right)^{n-L} e^{-vb},\quad b\ge-M,\\
 F(w)&=\sum_{a\ge-L} A_a w^a,\qquad G(w)=\sum_{b\ge-M} B_b w^b,\qquad D=w\partial_w .
 \end{split}
\]
The series are analytic on \(1/2\le |w|\le2\) and a neighborhood of that annulus. With \(C=\exp(\Phi(L,M))>0\), we claim uniformly on this annulus that
\[
 \frac{Q_n(e^{-v}w)}{Cw^{L+M}}=F(w)G(w)-\delta(DF)(w)(DG)(w)+O(\delta^2). \tag{1}
\]

Here are details of the estimates and localization, including bounds needed below. Put \(\kappa_A=n/(L+1)^2\), \(\kappa_B=(n-L)/(M+1)^2\); both are \((1+o(1))v^2/n\), in particular at least \(16-o(1)\), and are \(O_K(\log n)\). Taylor expansion gives
\[
 \log A_a=d_Aa-\kappa_A a^2/2+o(1),\qquad
 d_A=n/(L+1)-v-\log(M+1),\quad |d_A|\le\kappa_A/2+o(1)
 \tag{2}
\]
uniformly for \(|a|\le \log n\); the analogous statement holds for \(B_b\) with \(d_B=(n-L)/(M+1)-v\). The cubic Taylor remainder is \(O(n(\log n/(n/v))^3)=o(1)\); the slope bounds follow from rounding and the critical equations, with error \(O(n/(n/v)^3+1/(n/v))=o(1)\).

For later use, all terms outside this logarithmic neighborhood have negligible summed contributions, even multiplied by any fixed polynomial in \(|a|+|b|\). To see this for the joint model, consider the box \(n/(2v)\le x+1,z+1\le2n/v\). Here the diagonal entries of the Hessian of \(\Phi\) are \(-n/(x+1)^2\), \(-(n-x)/(z+1)^2\), each at most \(-c v^2/n\), and the off-diagonal entry is \(-1/(z+1)=O(v/n)\). The negative Hessian therefore dominates \(c'v^2/n\) times the identity. Relative to the smooth maximum, this gives Gaussian falloff; normalizing at the rounded coordinates costs at most \(\exp(O(v^2/n))=n^{O_K(1)}\), and \(|w|^{a+b}\le2^{|a|+|b|}\). Beyond \(\max(|a|,|b|)>\log n\), the far Gaussian sum in this box beats any inverse power of \(n\). Outside the box, drop the factor \((m+1)^{-\ell}\le1\) and compare to the separable envelope with each logarithm \(n\log(t+1)-(v-\log|w|)t\). The envelope maximum has \(t+1=n/(v-\log|w|)=(1+o(1))n/v\); outside the box one coordinate costs at least a fixed positive constant times \(n\), as is seen from \(\log r-r+1<0\) at ratios bounded away from 1. The difference between the envelope maximum and the normalization \(\Phi(L,M)+(L+M)\log|w|\) is \(o(n)\): both coordinate ratios tend to 1, and \(L\log(M+1)=o(n)\). There are at most \(n^2\) terms in \(Q_n\), giving an exponentially small outer tail. Since \(A(N,k)\le k^N\), these joint-envelope estimates also bound the actual coefficient tails. For the separate \(F,G\) sums use the same one-dimensional curvature bound in the box around their continuous maxima, and the same fixed loss outside; on the unbounded right side, the logarithmic weight derivative is at most \(-c v\) beyond \(2n/v\), giving a geometric tail.

On the logarithmic neighborhood, both Eulerian factors equal their model powers with relative error smaller than any fixed power of \(n^{-1}\): the relative inclusion–exclusion error is at most \((1+e^{-N/k})^{N+1}-1\) with \(N\asymp n,\ k=O(n/v)\). The remaining coupled factor is exactly \((1+\delta b)^{-a}\), whose expansion there is
\[
 (1+\delta b)^{-a}=1-\delta ab+O\big(\delta^2(|a|+a^2)b^2\big).
\]
This follows by expanding the log and exponential, since \(\delta(\log n)^2=o(1)\). Formula (2) and the tails show that the separate weighted moments \(\sum |a|^r A_a2^{|a|}\) and \(\sum |b|^r B_b2^{|b|}\) are bounded uniformly for every fixed \(r\). Hence summing the displayed error costs only \(O(\delta^2)\). This proves (1).

## Two one-dimensional factors and their interaction

Formula (2) gives quantitative one-dimensional control. For \(F\), keep its terms of degrees \(0\) and \(\varepsilon\), where \(\varepsilon\) is the sign of \(d_A\) (take either sign when \(d_A=0\)). Write the resulting Laurent binomial as \(1+\lambda w^\varepsilon\), \(0<\lambda\le1+o(1)\). The discarded opposite term has coefficient at most \(e^{-8+o(1)}\), and for \(|a|\ge2\) in the logarithmic neighborhood the coefficient bound is
\(\exp(-(8-o(1))(a^2-|a|)+o(1))\). Summing these with \(2^{|a|}|a|^r\) and using the already bounded tails shows that, on \(1/2\le|w|\le2\), the error and its first two logarithmic derivatives have modulus less than \(0.001\) for all sufficiently large \(n\). The same holds for \(G\).

We record the elementary root classification this implies. Multiply \(F\) by \(w\) if \(\varepsilon=-1\), and leave it unchanged otherwise; call the result \(H\) temporarily. On the disk \(\mathcal D=\{|w+1|\le1/4\}\) it differs from a real linear polynomial \(h(w)=p+q w\), at least one of \(p,q\) equal to 1 and both positive, by less than \(0.002\) in value and \(0.01\) in first derivative. Its higher derivatives up to order 2 are uniformly bounded there. If \(q\ge1/3\) and the tentative zero \(\ell=-p/q\) satisfies \(|\ell+1|\le1/8\), Rouché on \(|w-\ell|=1/100\) gives one zero \(a\), simple and real by conjugation. Then throughout \(\mathcal D\),
\[
 F(w)=(w-a)f(w),\qquad |f|,\ |f'|,\ |1/f|=O(1);
\]
indeed \(H/(w-a)\) is the integral average of \(H'\) on the segment, within \(0.01\) of \(q\), and the possible factor \(w^{-1}\) is bounded away from singularities. Otherwise \(F\) is bounded away from zero on \(\mathcal D_0=\{|w+1|\le1/16\}\): if \(q<1/3\) then \(p=1\), and in the other excluded case \(|h(w)|\ge(1/3)(1/8-1/16)\) there. This classification and all bounds apply also to \(G\).

Suppose now \(Q_n(e^{-v}w_0)=0\) with \(|w_0|=1\). By (1), \(|F(w_0)G(w_0)|=O(\delta)\), so at least one factor, say \(F\), is \(o(1)\) there. Its approximating linear polynomial has \(|h(w_0)|\le0.002+o(1)\), which forces \(q\ge0.49\), \(|w_0-\ell|\le0.005\), and \(|w_0+1|\le0.01\): on the unit circle, \(|\,|\ell|-1|\le|w_0-\ell|\). Thus \(F\) is in the classified-root case, with its negative root \(a\) within \(0.02\) of \(-1\).

If \(G\) is bounded away from zero on \(\mathcal D_0\), then \(|w_0-a|=O(\delta)\) and Rouché on a fixed sufficiently small circle about \(a\) gives exactly one zero of the normalized \(Q_n\) there. It must be simple and real. If \(G=(w-b)g(w)\) is in the classified-root case but \(|a-b|\ge\eta\) for any fixed sufficiently small \(\eta>0\), then \(|w_0-a||w_0-b|=O(\delta)\). Whichever root is closer to \(w_0\) has distance \(o(1)\) from it. Apply Rouché around that root on a fixed circle of radius \(\eta/4\), obtaining the same conclusion.

Finally suppose \(|a-b|<\eta\). Take \(\eta\) small enough that the disk of radius \(2\eta\) about \(m=(a+b)/2\) lies in \(\mathcal D_0\), and that the uniform logarithmic derivative bounds on \(f,g\) make \(1+(m-a)f'(m)/f(m)\) and \(1+(m-b)g'(m)/g(m)\) at least \(1/2\). The normalized \(Q_n\) divided by \(f g\) has two zeros in this disk by Rouché, comparing its \(O(\delta)\) deviation to \((w-a)(w-b)\) on the boundary. The zero \(w_0\) is in the disk because its distance to at least one of \(a,b\) is \(O(\sqrt\delta)\). At the real point \(m\), (1) says that its value is
\[
 (m-a)(m-b)
 -\delta m^2
 \left(1+(m-a)\frac{f'(m)}{f(m)}\right)
 \left(1+(m-b)\frac{g'(m)}{g(m)}\right)
 +O(\delta^2)<0.
\]
At \(m\pm2\eta\) it is positive. This gives two distinct negative real sign changes, both simple by the exact count in the disk. In particular \(w_0\) is negative and simple in this remaining case as well. The argument is uniform for every \(v\) in the prescribed range, establishing the annular theorem by choosing \(v=-\log|y|\) at each zero.

For the final claim take \(s=\lfloor c_{\rm edge}\sqrt{n/\log n}\rfloor\) in the moving large-modulus edge theorem. Its outer Rouché radius in \(y\) is \(2\lambda_{s,2}((s+1)/(s+2))^n\), whose negative log is \((1/c_{\rm edge}+o(1))\sqrt{n\log n}\); by the exact ranks and counts, every zero inside that disk is already simple negative. Choose fixed \(K>1/c_{\rm edge}\). This disk overlaps the new annulus, proving the stated full large-modulus claim.
