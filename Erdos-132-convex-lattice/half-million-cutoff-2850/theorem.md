# Two rare distances at every order from 500,000 upward

**Theorem.** Let \(P\) consist of \(n\ge500{,}000\) distinct points of the Euclidean plane. At least two distinct positive distances realized by \(P\) each occur on at most \(n\) unordered pairs of \(P\).

This lowers the previous verified \(750{,}000\) cutoff for [Erdős–Pach problem 132][EP]. It gives no claim for the remaining range or for the unrestricted conjecture.

**Proof.** Suppose the assertion fails. A planar diameter occurs on at most \(n\) pairs; hence it is rare, and every other positive distance is realized on at least \(n+1\) pairs. If \(L\) is the number of such distances including the diameter, then
\[
 1+(L-1)(n+1)\le \binom n2,\qquad L\le n/2.
\]
There are at least two realized distances at this order. Normalize the two largest to \(D>1\) and one. In particular the unit distance occurs on more than \(n\) pairs.

Let \(A\) comprise the original endpoints of diameter pairs, and let \(B\) comprise the other original endpoints of unit pairs. Set \(U=A\cup B\). Let \(H\) be the largest population of this entire \(U\) on a circle of positive radius, and \(M_0\) the largest number of its sites on such a circle whose pairwise angular differences are rational multiples of a full turn. The [angular-torsion theorem][torsion] gives \(M_0^2<48n\) under failure: otherwise there would be more than \(n/75>2\) rare distances.

In each full diameter fan of \(d\ge5\) mates in their short-arc order, mark mates \(3,\ldots,d-2\), and mark each site in \(B\) of unit degree one. Let \(c\) be the unmarked fraction with denominator \(n\). Define \(\tau\) as the count of unmarked \(A\) sites whose diameter mates include both unit neighbors of an original \(B\) site of unit degree two, with denominator \(cn\). The identification in the [starting-circle proof][seed] makes this a matching: each qualifying pair contributes one unmarked \(A\) site. A degree-two site of \(B\) is not marked. Thus the two antecedents count the same \(\tau\), with the same original \(U\), fan convention and \(H\). Under failure \(c>0\) by the starting-circle theorem, so no convention at \(c=0\) is needed. All these quantities are computed before any later trimming.

The [starting-circle theorem (2841)][seed] applies with these original inputs. It proves \(H/n\) **strictly exceeds** the relevant threshold in the following table. The [corrected terminal theorem (2838 v2)][terminal] needs an **at-least** threshold, shown alongside it.

| \(c\) | Seed \(\tau\) | Terminal \(\tau\) | Threshold |
|---|---|---|---:|
| \([0,.47)\) | any | any | .0378 |
| \([.47,.50)\) | any | any | .0320 |
| \([.50,.52)\) | any | any | .0275 |
| \([.52,.54)\) | any | any | .0250 |
| \([.54,.55)\) | any | any | .0230 |
| \([.55,.56)\) | any | any | .0220 |
| \([.56,.565)\) | any | any | .0211 |
| \([.565,.57)\) | any | any | .0207 |
| \([.57,.575)\) | \(<.15\) | \(\le.15\) | .0185 |
| \([.57,.575)\) | \(\ge.15\) | \(>.15\) | .0203 |
| \([.575,1]\) | \(<.10\) | \(\le.10\) | .0179 |
| \([.575,1]\) | \(\ge.10\) | \(>.10\) | .0199 |

The only different endpoints are \(\tau=.15\) and \(\tau=.10\) in their respective \(c\) intervals. At either boundary the seed supplies the higher threshold, which is stronger than the lower threshold required by the terminal. Away from these boundaries the rows agree. The terminal therefore gives two rare distances at the original order, contradicting the assumed failure. \(\square\)

The two antecedents have independently audited exact proofs. The terminal reference is corrected v2, whose finite positivity certificate uses all cubic terms in its second Bernstein variable; the earlier quadratic draft is not a dependency. The [interface checker](verify.py) reads copies of the two linked exact theorem files. See [its replay](replay.txt).

[EP]: https://www.erdosproblems.com/132
[torsion]: https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[seed]: https://github.com/blakestone-x/math/blob/4f3653ae9c3c673ef7175e7ca41f50a7e884cf12/Erdos-132-convex-lattice/matched-scalar-centers-2841/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/90b414ddad2864504ad400c80cabc627ebb14e0e/Erdos-132-convex-lattice/potential-shift-terminal-2838/theorem.md
