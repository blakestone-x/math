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

## All groups exactly three above the cyclic value

Only $C_3^2$ and $M_{125}=C_{25}\rtimes C_5$ with action by sixth powers occur. Their deficits are five and six respectively. No group of mixed order has excess three. The previous version asked whether a nonabelian example existed. The group of order 125 already answers that question.

Theorem 1.3 proves $\delta(P)\ge a+4$ for a noncyclic group of order $p^a$ outside the five prime-power examples at excess two and three, $M_{27}$ and $Q_8$. The [classification through six omissions](https://doi.org/10.3934/era.2025256) already covers the individual small examples. The new exclusion applies even when $a+3$ is arbitrarily large.

The proof counts omissions according to the intersection with a cyclic subgroup. The [step lemma](../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) and Lemma 3.1 force tight conditions on the first two centralizers. The last binary case requires a third centralizer. The [proof audit](audit.md) details the boundary cases, including a separate argument for order 32.

The semidirect product classification uses the [nonnilpotent theorem](../Chermak-Delgado-Divisor-Bound-20261231/README.md). Theorem 6.2 proves a stronger bound for nonnilpotent groups with at least one noncyclic Sylow subgroup. There are at least $\tau(|G|)+2$ **nilpotent** omissions, and at least $\tau(|G|)+3$ if the whole group maximizes. Either way $g(G)\ge4$. The bound is sharp at $A_4$, where eight nilpotent subgroups and the group itself are omitted.

Among nilpotent groups of mixed order, excess four occurs precisely for $C_2^2\times C_q$ and $Q_8\times C_m$ with $m$ odd and $\tau(m)=4$.

The multiplicity equality $\delta(G)=\Omega(n)$ is now also classified. It holds for the trivial group and cyclic groups of prime-power order.

## Lean verification

The [checked results](lean/README.md) include Question 1 for every group with cyclic Sylow subgroups, hence for all squarefree orders. For a noncyclic group in this class Lean proves that excess at most three occurs exactly at orders $3\cdot2^a$ with $a\ge1$, and then the excess equals two. This argument uses the singleton lattice theorem of [Tărnăuceanu](https://doi.org/10.1007/s00025-017-0735-z), which Lean also proves independently.

Lean now proves the bound for all groups of order $p^4$, for $p$-groups of order at least $p^4$ with a cyclic subgroup of index $p$, and for all nilpotent groups of fifth-power-free order outside the quaternion exception. The [kernel replay](lean/replay.txt) includes 30 proof modules and a separate audit.

The [prime-cube proof and factor audit](factor-audit.md) give a Lean proof of Question 1 for every nilpotent group of order indivisible by any prime fourth power, apart from the independently computed $Q_8$ exception. Among 183,888 generator pairs, 8,448 defeat a weakening of the cyclic-factor lemma. The [order-32 witness](witness.g) shows precisely why the published hypothesis that the product maximizes in itself matters.

## Evidence and limits

The [Lean development](lean/README.md) checks the group definitions, the coprime product formula, the abelian classification, the quaternion calculation, the restriction theorem, and Question 1 at every order $pq$ or $p^2q$ for distinct primes. Section 7 gives the independent proof for $p^2q$. The unrestricted bound and classification still require formalization. The [axiom and hypothesis report](lean/axioms.txt) prints the obligations explicitly.

GAP checked all 7,012 isomorphism classes of orders 1 through 255. A lower bound from cyclic subgroups settled 6,396 cases. The remaining 616 were checked by enumerating every conjugacy class of subgroups with its multiplicity. A separate full enumeration through order 127 counted 118,763 individual subgroups in 1,268 groups. The paper uses no finite test as a premise. External refereeing remains outstanding.

~~~sh
set -e
latexmk -pdf -halt-on-error manuscript.tex
gap -q -A -b -T --quitonbreak screen.g > actual-screen.txt
diff -u screen.txt actual-screen.txt
gap -q -A -b -T --quitonbreak check.g > actual-full.txt
diff -u full-127.txt actual-full.txt
~~~

The [audit](audit.md) explains the output columns, the failed test and its repair. The strongest remaining structural target is a sharp lower bound for $g(P)$ as a function of the prime-power exponent $a$ for noncyclic groups of order $p^a$. The first test is the classification at excess four. The next formal target is the cyclic-factor power argument at orders $p^t$ for $t\ge3$, beginning from [the prime-square proof](lean/SmallFactors.lean).
