# Equality in the Chermak–Delgado divisor bound

**Blake Stone · December 31, 2026 · AI-assisted research preprint**

[Paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Adversarial review](audit.md) · [Lean status](lean/README.md) · [GAP check](screen.g) · [Computed counts](screen.txt)

For a finite group $G$ of order $n$, let $\delta(G)$ count individual subgroups outside the Chermak–Delgado lattice, and let $\tau(n)$ count positive divisors. Put $g(G)=\delta(G)-(\tau(n)-1)$.

## Which groups tie the cyclic group?

**Exactly the cyclic groups and $Q_8\times C_q$ for odd primes $q$.** At order eight the cyclic deficit is three and the exceptional minimum is one, attained only by $Q_8$. At orders $8q$ with $q$ an odd prime the two minimizers are $C_{8q}$ and $Q_8\times C_q$. At every other order the cyclic group alone minimizes the deficit.

**Exactly one group has $g=1$.** It is $M_{27}$, the nonabelian group of order 27 and exponent nine. [Burrell, Cocke and McCulloch, Theorem 5.8](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf) already established its deficit of four. Theorem 1.1 excludes every other finite group from having $\delta(G)=\tau(|G|)$, even when the number of divisors grows without bound.

## All groups exactly two above the cyclic value

| Type | Groups |
| --- | --- |
| Prime power | $C_2^2$, the dihedral group $D_8$ of order eight, and $M_{16}=C_8\rtimes C_2$ with the fifth-power action |
| Nilpotent of mixed order | $Q_8\times C_{q^2}$ for any odd prime $q$ |
| Nonnilpotent | $C_3\rtimes C_{2^a}$ with inversion by a generator, for every $a\ge1$ |

Theorem 1.3 proves $\delta(P)\ge a+3$ for a noncyclic group of order $p^a$ outside the three prime-power examples, $M_{27}$ and $Q_8$. The [classification through six omissions](https://doi.org/10.3934/era.2025256) already covers the individual small examples. The new exclusion applies even when $a+2$ is arbitrarily large.

The proof counts omissions according to the intersection with a cyclic subgroup. The [step lemma](../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) and Lemma 3.1 force tight conditions on the first two centralizers. The last binary case requires a third centralizer. The [proof audit](audit.md) details the boundary cases, including a separate argument for order 32.

The semidirect product classification uses the [nonnilpotent theorem](../Chermak-Delgado-Divisor-Bound-20261231/README.md). For nilpotent groups of mixed order, excess three is impossible. Excess four occurs precisely for $C_2^2\times C_q$ and $Q_8\times C_m$ with $m$ odd and $\tau(m)=4$.

The multiplicity equality $\delta(G)=\Omega(n)$ is now also classified. It holds for the trivial group and cyclic groups of prime-power order.

## Further verification

The [prime-cube proof and factor audit](factor-audit.md) give a Lean proof of Question 1 for every nilpotent group of order indivisible by any prime fourth power, apart from the independently computed $Q_8$ exception. Among 183,888 generator pairs, 8,448 defeat a weakening of the cyclic-factor lemma. The [order-32 witness](witness.g) shows precisely why the published hypothesis that the product maximizes in itself matters.

## Evidence and limits

The [Lean development](lean/README.md) checks the group definitions, the coprime product formula, the abelian classification, the quaternion calculation, all nilpotent groups of cube-free order, the restriction theorem, and Question 1 at every order $pq$ or $p^2q$ for distinct primes. Section 6 gives the independent proof for $p^2q$. The full handwritten proof of Question 1 and the local strictness theorem still require formalization. The [axiom and hypothesis report](lean/axioms.txt) prints the obligations explicitly.

GAP checked all 7,012 isomorphism classes of orders 1 through 255. A lower bound from cyclic subgroups settled 6,657 cases. The remaining 355 were checked by enumerating every conjugacy class of subgroups with its multiplicity. A separate full enumeration through order 127 counted 118,763 individual subgroups in 1,268 groups. The paper uses no finite test as a premise. External refereeing remains outstanding.

~~~sh
set -e
latexmk -pdf -halt-on-error manuscript.tex
gap -q -A -b -T --quitonbreak screen.g > actual-screen.txt
diff -u screen.txt actual-screen.txt
gap -q -A -b -T --quitonbreak check.g > actual-full.txt
diff -u full-127.txt actual-full.txt
~~~

The [audit](audit.md) explains the output columns, the failed test and its repair. The next mathematical question is whether any nonabelian group has excess three. The elementary abelian group of order nine attains it. The next formal target is the cyclic-factor power argument at orders $p^t$ for $t\ge3$, beginning from [the prime-square proof](lean/SmallFactors.lean).
