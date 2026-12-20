# Optimized matching-deficiency transfer for Boyer comparisons

Given a finite simple graph \(G\) of order \(n\), let \(d=n-2\nu(G)\) be the number of vertices uncovered by a maximum matching. **Finite applications:** if \(n\ge500\), \(d\ge .03n\), and \(\delta(G)\ge5\), all ordinary Boyer path inequalities hold. If \(n\ge1000\), \(d\ge .07n\), and \(\delta(G)\ge4\), all ordinary inequalities hold. For the corresponding rooted statements, only each eligible actor must satisfy the degree floor; the suppressed root has no degree requirement. These are matching-structure reductions, not a complete minimum-degree-four or minimum-degree-five result.

Use the prior proof's Tutte–Berge parity fort. Choose a deletion set \(A\) with \(s=|A|\) and \(q=s+d\) odd components of \(G-A\). Map the \(q\) indicators of components linearly over \(\mathbb F_2\) to the \(s\) parities of their selected-union neighbor counts at \(A\). Every nonzero word of the kernel lifts to a nonempty fort (remaining vertices outside \(A\) see zero neighbors in the union). Its seed-avoiders fail ordinarily, hence also rooted.

For an integer \(1\le u\le d\), constrain the \(d-u\) largest odd components not to be chosen. This leaves a lift code of dimension \(\ge u\), supported on at most
\[
 B\le (n-s)\frac{s+u}{s+d}
\]
vertices, because the removed components contain at least their fraction \((d-u)/q\) of the total odd-component order, and that total is at most \(n-s\). A uniformly chosen nonzero codeword has expected weight at most \(\frac{2^{u-1}}{2^u-1}B\): for a code of dimension \(v\ge u\) an active coordinate is one in \(2^{v-1}\) of its \(2^v-1\) nonzero codewords, and \(2^{v-1}/(2^v-1)\) decreases in \(v\). Thus a nonzero word has weight at most that bound.

Put \(x=s/n,\ h=u/n,\ \rho=d/n\). For \(h<\rho\), put \(y=x+h,\ r=\rho-h>0,\ A_0=1+h\). As \(y+r>0\),
\[
 \frac Bn\le \frac{(x+h)(1-x)}{x+\rho}
 =\frac{y(A_0-y)}{y+r}
 =A_0+2r-(y+r)-\frac{r(A_0+r)}{y+r}
 \le (\sqrt{1+\rho}-\sqrt{\rho-h})^2.
\]
This is AM–GM in the two last terms; the resulting bound decreases with \(\rho\) and increases with \(h\) (the square-root difference is positive and decreases with \(\rho\)). In the degree-five case choose \(u=5\), \(h\le .01\). Since \(\sqrt{1.03}<1.015\) and \(\sqrt{.02}>.1414\) by squaring, fort size is at most \(\frac{16}{31}(.8736)^2 n<.409n\). In the degree-four case choose \(u=7\), \(h\le .007\). Since \(\sqrt{1.07}<1.0345\), \(\sqrt{.063}>.2509\), fort size is at most \(\frac{64}{127}(.7836)^2 n<.31n\). All comparisons just cited are exact rational arithmetic.

If a fort has size at most \(\alpha n\), then at rank \(k>\alpha n\) the count of its \(k\)-element seed avoiders is at least \(\binom{n-k}{k}\), by monotonicity in the upper argument, and the claim is trivial if \(2k>n\). This covers both the ordinary benchmark \(\binom{n-k-1}{k}\) and the rooted benchmark \(\binom{n-k}{k}\). For degree five, cite [4080 ordinary low band](https://github.com/blakestone-x/math/blob/9a76ef2080b1a5e616477b01947d2cd9517e26c3/Zero-Forcing/minimum-five-local-four-cycle-4080/uniform-low.md) and [4080 eligible-root low band](https://github.com/blakestone-x/math/blob/9a76ef2080b1a5e616477b01947d2cd9517e26c3/Zero-Forcing/minimum-five-local-four-cycle-4080/rooted-low.md) through \(.409n\); for degree four cite [4085 ordinary and eligible-root low band](https://github.com/blakestone-x/math/blob/9a76ef2080b1a5e616477b01947d2cd9517e26c3/Zero-Forcing/degree-four-factor-transfer-4085/uniform-low.md) through \(.31n\). No prior matching-deficiency corollary in those low-band proofs.

More generally, whenever a class has the appropriate low band \(\alpha\in(0,1/2)\), any fixed deficiency fraction satisfying
\[
              \rho>\frac{(1-2\alpha)^2}{8\alpha}
\]
gives all ranks for sufficiently large \(n\), because this is the exact rearrangement of \(\frac12(\sqrt{1+\rho}-\sqrt{\rho})^2<\alpha\). First choose a fixed large \(u\) so the nonzero-word multiplier is close enough to \(1/2\), then let \(n\) be large enough that \(h=u/n\) preserves the strict inequality. The threshold is a sufficient one from this method, not a lower bound on actual matching deficiency, and it addresses neither very small deficiency nor a full degree floor. The proof depends on the classical Tutte–Berge formula and the audited parity-fort construction, not a finite graph census.


The general parity argument and both finite degree applications were independently checked internally, including the scope of the low-band premises.
