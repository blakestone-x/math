# Adversarial review of rational quadratics on the defect curve

13 December 2026 · Checkpoint 17 · Internal mathematical review

**PASS in the stated scope.** I found no blocking error in the [manuscript and certificates](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/rational/README.md). This covers the global exclusions for repeated roots and symbol intersections, the global rational bound $\delta\le16$, the two divisibility restrictions and the height census through 32,768. The existence of an exceptional rational quadratic beyond the census stays open.

I treated the [degree theorem](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/proof.pdf) and the upstream operator as inputs. I checked the quadratic specialization and the link with the [locus theorem](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/locus/proof.pdf). I did not rederive the differential system or the geometry of the normalization. This is internal AI-assisted review. Formal verification and external specialist review remain open.

## Normalization and the necessary tests

I used all 28 coefficient polynomials in the previously verified operator CSV, with SHA-256 **4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688**. I replayed the 29 congruences, top orders, boundary identities and the four pencil checks. Independently, I recovered $G$ up to scalar by taking the integer polynomial gcd of $q_0(t)$ and $q_{27}(t-1)$, and factored $A$ from the 28 leading coefficients.

The normalized rows $U_0,U_1,U_2$ are independent in the full coefficient space at every finite parameter. This follows by dividing the full minors by $G(t)G(t-1)$, then bounding their gcd from the extreme columns as in the degree theorem. Consequently the extra defect is the degree of the gcd of their three two-row remainder minors. Substitution of $P_1=G(t-1)U_1+d(t-1)U_2$ gives $M=[U_0,P_1]_K$ and the remaining raw determinant $N=[P_0,P_2]_K$ is also a polynomial combination of the normalized minors. Multiplication by $z$ has determinant $K(0)$ in the monic quotient, so $[U_1,P_2]_K=K(0)M(t-1)$. This proves all three necessary divisibilities, including at zeros of either shifted $G$. The argument does not use a converse that would fail when a middle row vanishes.

The leading-symbol loss $\kappa$ counts repeated roots on both sides with their full multiplicity product. The confluent calculation in the degree theorem gives adjacent raw degree $1206-\kappa$ and degree $613-\kappa$ after normalization. Ordinary evaluation at two identical roots would spuriously give zero. The polynomial continuation of the divided determinant gives the correct derivative at a repeated root.

## Four families, including the missing residue classes

I independently evaluated the pencils by Horner reduction modulo $z^2-(x+y)z+xy$, including the diagonal. At each prime I took the determinant of the remainder coordinates, divided by the recovered adjacent factor and translated the resulting polynomial by one. Every unit-class gcd was 1. These are polynomial gcds over the finite field, so a root defined only over an extension would also be detected.

| Fixed condition | Prime | Unit classes checked | Infinity forms checked | Finite centers at the two ends |
|---|---:|---:|---:|---:|
| $x=1$ | 163 | 162 | 10 | 7 + 7 |
| $x=1/4$ | 173 | 172 | 4 | 7 + 7 |
| $x=-1$ | 269 | 268 | 8 | 7 + 7 |
| $x=y$ | 193 | 192 | 10 | 9 + 9 |

For the infinity test I interpolated the first nine reversed coefficients in the moving root from 28 or 55 values. The leading polynomial predicts exactly the tested classes. Translating its roots and extracting the lowest homogeneous terms reproduced nonzero endpoint coefficients and coprimality with the shifted difference form. In this gcd one may replace $D$ by any scalar in $v(D-v\partial_v)H$, since the difference is a multiple of $H$.

Crucially, the order lower bounds hold in characteristic zero about a lifted root of the symbol. The top coefficient divisibilities supply order $r$ for both reversed rows at a symbol root of multiplicity $r$. At a fixed colliding root their leading products agree, paying for division by $y-x$. On the diagonal the two derivative terms of order $2r-1$ cancel. The tangent calculation then gives the asserted exact orders after reduction. A common nonintegral parameter would give a common projective zero of the two lowest forms after dividing the small coordinates by one of minimal valuation. The axis directions are excluded by the nonzero endpoints. The other directions are excluded by simplicity of the first form. This works in ramified extensions too.

At the two endpoints in the moving root I took the gcd at zero directly and recovered the highest coefficient at infinity by a full forward difference. I recomputed Taylor coefficients in $V=t-s$ by evaluating the first four ordinary derivatives of $2^{603}q(T/2,z)$ at $T=2s$, multiplying by $2^i/i!$. Forming the determinant in the root variable then gives the needed integer coefficients without approximating any roots. I checked through the first unit term, at index at most three, and reconstructed every lower-face condition. For each fixed-root test the only common $(2s,w)$ were $(4,2)$ at zero and $(139,1)$ at infinity. On the diagonal they were $(4,3)$ at zero and $(137,1),(139,2)$ at infinity. After removing powers of the variable, the face gcds were all constant. This excludes lifts for $y\ne0$, including $V=0$ by the unit leading coefficient of the constant term in $V$.

The factorization of $A$ has rational roots $1,1/4,-1$ of multiplicities $2,2,4$, respectively. Its irreducible quadratic factors are $z^2-3z+1$, $4z^2+3z+1$, $z^2+z+1$ and $4z^2-z-1$. The remaining factors have degrees three and six. A rational quadratic with a repeated root has that root in $\mathbb Q$. A rational quadratic sharing a nonrational symbol root must itself be one of the four quadratic factors up to scaling. They lie inside the verified height box. Thus the two global exclusions follow without extrapolating a finite census.

## Projective census and global bounds

I rebuilt the projective counts by a different remainder computation. In the interior I used Horner steps $(u,v)\mapsto(h-cv,u-bv)$ for the monic quadratic, divided the adjacent determinant by the recovered $G$ and shifted its quotient. I evaluated the nonadjacent determinant separately when needed. I compared the actual retained residue sets with the supplied files. The boundary representatives were $[1:b:0]$, $[0:1:c]$, and $[0:0:1]$.

| Prime | Interior | Kept | Bound 1 | Off-pair bound 2 | Boundary | Bound 16 |
|---:|---:|---:|---:|---:|---:|---:|
| 149 | 22,052 | 206 | 146 | 3 | 299 | 1 |
| 151 | 22,650 | 223 | 142 | 2 | 303 | 1 |
| 157 | 24,492 | 190 | 149 | 2 | 315 | 1 |
| 163 | 26,406 | 206 | 145 | 3 | 327 | 2 |
| 173 | 29,756 | 188 | 171 | 1 | 347 | 1 |
| 181 | 32,580 | 233 | 160 | 4 | 363 | 1 |

This covers 157,936 interior and 1,954 boundary classes. The fifth column counts classes of bound exactly two outside the symbol pairs.

Homogenizing in the quadratic coefficients by $a^{27}$ removes denominators. The boundary specializes up to units to $\lambda(t)q(t-1,y)$ or $\mu(t)q(t,y)$, with $q_{27}$ replacing the evaluation at double infinity. The mixed pair $\{0,\infty\}$ occurs only once. The boundary bound counts finite common factors with multiplicity plus the degree lost from 613 at infinity. This argument can use primitive linear factors in a splitting field and allows multiple roots to reduce to the same point.

An interior reduction with exactly one symbol root has two distinct rational residue roots. The actual roots of $K$ lift separately. At a lift of the nearby symbol root, the leading homogeneous term of the reversed adjacent determinant is the symbol tangent form times a unit. Its coprimality with the shifted difference rules out any contribution at infinity. If neither root is on the symbol, the top coefficient is already a unit. The cases $\overline K\mid\overline A^2$ are retained with the full degree-loss allowance. Thus every interior class off these pairs has bound at most two, and every interior class has bound at most eight. A bound of one forces the parameter to be rational whenever a defect exists, by the degree of the gcd over $\mathbb Q$.

All boundary bounds are at most 16. Only $[1:0:0]$ attains 16 except at 163, where $[0:0:1]$ does too. A primitive triple reduces to a projective point at every prime. Therefore $\delta\ge9$ forces the product $18\,029\,145\,786\,517$ of the six primes to divide $ac$, giving $B\ge4\,246\,075$. For $\delta=16$ the five primes other than 163 force $110\,608\,256\,359$ to divide both $b$ and $c$. Since a rational exception has $\kappa=0$, its minimum coefficient degree at minimum span is at least $623-16=607$.

## Height sieve and independent final prime

The submitted C++ enumeration reproduced 323,689,367 projected pairs, 3,211,365,082 lifts and 3,739 primitive survivors. The ordered file SHA-256 was **8abe1f529db2f2d9db21380a068f8e3bb08681330176cd446f7ea2f982bffff3**. The final pass at $1\,000\,000\,009$ reproduced its transcript.

I separately enumerated the full height box in the other coordinate order, scanning signed $c$ and then positive $a$. I tabulated the possible integer $b$ residues by multiplying each monic row by every nonzero scalar. I reversed the prime order and constructed the CRT lists by walking each product period from $-32\,768$ and looking up the two residues directly. A prime dividing either $a$ or $c$ was inactive. The product of the three smallest primes exceeds the height, so there were always at least two active primes. This produced the same 323,689,367 projected pairs, **1,959,433,907** lifts with the new ordering and exactly the same sorted list of 3,739 primitive triples.

My first independent implementation populated the paired CRT table before preparing all second-prime residue lists. A mismatch on small triples exposed this initialization error. I corrected the dependency order, reran the entire box and compared the complete lists. The submitted sieve needed no change.

As an independent final test I used $998\,244\,353$ and all three **raw** minors. For each of the 3,739 triples I counted the loss by repeated exact division of the original quadratic by the irreducible symbol factors. Both adjacent raw minors retained degree $1206-\kappa$, so no common characteristic-zero factor could disappear entirely at infinity. The gcd of all three raw minors was constant for every survivor. Counts at losses $0,2,4,6,8$ were $3\,541,99,96,2,1$. A raw gcd of one suffices because every normalized defect factor divides every raw minor.

The exhaustive claim concerns primitive quadratic coefficients with $a>0$, $c\ne0$, and $\max(a,|b|,|c|)\le32\,768$. Neither the local necessary conditions nor the earlier finiteness theorem establish that no rational exception exists outside that box.
