# Rational exponents in ordinary odd-prime Franel branches

Fix a prime \(p\ge5\), \(1\le a<p\), and an even class \(0\le e<p-1\). Work in a fixed \(\mathbb C_p\) containing \(\mathbb Q_p\), and regard every number field below as the indicated subfield of the algebraic numbers in \(\mathbb C_p\). For a unit \(b\in\mathbb Z_p^\times\), let \(\omega(b)\in\mu_{p-1}\subset\mathbb Q_p\) be the unique root of unity reducing to \(b\bmod p\), and put \(\langle b\rangle=b/\omega(b)\). For \(P=p^q\), \(N=aP\), write
\[
 b_{q,k}=\binom{N-1}{k},\quad
 W_{q,k}(r)=\omega(b_{q,k})^e\exp_p(r\log_p\langle b_{q,k}\rangle),\quad
 S_q(r)=\sum_{k=0}^{N-1} W_{q,k}(r),\quad
 L_q(r)=\frac{1-Nr}{P}S_q(r).
\]
All \(b_{q,k}\) are \(p\)-units by Lucas' theorem. For a nonnegative integer \(r\equiv e\bmod p-1\) this is the ordinary shifted Franel power sum and its customary correction, not an alternating binomial sum. The branch coordinate is \(r\in\mathbb Z_p\), equivalently \(r=e+(p-1)t\) with \(t\in\mathbb Z_p\). The [analytic tower](https://github.com/blakestone-x/math/blob/c779fe6e1c4b8885bbfd3237fb46c0156358fe55/Franel-prime-power-rows/analytic-tower.md) and [cubic refinement](https://github.com/blakestone-x/math/blob/4a4aa1a548d769ce248d79aa3d353400f0c481d7/Franel-prime-power-rows/cubic-tower.md) already give restricted integrality and \(L_q-L_{q-1}\in p^{3q}\mathbb Z_p\langle r\rangle\).

**Theorem.** Fix \(r=m/n\in\mathbb Q\cap\mathbb Z_p\) in lowest terms, \(n>0\), so \(p\nmid n\).
1. If \(n>1\), the values \(1,L_1(r),L_2(r),\ldots\) are linearly independent over \(K=\mathbb Q(\mu_{\operatorname{lcm}(n,p-1)})\); the same holds with \(S_q(r)\) instead of \(L_q(r)\). In fact, in any finite \(K\)-linear combination involving at least one positive level, let \(q\) be the largest level with nonzero coefficient. For any prime \(\ell\) with \(N/2<\ell<N=ap^q\), the value of the combination has degree over \(K\) at least \(n/\gcd(n,e_\ell)\), where \(e_\ell\) is the ramification index at \(\ell\) in \(K\), explicitly
\[
 e_\ell=\begin{cases}1&\ell\nmid n,\\
 (\ell-1)\ell^{v_\ell(n)-1}&\ell\mid n.
 \end{cases}
\]
In particular, the bound is \(n\) whenever \(\ell\nmid n\).
2. For every such rational \(r\), including \(n=1\), the numbers \(1,L_1'(r),L_2'(r),\ldots\) are linearly independent over the algebraic numbers in \(\mathbb C_p\). The same holds with \(S_q'(r)\) instead of \(L_q'(r)\). In either family every nontrivial algebraic linear combination of finitely many positive-level derivatives (with or without an algebraic constant) is transcendental over \(\mathbb Q\).

Consequently there are no nonintegral rational zeros of the ordinary branch \(S_q\) or of a corrected increment \(L_q-L_{q-1}\) at any positive level. Every rational zero of either is simple. In particular the double-residue center \(r=1/a\) for \(a>1\) is not an exact zero of the shifted positive-level row or of its corrected increment; a possible irrational multiple root elsewhere in that disc is not ruled out.

## 1. A primitive prime with a nonzero central coefficient

Let \(q\ge1\). Choose a prime \(N/2<\ell<N\) by Bertrand's postulate, applying it to \(N/2\) for \(N\) even and to \((N-1)/2\) for \(N\) odd. We have \(\ell\ne p\): either \(N=p\) and \(\ell<p\), or \(N\ge2p\) and \(\ell>p\). Also \(\ell\nmid p-1\), since \(2\ell>N\ge p\), \(\ell\ge3\), and \(p-1\) is even. No binomial coefficient at a lower level has a prime factor \(\ell\), because its factorial arguments are at most \(N/p-1<\ell\).

The factorial formula with \(N-1<2\ell\) gives
\[
 v_\ell(b_{q,k})=\begin{cases}1&N-\ell\le k\le\ell-1,\\0&\text{otherwise}.\end{cases} \tag{1}
\]
Indeed \((N-1)!\) contains exactly one factor \(\ell\), and the denominator loses it precisely when \(k\) and \(N-1-k\) are both less than \(\ell\). Let \(C_{q,\ell}(r)\) be the sum of \(W_{q,k}(r)\) over the middle interval in (1). Its key property is
\[
 C_{q,\ell}(r)\equiv 2\ell A_{\lfloor\ell/P\rfloor}\pmod p,\qquad
 A_j=\binom{a-1}{j}^{e}\bmod p; \tag{2}
\]
this is nonzero. To see it, for \(k=jP+b\), \(0\le b<P\), Lucas gives \(b_{q,k}\equiv\binom{a-1}{j}(-1)^b\bmod p\). Since \(e\) is even and the principal part of \(W\) is \(1\bmod p\), the weights reduce to \(A_j\) on the whole block. Thus the full sum is 0 modulo \(p\). By reflection the two tails outside the middle interval have equal sums. The left tail has length \(N-\ell\), so only its last partial block matters modulo \(p\). Its length is \(-\ell\bmod p\); its block index is \(a-1-\lfloor \ell/P\rfloor\) because \(P\nmid\ell\). The equality \(A_{a-1-j}=A_j\) gives (2).

We will also use (1) and (2) for the single-digit **signed** interpolation on \(N=p^q\), with integer bases \(b_{q,k}\) replaced by \((-1)^k b_{q,k}\) and with no character factor. In that case Lucas gives each signed base \(1\bmod p\), so the weight \(\exp_p(r\log_p((-1)^k b_{q,k}))\) reduces to 1. Its central sum is \((2\ell-N)\bmod p=2\ell\bmod p\). Prime factorizations in the arguments below can ignore the sign, because \(\langle-1\rangle=1\).

## 2. The Kummer character and a degree bound

Suppose \(n>1\). For every rational prime \(\lambda\ne p\) occurring in the rows in question, choose
\[
 x_\lambda=\exp_p\bigl(\log_p\langle\lambda\rangle/n\bigr)\in 1+p\mathbb Z_p.
\]
It is the unique principal-unit root satisfying \(x_\lambda^n=\langle\lambda\rangle\), since \(n\) is a \(p\)-adic unit. Thus this is an algebraic number with a specified \(p\)-adic choice, not an arbitrary complex radical. The field \(E=K(x_\lambda:\lambda\hbox{ occurring})\) is finite abelian Galois over \(K\): it splits the polynomials \(X^n-\langle\lambda\rangle\), and an automorphism is determined by the multipliers \(x_\lambda\mapsto \zeta_\lambda x_\lambda\) in \(\mu_n\subset K\). Multiplicativity of the principal-part map and logarithm gives
\[
 W_{q,k}(m/n)=\omega(b_{q,k})^e\prod_\lambda x_\lambda^{m v_\lambda(b_{q,k})}. \tag{3}
\]
For the signed single-digit version the principal-part formula is the same and the prefactor is 1.

Let \(q\) be the highest used level and \(\ell\) as in (1). Put \(E_0=K(x_\lambda:\lambda\ne\ell)\) and \(\alpha=x_\ell^m\); \((m,n)=1\) implies \(E_0(\alpha)=E\). Then (1) and (3) split the finite combination into \(A+\alpha B\), with \(A,B\in E_0\) and \(B\ne0\). In fact the \(\ell\)-divisible terms at the highest level give \(\alpha B\), a nonzero scalar from \(K\) times \(C_{q,\ell}(r)\), which is nonzero by (2). For corrected values the added scalar \((1-Nr)/P\) is also nonzero because \(Nr\in p\mathbb Z_p\). All remaining terms, including all lower levels and a possible constant, lie in \(E_0\).

For clarity, the character separation and its ramification at an arbitrary denominator (including \(\ell\mid n\)) are as follows. Let \(G=\operatorname{Gal}(E/K)\). Each monomial in the radicals is a \(G\)-eigenvector, with character in \(\mu_n\). The field \(E_0\) is spanned over \(K\) by the monomials \(\prod_{\lambda\ne\ell}x_\lambda^{i_\lambda}\) with \(0\le i_\lambda<n\): these span the subring, and a finite-dimensional domain over a field is a field. The eigenspaces for distinct characters are independent, as follows by the character projectors \(|G|^{-1}\sum_{\sigma\in G}\chi(\sigma)^{-1}\sigma\). Therefore if \(\alpha^h\in E_0\), some monomial \(\beta\) in this span has the same character, and \(\alpha^h/\beta\in K\). At a prime of \(K\) above \(\ell\), use the integral valuation \(v\) with \(v(\ell)=e_\ell\). All roots of unity have valuation zero, and every \(\langle\lambda\rangle\) for \(\lambda\ne\ell\) has valuation zero. Consequently
\[
 n\mid v((\alpha^h/\beta)^n)=m h e_\ell,\qquad
 n/\gcd(n,e_\ell)\mid h. \tag{4}
\]
The formula for \(e_\ell\) follows because \(\ell\nmid p-1\). Roots of unity of order prime to \(\ell\) are unramified (lift from a finite residue extension by the simple-root criterion). The \(\ell\)-power part of order \(\ell^s\), for \(s>0\), is totally ramified of degree \((\ell-1)\ell^{s-1}\), since \(\Phi_{\ell^s}(1+X)\) is Eisenstein at \(\ell\); this remains Eisenstein over the unramified part. Thus \(n\nmid e_\ell\): if \(\ell\nmid n\) then \(e_\ell=1<n\), and otherwise \(v_\ell(e_\ell)=v_\ell(n)-1\).

Now \(H=\operatorname{Gal}(E/E_0)\) injects into \(\mu_n\) by its action on \(\alpha\); if \(d=|H|\) then \(\alpha^d\in E_0\). By (4), \(d\ge n/\gcd(n,e_\ell)>1\). Since \(A+\alpha B\) generates \(E\) over \(E_0\), its degree over \(K\) is at least \(d\). This proves the degree and linear-independence claims. For \(q=1\), \(L_0(r)\) only uses primes smaller than \(\ell\), so it too lies in \(E_0\), regardless of whether it belongs to \(K\); the same proof excludes \(L_1(r)=L_0(r)\).

## 3. Logarithmic independence, with the algebraic constant included

For any rational \(r\) as specified, all the weights in (3) are algebraic, also at \(n=1\). Differentiation gives
\[
 S_q'(r)=\sum_k W_{q,k}(r)\log_p\langle b_{q,k}\rangle,\qquad
 L_q'(r)=-aS_q(r)+\frac{1-Nr}{P}S_q'(r).
\]
Using prime factorization, \(S_q'\) becomes a linear form with algebraic coefficients in the logarithms \(\log_p\langle\lambda\rangle\), for rational primes \(\lambda\ne p\). Its \(\ell\)-coefficient is precisely \(C_{q,\ell}(r)\), nonzero by (2). At the highest level in a finite linear combination, no smaller row contributes to that coefficient. The correcting scalar multiplies it by a nonzero rational factor and adds only an algebraic constant. This argument also handles a combination involving level zero, provided one positive-level coefficient is nonzero.

For any finite set of distinct rational primes \(\lambda\ne p\), the algebraic principal units \(\langle\lambda\rangle\) are multiplicatively independent: an integral relation would give \(\prod\lambda^{j_\lambda}\) equal to a root of unity, which is impossible unless every \(j_\lambda=0\) by unique factorization and positivity. The nonzero log form is transcendental by the \(p\)-adic logarithmic-form theorem in [Murty–Saradha, Corollary 13 from Kaufman's theorem](https://www.impan.pl/shop/en/publication/transaction/download/product/82486) (see Lemma 12 there); the full corollary, not merely independence of logarithms without the constant, is used here. To satisfy its smallness hypothesis raise each principal unit to the same \(p^M\)-th power and divide the corresponding coefficients by \(p^M\). This preserves multiplicative independence, leaves the number field generated by the new bases and coefficients inside one fixed number field, and brings every base arbitrarily close to 1. Equivalently one can fix the field exactly: \(\mathbb Q(\langle\lambda\rangle)=\mathbb Q(\omega(\lambda))=\mathbb Q(\omega(\lambda)^{p^M})=\mathbb Q(\langle\lambda\rangle^{p^M})\), as the order of the root of unity is prime to \(p\); rational rescaling of coefficients does not change their field. A nonzero algebraic constant cannot cancel a transcendental log form. This proves the assertion with \(1\) included, rather than attributing that part just to the basic Baker–Brumer independence statement.

## 4. Consequences for cancellations

Put \(B_0=\sum_{j=0}^{a-1}\omega(\binom{a-1}j)^e\). Exact Teichmüller reduction by Lucas and evenness of \(e\) show \(S_q(0)=P B_0\). Thus in *every* branch with \(B_0=0\), the exact zero \(r=0\) is simple at every positive level, with no assumption on the character order or on the leading mod-\(p\) cancellation coefficients. This covers all even nontrivial classes at \(a=p-1\), since \(\binom{p-2}{j}\equiv(-1)^j(j+1)\bmod p\). Cancellation at \(r=0\) is impossible for odd \(a\): symmetry pairs all but one term, so vanishing would make a root of unity divisible by 2 in the ring of integers.

If \(B_0=0\), put \(s_q=v_p(L_q'(0))<\infty\). By restricted integrality, for any positive integer \(r\) in the specified even class and with \(v_p(r)>s_q\), the exact ordinary Franel valuation is
\[
 v_p(F_{ap^q-1}(r))=q+s_q+v_p(r).
\]
The higher-degree Taylor terms have valuation at least \(2v_p(r)\), greater than that of the linear term, and \(1-Nr\) is a unit. The cubic transfer makes \(s_q\) stable at later levels once \(s_q<3(q+1)\). No bound on arbitrary \(s_q\), no simplicity claim at irrational exponents, and no claim about the number of irrational branch zeros is made here.

Run the accompanying `python3 -B verify_rational_franel.py` for bounded exact diagnostics of the primitive-prime interval, residues, wild/tame denominator cases, and group-separation ingredients. The conclusions for all levels are proved above, not inferred from the checker.
