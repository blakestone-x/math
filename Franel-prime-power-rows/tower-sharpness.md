# Sharp Franel tower increments at exponent two

Let \(1\le a<p\) and \(p\ge5\) be prime. Write
\[
F_m(r)=\sum_{k=0}^m\binom mk^r,\qquad
L_q=(1-2ap^q)\frac{F_{ap^q-1}(2)}{p^q},\qquad
H_p=\sum_{i=1}^{p-1}i^{-2}\in\mathbb Z_p .
\]
All inverse powers are of \(p\)-adic units. The inverse-square sum is zero modulo \(p\).

**Theorem.** For every \(q\ge1\), putting \(B_{q-1}=\binom{2ap^{q-1}}{ap^{q-1}}\), we have
\[
\frac{L_q-L_{q-1}}{p^{3q}}\equiv
 \frac{a^4}{2}B_{q-1}\frac{H_p}{p}\pmod{p^{1+v_p(B_{q-1})}}.
\]
In particular if \(H_p\not\equiv0\pmod{p^2}\) then \(v_p(L_q-L_{q-1})=3q+\mathbf{1}_{2a\ge p}\) at every level. If \(H_p\equiv0\pmod{p^2}\) then the valuation is at least \(3q+1+\mathbf{1}_{2a\ge p}\). The increment has valuation exactly \(3q\) for \(p=5,a=1\), for every \(q\), so the uniform \(p^{3q}\) rate cannot be improved.

## Proof

For \(N=ap^q\), Vandermonde's identity gives
\[
L_q=-\frac{a}{2}\binom{2N}{N}.
\]
The exact ratio \(\binom{2N}{N}/B_{q-1}\) is \(\prod_{1\le i<N,\ p\nmid i}(1+N/i)\), by canceling the factors for indices divisible by \(p\) in the product expression for \(\binom{2N}{N}\). Write \(S_j(N)=\sum_{1\le i<N,\ p\nmid i}i^{-j}\). Modulo \(p^{2q+1}\), substituting \(i\mapsto N-i\) gives
\(2S_1(N)\equiv -N S_2(N)-N^2 S_3(N)\).
Here \(S_3(N)\equiv0\pmod p\), because all nonzero residues occur equally often and \(p-1\) does not divide 3. Expanding the \(p\)-adic logarithm of the ratio now gives
\[
 \log\!\left(\binom{2N}{N}/B_{q-1}\right)
 \equiv -N^2 S_2(N) \pmod{p^{3q+1}}.
\]
Indeed the two terms of degrees one and two both contribute \(-N^2 S_2(N)/2\). The degree-three term vanishes by \(S_3(N)\equiv0\), and for \(k\ge4\) one has \(kq-v_p(k)\ge3q+1\).

We next show \(S_2(N)\equiv a p^{q-1}H_p\pmod{p^{q+1}}\). For \(q\ge2\), split the units below \(p^q\) into translates \(i+j p^{q-1}\), \(0\le j<p\), of the units below \(p^{q-1}\). In the inverse-square expansion the linear correction vanishes at the desired precision: it has a factor \(p^{q-1}(\sum j)S_3(p^{q-1})\). All quadratic terms vanish for \(q\ge3\) since \(2q-2\ge q+1\); for \(q=2\) they vanish using \(\sum j^2\equiv0\pmod p\). Terms of degree at least three have valuation at least \(3q-3\ge q+1\). This proves \(S_2(p^q)\equiv pS_2(p^{q-1})\pmod{p^{q+1}}\), hence by induction \(S_2(p^q)\equiv p^{q-1}H_p\). Shifting the full blocks of length \(p^q\) below \(N\) gives the factor \(a\), with linear corrections divisible by \(p^{q+1}\) again using \(S_3(p^q)\equiv0\pmod p\).

The logarithm is now \(-a^3 p^{3q}(H_p/p)\) modulo \(p^{3q+1}\). Exponentiating does not affect this leading term. Multiply the resulting ratio-minus-one by \(-a B_{q-1}/2\) to obtain the congruence, keeping the extra \(v_p(B_{q-1})\) digits. The formula \(v_p(B_{q-1})=\mathbf{1}_{2a\ge p}\) follows directly from Legendre's factorial formula: the only possible carry under doubling occurs in the base-\(p\) digit \(a\). Finally \(H_5\equiv20\pmod{25}\), so \(H_5/5\equiv4\pmod5\).

The product congruence is a specialization of the Jacobsthal type; no novelty claim is made for it. Its application here is to give an exact sharpness statement for the normalized Franel tower. The [direct modular replay](verify_tower_sharpness.js) checks the product ratio without logarithms or harmonic-power lifting.
 In 340 ratio checks, both tests at (p=16843) had zero leading term as predicted by (H_pequiv0pmod{p^2}).
