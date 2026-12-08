# Exact exponent distance and the exceptional 2-adic parameters

Write \(F_q(r)=\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^r\). This follows [the centered dyadic transfer](README.md) and its [equality-case addendum](equality-case.md) for [Wiesner's question](https://mathoverflow.net/q/496222). The earlier answers at \(r=2^m+1\) are unchanged. All statements here concern binary dyadic rows, not other rows or primes.

**Exponent-isometry theorem.** If \(q\ge2\) and \(r,s\) are unequal positive odd integers, then
\[
 v_2(F_q(r)-F_q(s))=3q-3+v_2(r-s).
\tag{P}
\]

**Exceptional-parameter theorem.** For \(q\ge3\), put \(e=2^q-1\) and \(m=e-3q+3\), the unique exponent valuation at which the orders in the main manuscript tie. There is a unique \(d_q^*\in\mathbf Z_2\) with \(F_q(1+2^m d_q^*)=0\), using the analytic extension in the proof below. It is odd and satisfies \(d_q^*\equiv5\pmod8\). For any positive odd integer \(d\),
\[
 v_2(F_q(1+2^m d))=e+v_2(d-d_q^*).
\tag{H}
\]
In particular, the valuation is \(e+1\) for \(d\equiv3,7\pmod8\); \(e+2\) for \(d\equiv1\pmod8\); and at least \(e+3\) for \(d\equiv5\pmod8\). Formula (H), with a unique binary root obtained one digit at a time, gives its exact value also in the last class. There is no positive integral root, since all summands are positive there.

## 1. Generalizing the centered transfer to two exponents

We use the definitions \(\mathcal C,\mathcal C^-,\mathcal O,A_q^r,L_q^r,G_q^r,y\) of the main manuscript. First fix \(r>s\ge1\) odd, let \(h=r-s\), and put \(\ell=v_2(h)\ge1\). The binomial argument of its (4) gives
\[
U^r-U^s\in2^{q-1+\ell}\mathcal C,\qquad
D^r-D^s\in2^{q+\ell}\mathcal C.
\]
Indeed factor \(U^s,D^s\), respectively, and expand the exponent \(h\). As in (6), for \(g\in\mathcal C^-\),
\[
(L_q^r-L_q^s)g\in2^{q-4+\ell}\mathcal C^-.
\tag{8}
\]
We also need the slightly sharper comparison
\[
G_q^r-G_q^s\in2^\ell\mathcal C^-\qquad(q\ge4).
\tag{9}
\]
To check it, write \(H=(2j+1)^{-1}\in\mathcal C\) and \(D=1-NH\). The binomial expansion and \(v_2\binom{h}{i}\ge\ell-v_2(i)\) give
\[
(D^h-1)/N\equiv-hH\pmod{2^{q+\ell-1}\mathcal C}.
\]
For \(i\ge2\) the error bound is \((i-1)q+\ell-v_2(i)\ge q+\ell-1\); this follows from \(v_2(i)\le i-1\). Multiplying by \(D^s=1\bmod 2^q\mathcal C\) preserves the congruence. Split the numerator of the difference of the two \(G\)-expressions before projection as
\[
(U^r-U^s)(1-D^r)+U^s(D^s-D^r).
\]
After division by \(N\) this is \(hH\bmod 2^{q+\ell-1}\mathcal C\). Projecting with \(\mathcal O\) loses at most one power of two on the error, and \(\mathcal O(H)\in\mathcal C^-\) by the explicit rational formula in the main proof. This proves (9).

Use
\[
 B_q^s=A_q^s/4^q,\qquad
 C_q^{r,s}=(A_q^r-A_q^s)/(4^q2^{\ell-1}).
\]
For every \(q\ge4\), \(B_q^s\) has integral values on \(\mathcal C^-\): for \(s=1\) we already proved evenness, and otherwise \(B_q^s=B_q^1+2^{v_2(s-1)-1}C_q^{s,1}\) by the main theorem's transfer lemma, where \(C_q^{s,1}\) is integral. We next prove that \(C_q^{r,s}\) is integral and \(C_q^{r,s}(y)\) is odd.

For the base \(q=4\), use the existing signed tables \(U,W\) modulo \(512\). For \(b=\binom{15}{k}\) put \(z=b^2-1\), \(t=(s-1)/2\), and \(x=h/2\). The normalized difference is
\[
 \frac{b^r-b^s}{2^{\ell-1}}=
 b(1+z)^t \,\frac{h}{2^\ell}
 \sum_{j=1}^{x}\binom{x-1}{j-1}\frac{z^j}{j}.
\]
Modulo \(512\), truncating the last sum at \(j=2\) is valid by \(v_2(z)\ge3\). Multiplication by \((1+z)^t\) changes the coefficient of \(z^2/2\) from \(x-1\) to \(x-1+2t\), plus a possible \(z^3/2\) term (all other errors are \(0\bmod512\)). This possible term is \(0\bmod256\) even without further factors. For \(y=1+2(k-8)\) its constant component cancels upon signed summation by reflection, and its linear component has a factor 2, killing it modulo \(512\). Thus the signed tables still give \(256\)-divisibility on every monomial multiplied by its coefficient filter, and exactly residue \(256\) on \(y\). At degrees \(\ge9\) the earlier coefficient-filter tail bound is unchanged. This proves the assertions at \(q=4\).

For \(q\ge5\), the recursion is
\[
C_q^{r,s}(g)=C_{q-1}^{r,s}(L_q^r g)+B_{q-1}^s\left(
\frac{(L_q^r-L_q^s)g}{2^{\ell-1}}\right).
\]
By (8) the last argument is in \(2^{q-3}\mathcal C^-\), so that term is even. As in the main proof, \(L_q^r\) sends \(y\) and \(1/y\) to \(y\bmod2\mathcal C\). Integrality and oddness on \(y\) therefore propagate; oddness on \(1/y\) holds for \(q\ge5\).

Finally at \(q\ge6\), the normalized ordinary difference is
\[
\frac{F_q(r)-F_q(s)}{2^q4^{q-1}2^{\ell-1}}
=C_{q-1}^{r,s}(G_q^r)+B_{q-1}^s\left(\frac{G_q^r-G_q^s}{2^{\ell-1}}\right).
\]
The first term is odd by \(G_q^r\equiv1/y\bmod2\mathcal C\). The second is even by (9) and integrality of \(B_{q-1}^s\). This proves (P) for \(q\ge6\).

## 2. Small rows for the pair statement

For \(q=2,3,4,5\), let \(b_k=\binom{2^q-1}{k}\), \(z_k=b_k^2-1\), \(P=2^{3q-1}\). Expand the normalized difference at each \(k\) by the formula above. At total degree \(j\) in \(z_k\), the denominator's two-part is at most \(2^{\lfloor\log_2 j\rfloor}\): before collecting terms every denominator is the integer \(i\) from \(z_k^i/i\), with \(i\le j\), and the remaining factors are integral. The coefficient of \(z_k\) is \(h/2^\ell\), which is odd. For total degree \(j\ge5\), the symmetric row gives an additional factor of 2 after summing, so these terms have valuation at least \(3j+1-\lfloor\log_2 j\rfloor\ge14\), beyond all four working precisions. (The bound is 14 at \(j=5\) and strictly increases.) The table of
\[
 \sum_k b_k z_k^j/2^{\lfloor\log_2 j\rfloor}\pmod P,
 \qquad j=1,2,3,4,
\]
is respectively \((P/2,0,0,0)\) in each row. The only stronger entry than the four original small tables is the division by 2 at \(j=3\). The attached Lean and Python checks evaluate all entries directly. It follows that \((F_q(r)-F_q(s))/2^{\ell-1}\equiv P/2\bmod P\), proving (P). If \(r<s\), reverse the pair.

## 3. Analytic extension and lifting

In fact, for every \(q\ge2\) and every \(m\ge1\) define
\[
 J_{q,m}(d)=
 \frac{\sum_k b_k \exp(d\log(b_k^{2^m}))-F_q(1)}{2^{3q-3+m}},
 \quad d\in\mathbf Z_2,\quad b_k=\binom{2^q-1}{k}.
\tag{10}
\]
All \(b_k\) are odd. The logarithm and the exponential converge, as \(b_k^{2^m}\equiv1\bmod2^{m+2}\). For example this congruence follows from squaring \(b_k^2\equiv1\bmod8\) repeatedly; the exponential is a convergent power series on the whole closed disk \(d\in\mathbf Z_2\). For nonnegative integral \(d\) this expression agrees with ordinary powers. In particular \(J_{q,m}(0)=0\). On distinct nonnegative integers \(d_1,d_2\), (P) implies
\[
 v_2(J_{q,m}(d_1)-J_{q,m}(d_2))=v_2(d_1-d_2).
\]
By continuity and density of the nonnegative integers in \(\mathbf Z_2\), \(J_{q,m}\) takes integral values on the full disk and the same equality holds for all distinct \(d_1,d_2\in\mathbf Z_2\): the valuation of a nonzero difference is stable along sufficiently close approximants. Therefore the induced maps modulo \(2^k\) are well-defined injections and hence bijections of the finite residue sets. Their compatible inverses show that \(J_{q,m}\) is onto \(\mathbf Z_2\). Its derivative is a unit at every \(d\): difference quotients for nonzero dyadically small increments lie in the closed set \(\mathbf Z_2^\times\), and the analytic derivative is their limit.

In the tie \(e=3q-3+m=2^q-1\), the normalized \(F_q\) is \(1+J_{q,m}(d)\). There is exactly one \(d_q^*\) mapping to zero. It is odd because \(J_{q,m}(0)=0\) and the map is bijective modulo 2. Equation (H) is the isometry applied to \(d_q^*\). One may compute \(d_q^*\bmod 2^k\) by starting at \(d_1=1\), then setting
\[
 d_{i+1}=d_i+2^i\left(\frac{1+J_{q,m}(d_i)}{2^i}\bmod2\right).
\]
The isometry implies that adding \(2^i\) toggles precisely the \(i\)-th bit of the normalized value modulo \(2^{i+1}\), proving this lift rule.

## 4. The first three bits

At the tie, \(J_{q,m}(1)\equiv3\bmod8\) by the equality-case addendum. To find all residues, put \(w_k=b_k^{2^m}-1\); the binomial expansion of (10) at integral \(d\ge0\) has coefficients \(\sum_k b_k w_k^j/2^e\) in front of \(\binom d j\). If \(q\ge5\), each \(w_k\) is in \(2^{m+2}\mathbf Z_2\) and \(2(m+2)\ge e+3\): substituting \(e=m+3q-3\) reduces this to \(m\ge3q-4\), valid at \(q=5\) (\(m=19\)) and increasing thereafter. Thus all coefficients with \(j\ge2\) vanish modulo 8, and \(J_{q,m}(d)\equiv3d\pmod8\).

For \(q=4\), \(m=6,e=15\). Degrees \(j\ge3\) vanish termwise beyond \(e+3\); the degree-two numerator is \(0\bmod 2^{18}\) by the attached finite check. Hence the same linear rule holds. For \(q=3\), \(m=1,e=7\). Terms \(j\ge3\) vanish after pairing the symmetric row, which gives valuation at least \(3j+1\ge10=e+3\). The first two coefficient numerators are \(384\) and \(512\bmod 2^{10}\), respectively, by the attached finite check. Consequently
\[
 J_{3,1}(d)\equiv 3d+4\binom d2
 \equiv d+2(d\bmod2)\pmod8.
\]
Both congruence rules extend to all \(d\in\mathbf Z_2\) by continuity. The unique odd residue solving \(1+J(d)\equiv0\pmod8\) is 5 in both cases. Evaluating the other odd residues proves the stated trichotomy.

## Replay

Run `lean -j1 PairCertificates.lean` with stock Lean 4.24.0 and `python3 -B verify_pairs.py`. The Lean file checks seven finite statements and prints that all are axiom-free. The Python checker uses direct binomials, and independently evaluates the eight \(d\bmod8\) values at \(q=3,4\). The signed \(q=4\) tables and the all-row statement \(J_{q,m}(1)\equiv3\bmod 8\) at the tie are supplied by the main manuscript and equality addendum respectively. The infinite isometry and analytic lifting are proved above, not formalized in Lean.
