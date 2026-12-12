# A digit algorithm modulo p² and 60 more dyadic-plus-two Franel certificates

For the Franel polynomials
$$f_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom nj^2\binom{2n-2j}{n}X^j,$$
every exponent $41\le t\le100$ has $f_{2^t+2}$ irreducible over $\mathbb Q$. This extends the [consecutive verification through $t=40$](franel-dyadic-plus-two-finite.md) on this ray only. The [density result and exact factor-degree reduction](franel-dyadic-plus-two-density.md) stand independently. Here the new computational ingredient is an exact digit-state evaluation of $f_n(r)$ modulo $p^2$ for any odd prime $p$, requiring $O(p^2\log_p n)$ digit transitions instead of enumerating admissible indices $j$.

## 1. Adjacent digit pairs compute factorial units modulo $p^2$

For $0\le x<p^2$ put $P(x)=\prod_{1\le i\le x,\ p\nmid i}i\bmod p^2$. Write $U(m!)$ for the factorial with its powers of $p$ removed, regarded as a unit modulo $p^2$. Removing just the multiples of $p$ from $m!$ gives
$$
 U(m!)=U(\lfloor m/p\rfloor !)\,(-1)^{\lfloor m/p^2\rfloor}P(m\bmod p^2).
$$
The sign comes from a full block of units modulo $p^2$: inversion pairs all but $1,-1$ (the only solutions of $x^2=1\bmod p^2$ for odd $p$). Iterating, for digits $m_i$ of $m$ (zero-padded) the product has factors $P(m_i+pm_{i+1})$, and the sign exponent is $v_p(m!)-\lfloor m/p\rfloor$.

For $b+c=a$ and $V=v_p\binom ab$, this gives the binomial unit
$$
 U\!\left(\binom ab\right)=
 (-1)^{V-\beta_1}\prod_{i\ge0}
 \frac{P(a_i+pa_{i+1})}{P(b_i+pb_{i+1})P(c_i+pc_{i+1})}\pmod {p^2},
$$
where $\beta_1=\lfloor a/p\rfloor-\lfloor b/p\rfloor-\lfloor c/p\rfloor$ is exactly the first outgoing borrow in computing $a-b$. This formula is used only where the integer binomial is defined.

## 2. Sum the row by a bounded digit state

In the coefficient of $X^j$, if $p\mid\binom nj$, the square makes that entire summand vanish modulo $p^2$. Thus we choose each digit $j_i$ between 0 and $n_i$, making $d=n-j$ have digits $d_i=n_i-j_i$ without borrowing. From these construct the digits of $a=2d$ by doubling with a carry, and those of $b=a-n=n-2j$ by subtracting with a borrow. The number $V$ of outgoing borrows in the latter subtraction is the valuation $v_p\binom an$ by Kummer's formula. Discard every transition after the second borrow (valuation at least 2), and every completed path whose final borrow persists (negative $b$). Both carry and borrow are single bits.

In every retained transition beyond the first digit multiply the weight for the preceding/current digit pair by
$$
 \frac{P(n_{i-1}+pn_i)\,P(a_{i-1}+pa_i)}
 {P(j_{i-1}+pj_i)^2\,P(d_{i-1}+pd_i)^2\,P(b_{i-1}+pb_i)}.
$$
This is precisely the unit contribution for $\binom nj^2\binom an$: the squared binomial has no valuation or borrow, and its squared numerator cancels one of the denominator factors from the second binomial. At each digit multiply also by $r^{j_i p^i}$. The final factor for the permitted completed path is $p^V(-1)^{V-\beta_1}$. Together these are the exact summand modulo $p^2$ by the factorial formulas. Appending two zeros to the digits of $n$ suffices: doubling may append one digit, and the final following zero completes its last adjacent pair. A path with negative $b$ cannot clear its final borrow.

The state stores the carry, borrow, total borrow count at most one, first borrow, and the previous four digits $j_{i-1},d_{i-1},a_{i-1},b_{i-1}$. At each layer there are only $O(p)$ states: the previous digit $j_{i-1}$ and the two incoming bits at that digit determine its four digits, and the remaining number of bits is bounded. Each state has at most $p$ next digits. Merge states by adding their weights modulo $p^2$. This proves the claimed digit-transition bound, with one table of $p^2$ unit products and inverses. It computes the row value directly, not just a congruence for roots.

## 3. Certifying the exponents

The [standalone verifier](verify_dyadic_plus_two_dp.py) first compares the digit algorithm to 3,000 exact direct-binomial evaluations at small rows and then to the three independently computed mod-$p^2$ receipts from the $t\le40$ certificate. For each new exponent it uses a fixed prime listed in the code and checks every possible integer valuation of a $p$-adic root.

* For a unit root, use the digit law modulo $p$ to enumerate candidate residues. When there are any, every one is stationary modulo $p$ by the derivative of the digit product, which the verifier checks. The digit algorithm then gives a nonzero value modulo $p^2$ for each candidate; all its possible lifts keep that value.
* For either nonzero valuation, use the same bounded endpoint-minimum test as in the $t\le40$ proof. In the few cases with a tied minimum at 3, the verifier explicitly rechecks the mod 3 or mod 9 reciprocal residue test from the density proof.

These are local nonexistence certificates, not finite factorization attempts on polynomials of exponential degree. By the exact $2$-adic degree reduction, all 60 new rows are irreducible. There is no claim here for the finite range $t>100$.
