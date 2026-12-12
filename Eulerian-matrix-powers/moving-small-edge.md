# Eulerian square: a moving small-root edge meets the two-pole region

Let \(A(n,k)\) be the number of permutations of \(n\) letters with \(k-1\) descents, \(E_n(x)=\sum_k A(n,k)x^k\), and \(P_n(x)=\sum_k A(n,k)E_k(x)\). Write \(u=-\log(-x)\) for a negative real \(x\), and \(g(t)=\log m(t)\), where \(m(t)=\int_0^1t^v\,dv=(t-1)/\log t\), with \(m(1)=1\). The repository's [fixed-rank edge](edges.tex) and [square two-pole analysis](square-rate.tex) did not reach a common moving scale.

**Theorem.** Put \(J=\lfloor 2\sqrt n/5\rfloor\) and \(r_j=\exp(-(n+1)g'(j))\) for \(1\le j\le J\). For all sufficiently large \(n\), the disk \(|x|<r_j\) contains exactly \(j\) zeros of \(P_n\), counted with multiplicity, and none on its boundary. Besides the simple zero at zero, these are all simple negative real zeros, with one in each annulus \(r_i<|x|<r_{i+1}\), \(1\le i<j\). If \(j=j(n)=o(\sqrt n)\) with \(j\ge1\), the \(j\)-th smallest nonzero zero is
\[
 -(1+o(1))\left(\frac{m(j)}{m(j+1)}\right)^{n+1}.
\]
Moreover, throughout the real \(u\)-window
\[
 -\epsilon\sqrt{\log n}\ \le u\le 3\sqrt n
\]
for some absolute \(\epsilon>0\), the two nearest Eulerian poles dominate the sum of all other poles at every integer multiple of the two-pole phase \(\pi\). In particular the bulk reaches the moving small-root edge: \(-\log r_J\sim(5/2)\sqrt n<3\sqrt n\), and a positive constant times \(\sqrt n\) of the certified edge annuli lie in the two-pole window. It follows that for every real interval \(I\), uniformly in \(I\), the number of **simple** negative roots of \(P_n\) with \(u\in I\) is
\[
 n\int_I\frac{du}{u^2+\pi^2}+O\!\left(\frac{n}{\sqrt{\log n}}\right).
\]
The conjecture of [Mao and Wang](https://arxiv.org/abs/2607.01572v1) that all rows are real-rooted is not resolved: this does not control the whole large-modulus edge, or exclude complex roots outside the small-root disks.

## 1. Uniform control of the coefficients at the moving small edge

Write \(b_{n,k}=(A^2)(n,k)\). For \(y>1\),
\[
 E_n(y)=(y-1)^{n+1}\sum_{\nu\ge1}\nu^n e^{-\nu\log y}.
\]
Comparison with the integral of the positive unimodal summand gives
\[
 E_n(k)=(1+O(\log n/\sqrt n))n!m(k)^{n+1}\quad(1\le k\le n),
 \tag{1}
\]
uniformly: the sum–integral difference is at most twice the maximum of the integrand, whose ratio to the integral is \(O(\log k/\sqrt n)\) by Stirling's estimate. At \(k=1\) equality holds. Also, the increasing-run injection gives \(A(i,k)\le k^i\). The explicit Eulerian formula is valid even for integer \(k>i\) (the expression then vanishes by a finite difference). Hence for \(k\ge2\)
\[
 0\le E_n(k)-b_{n,k}\le
 \sum_{h=1}^{k-1}\binom{n+1}{h}E_n(k-h).
 \tag{2}
\]
Indeed, apply the alternating formula termwise inside \(\sum_i A(n,i)A(i,k)\), use \(\binom{i+1}{h}\le\binom{n+1}{h}\), and sum the absolute terms after the first. At \(k=1\) there is equality.

For \(y\ge1\) let \(\mathbb E_y\) be expectation on \([0,1]\) with density \(y^v/m(y)\). Then \(yg'(y)=\mathbb E_y V\in[1/2,1]\), and
\[
 -y^2 g''(y)=\mathbb E_y V-\operatorname{Var}_y(V)\ge1/4.
 \tag{3}
\]
The expectation is increasing in \(\log y\) since its derivative is the variance, and the variance is at most \(1/4\). As \(y\to\infty\), the tilted law concentrates at \(1\), so the left side tends to 1. By \(g'(y)\ge1/(2y)\), the right side of (2), divided by \(E_n(k)\), is at most
\[
 C\left((1+e^{-(n+1)/(2k)})^{n+1}-1\right)=o(1)
 \quad(k\le C_0\sqrt n)
\]
for any fixed \(C_0\). Consequently
\[
 b_{n,k}\le(1+o(1))n!m(k)^{n+1}\ (k\le n),
 \qquad b_{n,k}=(1+o(1))n!m(k)^{n+1}\ (k\le C_0\sqrt n)
 \tag{4}
\]
uniformly in the indicated ranges.

## 2. Rouché at the moving edge

At radius \(r_j\) the model ratio of the \(k\)-th monomial to the \(j\)-th is
\(\exp((n+1)[g(k)-g(j)-g'(j)(k-j)])\). For all sufficiently large \(j\), (3) implies
\[
 -g''(t)\ge \frac{0.9}{(5j/4)^2}\quad(1\le t\le5j/4);
\]
on a fixed initial interval, the lower bound in (3) suffices for large \(j\), and elsewhere use the limit after (3). Thus for \(j\le J\), \(k\le5j/4\), the ratio is at most \(\exp(-1.8(k-j)^2)\). For \(k>5j/4\) use concavity: the gap at \(5j/4\) is at least \(0.018\) and never decreases afterwards. The finitely many small \(j\)'s are handled directly by strict concavity: the tangent gap on the other integers has a strictly positive lower bound. It follows from (4) that the sum of the other monomials' magnitudes on \(|x|=r_j\) is strictly smaller than that of \(b_{n,j}x^j\), uniformly in \(j\le J\). For example \(2\sum_{h\ge1}e^{-1.8h^2}<0.34\). Rouché counts exactly \(j\) zeros. Since \(g'\) strictly decreases, the \(r_j\) increase; each intervening annulus contains exactly one root, and conjugation invariance and positive coefficients force it to be simple and negative. The coefficient of \(x\) is \(n!\), so the zero at zero is simple.

For \(j=o(\sqrt n)\), let \(R_j=\exp(-(n+1)(g(j+1)-g(j)))\), balancing the model monomials at \(j,j+1\). On \(|w+1|\le1/4\) with \(x=R_jw\), (4) gives the normalized two monomials \(1+(1+o(1))w\) after division by \(b_{n,j}(R_jw)^j\). Every other monomial tends to zero uniformly in sum. One direct estimate is as follows: on the integers \(1\le k\le(5/4)j\), the deviation below the secant through \(j,j+1\) is at least \(c(k-j)(k-j-1)/j^2\), by the curvature bound just established and the usual quadratic comparison. In fact for large \(j\) the endpoints \(j,j+1\) lie in that interval, and adding \(c t^2/j^2\) to \(g(t)\) leaves a concave function whose values outside \([j,j+1]\) lie below the extension of its secant. Multiply the deviation by \(n+1\): \(n/j^2\to\infty\) absorbs the factor \(|w^{k-j}|\le(4/3)^{|k-j|}(5/4)^{|k-j|}\). Past \(5j/4\) the deviation is bounded below by an absolute positive constant and its derivative is at least \(c'/j\), so the linear decay in \(k\) likewise absorbs the factor. Finitely many bounded \(j\)'s have strictly positive gap at every other integer and a positive slope gap farther to the right. This proves the stated uniform local limit. Its simple root near \(w=-1\) is in the \(j\)-th annulus since \(R_j/r_j\to\infty\) and \(r_{j+1}/R_j\to\infty\) by (3). This proves the rank and asymptotic.

## 3. Compare every other pole to the leading pole itself

Use the notation \(s=1+e^{-u}\), \(p=u+i\pi\), \(w=p/s\), and the real-rooted reciprocal factorial polynomial from [the earlier square paper](square-rate.tex):
\[
 H_n(z)=z^n\sum_{k=1}^n k!A(n,k)z^{-k}=\prod_{\alpha} C_\alpha (z+\alpha),
 \qquad \alpha>0.
\]
The product means a positive leading coefficient times the factors; there are \(n-1\) factors. The same partial-fraction identity gives
\[
 P_n(-e^{-u})=\sum_{\substack{b\in\mathbb Z\\b\ {\rm odd}}}
  \left(\frac{s}{u+ib\pi}\right)^{n+1}
  H_n\left(\frac{u+ib\pi}{s}\right).
\]
The leading pole \(b=1\) does not vanish for real \(u\). With \(S_b^2=(u^2+b^2\pi^2)/(u^2+\pi^2)\), the magnitude ratio of pole \(b\ge3\) to pole 1 is exactly
\[
 R_b=S_b^{-2}\prod_\alpha
 \left[\frac{(u+s\alpha)^2+b^2\pi^2}{(u+s\alpha)^2+\pi^2}\cdot\frac{1}{S_b^2}\right]^{1/2}.
 \tag{5}
\]

We first bound the number of potentially small \(\alpha\)'s. For any fixed \(C\), uniformly at \(0<t\le C\sqrt n\) the positive tilt \(tH_n'(t)/H_n(t)=O(n/\log n)\). In the proof from the earlier paper take \(l=\lfloor n/(3\log n)\rfloor\). The explicit Eulerian formula gives \(A(n,l+1)\ge(l+1)^n/2\); the omitted absolute terms relative to \((l+1)^n\) are at most \((1+e^{-n/(l+1)})^{n+1}-1=o(1)\). For every \(j\ge l\), the monomial ratio is at most
\[
 2\left(\frac{j+1}{l+1}\right)^n(2et/n)^{j-l}.
\]
Here \((n-j)!/(n-l)!\le(2e/n)^{j-l}\) because the geometric mean of the largest \(j-l\) factors of \((n-l)!\) is at least the mean of all its factors, which is at least \((n-l)/e\). Since \(2et/n\le n^{-1/3}\) for large \(n\), the logarithm of the bound is at most \(n(\log(3z)-z/3+1)+\log 2\) with \(z=(j+1)\log n/n\), and is at most \(-n\) for \(j\ge K n/\log n\) for fixed sufficiently large \(K\). The tilted mean follows by bounding \(j\le K n/\log n\) below this threshold and the remaining relative mass by \(ne^{-n}\).

For \(-\epsilon\sqrt{\log n}\le u\le3\sqrt n\), put \(t=4|p|/s\le C\sqrt n\). The number \(L\) of \(\alpha<t\) is at most \(2t H'_n(t)/H_n(t)=O(n/\log n)\), by the product formula. At the other \(M=n-1-L\) factors, \(|u+s\alpha|\ge3|p|\), so each square bracket in (5) is at most \(\tfrac19+\tfrac8{9 S_b^2}\). If \(u\ge0\), every other bracket is at most 1 since \(|u+s\alpha|\ge u\). Consequently
\[
 R_b\le S_b^{-2}\exp\left(-\frac{4M}{9}\frac{(b^2-1)\pi^2}{u^2+b^2\pi^2}\right)\quad(u\ge0).
\]
For \(3\le b\), \(b^2\pi^2\le n\), \(u^2\le9n\), \(M\ge0.9n\) eventually, so the exponential is at most \(e^{-(b^2-1)/3}\). For \(b^2\pi^2>n\) it is \(\le e^{-c n}\), and the sum of \(S_b^{-2}\) over positive odd \(b\ge3\) is \(O(1+u)\), by comparison with an integral. Hence \(\sum_{b\ge3,\ b\ {\rm odd}}R_b<1/4\) throughout \(0\le u\le3\sqrt n\) for large \(n\).

For \(-\epsilon\sqrt{\log n}\le u<0\), the \(L\) exceptional factors cost at most \((b/S_b)^L\) in (5), because the numerator ratio is maximized at \(u+s\alpha=0\). If \(b^2\pi^2\le u^2+\pi^2\), their log cost is at most \(L\log b\), while the leading suppression is at least
\[
 \frac{4M}{9}\frac{(b^2-1)\pi^2}{2u^2+\pi^2}.
\]
Choose absolute \(\epsilon\) small enough, using \(L=O(n/\log n)\) and \(\log b\le b^2-1\), so the net suppression is at least \(c (b^2-1)n/\log n\). If \(b^2\pi^2>u^2+\pi^2\), the leading suppression is at least \(c n\), and \(b/S_b\le\sqrt{1+u^2/\pi^2}\) makes the log cost \(O(n\log\log n/\log n)=o(n)\). Sum the \(S_b^{-2}\) factors as above. Thus in this negative window the competitor magnitude sum is even \(o(1)\).

## 4. Phase, overlap, and interval counts

The leading-pair phase is \(\Theta(u)=-(n+1)\arg(u+i\pi)+\arg H_n(w)\) with continuous argument given by summing the factor arguments. It is strictly increasing on \(\mathbb R\) by Section 2 of [the earlier square paper](square-rate.tex). Also \(\arg H_n(w)=O(n/\log n)\) throughout our window: for \(\rho=|w|/(|w|+\alpha)\le1/4\), the factor argument is \(O(\rho)\); for \(\rho>1/4\) it is at most \(\pi=O(\rho)\). Sum and apply the positive tilt bound. At a point where \(\Theta/\pi\in\mathbb Z\), the leading pair contributes twice the leading magnitude with alternating signs, while the absolute sum of all other poles is less than half that magnitude times two. Consecutive points consequently bracket a sign-changing zero.

Since \(jg'(j)\to1\), \(-\log r_J=(n+1)g'(J)\sim (5/2)\sqrt n\), and the indices \(j\in[0.36\sqrt n,0.39\sqrt n]\) give a positive constant times \(\sqrt n\) edge annuli wholly in \(u<3\sqrt n\). This is the explicit overlap. On any subinterval of the two-pole window, phase variation yields at least \(n\int du/(u^2+\pi^2)-O(n/\log n)\) distinct sign-changing roots. The two omitted tails have combined Cauchy mass \(O(1/\sqrt{\log n})\). Applying the lower bound to the whole window gives \(n-O(n/\sqrt{\log n})\) distinct sign-changing roots; the degree bound means at most \(O(n/\sqrt{\log n})\) of them are nonsimple. Intersecting with any given interval gives the claimed simple-root lower bound there, and applying it to the at most two complementary intervals gives the upper bound.

## Exact finite checks

The [dyadic disk verifier](verify_moving_small_edge.js) checks 33 exact finite Rouché certificates at degrees 300, 384, 512, and 768. It uses nearby dyadic radii and does not numerically assert exact values of the exponential radii in the asymptotic proof. Independently replayed with Node.
