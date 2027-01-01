# Partial results on fixed points of OEIS A245211

**[175 prime factors in Lean](squarefree-175-lean/README.md)** · 1 January 2027. Every cyclic list of length 175 with product $2^{175}+1$ gives a folded value divisible by an integer strictly between 1 and $2^{174}$. The upstream guard passed locally. An independent replay compares the exact sets of 92,900 and 127,889 distinct keys.

**[Squarefree through 404 factors](squarefree-404/README.md)** · 1 January 2027. Extends the previous bound by 33 composite support sizes. The hardest two sizes use a search from both ends of a cycle. At 315 factors none of the 19 matching residue pairs fits the available multiplicities.

**[329 prime factors in Lean](squarefree-329-lean/README.md)** · 1 January 2027. No squarefree integer with exactly 329 distinct prime factors is a fixed point. This case has no break-count hypothesis. A seven-factor calculation checks every multiplier grouping and permits unit runs of arbitrary lengths.

**[Four primes with at least two simple factors](four-primes-two-simple/README.md)** · 1 January 2027. A new computer-assisted proof excludes two simple and two repeated factors for arbitrary exponents. With the earlier three-simple-factor result, this forces at least three repeated factors in any four-prime solution. The two checks include an independent enumeration of 42,185,929 second-prime candidates.

**[Squarefree extension through 300 prime factors](squarefree-300/README.md)** · 1 January 2027. The only squarefree fixed point through this bound is 21. Any other squarefree fixed point has at least 301 prime factors and 27,274 decimal digits. Two independent search implementations verify the finite cases. The table below records the earlier manuscript bounds.

**[Lean proofs for special families](squarefree-lean/README.md)** · 1 January 2027. The kernel checks three breaks at 255, 273 and 297 prime factors and a modular obstruction for counts of the form $3\ell^a$ for all positive exponents under the stated conditions on $\ell$. The complete 300-factor bound uses the computer-assisted argument above.

**Four-prime classification with three simple factors.** No fixed point has the form $p^a qrs$ for distinct primes and any $a\ge1$. Thus any four-prime fixed point must have at least two repeated prime factors. The proof bounds $a$ by 22 and every possible $p$ by $32(8a+9)+7$. Two exact programs give zero prime completions. They examine 225,422 and 224,606 triples, respectively, using different bounds on the smallest simple base. [Manuscript](four-primes.pdf) · [LaTeX](four-primes.tex) · [Formal denominator lemmas](FourPrime.lean)

Run `python3 four_prime_check.py` and `python3 four_prime_crosscheck.py` from this directory. The first enumerates rational gaps and reports seven integer completions, all involving a composite. The second uses a cubic monotonicity bound and an independently implemented recovery of the two remaining bases. [First verifier](four_prime_check.py) · [Per-exponent counts](four-prime-checks.csv) · [Second verifier](four_prime_crosscheck.py) · [Independent result](four-prime-crosscheck.txt)

**21 is the only positive fixed point with at most three distinct prime factors.** The new manuscript covers all prime bases and exponents, gives a radical bound for any number of prime divisors, and shows that a four-prime solution must have an exponent at most 24. Four equal exponents are excluded for every choice of the four primes. An independent integer computation with different interval bounds reproduces the exclusion. [Three-prime proof and reproduction commands](three-primes.md) · [Independent verification](three_prime_independent.py)

The [earlier exponent-bound paper](simple-prime.md) proves that any three-prime fixed point has ordered exponents $a\ge b\ge c$ with $4\le c\le25$, $b\le10c+7$, and $a\le(3c+4)b+3c$. It also gives a congruence obstruction for any number of prime factors.

**Blake Stone · Developed with OpenAI Astra 6.2**

Jaroslav Krizek asked whether $21$ is the only positive integer $n$ equal to the sum of $d\,\tau(d)$ over its proper positive divisors, where $\tau(d)$ is the number of positive divisors of $d$. The proper divisors of $21$ give $1+6+14=21$. The unrestricted conjecture remains open. [OEIS A245211](https://oeis.org/A245211)

**Theorem.** Among all positive integers with at most two distinct prime factors, $21$ is the only fixed point. This holds for arbitrary prime bases and exponents.

Sections 3 and 4 give the proof by hand. For $n=p^a q^b$ with $p<q$, the fixed-point equation forces $b\le a<3b$. If $b\ge4$, clearing the prime-power moment denominators produces a positive integer smaller than $5/p<1$. Congruences finish the cases $b=1,2,3$. [Research note, pages 3–4](A245211-research.pdf#page=3)

| Additional result | Location |
| --- | --- |
| No fixed point has the form $p^a q s$ for three distinct primes and any $a\ge1$. Two independent programs check the four remaining repeated exponents. | [Section 5](A245211-research.pdf#page=5) |
| A squarefree fixed point other than $21$ requires at least 203 distinct primes and at least 12,406 decimal digits. | [Sections 1–2](A245211-research.pdf#page=1) and [Section 7](A245211-research.pdf#page=7) |
| For every prescribed number of distinct prime factors, all fixed points with that number of factors can be found by a finite algorithm. | [Section 6](A245211-research.pdf#page=6) |

The verification directory contains the Python and C++ programs, factorizations with primality certificates, and run transcripts for the computer-assisted results. [Full PDF](A245211-research.pdf) · [LaTeX source](A245211-research.tex) · [Reproduce the computations](verification/README.md)

Earlier work established prime-factor and parity restrictions and reported finite searches, including a search with both two-prime exponents at most 200. The note credits those results where used. [Earlier A245211 results](https://github.com/umaia1234/agentic-conjectures/blob/78a56edb19eadb6a23f5f791273f016e0b3e0f50/problems/oeis-a245211/DETAILS.md) · [Mar Allen Sugui’s preprint](https://doi.org/10.5281/zenodo.24437886)
