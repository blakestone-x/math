# Equality in the Chermak–Delgado divisor bound

**Blake Stone · December 31, 2026 · AI-assisted research preprint**

[Paper](manuscript.pdf) · [LaTeX](manuscript.tex) · [Adversarial review](audit.md) · [Lean status](lean/README.md) · [GAP check](screen.g) · [Computed counts](screen.txt)

For a finite group $G$ of order $n$, let $\delta(G)$ count individual subgroups outside the Chermak–Delgado lattice, and let $\tau(n)$ count positive divisors. Put $g(G)=\delta(G)-(\tau(n)-1)$.

## Which groups tie the cyclic group?

**Exactly the cyclic groups and $Q_8\times C_q$ for odd primes $q$.** At order eight the cyclic deficit is three and the exceptional minimum is one, attained only by $Q_8$. At orders $8q$ with $q$ an odd prime the two minimizers are $C_{8q}$ and $Q_8\times C_q$. At every other order the cyclic group alone minimizes the deficit.

The key new estimate concerns a noncyclic group $P$ of order $p^a$ other than $Q_8$. Theorem 1.3 gives $\delta(P)\ge a+1$. A putative tie forces all centralizer orders in a cyclic chain to occur. Two successive centralizers of power subgroups then force more omissions than a tie permits. The proof uses the [earlier step lemma](../Chermak-Delgado-Divisor-Bound-20261231/manuscript.pdf) and handles the order-four case separately.

## All groups of mixed order within two of the minimum

Here mixed order means at least two distinct prime divisors.

| Excess $g(G)$ | Complete list |
| ---: | --- |
| 0 | Cyclic groups and $Q_8\times C_q$ |
| 1 | None |
| 2 | $Q_8\times C_{q^2}$ and $C_3\rtimes C_{2^a}$ |

In the table $q$ is an odd prime and $a\ge1$. A generator of the 2-group acts by inversion. The semidirect product classification uses the [nonnilpotent theorem](../Chermak-Delgado-Divisor-Bound-20261231/README.md). The multiplicity equality $\delta(G)=\Omega(n)$ is now also classified. It holds for the trivial group and cyclic groups of prime-power order.

## Evidence and limits

The [Lean development](lean/README.md) checks the group definitions, the coprime product formula, the abelian classification, the quaternion calculation, groups of order $pq$ for distinct primes, and several reductions. The full handwritten proof of Question 1 and the local strictness theorem still require formalization. The [axiom and hypothesis report](lean/axioms.txt) prints the obligations explicitly.

GAP checked all 7,012 isomorphism classes of orders 1 through 255. A lower bound from cyclic subgroups settled 6,708 cases. The remaining 304 were checked by enumerating every conjugacy class of subgroups with its multiplicity. A separate full enumeration through order 127 counted 118,763 individual subgroups in 1,268 groups. The paper uses no finite test as a premise. External refereeing remains outstanding.

~~~sh
latexmk -pdf -halt-on-error manuscript.tex
gap -q -A -b -T --quitonbreak screen.g > actual-screen.txt
diff -u screen.txt actual-screen.txt
gap -q -A -b -T --quitonbreak check.g > actual-full.txt
diff -u full-127.txt actual-full.txt
~~~

The [audit](audit.md) explains the output columns, the failed test and its repair. The next mathematical target is the prime-power case of $g(G)=1$. The mixed-order theorem removes every other order from that search.
