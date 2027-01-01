# A divisor bound for the Chermak–Delgado deficit

**Blake Stone · December 31, 2026 · AI-assisted research preprint**

[Paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Proof audit and sources](audit.md) · [Verification program](check.py) · [Recorded output](results.txt)

**[Equality classification](../Chermak-Delgado-Equality-20261231/README.md)** · The [follow-up paper](../Chermak-Delgado-Equality-20261231/manuscript.pdf) settles which nilpotent groups tie the cyclic group. It includes a [new audit](../Chermak-Delgado-Equality-20261231/audit.md) and [partial Lean verification](../Chermak-Delgado-Equality-20261231/lean/README.md) of Question 1.

## Question 1

Burrell, Cocke and McCulloch [ask in Section 6](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14) whether a cyclic group minimizes the number of subgroups outside the Chermak–Delgado lattice at each order other than eight. Theorem 1.1 answers **yes** and isolates the exceptional group within order eight.

Write $\delta(G)$ for the number of omitted subgroups, $\delta_{\rm nil}(G)$ for the number of nilpotent ones among them and $\tau(n)$ for the number of positive divisors of $n=|G|$.

| Hypothesis | Lower bound |
| --- | --- |
| $G\not\cong Q_8$ | $\delta(G)\ge\delta_{\rm nil}(G)\ge\tau(n)-1$ |
| $G$ nonnilpotent | $\delta_{\rm nil}(G)\ge\tau(n)$ and $\delta(G)\ge\tau(n)+1$ |
| $G$ nonnilpotent and $G\in\mathcal{CD}(G)$ | $\delta_{\rm nil}(G)\ge\tau(n)+2$ |

**Equality in either bound in the second row** occurs precisely for $C_3\rtimes C_{2^a}$ with $a\ge1$ and a generator acting by inversion. These groups have order $3\cdot2^a$, nilpotent deficit $2a+2$ and total deficit $2a+3$. The first is $S_3$.

## How the count works

A cyclic subgroup of the quotient by a normal nilpotent subgroup $T$ can be lifted and combined with cyclic groups from coprime factors of $T$. The weights of these lifts sum to at least $\tau(n)-\tau(|T|)$. Extra lifts from Sylow subgroups account for primes shared by the kernel and quotient. Taking $T$ to be the largest nilpotent maximizer turns all the external nilpotent subgroups into omissions. Sections 3 and 4 supply the internal count. Section 5 tracks equality, including the case where the whole group maximizes.

The paper includes the local proof behind [Question 3](../Chermak-Delgado-Prime-Multiplicities-20261231/README.md). The divisor bound implies that result because $\tau(n)-1\ge\Omega(n)$. For $Q_8$ the actual deficit is one and the allowed loss is two. The [earlier paper on nonsolvable groups](../Chermak-Delgado-Small-Deficits-20261231/README.md) treats a different extremal problem.

## Reproduction

Use a standard TeX Live installation and Python 3.10 or newer with assertions enabled.

~~~sh
latexmk -pdf -halt-on-error manuscript.tex
python3 check.py > actual.txt
diff -u results.txt actual.txt
~~~

Both the original Question 3 checks and the new tests were replayed. The new program checks 25 named examples and 1,643 cyclic extension presentations, with repetitions. It uses only the Python standard library. The proof is general and is independent of the finite tests. External review and proof-assistant verification remain outstanding.

## Next question

Classify equality in the nilpotent case. For instance $Q_8\times C_q$ for each odd prime $q$ ties the cyclic group at order $8q$. The nonnilpotent classification above rules out any further search outside nilpotent groups for the cyclic minimum.
