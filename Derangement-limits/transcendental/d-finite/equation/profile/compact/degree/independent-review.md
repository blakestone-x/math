# Independent review of minimum degree after arbitrary filtering

**PASS · 13 December 2026 · AI-assisted internal review**

I found no blocking mathematical error in the [degree theorem and its certificates](../Derangement-limits/transcendental/d-finite/equation/profile/compact/degree/README.md). I checked the determinant formula for arbitrary complex filters, the generic assertion, the linear classification and the integer-filter calculations. I used the [preceding span theorem and indicial table](../Derangement-limits/transcendental/d-finite/equation/profile/compact/proof.pdf), and the expanded 28 polynomials with SHA-256 **4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688**. I did not repeat the analytic decomposition or the original span proof.

## Why the formula gives the minimum

1. For $H=z^uDK$ the recurrence on the unshifted filtered sequence is $(W/K)(R/D)$. Right multiplication by $DK$ produces $WR$ in the lag ring. It matters that the coefficient in row $i$ is evaluated at $t-i$. Translation back to $t=N-u$ preserves degree. Multiplication by a fixed nonzero lag polynomial preserves every order of common vanishing in $t$, by specialization after dividing out that power. The inherited lower span bound forces both extremes. Two independent shortest recurrences would allow elimination of the last lag over $\mathbb C(t)$, contradicting that bound. A primitive relation in the resulting one-dimensional space generates its polynomial relations by Bézout.
2. At a nonzero root $\alpha$ of $K$ of multiplicity $k$, the jet basis $(t-z\partial_z)^j$ has determinant independent of $t$. The transformed columns are $\alpha^i b_{\alpha,j}(t-i)$. In a determinant, contributions with coincident powers of $i$ within this group vanish. The first possible order uses $0,\ldots,k-1$, costing $\binom{k}{2}$ degrees. Its coefficient contains the determinant of $\binom{603+j-m_\alpha}{r}$ for these $j,r$, nonzero since the arguments are distinct. The remaining confluent Vandermonde is invertible on either consecutive range of $f$ rows. This proves the endpoint degrees $603(f+1)-\kappa$ even at repeated symbol roots. At $f=0$ it reduces to the primitive operator itself.
3. The triangular row replacement in Section 6 removes $\Delta_f=\prod_{i<f}G(t-i)$ from all full maximal minors simultaneously. Expanding minors containing the first and last lag gives two gcds whose quotients by $\Delta_f$ are $\lambda(t)$ and $\mu(t-f+1)$, up to scalars. Their root sets are disjoint. The induction uses polynomial divisibility, so overlaps between translated factors of $G$ would cause no difficulty. The resulting rows have full rank at every finite specialization. Consequently the remaining common vanishing of $W/\Delta_f$ equals the content of the reduced maximal minors, including multiplicity. This confirms $\delta\ge0$ and the minimum $603+10f-\kappa-\delta$.
4. For algebraically independent residual roots, a putative rank drop at an algebraic $\tau$ contradicts the independence of the specialized full rows. If $\tau$ is transcendental, extend $\{\tau\}$ by $f-1$ roots using exchange. Divisibility by the monic polynomial of these roots then leaves two generators. At the specialization $F=z^{f-1}$ the first $f-1$ pivots are triangular. The quotient pair is $q(t-f+1,z),zq(t-f,z)$. One has full degree 28, so homogenization introduces no common projective root when the affine gcd is one. I also tested coprimality at the shifted argument pairs starting at 82, 271828 and 314159 modulo 998244353. Thus the final root imposes an independent condition. The degree-fixed endpoints make the full-content test open by reduction modulo one endpoint. This proves a nonempty Zariski open set for every fixed $f$.

## Linear exceptional locus

The transitions between affine and projective roots are essential. Away from the leading symbol $A$, normalizing $h$ locally to a monic polynomial identifies the order of $J/B$ with a determinant order. Its specialized nullity gives a lower bound on the order, including at roots of $B$. At the symbol roots, scaling the reversed Sylvester columns removes $m(m+1)$ powers. A common finite root forces another loss by a null vector supported on the high columns, using the last column for a zero root. This separates the genuine affine exceptions from degree loss at infinity in $t$.

I checked the evaluation orders at both lag endpoints. At zero the seven common evaluations give 28 powers and the derivative column at 2 adds one. At infinity the integer and half-integer evaluations give 18 and the derivative column at 68.5 adds one. The latter needs $G(69.5)\ne0$. The final script tests $139/2$ explicitly. I confirmed that the monic gcd has values 186621231 at $139/2$ and 787794633 at 1 modulo 998244353.

I independently reconstructed $J$ and $B$ over $p=998244353$. I used the monic gcd of $q_0(t),q_{27}(t-1)$ for $G_*$, computed both resultants directly against the unreduced second polynomial, and sampled $z=17\omega^j$ with $\omega=3^{(p-1)/32768}$ and $0\le j<32768$. All required initial degrees survived. An inverse number-theoretic transform followed by division of coefficient $i$ by $17^i$ gave the polynomials. I checked five off-grid evaluations.

| Quantity | Independent result |
|---|---:|
| $\deg J,\deg B,\deg C$ | 32543, 15418, 74 |
| Remainder of $J$ modulo $z^{29}BC$ | 0 |
| $\deg E$ | 17022 |
| $\deg\gcd(E,E')$, $\deg\gcd(E,zARB)$ | 0, 0 |
| $\deg\gcd(E,z^p-z)$ at this prime | 3 |

The monic quotient in ascending comma-separated residues with final LF has SHA-256 **f5931f4affad968a44358a19d90193c913173c7e2d97fd80102df417e19e70e9**. Three roots in this residue field are compatible with no rational roots. The submitted prime $1000000009$ gives zero roots and a unit leading coefficient, so every rational root would yield a contradiction there. Degree preservation and squarefreeness certify exactly 17,022 nonzero complex exceptions, each with $\delta=1$.

I also reduced the symbol over $998244353$, working in a separate field for each irreducible factor. I evaluated the coefficients of the two already translated rows by Horner's rule at a root. The resulting polynomials in $t$ were coprime in every case. Their degrees were 602 at 15 simple roots, 601 at four double roots and 599 at the quadruple root. The respective minimum degrees are 612, 611 and 609 after the 593-degree cancellation.

## Direct coefficient solves and damaged filters

I replaced the remainder map by a larger linear system, still at $998244353$. Its columns are the lag-coefficient vectors of $P_0,\ldots,P_f$ and $z^jK$ for $0\le j\le27$. Eliminating the $K$ columns by polynomial division recovers the smaller system up to nonzero constants. Deleting the column for $K$ or $z^{27}K$ gives the two endpoint determinants for the quotient. I divided by the translated monic factors of $G$ and recovered the two polynomials by inverse transforms on 2,048 points, again with multiplier 17. Both endpoint degrees attained the bound and both endpoints were coprime in each row.

| Filter | $f$ | $\kappa$ | Span | Degree |
|---|---:|---:|---:|---:|
| $R+1$ | 43 | 0 | 70 | 1033 |
| $z^{43}R(1/z)$ | 25 | 0 | 52 | 853 |
| $R-288z^{43}$ | 42 | 0 | 70 | 1023 |
| $R^2$ | 43 | 22 | 27 | 1011 |

For the residuals I set the coefficient of $P_0$ to one and solved the remaining square system at $t=N-u$. Multiplying the resulting quotient by $R/D$ gave the lag vector. Against the moment expansion I found zero residuals at 150, 512 and 1024 for all 28 submitted filters and these four additional filters. Replacing each $H$ by $H+z^3$ while keeping its vector broke all 96 checks. For $R(z)(z+1)^2(2z-1)$ at 512 the original residual and the five controls from the paper gave, in order, $0,765380584,929059236,710596413,567636460,483063004$ modulo $998244353$.

## Replay and scope

With python-flint 0.9.0 and assertions enabled I replayed both submitted transcripts byte for byte, including all 84 rational residuals and the monic exceptional polynomial digest. I rebuilt the eight-page PDF. The final calculator guards against requesting more interpolation nodes than the size of the residue field. This guard is inactive in every recorded example. The final command-line cases $R(z)(z+1)$ and $R(z)(z^5-1)$ returned $(27,609)$ and $(27,651)$.

The tests of residuals check implementations. The unbounded claim depends on the determinant and specialization arguments and the earlier results listed above. This review concerns eventual recurrences. It gives no general starting index, no classification of the quadratic exceptional locus and no external or formal certification.
