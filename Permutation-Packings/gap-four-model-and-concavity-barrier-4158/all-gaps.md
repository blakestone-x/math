# Concavity alone fails for compact normalization at every gap \(c\ge4\)

This strengthens Section 4 of [the gap-four model packet](theorem.md). It is a counterexample for auxiliary weights in the fixed-boundary normalization strategy, not for any specific original permutation counts. Davis's [gap-three proof](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/six/) uses stronger hypotheses on the actual weight; no novelty claim about the known gap-three case.

For integer \(c\ge1\), consider the normalized fixed-boundary moments \(M_n(f)\), which are the expectation of \(\prod_{j=0}^n f(U_{(cj+1)})\) for \(N=cn+1\) iid uniforms. This is the \((cn+1)!\) normalization of the integral over anchors with gaps raised to \(c-1\) and divided by \((c-1)!\), because integrating the \(c-1\) intermediate order statistics per gap gives that factor. We show \(M_1-2M_2+M_3<0\) for the same positive analytic strictly concave function on \([0,1]\) at every \(c\ge4\).

Set \(g(x)=\min(x,1-x)\), \(D_n=\left.\frac{d}{d\epsilon}M_n(1+\epsilon g)\right|_{\epsilon=0}\). Uniform order-statistic symmetry and the beta density give
\[
 D_n=2N\sum_{j=0}^n\binom{N-1}{cj}
      \sum_{h=0}^{N-1-cj}
       \frac{(-1)^h\binom{N-1-cj}{h}}{(cj+h+2)2^{cj+h+2}},\qquad N=cn+1.
\]
For \(c=4,5,6\) the exact values of \(D_1-2D_2+D_3\) are respectively \(-487/53760,-335/12288,-1663059/36700160\), all less than \(-9/1000\).

For \(c\ge7\) an elementary uniform bound bypasses the sum. The two endpoint order statistics from \(N\) uniforms give total expected tent height \(E(N)=2(1-2^{-N})/(N+1)\) by symmetry and integrating the probability that the minimum is in \((t,1-t)\) over \(0\le t\le1/2\). For \(n=2\) the central anchor is \(\operatorname{Beta}(c+1,c+1)\), so its tent height is \(1/2-A_c\), where
\[
 A_c=\mathbb E|U-1/2|=\binom{2c+1}{c}/4^{c+1}.
\]
Indeed integrate \((1-2x)[x(1-x)]^c\) from 0 to \(1/2\), with the symmetric beta normalizing coefficient. For \(n=3\) the two interior anchors are reflections of each other; the expected tent height of the lower one is at most its mean \((c+1)/(3c+2)\). Consequently
\[
 D_1-2D_2+D_3\le -\frac{c-2}{3c+2}
 -\frac{2}{(c+1)(c+2)}+2A_c+\frac{2}{c+1}2^{-2c-1}.
\]
This simply drops negative dyadic terms in the endpoint contribution \(E(c+1)-2E(2c+1)+E(3c+1)\). The first term decreases with \(c\); so do the last two, since \(A_{c+1}/A_c=(2c+3)/(2c+4)\). Drop the negative second term and evaluate the other three at \(c=7\): \(-5/23+12870/65536+1/131072<-9/1000\).

For \(n=1,2,3\) the expectation is of a polynomial of degree at most four in \(\epsilon\). As \(0\le g\le1/2\), after its linear term the nonnegative remainder in a product of \(k\) factors is at most \(\epsilon^2[(3/2)^k-1-k/2]\) for \(0\le\epsilon\le1\). Set \(\epsilon=1/1000\). The shifted combination is bounded above by \(-9\epsilon/1000+(37/16)\epsilon^2<-6\cdot 10^{-6}\), counting the worst positive remainders of \(M_1\) and \(M_3\). Now set \(\delta=10^{-5}\) and \(g_\delta(x)=1/2-\sqrt{(x-1/2)^2+\delta^2}\). Its second derivative is strictly negative, it is analytic on a neighborhood of the whole interval, and it differs uniformly from \(g\) by at most \(\delta\). Thus \(f=1+\epsilon g_\delta>0\) is analytic strictly concave; telescoping products of at most four factors changes the shifted combination by at most \(16(1+\epsilon/2)^3\epsilon\delta<2\cdot10^{-7}\). The strict negative sign persists uniformly across all \(c\ge4\).

Every Stieltjes law must integrate \(x(1-x)^2\) nonnegatively, so none of these normalized sequences is Stieltjes. Geometric rescaling does not alter this conclusion. This does not claim failure for the exact weight \(x(1-x)\) or for any original unnormalized count sequence. 


The order-statistic proof, uniform endpoint estimates and strict shifted witness were independently reconstructed internally. Run `node check.cjs` for exact arithmetic guards.
