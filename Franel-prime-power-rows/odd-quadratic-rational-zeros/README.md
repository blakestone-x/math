# Irrational moving roots in two odd Franel towers

Use the two quadratic branches \((p,a,e)=(43,32,21),(79,8,39)\) and the odd-transfer theorem of the [companion paper](../odd-exponent-transfer/README.md). For \(P=p^q,\ N=aP,\ n=N-1\), let \(H_q(z)=\sum_{k=0}^{n}\omega(C_k)^e\langle C_k\rangle^z,\ C_k=\binom nk\). Its only \(p\)-adic zeros are \(0\) and \(\sigma_q\) with \(\sigma_q\equiv3\bmod43\) or \(22\bmod79\), respectively, and \(\sigma_q\equiv\sigma_{q-1}\bmod p^{2q-1}\) for \(q\ge1\).

**Theorem.** For both towers and **every level \(q\ge0\)**, the moving root satisfies \(\sigma_q\notin\mathbb Q\). Thus zero is the only rational zero on each of these ordinary odd branches. This is irrationality, not transcendence.

**Noninteger arguments.** We give the central-prime argument explicitly, adapting the [existing Kummer separation proof for even branches](https://github.com/blakestone-x/math/blob/89d986bcc63f5fd2e6181d1a9482a82f3d739a03/Franel-prime-power-rows/ordinary-rational-exponents.md). For \(q=0\), choose \(\ell=n\) (31 or 7). For \(q=1,2\), choose the following primes, strictly between \((a-1)P\) and \(N\):
\[
 \begin{array}{c|cc}
 p&q=1&q=2\\ \hline
 43&1361&57329\\79&557&43691
 \end{array}
\]
For every \(q\ge3\) and both towers, \(x=(a-1)P>396738\). [Dusart, Proposition 6.8](https://arxiv.org/pdf/1002.0442), gives a prime in \((x,x+x/(25\log^2 x)]\); its upper endpoint is \(<N\) since \(25\log^2 x>a-1\). In every case \(\ell>N/2\), \(\ell\nmid p(p-1)\). Away from \(q=0\) write \(h=N-\ell<P\); at \(q=0\) set \(h=1\). It is odd because \(N\) is even and \(\ell\) is odd. Exactly the central interval \(h\le k<\ell\) has \(v_\ell(C_k)=1\); every other entry has valuation zero.

For any \(z\in\mathbb Z_p\), the whole row has \(H_q(z)\equiv0\bmod p\) by its quadratic certificate. At positive level the first \(h\) summands in this branch reduce modulo \(p\) to the alternating sequence \(1,-1,1,\ldots\), by Lucas in the first length-\(P\) block and oddness of \(e\). The corresponding sum is 1; this is also immediate at level zero where the tail is a single endpoint. Reflection gives the same for the last \(h\) terms. The sum of the central terms is consequently \(-2\bmod p\), **nonzero**. This tail computation differs from the even-branch proof.

If \(z=m/d\) is nonintegral in lowest terms, \(d>1,\ p\nmid d\), put \(K=\mathbb Q(\mu_{\operatorname{lcm}(d,p-1)})\) in a fixed algebraic closure in \(\mathbb C_p\). For each prime \(\lambda\mid\prod C_k\) choose \(x_\lambda=\langle\lambda\rangle^{1/d}\) as the unique principal-unit root. In the finite Kummer splitting field \(E=K(x_\lambda)\), every summand is \(\omega(C_k)^e\prod_\lambda x_\lambda^{m v_\lambda(C_k)}\). Write \(E_0=K(x_\lambda:\lambda\ne\ell)\). The whole sum is \(U+x_\ell^m V\) with \(U,V\in E_0\); its central part \(x_\ell^mV\) is nonzero. If the sum were zero, then \(x_\ell^m\in E_0\). Monomials in the other radicals span \(E_0/K\); each is an eigenvector under the abelian Galois group of \(E/K\), as is \(x_\ell^m\). Projecting to its character gives a monomial \(b\) with the same character, so \(x_\ell^m/b\in K\). At a prime of \(K\) above \(\ell\) use integer-normalized valuation with \(v(\ell)=e_\ell\). Taking \(d\)-th powers forces \(d\mid m e_\ell\), hence \(d\mid e_\ell\). Since \(\ell\nmid p-1\), cyclotomic ramification gives \(e_\ell=1\) if \(\ell\nmid d\) and \(e_\ell=(\ell-1)\ell^{v_\ell(d)-1}\) otherwise. In neither case can \(d>1\) divide \(e_\ell\). This proves \(H_q(z)\ne0\) at every nonintegral rational \(z\) at all levels.

**Integer arguments, all sufficiently large rows.** At integer \(m\), a summand is the algebraic number \(\omega(C_k)^{e-m}C_k^m\). Nonvanishing in a single complex embedding suffices. For \(m<0\) the endpoints contribute 2 while the other \(n-1\) terms have combined absolute value at most \((n-1)/n<1\). Now suppose \(m\ge1\). The following central-block bound applies to any even \(a\) with \(4\le a<p\), any character \(e\), and any positive level. Put \(t=N/2-1,\ M=C_t=C_{t+1}\). Each \(P\)-block has a single constant phase multiplier times signs: for \(k=jP+b\),
\[
 \omega(C_k)^{e-m}=\omega\!\left(\binom{a-1}j\right)^{e-m}
                  (-1)^{b(e-m)}
\]
by Lucas. The left central block is \(t-P+1,\ldots,t\), and the right central block is its exact reflection. Thus their two contributions are equal, not opposite. If the signs are constant then the left block has magnitude at least \(M^m\). If alternating, its length \(P\) is odd, and after extracting its constant phase the reversed sum is
\[
 C_t^m-C_{t-1}^m+C_{t-2}^m-C_{t-3}^m+\cdots+C_{t-P+1}^m
 \ \ge\ M^m-C_{t-1}^m .
\]
Since \(C_{t-1}/M=(N-2)/(N+2)\), the combined magnitude of the two central blocks in either case is at least \(8M^m/(N+2)\).

Every outside term has magnitude at most \(C_{t-P}^m\). Moreover
\[
 \frac{C_{t-P}}M
 =\prod_{h=0}^{P-1}\frac{t-h}{t+2+h}
 \le\exp\!\left(-\sum_{h=0}^{P-1}\frac{2+2h}{t+2+h}\right)
 \le\exp[-P(P+1)/N]\le\exp(-P/a).
\]
Here \(t+2+h\le N\), and all factors are positive for \(a\ge4\). There are fewer than \(N\) outside terms, so their combined magnitude is at most \(NM^m\exp(-P/a)\). The central blocks dominate strictly whenever \(P/a>2\log(N+2)\), proving nonvanishing for **all** positive integers \(m\) simultaneously, not just a finite exponent scan. In both named towers the inequality holds throughout \(q\ge2\): at \(P=p^2\) one has \(P/a>57\) and \(N+2<2^{16}\), while \(x/a-2\log(ax+2)\) increases for \(x>2a\).

**The two bottom levels.** For \(q=0,1\) a separate elementary dominance estimate leaves only a short finite interval. Moving out from each of the two equal central peaks, all successive coefficient ratios are at most \(u=(n-1)/(n+3)\). Thus for \(m>0\) the absolute tail relative to the central pair is bounded by \(\sum_{j\ge1}u^{mj}\). At \(m\ge\lceil n/4\rceil\), \(u^m\le\exp[-n/(n+3)]\le\exp(-7/10)<1/2\), so only \(0<m<\lceil n/4\rceil\) can remain. The inequality \(e^{7/10}>2\) already follows from its degree-three Taylor polynomial. The nonzero-root residues modulo \(p^5\) from the exact checker are:

| \(p\) | \(\sigma_0\bmod p^5\) | \(\sigma_1\bmod p^5\) | \(\lceil n_1/4\rceil\) |
|---:|---:|---:|---:|
|43|70,025,546|119,927,820|344|
|79|997,132,492|2,560,794,423|158|

Every residue shown exceeds the possible positive integer bound for its row, so none is a positive integer. Combined with the central-block theorem above, the nonintegral Kummer exclusion, and the negative-exponent bound, this proves the assertion at all levels. The extra checked residues at level two, and their inherited digits at levels three and four, are independent consistency checks, not an assumption about later roots.

**General eventual-rational-zero theorem.** Fix any odd prime \(p\ge5\), even \(2\le a<p\), and odd branch \(e\). For all sufficiently large \(q\) the ordinary branch \(H_q\) has **no nonzero rational root**. Its rational zero set is then \(\{0\}\) or empty according as \(H_0(0)=0\) or not.

Here is an effective sufficient condition: \(q\ge1\), \(x=(a-1)p^q>396738\), \(25\log^2 x>a-1\); when \(a\ge4\), require also \(p^q/a>2\log(ap^q+2)\). For \(a=2\) there are only the two central blocks, so the last condition is unnecessary. These conditions are attained for every fixed \(a,p\). In every odd branch the reduction \(H_q(z)\bmod p\) is the constant \(H_0(0)\bmod p\): analytic principal powers reduce to 1, and the alternating \(p\)-blocks each have signed sum 1. If the constant is nonzero there are no zeros even in \(\mathbb Z_p\), at any level. Otherwise the Dusart interval supplies \((a-1)P<\ell<N\), automatically \(\ell>N/2\), \(\ell>p-1\) and \(\ell\ne p\). The odd \(h=N-\ell<P\) gives the same nonzero \(-2\) central residue used above; Kummer excludes every nonintegral rational. Negative exponents are excluded by endpoints. Positive exponents are excluded by central-block dominance; for \(a=2\) the strictly positive lower bound \(M^m-C_{t-1}^m\) on the central half already suffices. Finally the exact block sign sum gives \(H_q(0)=H_0(0)\). Thus every nonzero \(p\)-adic moving root in this scope is irrational, with no assertion about transcendence or the existence of such roots on every branch.

**Corollary for all characters.** For fixed \(p\ge5\) and even \(a<p\), the eventual conclusion also holds on every even character branch. The complex block proof depends on the parity of \(e-m\), not on \(e\) itself, and the negative-integer estimate is independent of the character. Nonintegral rational exponents on even branches are excluded by the [prior even-character Kummer theorem](https://github.com/blakestone-x/math/blob/89d986bcc63f5fd2e6181d1a9482a82f3d739a03/Franel-prime-power-rows/ordinary-rational-exponents.md). The exact sign sum at zero is \(H_q(0)=P H_0(0)\) for even \(e\), rather than \(H_q(0)=H_0(0)\) for odd \(e\). In either parity, the eventual rational zero set is thus empty or \(\{0\}\) according as the bottom constant is nonzero or zero.

**Reproducibility.** Run [the exact finite checker](verify.py) for the needed bottom-level residues and the optional later consistency checks; [replay](replay.txt) gives the expected output. The separate [deeper-lift checker](deep-lift.cpp) remains available as a finite check, but is not needed for the all-level proof.
