# Handoff · 26 December 2026

[Overview](README.md) · [Paper](paper.pdf) · [Parent handoff](../HANDOFF.md)

## Proof map

1. [Finite choices](menus.tex) give histories of discrete labels. Early labels can be fixed by an open condition. Later labels converge in norm separately along each history and in each scalar evaluation uniformly across histories. Use closed refinements of a finite open cover. A non-strict inequality involving a lower semicontinuous right side would not itself ensure closedness.
2. The derivative rank of histories measured in the supremum norm over all entries is small at each scale. Construct forests approximating whole histories. A common subsequence ensures at most one transient change for each active center before changing vertices. This yields countably encodable ranks strictly decreasing at changes and only finitely many arrays at each stage of one operator.
3. [Coding](coding.tex) uses all syntactically possible codes. K shared digits give a target of modulus at most 1−2^(−K). At i < K only a finite reading is needed for each fixed vector, with error ≤ 2^(−2i−7). Scalar clipping gives a maximum estimate without additive loss. Stop exactly at K. The [tree](tree.tex) records changes after an initial countdown. Every child that actually changes a node value agrees through its record time and is early. There are only finitely many such children.
4. At the [endpoint](endpoint.tex) superexponentially decreasing tails reduce the need for additional observations to exactly one digit. The reverse obstruction is local norm compactness of unions of norming faces in a subquotient of c₀. Borsuk–Ulam removes finitely many nonisolated points by finding a unit vector with almost optimal lifts vanishing there. A finite-dimensional correction recovers all required dual functionals. The [Hilbert case](hilbert.tex) uses a linear covering radius in the norm defect against a quadratic cost for tilting the head.
5. For [one subspace](surject.tex), preserve distances to a dense list in the range together with evaluations by a dense list in the adjoint image. This gives both uniformities needed in step 1 without assuming finite-rank linear approximations. Rounding both ways gives a contraction from the span of coordinate functions onto the measurements. Only the operator-specific quotient gives linearity. Exact inversion on every branch would be unjustified.
6. The [complex variant](complex.tex) uses a tag in the first digit, lengthening the initial countdown. The unit disk projection only gives an additive error, absorbed by an arbitrarily small initial gap.

## Verification and corrections

Run from this directory

~~~sh
mkdir -p /tmp/common-quotient
latexmk -pdf -outdir=/tmp/common-quotient -halt-on-error paper.tex
python3 -B verify.py | diff -u checks.txt -
~~~

[Finite tests](verify.py) merge equal rational residuals, keeping the multiplicities of three possible readings at every preterminal step, on both schedules through length 16. They also vary the timing of label changes and check bracket recovery. These finite checks do not certify transfinite induction, continuity or universality.

The [initial adversarial report](reviews/universal-audit.md) covers the common quotient before the tag and extra theorems. Its statement about not obtaining a quotient factorization describes that earlier version. The [endpoint report](reviews/odell-endpoint.md) develops the ordinal threshold independently of the final presentation. See also the [fixed-subspace review](reviews/odell-onto-audit.md).

An early approach tried first to build a monotone finite-dimensional decomposition. Its claimed projection identity failed because a later projection created a nonzero new coordinate on an earlier image. A correction would have to fill all future coordinates at the earlier step. The final proof bypasses the decomposition entirely. Another attempt used a sequence of dense primal generators with a shrinking basis. Its coordinate vectors would have to be weakly null despite mapping to a dense sequence, which is impossible. The two sets of tests in step 5 replace that assumption.

## Precise next questions

* Is ω² necessary for the **fixed subspace** version for compact operators? The present lower bound concerns a **fixed quotient**. In the new problem the kernel may vary. A representative in one fixed subspace can have norm approaching one with no norm-one limit. Determine if a single subspace of c₀ can have all the required metric quotient maps by encoding this lack of attainment.
* For a family without extra identity heads, quantify the compactness of individual faces of the adjoint image at input vectors where the operator attains its norm. The diagonal obstruction exploits exactly one face. It does not imply a necessary covering bound on the whole adjoint image without amplification.
* Test how much of the complex obstruction survives uniform convexity. The two-dimensional phase example from the parent paper uses flat faces. A positive proof would have to align phases to higher accuracy at almost norming inputs while retaining countable compactness.
* For formal work first prove the exact stopping lemma with variable weights, then the finite-exception property on the tree. The Lean treatment of the earlier ordinal example already supplies the quotient norm argument. Keep the two kernel constructions separate.

## Extension to finite multiplicities and cardinal thresholds

The [additional review](reviews/universal-extended-review.md) gives a direct simple-top argument with no quotient. To handle every finite multiplicity in [Theorem 9](multiple.tex), the d limit values are nonlinear saturated coordinates of the head vector. Arbitrary small-coordinate lifts can be stored as half-differences of pairs tending to these same limit values. The first set of readings cancels the nonlinear terms exactly. The remaining linear corrections detect small singular values in every direction. Use a separate finite-dimensional block for the finitely many large singular values and split the slack in the squared norm between the two tests. The finite rational checks include the gain inequality in four square dimensions. The [cardinal extension](cardinals.tex) uses the countability of the union of the supports of a sequence of absolutely summable vectors, even over an uncountable index set. In the lower bound one needs at most the density of the subquotient many centers and therefore as many covering profiles. This reduces the two extremal cardinalities to eventual domination and eventual unboundedness.

A next test beyond Hilbert space is whether the top singular multiplicity has a geometric replacement in terms of the norm-attaining set and an odd continuous map out of it. For a finite collection of separated smooth norm-attaining directions one might prescribe saturated limits on neighborhoods of all of them. Control would also be needed where the modulus of norm loss is flatter than quadratic.

The [independent check of multiplicities and cardinal numbers](reviews/odell-multiple-audit.md) also describes a formulation by a finite-dimensional adjustment in a product of quotient spaces. The paper uses the explicit joint readings so continuity is required only on the original compact space.
