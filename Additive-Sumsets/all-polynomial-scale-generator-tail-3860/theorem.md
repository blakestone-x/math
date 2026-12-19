# The universal four-mark generator tail at every polynomial scale

December 19, 2026 UTC. Independently cold-audited. Let \(G_b\) count the minimal homogeneous equations of a uniformly chosen primitive four-mark projective monomial curve of integer degree \(b\). For every \(\epsilon>0\) and every real sequence \(N\) with \(b^\epsilon\le N\le b^{1-\epsilon}\),
\[
 N\,\Pr(G_b>N)\longrightarrow \frac{12}{\pi^2}.
\]
More generally the same conclusion holds under
\[
 \frac{N A_b}{1+\log b}\longrightarrow\infty,
 \qquad \frac{\log(b/N)}{\log\log b}\longrightarrow\infty ,
\]
where \(A_b=\prod_{p\mid b}p/(p+1)\) as in 3858. In particular the lower condition follows from \(N/(\log b\log\log b)\to\infty\), by the Mertens product bound. Along primes the latter restriction is replaced by \(N/b\to0\). This lowers the square-root barrier from [3859](../universal-mesoscopic-generator-tail-3859/theorem.md), without extending the universal law to polylogarithmic distance from the degree for all sequences: 3859 gives a Dickman factor along primorial degrees there. The very slowly growing range below the displayed lower hypothesis is not asserted.

## Remainder control in probability, not by a worst-case bound

Let \(B_b\) be the strict-split generator count of [3844](../finite-degree-logarithmic-mean-3844/theorem.md). The nonnegative remainder \(R_b=G_b-B_b\) consists of a uniformly bounded number of exceptional edges (including the axis singleton, as proved in [3858](../arithmetic-degree-scale-generator-law-3858/theorem.md)) and at most twelve edges for each transverse \(m\ge2\). We sharpen the first term of the companion count in [3850](../exact-finite-degree-mean-3850/theorem.md) by doing both gcd sums together. In its nonzero-\(B\) witnesses, fix \(m\), write \(U=C\sqrt b/m,\ S=\min(b,Cb/m)\), and use \(d=\gcd(B,b)\) there. The relevant joint sum satisfies
\[
 \sum_{1\le B\le U}\sum_{1\le s\le S}\frac{\gcd(s,\gcd(B,b))}{s}
 =\sum_{d\mid b}\frac{\varphi(d)}{d}
     \lfloor U/d\rfloor H_{\lfloor S/d\rfloor}
 \le \frac{U(1+\log b)}{A_b},
\]
where \(H_n\) is the harmonic sum (\(H_0=0\)). The identity expands the gcd by totients. The last bound uses
\(\sum_{d\mid b}\varphi(d)/d^2\le\prod_{p\mid b}(1+1/p)=1/A_b\) by summing the geometric prime-power factors. Thus the first witness term at fixed \(m\), after dividing by the sample size, improves to \(O((1+\log b)/(A_b m^2))\). The other terms, including \(B=0\), stay \(O(\tau(b)/(\sqrt b\,m))\) as in 3850. Multiply by the twelve per \(m\) cap and sum over \(m>M\) to get
\[
 \mathbb E R_{b,>M}\ll
 \frac{1+\log b}{A_b M}+\frac{\tau(b)(1+\log b)}{\sqrt b}
\]
for \(M\) larger than an absolute constant. For the sufficient bound on \(1/A_b\), the factors with \(p\le\log b\) are \(O(\log\log b)\) by Mertens's product estimate, and the sum of \(1/p\) over the remaining \(p\mid b\) is bounded since there are at most \(\log b/\log 2\) prime factors. For any fixed \(\delta>0\) choose \(M=\lfloor \delta N/48\rfloor\). The number of edges in \(m\le M\), plus bounded exceptions, is at most \(\delta N/2\) for large \(b\). Then
\[
 N\,\Pr(R_b>\delta N)\le (2/\delta)\mathbb E R_{b,>M}=o(1)
\]
by the hypothesis and \(\tau(b)=b^{o(1)}\). This is stronger in this moving window than comparing \(N\) to the pointwise \(O(\sqrt b)\) bound.

## Counting strict-split events without requiring every candidate to be shortest

Write \(t=N/b\). Use \(S_b(t)\), the arithmetic level sum of 3858. We show that \(N\Pr(B_b>N)\) has the same limit as \(tS_b(t)\) if \(N\to\infty,\ t\to0\) and the upper logarithmic hypothesis (or the prime-degree replacement) holds.

Let \(v_0=(a,c)\) be primitive unoriented with both coordinates nonzero, \(A=\max(|a|,|c|)\), \(B=\min(|a|,|c|)\). A selected shortest vector \(g v_0\) has \(g A\le C_0\sqrt b\) by reduced-basis length. Off the axes the strict-split approximation is \(|B_b-bK_v/g^2|\le2\) from 3844. For an upper count, sum over all \(gv_0\) satisfying \(g A\le C_0\sqrt b\) and with \(K_v/g^2>t-2/b\) (at their actual order-\(g\) weights), whether or not selected. For a lower count take only \(g\|v_0\|<\sqrt b\) and \(K_v/g^2>t+2/b\). Every vector in the lower sum is uniquely shortest at its eligible weights by the determinant bound, so lower counts are disjoint. Axes have \(B_b=0\); no extra cases need adding.

Set \(u_\pm=t\pm2/b\), both asymptotic to \(t\). In either cap, \(g^2 AB\le1/u_\pm\) guarantees \(B\le X_g/A\) with \(X_g=1/(g^2u_\pm)\). There are \(O(g(A+B))=O(gA)\) relevant actual linear levels per direction, and at most \(O(\min(A,X_g/A))\) choices of \(B\) at fixed \(A\). Thus the number of levels summed in the capped ranges is at most
\[
 C\sum_{g\mid b}\sum_{A\le C_0\sqrt b/g}
        g A \min(A,X_g/A)
 \ \ll\ \frac{\sqrt b}{t}\sum_{g\mid b}g^{-2}
 \ =O(\sqrt b/t).
\]
Each strip is an interval (or empty), since along a level \(K_v\) is affine or constant. The unit count lemma of 3858 approximates each by the arithmetic level contribution with unnormalized count error \(O(\tau(b/g))\), even at an exact flat threshold. The error multiplied by \(N\) and divided by the sample size \(\gg b^2\) is \(O(\tau(b)/\sqrt b)=o(1)\). Replacing the exact primitive-pair normalizer by \(b^2P_b/2\) costs \(o(1)\) as well: the truncated real level sum is bounded by the nonnegative full sum \(S_b(u_\pm)\ll1/u_\pm\) by (1) of 3859, so its scaled effect is \(O(1/b)\).

For the upper bound, removing its cap in the arithmetic level sum only increases it. For the lower bound consider the missing directions, where \(g\|v_0\|\ge\sqrt b\). They satisfy \(g^2 A^2\ge b/2\), and contribution requires \(g^2 AB\le1/u_+\), hence \(B/A\le2/(b u_+)\to0\). Their scaled arithmetic level mass is \(o(1)\): for any fixed angular cutoff \(\eta>0\), all these directions eventually lie in \(B<\eta A\); the uniform near-axis bound of 3859 gives \(O(\eta(1+\log(1/\eta))+\sqrt\eta)\) for \(uF_g(u)\) restricted there for every \(0<u\le1\), and it is zero for \(u>1\). Use the same \(W_b\) average as in 3859 and then let \(\eta\downarrow0\). Therefore
\[
 tS_b(u_+)-o(1)\ \le\ N\Pr(B_b>N)\ \le\ tS_b(u_-)+o(1).
\]
The 3859 analytic limit for \(uS_b(u)\) under the stated order-weight concentration (or along primes) does **not** require \(u\sqrt b\to\infty\); that hypothesis there was only used to compare to \(G_b\). Use it at \(u_\pm\sim t\) to conclude \(N\Pr(B_b>N)\to 2/\zeta(2)\).

Finally \(G_b\ge B_b\), while \(\Pr(G_b>N)\le\Pr(B_b>(1-\delta)N)+\Pr(R_b>\delta N)\) for \(0<\delta<1\). The latter remainder is negligible; the first term has scaled limit \((2/\zeta(2))/(1-\delta)\). Let \(\delta\downarrow0\). This gives the theorem and in particular the polynomial range by the product bound above. The prime comparison uses \(W_b(1)\to1\) as in 3859.

This proof builds on [Roberts's logarithmic-mean problem](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf), the exact finite-degree arithmetic mean, and the uniform level calculation of 3859. No priority or external peer-review claims are made.

Run **node check-joint-gcd.cjs** for exact regression of the joint gcd sum and Euler-product bound. The finite replay does not prove the tail estimates.
