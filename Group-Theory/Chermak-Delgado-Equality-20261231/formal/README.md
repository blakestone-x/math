# Five answers in Lean

**Blake Stone · January 1, 2027 · AI-assisted preprint, proofs and review materials**

[Read the paper](../submission/five-questions.pdf) · [Original questions, page 14](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14) · [Fixed primes](../submission/two-primes.md) · [Audit and prior work](audit.md) · [Rebuild](replay.sh) · [Replay log](replay.txt) · [Axioms](axioms.txt)

How many subgroups can fall short of the largest Chermak–Delgado measure in a finite nonabelian group? **Exactly one, or any integer from four on.** One fixed pair of allowed primes works for every value. Both primes are necessary.

Write $m_G(H)=|H|\,|C_G(H)|$. We count an individual subgroup $H$ once if some $K\le G$ has $m_G(H)<m_G(K)$. Write $\delta(G)$ for this count. The proof uses the same ambient group throughout. The [expanded predicate](SolvabilityAudit.lean) checks that this is precisely the previously formalized deficit.

| Burrell, Cocke and McCulloch, Section 6 | Answer | Statement to inspect |
|---|---|---|
| 1. Cyclic minimum | $\delta(G)\ge\tau(|G|)-1$ exactly when $G\not\cong Q_8$. | [Proper divisors](../submission/Statement.lean), [cyclic comparison](../lean/Unrestricted.lean) |
| 2. Upper bound from prime multiplicities | No. At multiplicity two the deficit is unbounded. | [FiveQuestions.question_two](../submission/More.lean) |
| 3. A subgroup of order $p^k$ | $\delta(G)\ge k$ outside $Q_8$. The exceptional loss is at most two and is sharp for $k=3$. | [FiveQuestions.question_three](../submission/More.lean) |
| 4. Solvability | The implication $\delta(G)<m\Rightarrow G$ solvable holds for every finite group exactly when $m\le57$. | [question_four](SolvabilityAudit.lean), [sharpness](Example60.lean) |
| 5. Realization | The printed target $m$ permits $m=1$. With target $k$, the valid thresholds are precisely $m\ge4$. The spectrum is $\{1\}\cup[4,\infty)\cap\mathbb N$. | [question_five_printed, question_five and spectrum](Statements.lean) |
| Fixed primes | An allowed prime set realizes that exact spectrum iff it contains 2 and 3. All even values at least four have nilpotent witnesses with this restriction. | [fixed_prime and even_nilpotent](Statements.lean) |

The first three proofs retain their [original scope](../submission/README.md). The present 33 Lean modules add both directions of each new equivalence. The universal lower bounds also appear at arbitrary type universes, by transporting a finite group to a finite type in the lowest universe. Existence statements give actual groups in that universe.

## How the solvability proof works

[SimpleSection](SimpleSection.lean) chooses a smallest nonsolvable subgroup and divides by a maximal proper normal subgroup. In that simple quotient every proper nontrivial subgroup pulls back to a distinct omission in the ambient group. Indeed a maximizer properly inside the chosen subgroup would lie in a proper normal overgroup by [normal_step](../lean/Envelope.lean). Its image would contradict simplicity. Thus the deficit is at least the total subgroup count of the simple quotient minus two.

[SimpleCounts](SimpleCounts.lean) embeds a nonsolvable simple group of order $n$ in the alternating group of degree $t$ for any proper subgroup index $t$. In particular $2n\mid t!$. Each conjugacy class of proper nontrivial subgroups contributes its normalizer index. [SylowCounts](SylowCounts.lean) uses transfer to show that the least prime divisor $p$ occurs at least twice. For some other prime $q$ the orders $p,p^2,q$ occur. If there were at most 56 nontrivial proper subgroups, at least one of these three orders would contribute at most 18. Hence $n\mid18!/2$.

[Sieve](Sieve.lean) enumerates the divisors of that explicit product and branches on Sylow numbers. It charges each order only once. [Six](Six.lean) supplies the extra bounds at 60 and 168. [SimpleBound](SimpleBound.lean) proves that any actual group would follow a branch with the indicated lower bounds, which all exceed the budget. This proves the 59-subgroup minimum needed here without a classification hypothesis or an assumed solvability theorem. The sharpness check [Example60](Example60.lean) uses a multiplication table obtained from $A_5$. Lean proves directly that the table defines a group of order 60, that every element is a commutator, that the group is nontrivial, and that 59 subgroups and two maximizers give deficit 57. No identification of the table with $A_5$ is required.

## How the spectrum proof works

[Exclusions](Exclusions.lean) uses Question 1 and [small prime powers](SmallCube.lean) to show that a nonabelian group of deficit at most four has either deficit one and order eight or deficit four and order 27. [FourthCenter](FourthCenter.lean) and [FourthLow](FourthLow.lean) rule out fourth powers by constructing omitted subgroups. The proof requires no external low-deficit classification.

[OddFamily](OddFamily.lean) realizes every odd value from five by inversion on a cyclic group of order three. [Fibres](Fibres.lean), [BaseRing](BaseRing.lean) and [Twisted](Twisted.lean) count subgroups and maximizers in the even families. [EvenFamily](EvenFamily.lean) supplies the two progressions and a group with 512 subgroups and six maximizers. [Realize](Realize.lean) splits $k+6$ into its odd part and a power of two. Only five isolated even values require individual witnesses. [Spectrum](Spectrum.lean) combines existence with the exclusions and proves sharpness and necessity.

| Deficit | Group order | Subgroups | Maximizers | Certificate |
|---:|---:|---:|---:|---|
| 10 | 16 | 15 | 5 | [Example10](Example10.lean) |
| 26 | 729 | 49 | 23 | [Residue26](Residue26.lean) |
| 58 | 64 | 69 | 11 | [Example58](Example58.lean) |
| 122 | 64 | 137 | 15 | [Example122](Example122.lean) |
| 250 | 64 | 265 | 15 | [Example250](Example250.lean) |

[Census](Census.lean) checks identity, closure, inverses, distinctness and completeness of the proposed lists. To see completeness, take a largest listed subgroup inside a hypothetical omission and a least-coded missing element. Products either force a smaller missing element or produce a larger listed subgroup, both contradictions. [Translate](Translate.lean) uses just selected translates for the order-729 witness. The score counts the centralizer in the entire group. GAP supplied table data for the five groups of orders 16, 60 and 64. Their laws and counts are checked in Lean. The order-729 group instead uses the explicit twisted multiplication. The GAP identifiers and any matching of particular presentations are outside the formal claim.

## Reproduction and trust

Use Lean 4.19.0 and Mathlib v4.19.0. From this directory run the following with Elan and Lake installed.

```sh
cd ../lean
lake update
lake exe cache get
lake env bash ../formal/replay.sh
```

The script rebuilds the original project in a temporary directory, checks its dependency reports and both submission modules, then checks these sources with trust level zero and warnings as errors. Allow several minutes for the larger certificates. The [dependency report](axioms.txt) lists the dependencies of the public results here. The original Questions 1–3 use propositional extensionality, classical choice and quotient soundness. Finite checks for Questions 4 and 5 and the prime-set theorem additionally use **Lean.ofReduceBool** through **native_decide**. This trusts Lean's compiler and runtime. There is no external group census assumption, custom mathematical axiom or admitted proof.

The proof verifies the answers. The article uses other arguments for some of them. Its metacyclic refinement, particular progressions and earlier papers' equality classifications have their own evidence. No claim of machine verification of every sentence or of human peer review is made. See the [adversarial tests](Controls.lean), [independent arithmetic check](stress.py) and [novelty assessment](audit.md). The [journal inquiry](journal-email.md) and [reply](reply.txt) are drafts only.
