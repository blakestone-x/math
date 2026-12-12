# A two-adic difference law for generalized Franel numbers

**12 December 2026 · Follow-up.** The [follow-up paper](../Franel-row-limits/proof.pdf) compares normalized differences across rows. See also the [even-power theorem](../Franel-even-differences/README.md) and a [second audit of the original odd-power proof](../Franel-even-differences/odd-audit.md).

**12 December 2026 · Proof candidate for independent review.** [Manuscript](proof.pdf) · [Editable source](proof.tex) · [Exact certificate and direct tests](verify.py) · [Test output](verification.txt)

[Fabius Wiesner’s question](https://mathoverflow.net/q/496222) concerns how many factors of two divide sums of powers of binomial coefficients. The original fixed cutoff fails. The proposed result gives the exact replacement for every exponent in the question, including the single exceptional exponent in each row. It also compares arbitrary positive odd powers.

## Statement

For $q\ge4$ write $n=2^q-1$, $h=3q-3$ and $F_q(r)=\sum_{k=0}^n\binom{n}{k}^r$. For distinct positive odd integers $r,t$, the proposed theorem is

$$
\frac{F_q(r)-F_q(t)}{2^h(r-t)}\equiv 3(r+t-1)\pmod 8.
$$

In particular the difference has valuation $h+v_2(r-t)$. Put $M_q=n-h=2^q-3q+2$.

| Range | Proposed value of $v_2(F_q(1+2^m))$ |
|---|---|
| $1\le m<M_q$ | $3q+m-3$ |
| $m=M_q$ | $2^q+1$ |
| $m>M_q$ | $2^q-1$ |

Thus for fixed $m$ the formula in the original question holds from the first $q\ge4$ with $2^q-3q+2>m$ onward. For fifth powers it gives $3q-1$ at every $q\ge4$. The exceptional values at $(q,m)=(5,19)$ and $(10,996)$ are 33 and 1025. Page 5 treats the smaller binary rows. The even powers have valuation $q$ by the elementary split on page 2.

## Why the proof works if the steps hold

Alternating signs make the row antisymmetric. Subtract the exponent-one row and divide by the exponent difference before estimating its moments. The exponent-one error is a high finite difference, so it carries a factorial. The other terms preserve four moment estimates when the row doubles. This reduces the infinite argument to two small initial rows and bounds on the coefficients of convergent series.

The [earlier work](../Franel-prime-power-rows/README.md) tested the classification through $q=22$, and a [separate proof](../Franel-dyadic-cubes/README.md) treats cubes. Neither is an input to this induction.

## Checking the result

Run **python3 verify.py** with assertions enabled. The standard-library base computation verifies the seven coefficients and 32 initial moment degrees on page 5. Additional direct modular calculations check 3,159 pairs of odd exponents, 270 dyadic inputs, 81 even powers and seven triples just below, at and above the transition. The direct tests provide finite evidence only.

**Next review.** Reconstruct equations (2) and (3) coefficientwise. Evaluating the congruence only at individual odd exponents loses the precision needed to divide differences when exponents are close. Try a second proof using finite polynomial truncations throughout. Check prior literature before any novelty claim. No formal verification is claimed.
