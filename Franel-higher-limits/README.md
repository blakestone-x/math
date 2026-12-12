# Two stable bits per step after combining binary Franel rows

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

[Seven-page manuscript](proof.pdf) · [TeX source](proof.tex) · [Finite certificate](check.py) · [Recurrence audit](recurrence.py) · [Expected output](checks.txt)

For distinct nonnegative integers $r,t$ of the same parity, put $N=2^q$ and

$$
F_q(r)=\sum_{k=0}^{N-1}\binom{N-1}{k}^r,\qquad
U_q=\frac{F_q(r)-F_q(t)}{2^{h(q)}(r-t)}.
$$

Use $h(q)=3q-3$ for odd pairs and $h(q)=q+1$ for even pairs. The [earlier row theorem](../Franel-row-limits/README.md) gives $v_2(U_q-L)=q-1$ for $q\ge5$, where $L=\lim U_q$. The new argument independently recovers this law and the [odd one-row congruence](../Franel-dyadic-differences/README.md) for arbitrarily close exponents.

## Proposed theorem

For **every odd pair** and $q\ge5$,

$$
v_2(U_{q+2}-3U_{q+1}+2U_q)=2q-4,
\qquad v_2(2U_q-U_{q+1}-L)=2q-4.
$$

For example, with $(r,t)=(1,3)$, rows 10 and 11 give $U_{10}\equiv58953$ and $U_{11}\equiv8265$ modulo $65536$. Their combination gives $L\equiv44105\pmod{65536}$. The first 16 bits are exact, and the next bit of $2U_{10}-U_{11}$ differs from that of $L$.

For **both parities** there is an asymptotic expansion to each fixed order in $N$. In particular,

$$
U_q=L+AN+BN^2+R_q,\qquad
B=\lim_{q\to\infty}\frac{U_{q+2}-3U_{q+1}+2U_q}{6N^2}.
$$

Here $v_2(L)=0$ and $v_2(A)=-1$. The coefficients are restricted two-adic series in the half-exponents $z,w$, where $(r,t)=(e+2z,e+2w)$ and $e$ is 0 or 1.

| Parity | Second coefficient | Remainder |
|---|---|---|
| Odd | $v_2(B)=-5$ | $v_2(R_q)\ge3q-12$ for $q\ge7$ |
| Even | $B\equiv z+w\pmod4$ | $v_2(R_q)\ge3q-3$ for $q\ge2$ |

In the even case $v_2(B)=v_2(w-\phi(z))$ for a single isometric involution $\phi$ of $\mathbb Z_2$. Thus the odd exact rate does not extend unchanged to even pairs. The [earlier even proof](../Franel-even-differences/README.md) used aligned blocks.

## Proof and review

Ordinary power moments mix under doubling. Repeated division by growing powers of two can lose the precision needed for a second coefficient. The new proof modifies the finite difference of $X^j$ by retaining the polynomial terms in $(1-N/X)^r X^j$ before shifting the argument. Telescoping then bounds the normalized moments directly. Their increments have positive powers of $N$, so one can construct successive orders without assuming an analytic interpolation in $N$.

The most sensitive steps are the shifted tail in equation (3) and the accumulated denominator losses on page 6. A naive cutoff in the middle sum of (3) would lose terms of low order even for arbitrarily high polynomial degrees. Page 5 instead collects the entire tail into a single convergent test.

Run these two commands with Python 3.9 or later, with assertions enabled.

```sh
python3 check.py
python3 recurrence.py
```

The first script uses ordinary binomial coefficients to certify all the initial divided differences via 22 falling-factorial coefficients per row, then tests 1,248 three-row comparisons with exponent gaps up to $2^{100}$. The second reconstructs the product series independently and checks equation (3) modulo $2^{13}$ at 144 parameter triples. Only the first script's finite coefficient table enters the proof. The mathematical argument supplies the passage to all rows.

The original [question of Fabius Wiesner](https://mathoverflow.net/questions/496222/p-adic-valuation-of-some-generalized-franel-numbers) concerns the valuation of a single sum. This manuscript addresses changes across exponents and rows. The all-orders result allows an error constant depending on the chosen order. It leaves open whether the resulting expansion converges to $U_q$ for every sufficiently large $q$. A more concrete next question is whether the even involution exchanges two distinct nonnegative integers. No formal verification or priority claim is made.
