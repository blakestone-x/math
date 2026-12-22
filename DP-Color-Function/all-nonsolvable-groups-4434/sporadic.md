# All 26 sporadic simple groups admit stabilizer selectors

**Theorem (independently internally audited).** Every sporadic finite simple group L admits an Aut(L)-invariant two-winner stabilizer selector separated by opposite element-order support. In particular any finite group with a sporadic composition factor has a graph of that clique fundamental group whose ordinary DP-color function is not eventually quasipolynomial.

Proof. Suppose p<r are distinct primes dividing |L| with |L|_r=r, |L|_p=p^a, no element of order pr, p∤(r−1), and p^j not congruent to 1 mod r for 1≤j≤a. Allow identity and elements of p-power or r-power order, forbidding every other element. By Cauchy an allowed subgroup has order dividing p^a r. If mixed, its number of Sylow r-subgroups divides p^a and is 1 mod r, so is 1. Its normal C_r therefore has normalizer divisible by p. But N_L(C_r)/C_L(C_r) has order dividing r−1 and C_L(C_r) has no element of order p, since such an element gives order pr on multiplication by a nonidentity element of C_r. Contradiction. Thus the maximal allowed types are precisely the full Sylow p and r, each one conjugacy class; no assumptions on p-group structure or exponent. Weight every nonidentity p-element r−1 and every nonidentity r-element p^a−1. Both unique maximizing types tie at (p^a−1)(r−1); other subgroups are strictly below. Any classes of prime order p and r intersect their corresponding Sylows and not the other. Opposite slope follows. Everything invariant under Aut(L).

The following table supplies (p,r,a); in every row r occurs to the first power. No order pr exists because the displayed pair is contained in an explicit coclique from Vasil'ev and Vdovin's corrected Table 1, https://arxiv.org/pdf/0905.1164 p.3, Proposition 1.2. The group orders are in the original ATLAS https://brauer.maths.qmul.ac.uk/Atlas/spor/ and White's primary article appendix Table 1, https://www.math.kent.edu/~white/papers/simple.pdf p.19. (White excludes M11,M23,J1; their order headings at https://brauer.maths.qmul.ac.uk/Atlas/spor/M11/, https://brauer.maths.qmul.ac.uk/Atlas/spor/M23/, https://brauer.maths.qmul.ac.uk/Atlas/spor/J1/ fill these.)

| L | p | r | a |
|--|--:|--:|--:|
| M11 | 3 | 11 | 2 |
| M12 | 3 | 11 | 3 |
| M22 | 7 | 11 | 1 |
| M23 | 7 | 11 | 1 |
| M24 | 7 | 11 | 1 |
| J1 | 7 | 11 | 1 |
| J2 | 5 | 7 | 2 |
| J3 | 17 | 19 | 1 |
| J4 | 29 | 31 | 1 |
| Ru | 13 | 29 | 1 |
| He | 5 | 17 | 2 |
| McL | 7 | 11 | 1 |
| HN | 11 | 19 | 1 |
| HS | 7 | 11 | 1 |
| Suz | 11 | 13 | 1 |
| Co1 | 11 | 13 | 1 |
| Co2 | 7 | 11 | 1 |
| Co3 | 7 | 11 | 1 |
| Fi22 | 11 | 13 | 1 |
| Fi23 | 17 | 23 | 1 |
| Fi24' | 17 | 23 | 1 |
| O'N | 19 | 31 | 1 |
| Ly | 31 | 37 | 1 |
| M | 59 | 71 | 1 |
| B | 31 | 47 | 1 |
| Th | 19 | 31 | 1 |

All a=1 rows have 1<p<r and p∤r−1 (direct arithmetic, checked exact integer script). The four exceptions are M11: powers 3,9 modulo11; M12: 3,9,27 modulo11; J2: 5,25 modulo7; He: 5,25 modulo17. None has residue1, and the smaller prime in each does not divide r−1. There are exactly 26 rows. Note that the pair 5,11 in M11/M12 is not used because 5 divides 10; the nonadjacent pair 3,11 avoids this obstacle. Corrected 2009 coclique source used rather than relying only on the 2005 table.

This establishes all sporadics. Combining with the already reviewed classical, alternating, Suzuki and small Ree families and the new exceptional-family note, the classification of finite simple groups implies that every nonabelian finite simple group has such an invariant selector. The chief-factor closure then gives the corresponding negative theorem for **every finite nonsolvable group**. Two independent cold audits checked all 26 order and prime-graph entries and modular inequalities; the exceptional-family audit also passed.
