# Dyadic binomial power sums: exact distance from the first power

**Lean verification.** The [unconditional exponent-pair theorem](AllRowExponentPair.lean) strengthens (1) to every pair of distinct positive odd exponents. See the [complete 29-module replay and scope](all-row-exponent-pair.md). The separate [complete binary equality proof](BinaryEqualityTie.lean) now also formalizes the tie for exponents \(2^m+1\) and provides the [exact piecewise order and replay](binary-equality-tie.md).

## Statement and scope

Set \(F_q(r)=\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^{r}\). For every integer \(q\ge2\) and odd integer \(r>1\),
\[
v_2\bigl(F_q(r)-2^{\,2^q-1}\bigr)=3q-3+v_2(r-1).
\tag{1}
\]
In particular, writing \(m=v_2(r-1)\) and \(e=2^q-1\), we have
\[
v_2(F_q(r))=\min(e,3q-3+m)
\quad\text{when }e\ne3q-3+m.
\tag{2}
\]
At equality (1) alone gives \(v_2(F_q(r))\ge e+1\). The [equality-case addendum](equality-case.md) proves the exact value \(e+2\) for Wiesner's exponents \(r=2^m+1\), completing the binary formula. This applies only to the rows \(2^q-1\).

Fabius Wiesner asked about \(r=2^m+1\) in [MathOverflow 496222](https://mathoverflow.net/q/496222), allowing a cutoff depending on \(m\). Equation (2) answers the fixed-\(m\) part affirmatively for every \(q\ge2\) with \(2^q>3q+m-2\). In particular \(v_2(F_q(5))=3q-1\) for all \(q\ge4\), exactly the next fixed-power target. The unrestricted cutoff \(q\ge5\) fails: for \(q=5,m=19\) the orders tie, and the equality-case addendum gives exactly 33 instead of 31. For \(q=5,m>19\) the valuation is 31 rather than the proposed \(12+m\). No claim is made about the odd-prime part of Wiesner's question.

The [Left to Solve entry](https://lefttosolve.com/p/mo-496222) concerns the original combined statement, not the reformulation (1). Genbox's [November 28 Lean refutation](https://github.com/lefttosolve2/open-math-agents/pull/31863) already disproved the uniform cutoff using \(q=5,m=20\). The contribution here is the exact centered valuation and the valid eventual result for every fixed \(m\), not the refutation of the uniform cutoff. The source question cites [Calkin's 1998 paper, Lemma 12](https://doi.org/10.4064/aa-86-1-17-26) for the weaker lower bound \(v_2(F_q(r))\ge q\). Deyi Chen reported finite cubic checks in a comment; the project's preceding [cubic manuscript](https://github.com/blakestone-x/math/tree/main/Franel-dyadic-cubes) handled that exponent via a factorial transform. The proof below uses a different centered transfer for all odd exponents. This is a proposed strengthening with exact finite certificates, not a claim of independent peer review or verified historical priority.

## 1. The coefficient norm and an averaging operator

Let \(\mathcal C\) be the ring of power series \(g(t)=\sum a_d t^d\) over \(\mathbf Q_2\) with \(v_2(a_d)\ge\lceil d/2\rceil\). Use the filtration \(2^h\mathcal C\), so a sum converges in that filtration if its tails tend to zero in the weighted coefficient norm. The ring is complete: a Cauchy sequence has coefficientwise limits with the same uniform weighted bounds. The product is closed since \(\lceil i/2\rceil+\lceil j/2\rceil\ge\lceil(i+j)/2\rceil\). Evaluation at \(\mathbf Z_2\) is well-defined and preserves the lower valuation bound. Translation by any \(c\in\mathbf Z_2\) preserves the ring and each filtration step: the coefficient of \(t^d\) is a convergent sum of terms \(\binom{i}{d}a_i c^{i-d}\) with \(i\ge d\). The same holds for substitution \(t\mapsto -t\) and \(t\mapsto 2t\). These rules justify all substitutions below in the weighted norm or by coefficientwise convergence.

Write \(y=2t+1\), with reflection \(\iota(t)=-1-t\). Let \(\mathcal C^-\) be the part odd under \(\iota\), and \(\mathcal O(g)=(g-g\circ\iota)/2\). For any \(h\), \(\mathcal O(2^h\mathcal C)\subseteq2^{h-1}\mathcal C^-\); if \(g\) is odd then \(\mathcal O(g)=g\).

Set \(Sg(t)=g(2t)+g(2t+1)\). Reflection interchanges its two terms up to composition with \(\iota\), so \(Sg\) is odd for odd \(g\). If \(g\in\mathcal C^-\), then
\[
Sg/4\in\mathcal C^-,\qquad
Sg/4\equiv\lambda(g)y\pmod{2\mathcal C},
\qquad
\lambda(g)=\frac{g'(0)+g'(1)}4\bmod2.
\tag{3}
\]
To see this, for \(d\ge1\) the coefficient of \(t^d\) in \(Sg\) is
\[
2^d\left(2a_d+\sum_{i>d}\binom{i}{d}a_i\right).
\]
For \(d\ge3\), division by 4 leaves valuation at least \(1+\lceil d/2\rceil\). For \(d=2\) the parenthesis is divisible by 4, giving the same bound. For \(d=1\) the parenthesis \(g'(0)+g'(1)\) is divisible by 4: \(2a_1,2a_2\) are divisible by 4 and each \(a_i\), \(i\ge3\), is divisible by 4. Thus the linear coefficient after division by 4 is even, and half of it reduces to \(\lambda(g)\). The constant coefficient \(b_0\) of \(Sg/4\) is determined by oddness: \(2b_0=-\sum_{d\ge1}(-1)^d b_d\). It is integral and agrees with \(b_1/2\) modulo 2. This proves (3), including its constant coefficient. The functions \(y\) and \(1/y\) belong to \(\mathcal C^-\) (for the inverse use the geometric expansion). Since their derivative sums are \(4\) and \(-2-2/9\), respectively, both have \(\lambda=1\).

## 2. The dyadic block product

Fix \(q\ge4\), \(N=2^q\). For integral \(j\) with \(0\le j<N/2\) put
\[
U(j)=\prod_{0\le i<j}\left(1-\frac{N}{2i+1}\right),
\qquad D(j)=1-\frac{N}{2j+1}.
\]
After the shift \(j=t+N/4\), these products are values of functions in \(1+2^{q-1}\mathcal C\) and \(1+2^q\mathcal C\), respectively. The assertion for \(D\) is immediate from the geometric series for \((2j+1)^{-1}\). For \(U\), use
\[
H_a(j)=\sum_{i<j}(2i+1)^{-a}
=\sum_{d\ge0}(-2)^d\binom{a+d-1}{d}\sum_{i<j}i^d
\quad(a\ge1).
\]
For each \(d\), the power sum \(\sum_{i<j} i^d\) is a polynomial of degree at most \(d+1\) with every coefficient of valuation at least \(-\lfloor\log_2(d+1)\rfloor\). Indeed expand \(i^d=\sum_{\ell=0}^d {d\brace\ell}(i)_{\underline\ell}\) in falling factorials using integer Stirling numbers, and sum \((i)_{\underline\ell}\) to \((j)_{\underline{\ell+1}}/(\ell+1)\) by finite differencing. For every positive integer \(L\),
\(\lfloor L/2\rfloor\ge\lfloor\log_2 L\rfloor\): for the dyadic block \(2^e\le L<2^{e+1}\), use \(2^{e-1}\ge e\) when \(e\ge1\), or check \(L=1\). Consequently
\[
d-\lfloor\log_2(d+1)\rfloor-\lceil(d+1)/2\rceil\ge-1.
\]
The left hand side grows without bound. This proves weighted convergence and \(H_a\in2^{-1}\mathcal C\), uniformly in \(a\), before and after shifting \(j\). The series \(L=-\sum_{a\ge1}N^aH_a/a\) converges and lies in \(2^{q-1}\mathcal C\), since \(qa-1-v_2(a)\ge q-1\) and this bound tends to infinity. Define \(U=\exp L\). Because \(v_2(a!)\le a-1\), the exponential converges and gives \(U-1\in2^{q-1}\mathcal C\). At each nonnegative integer \(j\) of interest, \(L(j)=\sum_{i<j}\log(1-N/(2i+1))\), by finite interchange. The standard exponential and logarithm identities on \(1+4\mathbf Z_2\) follow from the formal rational power series identities, with valid convergent evaluation; hence the exponential equals the specified finite product.

For \(r>1\) odd let \(m=v_2(r-1)\). In any \(\mathcal C\) expression,
\[
U^r-U\in2^{q-1+m}\mathcal C,\qquad
D^r-D\in2^{q+m}\mathcal C.
\tag{4}
\]
In fact if \(V=1+W\) and \(W\in2^h\mathcal C\), \(h\ge1\), expand \(V^{r-1}-1\); the \(k\)-th term has valuation in the filtration at least \(hk+m-v_2(k)\ge h+m\), using \(k\binom{r-1}{k}=(r-1)\binom{r-2}{k-1}\). Multiply by \(V\). This argument has no constants that grow with \(r\).

## 3. The alternating transfer

Define for \(g\in\mathcal C\)
\[
A_q^r(g)=\sum_{k=0}^{N-1}(-1)^k\binom{N-1}{k}^{r}g(k-N/2).
\]
The paired terms \(k,N-1-k\) show \(A_q^r(g)=A_q^r(\mathcal O(g))\), where the functional also evaluates rational-coefficient series in a filtration step with negative exponent. Put \(b(j)=\binom{N/2-1}{j}\). The product expression for the binomial coefficient gives
\[
\binom{N-1}{2j}=(-1)^j b(j) U(j),\qquad
\binom{N-1}{2j+1}=-\binom{N-1}{2j}D(j).
\tag{5}
\]
In the first line, the even factors of \(\prod_{i=1}^{2j}(1-N/i)\) equal \((-1)^j b(j)\); the odd factors give \(U\). The second formula is the ratio of adjacent binomial coefficients. The child coordinates are \(2t,2t+1\) when the parent coordinate is \(t=j-N/4\). As \(r\) is odd, using (5) in the alternating and ordinary sums gives
\[
A_q^r(g)=4A_{q-1}^r(L_q^r g),\quad
F_q(r)=N A_{q-1}^r(G_q^r),
\]
where
\[
L_q^r g=\frac14\mathcal O\left(U^r[g(2t)+D^r g(2t+1)]\right),
\qquad
G_q^r=\mathcal O\left(U^r\frac{1-D^r}{N}\right).
\]
For odd \(g\in\mathcal C\), \(L_q^r\) maps \(\mathcal C^-\) to itself when \(q\ge4\); by (3) the main term is \(Sg/4\), and the rest lies in \(2^{q-4}\mathcal C^-\) because \(U^r-1\in2^{q-1}\mathcal C\), \(D^r-1\in2^q\mathcal C\), and projection costs at most one power of two. In particular, modulo \(2\mathcal C\) at \(q\ge5\),
\[
L_q^r g\equiv\lambda(g)y,\qquad
(L_q^r-L_q^1)g\in2^{q-4+m}\mathcal C^-.
\tag{6}
\]
The second inclusion is (4) with projection and division by 4.

Also \(G_q^r\in\mathcal C^-\), and
\[
G_q^r\equiv r/y\pmod{2\mathcal C},\qquad
G_q^r-G_q^1\in2^{m-1}\mathcal C^- .
\tag{7}
\]
For the congruence, \((1-D^r)/N\equiv r/(2j+1)\pmod{2^q\mathcal C}\) by the binomial expansion, and multiplying by \(U^r\) changes it only in \(2^{q-1}\mathcal C\). Projecting costs at most one power; the projection of \(1/(2j+1)=1/(y+N/2)\) is \(y/(y^2-(N/2)^2)\), which is \(1/y\) modulo \(2^{2q-2}\mathcal C\) by the geometric series in \((N/2)^2/y^2\). For the difference, before division by \(N\) split it as \((U^r-U)(1-D^r)+U(D-D^r)\); by (4) both terms are in \(2^{q+m}\mathcal C\). Division and projection prove (7).

## 4. Propagation from one finite row

For \(q\ge4\), define linear functionals on the odd subspace
\[
B_q=A_q^1/4^q,\qquad
C_q^r=(A_q^r-A_q^1)/(4^q2^{m-1}).
\]
We prove that \(B_q\) takes even values, \(C_q^r\) takes integral values, and \(C_q^r(y)\) is odd, starting at \(q=4\). The base is established below. The transfer gives
\[
B_q(g)=B_{q-1}(L_q^1g),\qquad
C_q^r(g)=C_{q-1}^r(L_q^r g)
         +B_{q-1}\left(\frac{(L_q^r-L_q^1)g}{2^{m-1}}\right).
\]
By (6) the last argument is in \(2^{q-3}\mathcal C^-\), and \(L_q^r y\equiv y\pmod{2\mathcal C}\); hence all statements propagate for \(q\ge5\). Moreover \(C_q^r(1/y)\) is odd for \(q\ge5\), since \(L_q^r(1/y)\equiv y\pmod{2\mathcal C}\). For \(q\ge6\), (7) and the ordinary transfer give
\[
\frac{F_q(r)-F_q(1)}{N4^{q-1}2^{m-1}}=
C_{q-1}^r(G_q^r)+B_{q-1}\left(\frac{G_q^r-G_q^1}{2^{m-1}}\right).
\]
The first term is odd and the second even. The denominator has valuation \(3q-3+m\). Since \(F_q(1)=2^{N-1}\) by the binomial theorem, this proves (1) for \(q\ge6\).

## 5. Finite checks using only integer arithmetic

### Transfer base \(q=4\)

For \(B_4\), the alternating row \(15\) binomial functional on \(t^d\) is zero for \(d<15\), since the fifteenth finite difference of a polynomial of smaller degree is zero. For \(d\ge15\), the coefficient filter contributes at least \(2^8\), and the functional on \(t^d\) itself is even: the sixteen binomial coefficients are odd, and exactly eight of the coordinates \(t=k-8\) are odd. Hence \(B_4\) takes even values on all of \(\mathcal C\).

For \(C_4^r\), write \(r-1=2^m d_0\), with \(d_0\) odd, and \(s=2^{m-1}d_0\). For each odd \(a\) in row \(15\), put \(z=a^2-1\); \(8\mid z\). Then
\[
\frac{a^{r-1}-1}{2^{m-1}}
=d_0\sum_{h=1}^s\binom{s-1}{h-1}\frac{z^h}{h}
\equiv d_0\left(z+(s-1)z^2/2\right)\pmod{512},
\tag{8}
\]
because \(3h-v_2(h)\ge9\) for \(h\ge3\). For \(h\ge4\) one may use the general bound \(v_2(h)\le h-2\) and handle \(h=4\) explicitly. Formula (8) rests on the usual integer binomial expansion; fractions with odd denominator are interpreted modulo \(512\).

Set \(e_d=2^{\lceil d/2\rceil}\), \(a_k=\binom{15}{k}\), \(z_k=a_k^2-1\) and \(t_k=k-8\). The two lists of residues modulo \(512\) of
\[
e_d\sum_{k=0}^{15}(-1)^k a_k t_k^d z_k,
\quad
e_d\sum_{k=0}^{15}(-1)^k a_k t_k^d z_k^2/2
\qquad(0\le d\le8)
\]
are respectively
\[
(0,256,256,256,0,0,0,0,0),\qquad (0,0,0,0,0,0,0,0,0).
\]
Terms with \(d\ge9\) contribute zero modulo \(256\) already termwise, because \(e_d\) contributes five powers and \(z_k\) three. The table and (8) give integrality of \(C_4^r\) on \(\mathcal C\). For the odd \(y=1+2t\) the table gives \(d_0\cdot256\) modulo \(512\), proving oddness of \(C_4^r(y)\).

### The small rows \(q=2,3,4,5\)

For \(a_k=\binom{2^q-1}{k}\), each \(a_k\) is odd (as the product for \((-1)^k a_k\) has only factors \(1-2^q/i\) in \(1+2\mathbf Z_2\)). Use the exact sum in (8), without signs and with an additional multiplier \(a_k\). For \(P=2^{3q-1}\), terms with \(h\ge5\) vanish modulo \(P\), since \(3h-v_2(h)\ge14\) for \(h\ge5\) (check \(5,6\), then use \(v_2(h)\le h-2\)). The residues of \(\sum_k a_k z_k^h/2^{v_2(h)}\pmod P\) for \(h=1,2,3,4\) are
\[
\begin{array}{c|r|rrrr}
q&P&1&2&3&4\\\hline
2&32&16&0&0&0\\
3&256&128&0&0&0\\
4&2048&1024&0&0&0\\
5&16384&8192&0&0&0
\end{array}
\]
The omitted odd denominator for \(h=3\) is a unit, so a zero residue stays zero. Thus \((F_q(r)-F_q(1))/2^{m-1}\) is congruent to \(2^{3q-2}\) modulo \(2^{3q-1}\), because \(d_0\) is odd. This proves (1) for all four rows.

The two residue tables and row checks are finite computations; the attached Lean certificate verifies those tables only, not the infinite 2-adic transfer. An independent Python checker uses direct binomial coefficients.

## Replay

Place the companion sources beside this manuscript as `FiniteCertificates.lean` and `verify_bases.py`. Run:

```sh
lean --version
lean -j1 FiniteCertificates.lean
python3 -B verify_bases.py
```

The tested compiler was stock Lean 4.24.0, commit `797c613eb9b6d4ec95db23e3e00af9ac6657f24b`. No Mathlib, `native_decide`, or additional trusted axioms are needed for the checks. Each of the seven printed axiom reports states that the declaration does not depend on any axioms. The Python script prints the signed residue lists and the four small-row lists above, using a different implementation of the binomial coefficients (`math.comb` instead of Pascal recursion).
