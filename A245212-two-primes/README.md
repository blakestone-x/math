# Krizek’s second divisor identity with two odd primes

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

**Theorem.** If the odd part of a positive integer $n$ has at most two distinct prime factors, then $\mathrm{A245212}(n)=\sigma(n)$ if and only if $n$ is a power of two. All exponents and prime bases are unrestricted.

[Jaroslav Krizek’s conjecture](https://oeis.org/A245212) asks for this equivalence for all $n$. The [earlier argument](../A245212/prime-rays.md) covered two odd primes under a bound of 256 divisors of the odd part. Here we remove that bound. The proof is computer-assisted. Its main step bounds the three prime powers in any putative counterexample by $2^{700}$. The [exact enumeration](verify.cpp) then gives zero equalities. For more odd primes, see the [three-prime classification](../A245212-three-primes/README.md) and the [four-prime supplement](../A245212-four-primes/README.md).

The [companion theorem](fixed-support-size.md) gives an effective finite search for any fixed number of distinct prime factors greater than one. Its bounds grow too quickly for the general search to be practical.

## 1. Local factors and a first bound

Let $U(n)=n\tau(n)$ and $H(n)=\sum_{d\mid n}d\tau(d)$. Since the sequence is $2U-H$, the equation is $H+\sigma=2U$. All three functions are multiplicative. For $r^e\Vert n$ put $d_r=e+1$, $P_r=r-1$, and

$$
F_r=H(r^e)/r^e,\qquad G_r=\sigma(r^e)/r^e,\qquad
h_r=F_r/d_r,\qquad s_r=G_r/d_r .
$$

Summing the two geometric expressions gives $h_r=1+(1-s_r)/P_r$. In particular $h_2+s_2=2$, including at exponent zero. When $a=v_2(n)$, write $t=a+1$. Then

$$
\rho=\frac{H(2^a)}{\sigma(2^a)}=a+\frac{t}{2^t-1},\qquad a<\rho\le t .
$$

For an odd part $p^b$ with $b\ge1$, subtracting the power-of-two identity forces $\rho=p-1$. This is impossible since $\rho=1$ for $a=0$ and is nonintegral otherwise.

Now let $n=2^a p^b q^c$ with odd primes $p<q$ and $b,c\ge1$. Write $P=p-1$, $Q=q-1$, $B=b+1$, $C=c+1$. If $a=0$, the normalized left side $h_p h_q+s_p s_q$ is affine separately in $s_p,s_q$. At the four corners of the unit square its values are $2,p/P,q/Q,pq/(PQ)$, with the last three strictly below $2$ because $pq/(PQ)\le15/8$. Interpolation at the interior point gives strict inequality. Thus take $a\ge1$.

Put $u=1-s_p$ and $v=1-s_q$. Subtracting the identity for $2^a$ gives

$$
\rho=\frac{u+v-uv}{u/P+v/Q+uv/(PQ)} .
$$

Since $2uv\le u+v$, this is at least $P^2/(2P+1)>(P-1)/2$. Also $u/P=h_p-1\ge b/(Bp)\ge1/(2p)$ by the second term of $F_p$. Therefore

$$
a<2p,\qquad p\le 2t+2. \tag{1}
$$

## 2. Removing geometric tails cannot preserve equality

We give the lemma for any integer $n$ with at least two distinct prime factors. All exponents in this section are positive. The normalized equation is

$$
\prod_r F_r+\prod_r G_r=2\prod_r d_r . \tag{2}
$$

Put $D_r=d_r P_r-1$ and $\epsilon_r=r^{-d_r}$. Direct summation gives

$$
F_r=\frac{rD_r}{P_r^2}(1+\epsilon_r/D_r),\qquad
G_r=\frac r{P_r}(1-\epsilon_r).
$$

Call the pair with $\epsilon_r$ set to zero the truncated pair. Its ratio $F_r/G_r$ is $d_r-1/P_r\ge e_r$, where $e_r=d_r-1$. The exact ratio is strictly larger.

**Lemma.** If (2) holds, replacing the pairs for any nonempty subset $I$ of the prime divisors by their truncated pairs makes (2) false.

**Proof.** Suppose both versions hold. Let $\lambda_r$ be the ratio in the modified version, and $L=\prod_r\lambda_r$. Subtract the modified equation from the exact one and divide by the modified product of the $G_r$. This gives

$$
0=L\left[\prod_{r\in I}(1+\epsilon_r/D_r)-1\right]
  +\prod_{r\in I}(1-\epsilon_r)-1
\ \ge\ \sum_{r\in I}(L/D_r-1)\epsilon_r. \tag{3}
$$

For $|I|\ge2$ the inequality is strict by the positive cross terms in the first product and the union bound on the second.

If $I=\{i\}$, equality of the two versions requires $L=D_i$. With $m=n/i^{e_i}$ this means $H(m)=(i-1)\sigma(m)$. Substitution in the exact equation gives $i\sigma(m)=2U(m)$, using $(i-1)F_i+G_i=i d_i$. Since $m>1$, the first relation implies $i>2$ and $i-1>e_j$ for each prime $j\mid m$, by the strict ratio bound. The second requires $i\mid\tau(m)$, impossible as every $e_j+1<i$.

For $|I|\ge2$, choose $i\in I$ with $L<D_i$. Then

$$
i-1>\prod_{j\ne i}\lambda_j\ge\prod_{j\ne i}e_j .
$$

Thus $i$ is odd and $d_j\le i-1$ for every $j\ne i$. Let $R=\max I$. In the modified equation both products have numerator divisible by $R$ and denominator coprime to $R$. Indeed the truncated pair at $R$ supplies the numerator factor, the truncated denominators divide products of $(r-1)^2$ with $r\le R$, and the exact denominators divide powers of primes outside $I$. Hence $R\mid 2\prod_r d_r$, and necessarily $R\mid d_i$. In particular $d_i\ge R$.

For any $j\in I$ other than $i$ we now have

$$
\frac L{D_j}-1\ge\frac{R-1/2}{j-1}-1,
\qquad
\frac{\epsilon_i}{\epsilon_j}\le\frac{R^{i-1}}{i^R}. \tag{4}
$$

The first bound keeps just $\lambda_i\ge R-1/2$ in the product over the other primes. If $i=R$, the first right side is at least $3/[2(R-2)]>1/R$, while the second is $1/R$. If $i<R$, the first right side is at least $1/[2(R-1)]$, and again the second is strictly smaller. To see the latter comparison, $R^i/i^R$ decreases for real $R\ge i\ge3$ by logarithmic differentiation. For $i\ge5$ and $R\ge i+2$ it is at most $(1+2/i)^i/i^2<\exp(2)/25<1/2$. For $i=3$ and $R\ge7$ use $7^3/3^7<1/2$. The remaining pair $(3,5)$ gives $5^2/3^5<1/8$ directly in (4).

Consequently every term in (3) other than the $i$ term exceeds $\epsilon_i$, whereas the $i$ term is greater than $-\epsilon_i$. This contradiction proves the lemma. $\square$

## 3. Bounding the unknown larger prime along with the powers

Return to $2^ap^bq^c$. Let $x=2^a$, $y=p^b$, $z=q^c$ and $K=32tBCP^2$. Sort the four numbers

$$
x,\quad y,\quad q,\quad z
$$

in nondecreasing order, putting $q$ before $z$ in a tie. We reveal them one at a time. The pairs at $2,p$ are truncated until $x,y$ respectively are revealed. At $q$ use $(C,1)$ initially, the truncated pair after revealing $q$, and the exact pair after revealing $z$.

**Claim.** If $w$ is the next number to reveal, then

$$
w\le K\prod_{v\text{ already revealed}}v^{m_v},
\qquad m_q=2,\quad m_x=m_y=m_z=1 . \tag{5}
$$

First suppose the current approximation to (2) is unequal. Its absolute discrepancy is at least

$$
\left(P^2\prod_{v\text{ already revealed}}v^{m_v}\right)^{-1}.
$$

Indeed the denominators at $2,p$ divide $1,P^2$ when truncated and $x,y$ when exact. At $q$ the denominator is initially $1$, then divides $Q^2<q^2$, then divides $z$. The displayed bound uses the size of a common denominator.

On the other hand each current $F_r,G_r$ and its exact counterpart are bounded above by $2d_r,2$, respectively. Each change to the exact value has absolute size at most $2d_r/w,2/w$, respectively. For truncations this follows from the explicit formulas, with errors $r^{-e_r}/P_r^2$ and $r^{-e_r}/P_r$. For the initial pair $(C,1)$ it follows by summing a geometric tail starting with $1/q$. Telescoping the two products bounds their total change by $24(tBC+1)/w\le32tBC/w$. Since the exact equation holds, comparison proves (5).

After $q$ has been revealed the lemma always guarantees inequality while a number remains unrevealed. Before $q$ is revealed, consider two cases.

* If $a\ge P$, replacing the exact pair at $q$ by $(C,1)$ strictly decreases the left side of (2). Truncating the pair at $2$ can only decrease it further, because $C F_p/G_p>1$. Truncating the pair at $p$ also decreases it, since the current ratio at $2$ is at least $a$ and $Ca>P$. These signs follow by comparing the two tail errors above. Thus the approximation is unequal regardless of which of $x,y$ are already revealed.
* If $a<P$, then $\rho\le P$. With the other two pairs exact, replacing the pair at $q$ by $(C,1)$ gives a deficit from $2tBC$ of
  $$
  G_2 BC\left[(1-1/C)+(1/C-\rho/P)u\right]
  \ge G_2 BC(1-1/C)(1-u)\ge C-1,
  $$
  since $1-u=G_p/B$. Restoring the exact pair at $q$ changes the two products by at most $32tBC/q$, by the same estimate with only that pair changed. Therefore $w\le q\le32tBC\le K$, which proves (5) without testing the other truncations.

This proves the claim.

Set $W=\max(x,y,z)$. In (5) the exponents of $K$ obtained successively start at $1$ and are multiplied by $1+m_v$ after revealing $v$. The last number is not $q$, so the last bound is $K^{2\cdot2\cdot3}=K^{12}$. For $\ell=\log_2 W$, we have $a,b,c\le\ell$ and $P\le3t$ by (1). It follows that

$$
2^\ell\le K^{12}\le [288(\ell+1)^5]^{12}.
$$

At $\ell=700$ the reverse strict inequality holds by integer comparison, and $2^\ell/(\ell+1)^{60}$ is increasing thereafter by logarithmic differentiation. This proves

$$
\max(2^a,p^b,q^c)<2^{700}. \tag{6}
$$

## 4. Exact finite check

The [C++17 verifier](verify.cpp) uses (1) and (6) to enumerate $1\le a<700$, odd primes $p\le 2t+2$ with $a<2p$, and positive $b,c$ satisfying $p^b<2^{700}$ and $(p+2)^c<2^{700}$. Since $q\ge p+2$, this covers every possible tuple. The parity test uses that $H(2^a)$ and $\sigma(2^a)$ are odd. At an odd prime, $H(r^e)$ is odd precisely for $e\equiv0,1\pmod4$, and $\sigma(r^e)$ is odd precisely for even $e$. The two products must have matching parity.

For each survivor put

$$
A=H(2^a)H(p^b),\quad J=\sigma(2^a)\sigma(p^b),\quad
M=2^t t B p^b,\quad g=C(M-A)-J.
$$

Equality requires $A F_q+J G_q=CM$. Thus $g$ is a sum of positive powers of $1/q$ starting with $(cA+J)/q$, with all subsequent coefficients at most $cA+J$. In particular

$$
0<\frac{cA+J}{q}\le g<\frac{cA+J}{q-1},
\qquad q=\left\lceil\frac{cA+J}{g}\right\rceil .
$$

The code checks every odd candidate $q>p$ with $q^c<2^{700}$, even retaining composites. A preliminary bit-length test discards only values with $c\lfloor\log_2 q\rfloor\ge700$. The final test clears $(q-1)^2$ and uses exact integers throughout.

| Stage | Count |
|---|---:|
| Pairs $(a,p)$ | 58,368 |
| Tuples $(a,p,b,c)$ | 377,849,225 |
| Excluded by parity | 142,271,503 |
| Positive gaps after parity | 146,124,518 |
| Odd candidates $q>p$ | 65,930,188 |
| Exact tests after (6) | 56,555,123 |
| Equalities | **0** |

These results complete the proof. To reproduce the [recorded run](verification.txt), use GMP with its C++ bindings. OpenMP is optional.

```sh
c++ -O3 -std=c++17 -fopenmp verify.cpp -lgmpxx -lgmp -o /tmp/krizek-check
OMP_NUM_THREADS=6 /tmp/krizek-check
```

The [first paper](../A245212/manuscript.tex) supplies the dyadic reduction, parity test and odd case. The [prime-power paper](../A245212/prime-rays.tex) supplies the single-base argument and the last-prime candidate formula. Sections 2 and 3 above give the noncancellation and size bounds needed to treat the two odd exponents simultaneously.
