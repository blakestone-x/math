# Five questions about the Chermak–Delgado deficit

**Blake Stone · January 1, 2027 · AI-assisted preprint and review packet**

[Paper, 11 pages](five-questions.pdf) · [LaTeX](five-questions.tex) · [Fixed-prime supplement](two-primes.md) · [Prior work](novelty.md) · [Lean proof](../lean/Unrestricted.lean) · [Replay log](replay.txt) · [Submission guide](submission-guide.md) · [Letter draft](cover-letter.md) · [Post draft](post.txt) · [Reply](../formal/reply.txt) · [Journal inquiry](../formal/journal-email.md)

[Lean proofs](../formal/README.md) now cover all five answers, the fixed-prime criterion and nilpotent realization of the even values. Questions 4 and 5 use finite checks via Lean’s native compiler. [Axioms](../formal/axioms.txt) · [Proof audit](../formal/audit.md).

The deficit $\delta(G)$ counts individual subgroups $H$ for which some subgroup has strictly greater measure $|H||C_G(H)|$. A conjugacy class contributes its full size. The two central results are the sharp order bound and a construction of the full spectrum in nonabelian groups. The source is [Burrell, Cocke and McCulloch, Section 6](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14). These are five questions. Their answers have different claims to originality.

| Question | Answer | Evidence |
|---|---|---|
| 1. Cyclic minimum | Yes. The proper-divisor bound fails precisely for the quaternion group of order eight. Its deficit is 1, compared with 3 for the cyclic group of order eight. | Theorem A, Sections 2–4. Unrestricted Lean proof and [expanded statement](Statement.lean). |
| 2. Upper bound from multiplicity | No. The elementary abelian group of order $p^2$ has deficit $p+2$ at multiplicity two. | Section 5. [Lean](More.lean) proves unboundedness, for which an injection of $p$ lines suffices. |
| 3. Subgroup of order $p^k$ | The deficit is at least $k$ except possibly for $Q_8$. Only at that group can the full loss of two be needed. | Section 5. [Lean](More.lean) proves the subgroup statement. The stronger sum over prime multiplicities follows in the paper. |
| 4. Solvability | The largest threshold is 57 for a strict inequality. The group $A_5$ attains 57 and is nonsolvable. | Section 5. The paper applies subnormality and Zarrin's theorem. [Lean](../formal/QuestionFour.lean) counts simple sections and checks a sharp witness directly. |
| 5. Realization | Literally $m=1$ works. If the deficit is required to equal the variable $k$, the least threshold is 4. The complete spectrum is 1 and all integers from 4 on. | Theorem B, Section 6. [Lean](../formal/Statements.lean) verifies the spectrum by a fixed-prime construction. The metacyclic refinement uses the paper’s proof. [GAP checks](spectrum.txt). |

Theorem B uses metacyclic groups of order divisible by at most two distinct primes per example. Every even value in the spectrum occurs in a nilpotent group of this kind. Three progressions cover all values from 62 on. Every value from 921 on occurs with order $17^2\cdot2^a$. These last two cutoffs are sufficient for the displayed families. Only the threshold 4 is asserted optimal for unrestricted nonabelian realization.

The [supplement](two-primes.md) characterizes the allowed sets of primes giving the full spectrum. Exactly those containing **both 2 and 3** work. The three order-64 counts there use explicit finite computation. This statement imposes no metacyclic condition.

## Independent review

The paper and supplement await human review. Computer checks and AI-assisted attempts to falsify the results are documented below. Earlier preprints on [equality](../manuscript.pdf), the [noncyclic minimum](../minimum.pdf), and [small nonsolvable deficits](../../Chermak-Delgado-Small-Deficits-20261231/README.md) retain distinct results and verification boundaries. Their stronger classifications are unnecessary for this paper.

1. **Check the statement first.** Read [Statement.lean](Statement.lean) and [Literal.lean](../lean/Literal.lean) before the proof. The former counts proper divisors directly, expands the centralizer into a predicate on elements and includes a strict negative control at $Q_8$. Check that the omitted subgroup and its competitor use the same ambient group. The latter file also expresses the count by subtraction.
2. **Try to break the transfer step.** In Section 2 the set-product hypotheses for every twist are essential. When comparing the two transfers the values being divided lie in the common cyclic intersection. Replacing a set product by mere generation, or using only equality of three orders, loses information. See the [order-32 control](../factor-audit.md). The paper uses transfer even at order four. The Lean proof handles small cyclic maximizers separately.
3. **Check the quotient count.** Induction on the number of omissions inside a nilpotent maximizer alone fails. [Examples](../center-loss.pdf) have unbounded loss. Sections 3–4 reserve exactly the trivial quotient image and one subgroup of order $p$. Check recovery of $V$ by intersecting with the fixed Sylow subgroup after adjoining the Hall complement. A cyclic product among the replacements has exactly the reserved nontrivial image. A noncyclic product cannot duplicate the remaining cyclic counts. See the [formal counting guide](../lean/Counting.md).
4. **Check endpoints.** The inequality for solvability is strict. In Question 5 the same letter $m$ occurs twice in the printed question. Check both readings. In (6.1) the action must retain its order modulo $q$. The small modular family at $p=2$ starts at $a=4$, since the excluded inversion example at order eight has deficit five. In the even construction the case $16\mid k+6$ requires separate treatment at ten.
5. **Check the supplement separately.** Verify the direct product with a central $C_3$ by counting graphs of homomorphisms. Applying the coprime formula at that step would be invalid. The formula is used only when adjoining the cyclic 2-group.

## Replay

The [original proof at the fixed revision](https://github.com/blakestone-x/math/tree/0fb8035125c6a141a23a542ab68db64f753fc0db/Group-Theory/Chermak-Delgado-Equality-20261231/lean) uses Lean 4.19.0 and Mathlib v4.19.0. With Elan, Lake and network access for dependencies, start in this directory.

```sh
cd ../lean
lake update
lake exe cache get
lake env bash ../submission/recheck.sh
```

The recorded run used a local cache of these dependencies and the pinned compiler with a fresh temporary directory for all project modules. [recheck.sh](recheck.sh) invokes the original replay, builds 58 proof modules with trust level zero and warnings as errors, checks the original audit and literal statements, then checks the two files in this directory. Its output comparisons cover the original [218 dependency reports](../lean/axioms.txt) and [six statements](../lean/literal.txt), then [two expanded checks](statement.txt) and [six further results](more.txt). The only reported axioms are propositional extensionality, classical choice and quotient soundness. No database of groups enters the Lean proof.

The arithmetic statements in More.lean concern the formulas in the article. The [full replay](../formal/replay.sh) adds the group constructions, both readings of Question 5, the fixed-prime criterion and the solvability threshold. Run `lake env bash ../formal/replay.sh` from the lean directory after installing dependencies. Its [additional dependency report](../formal/axioms.txt) includes Lean.ofReduceBool for finite calculations. The exact metacyclic and specific progression refinements remain written proofs.

For GAP 4.14.0 with SmallGrp 1.5.4, Python 3 and pdfLaTeX, start again in this directory. The adversarial run is substantially longer than the example checks.

```sh
set -eu
tmp=$(mktemp -d)
for test in spectrum adversarial two-primes; do
    gap -q -A -T -b -r --quitonbreak "$test.g" </dev/null > "$tmp/$test.txt"
    expected="$test.txt"
    if [ "$test" = two-primes ]; then expected=two-primes-gap.txt; fi
    diff -u "$expected" "$tmp/$test.txt"
done
python3 two-primes.py > "$tmp/explicit.txt"
diff -u two-primes.txt "$tmp/explicit.txt"
for pass in 1 2 3; do
    pdflatex -no-shell-escape -halt-on-error -output-directory="$tmp" five-questions.tex
done
```

## Attempts to find counterexamples

[adversarial.g](adversarial.g) and its [output](adversarial.txt) separate three tests.

* **Cyclic factors.** The search space consists of 39,478,143 ordered element pairs in all 2,698 groups of orders 4, 8, 9, 16, 25, 27, 32, 49, 64, 81, 125 and 128 in SmallGrp. Size filters discard impossible pairs before expensive tests. Of 105,888 initial candidates, 4,224 pass a weakened high-order test but fail the required twisted product. All 24 satisfying the complete hypotheses occur in $Q_8$.
* **Local inequality.** For 3,049 maximal subgroups in noncyclic groups at the seven orders listed in the output, the test checks 26,584 largest cyclic choices, including 2,578 noncentral intersections. Twenty choices attain equality in the chain estimate. This test uses the local group itself as ambient group.
* **Loss of center.** Eight choices of the extension in fixed Sylow subgroups of five groups of orders 216, 1080, 648, 1296 and 4536 test the slice, recovery of the products, actual omissions and disjointness. The last group has 2,867 omissions. Coincident row totals can represent different choices of extension.

[spectrum.g](spectrum.g) recomputes 36 examples by weighting conjugacy classes by size. It includes witnesses for the ten residual values in the optional arithmetic check, and all three starting values for the fixed odd part 289. The [supplementary GAP test](two-primes.g) checks eight additional cases. A [standalone Python computation](two-primes.py) independently counts all subgroups and centralizers of the three permutation groups used in the supplement.

## Next question

Does requiring **both** metacyclicity and prime divisors drawn exclusively from $\{2,3\}$ still give the whole spectrum? The two realization theorems impose these conditions separately. A useful first test is deficit 58. The supplied example has seven maximal subgroups of index two, so it requires three generators and cannot be metacyclic. A search restricted to groups of small order cannot settle this question.
