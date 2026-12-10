# Exact small prime factors on the seven A248802 progressions

Let \(N_k=2^{2^k+2}+3\) and \(a(k)\) be its least prime factor,
as in [OEIS A248802](https://oeis.org/A248802).
All progression parameters below are nonnegative integers.
Chai Wah Wu's Conjectures 1–6 are dated October 21, 2019; C7 is
dated July 13, 2026.

## Results

- **C2 and C3 hold.** On the complete progressions, including the originally omitted parameters,
  \[
  a(36m+16)=
  \begin{cases}67 & m\equiv1\pmod5,\\271 & \text{otherwise},\end{cases}
  \qquad
  a(84m+22)=
  \begin{cases}67 & m\equiv0\pmod5,\\523 & \text{otherwise}.\end{cases}
  \]
- **C5 is false and has an exact correction.**
  \[
  a(138m+6)=
  \begin{cases}
  67 & m\equiv2\pmod5,\\
  1399 & m\not\equiv2\pmod5,\ m\equiv22\pmod{29},\\
  1669 & \text{otherwise}.
  \end{cases}
  \]
  The smallest failure within the conjectured domain is \(m=51\):
  \(a(7044)=1399\), not \(1669\).
- **C6 was already refuted; its full correction is as follows.**
  On the source domain, namely \(44m+10\) not covered by any of the
  original C1–C5 domains, the least factor is \(1759\) if
  \(m\equiv6\pmod{73}\), otherwise \(2203\) if
  \(m\equiv135\pmod{183}\), otherwise \(2383\).
  These are priority rules, so the first one wins at an overlap.
  The first indices for the two exceptions in that source domain
  are \(3486\) and \(5950\), with \(m=79\) and \(m=135\), respectively.
- **C7 holds**, and its omitted class has the exact least factor \(1399\):
  \[
  a(300m+68)=
  \begin{cases}1399 & m\equiv19\pmod{29},\\2251&\text{otherwise}.\end{cases}
  \]
- The finite certificate independently recovers **C1 and C4**,
  which already have AlphaProof Nexus proofs. No novelty is claimed
  for either, or for the prior refutation of C6.

## 1. Reducing every index to finite exact data

Fix an odd prime \(p\), and start with \(x_0=2\bmod p\).
Put \(x_{k+1}=x_k^2\bmod p\). By induction \(x_k=2^{2^k}\bmod p\),
so \(p\mid N_k\) exactly when \(4x_k+3=0\bmod p\).
Every \(x_k\) is nonzero. After at most \(p-1\) distinct states a state
repeats, and thereafter the sequence follows the same cycle.
If the first repeated state is first visited at index \(s\), and the
difference between its two visit indices is \(t\), this certifies the
complete finite prefix and the periodic tail starting at \(s\).
Absolute residue classes are used: a hit at \(k\) in the cycle marks
the class \(k\bmod t\) among all indices at least \(s\).

There is a second computation which does not iterate \(x_k\).
Let \(d\) be the order of 2 modulo \(p\), and write \(d=2^s q\) with \(q\)
odd. For \(k\ge s\), the powers \(2^k\bmod d\) have period equal to
the order of 2 modulo \(q\), interpreted as 1 if \(q=1\). In detail,
for \(k<k'\), equality \(2^k=2^{k'}\bmod d\) is equivalent to the
two conditions \(k\ge s\) and \(2^{k'-k}=1\bmod q\), since
\(2^{k'}-2^k=2^k(2^{k'-k}-1)\) has exact power of two \(2^k\).
Equality of the outer states \(x_k,x_{k'}\) is equivalent to equality
of the exponent residues modulo \(d\), by the definition of order.
Thus this computation gives the same prefix and period. The
replay finds each order by multiplying by 2 until the first 1,
and evaluates the residues by modular exponentiation rather than
using the state-walk recurrence.

[The exact verifier](verify.py) checks all 353 odd primes \(p\le2383\),
using both trial division and a sieve for coverage, and compares the
entire factor-hit summary from both computations, including primes
with no hits. It visits 31,372 cycle states and 453 prefix states;
the maximum prefix length is 7. The cut at 2383 is sufficient:
the predicted prime divisor on every tested progression is at most
2383, and no factor above it can affect the least factor.
The prime 2 does not divide odd \(N_k\).

## 2. All even-index prime factors at most 2383

The full summary returned by each computation is stored in the
verifier. On the even indices \(k\ge2\), the only hitting primes
at most 2383 are the following:

| Prime \(p\) | Exact condition for \(p\mid N_k\) |
|---:|---|
| 67 | \(k\equiv 2\pmod {10}\) |
| 271 | \(k\equiv 16\pmod {36}\) |
| 523 | \(k\equiv 22\pmod {84}\) |
| 1399 | \(k\equiv 26\pmod {58}\) |
| 1621 | \(k\equiv 16\pmod {108}\) |
| 1669 | \(k\equiv 6\pmod {138}\) |
| 1759 | \(k\equiv 274\pmod {292}\) |
| 2203 | \(k\equiv 94\pmod {366}\) |
| 2251 | \(k\equiv 68\pmod {100}\) |
| 2383 | \(k\equiv 10\pmod {44}\) |

The verifier intersects each periodic hit with the even indices and
checks all even entries in each finite prefix. The restriction
\(k\ge2\) is essential for tabulating the sequences uniformly.
In this table the condition for 1621 implies the condition for
271, so 1621 can never be the least factor. For any even \(k\ge2\),
the **first matching row** is \(a(k)\); if none matches, \(a(k)>2383\).
Also \(a(0)=11\), \(a(1)=19\), and for odd \(k\ge3\) the same complete
hit summary gives \(a(k)=13\): the row for 13 gives all such odd
hits, and there is no smaller prime hit there. This agrees with
Wu's previously proved odd-index formula.

## 3. Applying the table to the source progressions

For a progression \(k=A+Bm\), a row \(k\equiv r\pmod d\)
is soluble in \(m\) exactly if \(\gcd(B,d)\mid r-A\).
If soluble, divide \(Bm\equiv r-A\pmod d\) by that gcd and
invert the resulting coefficient. The table below is the complete
intersection output through the relevant proposed prime; each entry
is a prime followed by the necessary and sufficient condition on
\(m\). The proposed prime in the last column always divides.

| Source | \(k\) | Smaller prime: residue of \(m\) | Divisor for every \(m\) |
|---|---|---|---:|
| C1 | \(10m+2\) | none | 67 |
| C2 | \(36m+16\) | \(67:1\bmod5\) | 271 |
| C3 | \(84m+22\) | \(67:0\bmod5\) | 523 |
| C4 | \(58m+26\) | \(67:2\bmod5;\ 271:11\bmod18;\ 523:26\bmod42\) | 1399 |
| C5 | \(138m+6\) | \(67:2\bmod5;\ 1399:22\bmod29\) | 1669 |
| C6 | \(44m+10\) | \(67:3\bmod5;\ 523:6\bmod21;\ 1399:3\bmod29;\ 1669:25\bmod69;\ 1759:6\bmod73;\ 2203:135\bmod183\) | 2383 |
| C7 | \(300m+68\) | \(1399:19\bmod29\) | 2251 |

The least factor is again the first matching condition in its row.
For \(k\) on C4, the exclusion of the C1 domain removes every 67 hit.
After that exclusion, a 271 hit belongs to the C2 domain:
its removed residue in C2 is exactly the 67 condition. The same
argument for 523 and C3 proves the sufficiency of the C4 source
exclusions. The five source-domain rules for C6 are:
\[
\begin{array}{ll}
D_1:&k=10j+2;\\
D_2:&k=36j+16,\quad j\not\equiv1\pmod5;\\
D_3:&k=84j+22,\quad j\not\equiv0\pmod5;\\
D_4:&k=58j+26,\quad k\notin D_1\cup D_2\cup D_3;\\
D_5:&k=138j+6,\quad j\not\equiv2\pmod5.
\end{array}
\]
Here \(j\ge0\) in each line. An index \(k\) in the C6 row has
a positive offset and the least nonnegative residue for each
congruence is its listed progression offset, so passing from a
congruence to \(j\ge0\) causes no hidden negative-parameter cases.
After excluding \(D_1,D_2,D_3\), any 1399 hit is covered by \(D_4\).
After excluding \(D_1\), any 1669 hit belongs to \(D_5\):
the only residue removed from \(D_5\) is its intersection with \(D_1\).
This leaves the stated two smaller-prime branches on the original C6
domain. In particular \(m=6\) is excluded by \(D_3\), and \(m=79\) is
the next possible 1759 case; it is admissible. The first possible
2203 case is \(m=135\), which is admissible and does not meet the
1759 condition. For C5, the first 1399 hit, \(m=22\), lies in the
excluded 67 class. Its next occurrence is \(m=51\), which is
admissible and proves the asserted first failure.
Independent modular exponentiation in the verifier checks the
witnesses as well as all their earlier admissible parameters.

## 4. Attribution and scope

- Primary source: [OEIS A248802 revision 37](https://oeis.org/A248802/internal),
  also available as an [immutable source file](https://github.com/oeis/oeisdata/blob/2bafebc3c27a4bc629b56b124ed2b4407b85e6ad/seq/A248/A248802.seq)
  (Git blob d70ece0ba251ff4731903737e76eb7eed959a0bf).
  Arkadiusz Wesolowski created the entry; the seven conjectures
  discussed here were stated by Chai Wah Wu.
- [Matthew House, MathOverflow, January 12, 2025](https://mathoverflow.net/a/485834),
  gave the eventual-period divisibility procedure and a substantially
  larger linked divisor table, in connection with a different
  least-factor question (255127). This work does not claim the
  divisibility technique or the divisor progressions as new.
- [Tsoukalas et al., Advancing Mathematics Research with AI-Driven Formal Proof Search](https://arxiv.org/abs/2605.22763)
  and the public AlphaProof Nexus files already give the C1/C4
  results, which A248802 explicitly credits. The
  [Adamczewski OEIS Open paper](https://arxiv.org/abs/2608.11941)
  also surveys the existing results.
- The [Omega Institute C6 refutation](https://www.trureturing.org/research/wu-a248802-conjecture-six-refutation/)
  already established \(a(3486)\le1759<2383\), from House's
  divisibility result. It did not determine \(a(3486)\) exactly,
  assert the 2203 branch, or determine the corrected full domain.
- A bounded search of the primary entry, papers and repository
  found no prior writeup with the four all-index C2/C3/C5/C7
  outcomes and the corrected all-index C6 classification stated
  here. Many are short deductions from previously public divisor
  progressions, and no global novelty claim is made.
- This is a proof by checked finite modular data plus an all-index
  recurrence and Chinese-remainder calculation, not a range of
  experimental terms and not a Lean proof. It does not classify
  prime factors larger than 2383, and does not address the separate
  OEIS comment about Fermat prime factors.
