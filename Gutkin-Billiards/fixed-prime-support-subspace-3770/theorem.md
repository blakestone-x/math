# Gutkin irreducibility when a fixed set of primes carries most of the index

For even \(n\ge4\), let \(Q_n\) denote the Gutkin polynomial with the triple root at \(1\) removed. For odd \(n\ge5\), remove also the root \(-1\); scalar normalization does not affect irreducibility. Explicitly, the common numerator is
\[
 (n-1)(X^{n+1}-1)-(n+1)(X^n-X).
\]
Define \(m=n\) in the even case and \(m=(n+1)/2\) in the odd case. For a fixed finite set \(S\) of rational primes, set \(m_S=\prod_{p\in S}p^{v_p(m)}\).

**Theorem.** For every such \(S\) and every \(\delta>0\), only finitely many indices \(n\) satisfying \(m_S\ge m^{1/2+\delta}\) can have \(Q_n\) reducible over \(\mathbb Q\). In particular, for any fixed finite \(S\), all sufficiently large even indices supported on \(S\) are irreducible, as are all sufficiently large odd indices whose \((n+1)/2\) is supported on \(S\). No restriction on the local root orders is needed.

More precisely, for every \(\eta>0\) there is a constant \(C(S,\eta)\) such that every positive leading coefficient \(L\) of a nonconstant proper primitive factor satisfies \(m_S\le C(S,\eta)L^{1+\eta}\). This formulation does not require \(L\) to be the smaller lead.

The cutoff is not computed by this method. For example, for fixed \(c\ge1\) and prime \(p\), it gives eventual irreducibility along the even terms \(n=cp^a\) and along the odd terms \(n=2cp^a-1\), with no assumption on \(\gcd(c,p-1)\). For example, the even sequence \(16\cdot17^a\) has local order bound \(\gcd(16\cdot17^a,16)=16\), above the order-six range of the earlier criterion. It also applies when \(m\) has primes outside \(S\).

## Diophantine input

For each \(p\in S\) fix a finite set \(Z_p\subseteq\mathbb Z_p\) of roots of unity. For an integer \(L\ge2\), choose any \(z_p\in Z_p\) and define \(U=\prod_{p\in S}p^{v_p(L-z_p)}\). For every fixed \(\eta>0\), only finitely many \(L\) can satisfy \(U\ge L^{1+\eta}\).

Indeed, fix a tuple \((z_p)\), of which there are finitely many. The primitive integer vector \(x=(L,1)\) has sup norm \(L\). At the infinite place take the independent forms \(X,Y\); at \(p\in S\) take the independent forms \(X-z_pY,Y\). Their coefficients are algebraic over \(\mathbb Q\) in the required local fields. The product of their local absolute values at \(x\) is \(L/U\le L^{-\eta}\). The two-variable \(p\)-adic Subspace Theorem puts these \(x\) in a finite union of proper rational linear subspaces. Each line through the origin has at most one point of the form \((L,1)\). Also \(U\) is finite for every \(L\ge2\), since no such integer is a root of unity. See [Schlickewei (1977)](https://doi.org/10.1016/0022-314X(77)90073-7) and the linear-forms statement in [Evertse, Theorem 1.1](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf).

## Even indices

By the [even evaluator](https://github.com/blakestone-x/math/blob/b9e0ea5361a27fdaee33cd84c766f8c3e2b7c28c/Gutkin-Billiards/even-factor-evaluation-3628/theorem.md) and the [factor-lead congruence](https://github.com/blakestone-x/math/blob/b8cb32d96f192cff7e40ade2d139eac52cfda776/Gutkin-Billiards/all-even-prime-order-irreducibility-3759/theorem.md), a proper factorization would yield a positive integer lead \(1<L\le\sqrt{n-1}\) with \(L^n\equiv1\bmod n^2\); its complementary lead is also \(>1\). Set \(Z_p=\mu_{p-1}(\mathbb Q_p)\) for odd \(p\) and \(Z_2=\{1,-1\}\). For \(e=v_p(n)>0\) at odd \(p\), let \(d=\operatorname{ord}_p(L)\). Then \(d\mid n\), \(p\nmid d\), and odd-prime lifting of the exponent gives \(v_p(L^d-1)=v_p(L^n-1)-e\ge e\). The unique root of unity \(z_p\) of order dividing \(d\) reducing to \(L\) is a simple root of \(X^d-1\) modulo \(p\), so \(v_p(L-z_p)=v_p(L^d-1)\ge e\). At \(2\), \(L\) is odd and the two-adic lifting formula gives \(v_2(L^n-1)=e-1+v_2(L^2-1)\), whence \(v_2(L^2-1)\ge e+1\); one of \(L-1,L+1\) has valuation \(1\), so the other has valuation at least \(e\). For \(e=0\) choose any root in \(Z_p\); the needed valuation is nonnegative. Thus \(U\ge n_S\).

## Odd indices

The [odd evaluator](https://github.com/blakestone-x/math/blob/5c321d522ab15d3969a01e44ea17829f3f242e6f/Gutkin-Billiards/exact-factor-evaluation-3626/theorem.md) gives \(1<L\le\sqrt{(n-1)/2}=\sqrt{m-1}\) and \(L^{n-1}\equiv1\bmod m\). At odd \(p\mid m\), \(p\nmid n-1=2(m-1)\), hence \(X^{n-1}-1\) has a simple root modulo \(p\) at \(L\). Its lift is the root of unity \(z_p\in Z_p\) reducing to \(L\); this follows as the residue order divides \(n-1\) and Hensel lifting gives the unique root of that order in the residue class. Thus \(v_p(L-z_p)\ge v_p(m)\). If \(2\mid m\), then \(L\) and \(m-1\) are odd and
\[
 v_2(L^{n-1}-1)=v_2\big((L^2)^{m-1}-1\big)=v_2(L^2-1).
\]
The larger of the valuations of \(L\pm1\) is at least \(v_2(m)-1\). If \(2\nmid m\), the factor \(2\) is unnecessary. Thus in all cases \(U\ge m_S/2\).

## Finiteness and scope

The estimates \(m_S\le 2U\) did not require \(L\) to be the smaller lead. By the Diophantine input, \(U<L^{1+\eta}\) for all sufficiently large \(L\), uniformly over all root tuples. For the remaining \(L\ge2\), the finitely many tuples give a finite maximum of \(U/L^{1+\eta}\). This proves the lead-sensitive inequality after enlarging the constant.

For either parity, \(L\le\sqrt{m-1}\) and \(U\ge m_S/2\). The hypothesis \(m_S\ge m^{1/2+\delta}\) then gives \(U\ge L^{1+2\delta}/2\ge L^{1+\delta}\) for all sufficiently large \(L\). The Diophantine input leaves only finitely many possible \(L\) (including the bounded small leads). For each of these \(L\), the finitely many tuples of local roots give a finite maximum \(U\). Now the same hypothesis gives \(m^{1/2+\delta}\le m_S\le 2U\), bounding \(m\) and hence \(n\). This checks the possibility of infinitely many indices sharing the same lead.

The earlier [Borisov–Filaseta–Lam–Trifonov paper](https://doi.org/10.4064/aa-90-2-121-153), Conjecture 3 and Theorem 4, gives the historical conjecture and a density-one result, which does not decide a given sparse family. The order-restricted [explicit even criteria](https://github.com/blakestone-x/math/blob/aa32071d72cf7cd407d66034498c7d76c7c894b9/Gutkin-Billiards/even-small-order-and-dominant-two-power-3764/theorem.md) give finer, effective results where they apply. This theorem gives neither an explicit last exception nor a proof for unrestricted indices. A targeted literature check located the cited density result, not this specific family statement; priority is not asserted.
