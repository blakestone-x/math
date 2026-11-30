# Three odd prime factors including seven in Krizek’s divisor conjecture

Any counterexample in this branch has at least 663 decimal digits. JaviSoto reduced it to $64\cdot7^b q^c r^d$ with primes $7<q<r$ and $49\le b\le127$. The new proof gives $c\ge227$ and $\max(c,d)\ge257$. The original conjecture and the existence of a counterexample in this branch remain open here. [Original problem](https://oeis.org/A245212) · [Prior rank-three theorem](https://github.com/JaviSoto/open-math-agents/blob/d703312dc01ebf752278f24392dd6c11b904d673/rank-three-sixty-four-245212.md) · [Manuscript](seven.pdf) · [Editable LaTeX](seven.tex)

The complete certificate covers 5,177,344 ordered exponent patterns with both outer exponents through 256. A rational interval bounds the smaller prime, and the final prime can take at most one value for a given prefix. Exact enumeration checks 13,311,376 final-base candidates. An additional divisibility argument turns that finite computation into the bound on $c$ for unrestricted $d$. [C++ verifier](verify.cpp) · [Independent check of 63 patterns](crosscheck.py) · [Recorded output](verification.txt)

Compile with C++17 and GMP. The default exponent limit is 256.

```sh
c++ -O3 -std=c++17 verify.cpp -lgmpxx -lgmp -o /tmp/krizek-seven
/tmp/krizek-seven
python3 crosscheck.py
```

Lean 4.33.1 with Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474` verifies the arithmetic lemma that singles out the only possible final base. The full enumeration is in C++. [Lean lemma](LastBase.lean)
