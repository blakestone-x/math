# Small Chermak–Delgado deficits in nonsolvable groups

**Blake Stone · December 31, 2026 · AI-assisted research preprint**

**January 1, 2027 · [Five questions on the Chermak–Delgado deficit](../Chermak-Delgado-Equality-20261231/submission/README.md).** The [submission manuscript](../Chermak-Delgado-Equality-20261231/submission/five-questions.pdf) gives the unrestricted divisor bound and full nonabelian spectrum. [Lean checks](../Chermak-Delgado-Equality-20261231/submission/replay.txt) cover Questions 1–3 and the arithmetic of Question 5. The [supplement](../Chermak-Delgado-Equality-20261231/submission/two-primes.md) proves that 2 and 3 form the unique least set of primes sufficient for every value. The earlier paper below includes the unique extremizers at 57 and 74.

[Read the paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Proof and literature audit](audit.md) · [Verification code](check.py) · [Recorded output](results.txt)

The first two nonsolvable deficits are 57 and 74, uniquely attained by the alternating group on five letters and its perfect double cover. **The next is 116**, attained by exactly the groups $A_5\times C_p$ for primes $p\ge 7$.

Theorem 1.1 classifies nonsolvable finite groups with fewer than 169 non-subnormal subgroups. The same list results from requiring deficit below 169 or fewer than 171 subgroups in total. Each count uses individual subgroups.

| Group | All subgroups | Non-subnormal | Deficit |
| --- | ---: | ---: | ---: |
| $A_5$ | 59 | 57 | 57 |
| $\mathrm{SL}_2(5)$ | 76 | 73 | 74 |
| $A_5\times C_p$, prime $p\ge7$ | 118 | 114 | 116 |
| $A_5\times C_5$ | 142 | 138 | 140 |
| $A_5\times C_3$ | 148 | 144 | 146 |
| $\mathrm{SL}_2(5)\times C_p$, prime $p\ge7$ | 152 | 146 | 150 |
| $S_5$ | 156 | 153 | 154 |
| $A_5\times C_2$ | 164 | 160 | 162 |

[Zarrin’s 2013 theorem](https://doi.org/10.1016/j.jpaa.2012.09.006) gives the solvability implication through deficit 56 immediately by subnormality. The main contribution proposed here is the longer classification. The proof counts distinct lifts in Frattini quotients, bounds the overlap between conjugates of a minimal nonsolvable subgroup and then determines the possible centralizers.

Section 5 gives structural bounds valid for every finite group and the elementary negative answer to Question 2 of [Burrell, Cocke and McCulloch](https://doi.org/10.1007/s40598-023-00237-2). The strongest follow-up is their Question 3. A positive answer would reduce classification at each fixed deficit to finitely many groups with variable coprime cyclic direct factors. Proposition 5.3 settles the abelian Sylow case.

> **Question 3 update.** The [follow-up preprint](../../Group-Theory/Chermak-Delgado-Prime-Multiplicities-20261231/README.md) proves the sum bound for every finite group other than $Q_8$. At fixed deficit $k$ of at least two, the remaining group after large-prime splitting has order at most $k^k$.

## Reproduce the paper and checks

Run these commands in this directory with a standard TeX Live installation and Python 3.10 or later. The Python check uses only the standard library.

```sh
latexmk -pdf -halt-on-error manuscript.tex
python3 check.py > actual.txt
diff -u results.txt actual.txt
```

The proof covers arbitrary finite orders. The script checks 13 examples, including the first prime in each infinite family and groups excluded by the proof. Neither the proof nor the literature review has undergone external peer review or formal verification.

## Version history

This manuscript supersedes the [December 27 result](https://github.com/blakestone-x/math/commit/b47971b3380fb27f2bf81173f87458cde222e39e) and [December 31 structural manuscript](https://github.com/blakestone-x/math/commit/fd799a79309fceee46f636e0220043afec7b7ca0). The [audit](audit.md) maps their statements to this version and records the revised attribution.
