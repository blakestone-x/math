# Irrational moving roots in two odd Franel towers

Use the two quadratic branches \((p,a,e)=(43,32,21),(79,8,39)\) and the odd-transfer theorem of the [companion paper](../odd-exponent-transfer/README.md). For \(P=p^q,\ N=aP,\ n=N-1\), let \(H_q(z)=\sum_{k=0}^{n}\omega(C_k)^e\langle C_k\rangle^z,\ C_k=\binom nk\). Its only \(p\)-adic zeros are \(0\) and \(\sigma_q\) with \(\sigma_q\equiv3\bmod43\) or \(22\bmod79\), respectively, and \(\sigma_q\equiv\sigma_{q-1}\bmod p^{2q-1}\) for \(q\ge1\).

**Theorem.** For both towers at levels \(q=0,1,2,3,4,5,6\), \(\sigma_q\notin\mathbb Q\). Thus zero is the only rational zero of each of these fourteen branches. At **every** level, any rational value of \(\sigma_q\) would have to be a positive integer \(<\lceil n/4\rceil\). This does not prove irrationality at all levels or transcendence at any level.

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

**Integer arguments.** At \(m\in\mathbb Z\), summands are algebraic numbers \(\omega(C_k)^{e-m} C_k^m\), so a nonzero sum in one complex embedding is enough. At \(m<0\), the endpoints contribute 2 and the other \(n-1\) terms have combined absolute value at most \((n-1)/n<1\). At \(m>0\) the two equal central coefficients have equal phase. On either side the successive ratios away from the peak are at most \(u=(n-1)/(n+3)\); the sum of the absolute values of the tails divided by the magnitude of the central pair is at most \(\sum_{j\ge1}u^{mj}\). If \(m\ge\lceil n/4\rceil\), then \(u^m\le\exp[-n/(n+3)]\le\exp(-7/10)<1/2\) because \(n\ge7\) (the Taylor polynomial through degree three gives \(e^{7/10}>2\)). Thus the central pair dominates, leaving only \(0<m<\lceil n/4\rceil\) to check.

**First five levels.** The least nonnegative residues of \(\sigma_q\bmod p^5\) are:

| \(p\) | \(q=0\) | \(q=1\) | \(q=2,3,4\) | \(\lceil n_4/4\rceil\) |
|---:|---:|---:|---:|---:|
|43|70,025,546|119,927,820|89,158,611|27,350,408|
|79|997,132,492|2,560,794,423|1,625,992,479|77,900,162|

The checker lifts the nonzero simple root of \(H_q/p^2\) by exact modular binomial arithmetic for \(q=0,1,2\). Levels three and four inherit the residue from level two, since \(2q-1\ge5\) at each step. At every listed level the displayed nonnegative residue is greater than \(\lceil n_q/4\rceil\). No remaining positive integer candidate can therefore equal \(\sigma_q\). This proves the first five levels. The deeper lift below handles the next two.

## Deeper lift: levels five and six

The [independent C++ replay](deep-lift.cpp) computes the level-three residues modulo \(p^7\). It starts with the table's residue \(r\) modulo \(p^5\). Direct modular sums evaluate \(H_3(r)\bmod p^9\) and \(H_3'(r)\bmod p^4\); the linear congruence
\[
 H_3(r)/p^7+s\,H_3'(r)/p^2\equiv0\pmod{p^2}
\]
determines the correction \(p^5s\). Quadratic and higher terms vanish modulo \(p^9\) on this step. The same program independently re-evaluates the full \(H_3(r+p^5s)\) modulo \(p^9\) to certify each lift. It uses exact integer arithmetic on successive binomial unit ratios; no evaluation of the much larger rows at levels four through six is needed.

| \(p\) | \(\sigma_3\bmod p^7\) | \(\lceil n_6/4\rceil\) |
|---:|---:|---:|
|43|115,196,769,480|50,570,904,392|
|79|7,174,244,458,548|486,174,911,042|

The same residues hold at levels four through six by the \(p^{2q-1}\) root congruences, which start at \(p^7\) for the step from level three to level four. The level-six cutoff dominates the earlier cutoffs and is still smaller than the respective least nonnegative residue. This eliminates all remaining integer candidates through level six. At levels \(q\ge7\) the stated restriction to positive integers below the cutoff remains, but the present table does not decide all such candidates.
