# Total cycles for initial-segment cycle sets

## Statement and provenance

Choose uniformly a permutation of [n] whose set of cycle lengths equals
{1,...,m} for some m, with repeated cycles allowed. Let L_n be its TOTAL
number of cycles, counting repetitions. Then

    E[L_n] ~ sqrt(2n).

In fact L_n/sqrt(n)->sqrt(2) in every fixed positive L^p, and for every
delta>0, eventually

    Pr(L_n >= (sqrt(2)+delta)sqrt(n))
        <= exp(-(delta/8)sqrt(n)log n).                           (1)

The matching lower bound follows deterministically up to an O(1) error.
This resolves the total-cycle mean conjecture associated with A392215.
It is distinct from the distinct-cycle-length statistic of A393036; both
have the same limiting constant. No variance equivalent or CLT is claimed.

Primary sources checked 2026-12-11:
* https://oeis.org/A392215 : literal total-cycle count definition and array.
* Marko Riedel, *A class of cycle type restricted permutation*, February
  2026, https://combinatorialsums.risc.jku.at/papers/dcs-statB.pdf, pp.1-3.
  Page 3 asks E[L_n]~N sqrt(n), with a numerical estimate around 1.57.
  The constant is sqrt(2), not that finite-data estimate. The generating
  function, recurrence, and minimum-cycle construction are already given
  by Riedel and are credited here.
* https://combinatorialsums.risc.jku.at/ lists this mean question as a
  conjecture. A393036/dcs-statA studies a different statistic on the same
  underlying class.

Targeted indexed searches for A392215 with proof/asymptotic, dcs-statB
with solved, and actual main-file searches in blakestone-x/math and
lefttosolve2/open-math-agents found no prior solution of this target.
This is a bounded provenance check, not an exhaustive novelty guarantee.
The proof below is self-contained and requires no earlier research packet.
No external submission or Lean formalization is claimed.

## 1. Model, deterministic lower bound, and normalizer

Write s_m=m(m+1)/2 and h=floor((sqrt(8n+1)-1)/2). Define

    Z_n(u)=[z^n] sum_(m=1)^h Product_(j=1)^m(exp(u z^j/j)-1).

By labeled cycle counting, n! Z_n(1) is the total number of admissible
permutations and E[u^L_n]=Z_n(u)/Z_n(1). All coefficients are nonnegative.
For a permutation with k total cycles and cycle-length set [m], m<=k and

    n <= s_m+(k-m)m = mk-m(m-1)/2 <= k(k+1)/2.

The last inequality is equivalent to (k-m)(k-m+1)>=0. Consequently

    L_n >= ceil((sqrt(8n+1)-1)/2)=sqrt(2n)+O(1).                  (2)

For a lower bound on Z_n(1), let r=n-s_h, so 0<=r<=h. Take one cycle of
each length 1,...,h, and if r>0 add a single cycle of length r. The
normalized weight is 1/h! if r=0, and 1/(2r h!) otherwise. Thus

    Z_n(1)>=1/(2h h!),
    log Z_n(1)>=-(1/sqrt(2))sqrt(n)log n-O(sqrt(n)).               (3)

This construction also explains the near-sharp deterministic minimum in
(2). It is Riedel's minimum-cycle construction, now used quantitatively.

## 2. A growing cycle-weight tilt

Set u=n^(1/4) and R=n^(1/4), so uR=sqrt(n). For a fixed possible m, take
the positive radius x=R^(1/m)>1 (n>=2). Positivity and e^t-1<=t e^t give

    [z^n] Product_(j=1)^m(exp(u z^j/j)-1)
      <= u^m x^(s_m-n)/m! * exp(u sum_(j=1)^m x^j/j).              (4)

Convexity gives R^a<=1+(R-1)a for 0<=a<=1; hence

    sum_(j=1)^m x^j/j <= H_m+R-1.

Taking logarithms in (4), using log(m!)>=m log m-m, and putting
c=m/sqrt(n), we obtain the uniform bound

    log(coefficient) <= -(sqrt(n)log n)/4*(1/c+c/2)
       +sqrt(n)*c(1-log c)+sqrt(n)+u H_m-u+(log n)/8.              (5)

Zero coefficients satisfy this bound automatically. Since c(1-log c)<=1,
m<=sqrt(2n), and n^(1/4)H_m=O(n^(1/4)log n)=o(sqrt(n)), its error is
O(sqrt(n)), uniformly in every 1<=m<=h, including m=1 and small m.
Also 1/c+c/2>=sqrt(2). Summing at most sqrt(2n) terms therefore yields

    log Z_n(n^(1/4))
       <= -(sqrt(2)/4)sqrt(n)log n+O(sqrt(n)).                    (6)

The weight u is deliberately allowed to grow with n. A fixed-weight
bound at the leading logarithmic scale would not supply the needed
upper-tail control on the total number of cycles.

## 3. Upper-tail bound and the mean

By Markov's inequality, (3) and (6),

    log Pr(L_n >= (sqrt(2)+delta)sqrt(n))
      <= log Z_n(n^(1/4))-log Z_n(1)
          -((sqrt(2)+delta)/4)sqrt(n)log n
      <= -(delta/4)sqrt(n)log n+O(sqrt(n)).

For sufficiently large n this is at most
-(delta/8)sqrt(n)log n, proving (1). By (2), the lower deviation
L_n/sqrt(n)<=sqrt(2)-delta is impossible for all sufficiently large n.
Finally L_n<=n, so for any p>0,

    E[|L_n/sqrt(n)-sqrt(2)|^p]
      <= delta^p+(sqrt(n)+sqrt(2))^p
                     exp(-(delta/8)sqrt(n)log n)

for all sufficiently large n. Let n tend to infinity and then delta to
zero. This proves convergence in every fixed L^p, and in particular the
mean asymptotic E[L_n]~sqrt(2n).

## Replay

`python3 check.py` uses only standard-library Python >=3.8. It checks all
14 canonical A392215 rows n=0..13 and their exact first moments by two
independent coefficient representations, literal permutation enumeration
through n=8, the deterministic minimum-cycle inequality and exact
normalizing lower witnesses. Diagnostic mean ratios are not used as
asymptotic evidence. The asymptotic proof is the uniform tilt bound above.
The canonical flattened row n=8 has 1540 in its second position; the
separate OEIS example table prints 540 there, a transcription discrepancy.
The checker follows the defining model, canonical flattened terms, and
Riedel's PDF, which all agree on 1540.
