# Exact next exponents on the dyadic-plus-two Franel ray

For each integer $11\le t\le40$, the polynomial $f_{2^t+2}$ in Sun's irreducibility conjecture is irreducible over $\mathbb Q$. These are the next 30 exponent indices after the [earlier verification through row 2048](README.md) on this particular ray; no neighboring orders are claimed. The [dyadic-plus-two theorem](franel-dyadic-plus-two-density.md) proves an exact $2$-adic polygon for $t\ge7$, reducing rational irreducibility to absence of a rational root. Here the [standalone exact replay](verify_dyadic_plus_two_finite.py) excludes roots over $\mathbb Q_p$ for one named odd prime per exponent.

For roots of valuation zero, use the [digit factorization](digits.tex) to enumerate the possible unit residues modulo $p$: they are the union of the nonzero roots of the small digit polynomials. In most rows this union is empty. Three rows need an additional lifting check:
$$
\begin{array}{r|r|l|l}
t&p&\text{unit candidate residues }r& f_{2^t+2}(r)\pmod{p^2}\\\hline
29&53&8,25&477,1060\\
31&61&6,28,29,43&1952,3111,122,2501\\
33&5&1&15
\end{array}
$$
Every indicated residue has derivative zero modulo $p$ by the digit factorization: all nonunits-place digit factors have zero derivative in characteristic $p$, and the derivative from the units place times the upper factors vanishes at the indicated roots. Accordingly all $p$-adic lifts of $r$ have the displayed, nonzero value modulo $p^2$.

For the evaluation modulo $p^2$, indices $j$ with $p\mid\binom nj$ vanish because this binomial is squared. The remaining indices are generated once each by taking digits of $j$ at most the respective digits of $n$, and testing $2j\le n$. Each binomial modulo $p^2$ is computed by separating the factorial valuation from its unit. If $B(m)$ denotes the product modulo $p^2$ of the factors in $m!$ that are not divisible by $p$, then the unit of $m!$ is $B(m)$ times the unit of $\lfloor m/p\rfloor!$. Full blocks of $p^2$ in $B(m)$ each contribute $-1$ (inversion pairs all units except $\pm1$); store the partial-block prefix products. Thus the modular evaluations do not construct the full polynomial or its large integer coefficients.

For valuations $e>0$, a root requires a tied minimum among $v_p(a_j)+ej$. It is enough to test $1\le e\le v_p(a_0)$ and $j\le v_p(a_0)$, since every omitted valuation exceeds the endpoint one. For roots of valuation $-e<0$, use the reciprocal polynomial and the analogous test with leading endpoint $a_d$. The binomial valuation formula supplies all coefficients used by these tests. The only ties left in the replay are at the prime 3 for $t=27,37,39$, where the reciprocal residual tests from the density note apply and the replay explicitly checks the necessary mod 3 or mod 9 residues, including that all omitted reciprocal terms are too high to contribute. This covers every integer valuation of a nonzero $\mathbb Q_p$ root; the constant term is nonzero. Hence each indicated $f_{2^t+2}$ is irreducible.
