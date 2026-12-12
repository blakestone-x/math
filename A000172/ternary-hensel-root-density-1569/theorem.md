# Most dyadic-plus-three Franel polynomials have a 3-adic root

For \(n\ge 2\), write
\[
 F_n(X)=\sum_{j=0}^{\lfloor n/2\rfloor}\binom nj^2
            \binom{2n-2j}{n}X^j.
\]
These are the polynomials in [Sun's A000172 conjecture](https://oeis.org/A000172), in the index \(j=n-k\).

**Theorem.** The set of positive exponents \(t\) for which \(F_{2^t+3}\) has a root in \(\mathbb Q_3\) has lower natural density at least
\[
 \frac{60504}{118098}-\frac{518}{14348907}>0.512.
\]
The corresponding lower bounds for \(F_{2^t+2}\), for at least one of the two polynomials, and for both are respectively \(21934/118098-D\), \(60557/118098-D\), and \(21881/118098-D\), where \(D=518/14348907\). In particular, excluding 3-adic roots can certify simultaneous irreducibility on fewer than 48.8% of the exponents in upper density. This does not bound the density of rational irreducibility from above.

## Proof

Use the [endpoint ratios and uniform tail bound](../../A000172/offsets/README.md) with cutoff \(J=16\) and modulus \(3^{11}\). For each of the ordinary and reversed polynomials, divide by its nonzero constant term and call the resulting coefficients \(C_j\). Put \(h_j=v_3(C_j)\), and \(u_j=3^{-h_j}C_j\bmod 3\). The ratios give these data through \(j=16\) for each even residue \(R\bmod 2\cdot3^{11}\) prime to three, with \(n=R+2\) or \(R+3\). If a factor in a ratio is zero modulo \(3^{11}\), mark that end unresolved. The cited tail bound says that, outside a set of upper natural density at most \(D\) of exponents \(t\) with \(R=2^t\), all four normalized endpoint expansions have \(h_j>-j\) for \(j>16\). This is one bound on their joint exceptional set.

For each integer \(z\ge1\), let \(m=\min_{0\le j\le 16}(h_j+jz)\le0\), and define
\[
 G_z(Y)=3^{-m}\sum_j C_j3^{jz}Y^j\in\mathbb Z_3[Y].
\]
The tail criterion makes every coefficient with \(j>16\) vanish modulo 3. Reducing either \(G_z\) or its derivative consequently needs only the first seventeen coefficients. If \(G_z(a)=0\bmod3\) and \(G'_z(a)\ne0\bmod3\) for \(a\in\{1,-1\}\), Hensel's lemma produces a unit root of \(G_z\). Its corresponding root of \(F_n\) has valuation \(z\) for the ordinary endpoint or \(-z\) for the reversed endpoint. The reciprocal is legitimate because the root is nonzero. Only \(z\le \max_{1\le j\le16}\lfloor-h_j/j\rfloor\) need checking; above this bound the constant term of the reduction is its only term.

Call a row L if either end furnishes such a lift. Call it E if both ends exclude every nonunit root by their reduced values, and U otherwise. A unit root of \(F_n\) itself is impossible, because its reduction is a nonzero monomial by the ternary digit law. Thus E and L are certified outside the joint exceptional set. The counts, with the \(+2\) status on rows and \(+3\) on columns, are:

|  | E | U | L |
|---|---:|---:|---:|
| E | 55,289 | 28 | 18,147 |
| U | 733 | 1,491 | 20,476 |
| L | 24 | 29 | 21,881 |

The [exact checker](check.py) loops over the 118,098 even residues prime to three, using positive representatives beyond the endpoint windows. It checks the ratios against the integer coefficients through \(n=160\) and computes the derivative of each candidate residual polynomial independently of the evaluation at \(a\). Since \(2\) generates the units modulo \(3^{11}\), all these residues have equal frequency along \(R=2^t\). Summing the L entries for each assertion and subtracting \(D\) proves the theorem. The bounded test leaves all U cases unresolved; no rational root or reducible polynomial is asserted.

## Relation to the odd-exponent result

The repository's [odd-exponent study](../franel-dyadic-odd-sharp.md) gives a much higher conditional lower bound, above 99.9966145%, for plus-three roots among **odd** exponents. The census here is over all exponents and also counts the two rays jointly. Its upper bound applies to certifying both rows by requiring **both** to be rootless over the 3-adics, not to other irreducibility methods.
