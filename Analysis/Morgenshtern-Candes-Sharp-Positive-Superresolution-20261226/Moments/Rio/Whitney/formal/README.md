# A formal check of the discounted Bellman construction

[Bellman.lean](Bellman.lean) checks the scalar step that turns controlled upper second differences into two-sided bounds. It uses all finite binary decision trees, an equivalent formulation of the iteration in the paper. The development verifies the algebraic cancellation, the weighted invariant, passage to infima and the opposite inequality. It is a partial formalization of the Whitney argument.

## Formal statement

Fix an additive commutative group \(G\), an arbitrary set \(I\) of decisions, a stopping value \(U:G\to\mathbb R\), displacements \(v_i\in G\), discount parameters \(t_i\), size parameters \(q_i\), and charges \(H_i:G\to\mathbb R\). Define \(A_i f(x)=(f(x+v_i)+f(x-v_i))/2\) and \(\Delta_i=A_i-I\), where \(I\) in this last expression denotes the identity.

The main theorem WhitneyBellman.bellman produces **one** \(F:G\to\mathbb R\) simultaneously for all reference functions \(P\), weights \(w\) and constants \(K\) satisfying WhitneyBellman.Control. Here \(K,w,q_i\) are nonnegative, \(0\le t_i\le1/2\), and
\[
 A_i w\le (1+t_i/4)w.
\]
Write \(B=U-P\) and \(J_i=H_i+\Delta_i P\). The remaining assumptions are
\[
 |B|\le Kw,\qquad \Delta_z B\le K q_z w,\qquad
 |J_i|\le Kt_iw,\qquad \Delta_z J_i\le Kq_z t_i w .
\]
The output satisfies, pointwise for every allowed step,
\[
 |F-P|\le4Kw,\qquad
 -11Kt_iw\le\Delta_i(F-P)\le4Kq_iw.
\]
Neither a compact direction set nor attained minima are assumed.

## Relation to the manuscript

Use the additive group of the Hilbert space. Let \(I\) be the admissible nonzero steps in the iteration, \(q_i=|v_i|^2,\ t_i=\lambda q_i\), \(\lambda=4 C_0\Lambda^2\). The shift inequality is then exactly the centered weight estimate. For each site take \(P=P_a,\ w=w_a\). The stop and charge estimates in the paper give the hypotheses for a sufficiently large common \(K=C\Lambda^2\). The output bounds become \(O(\Lambda^2 w_a)\) in value and \(O(\Lambda^4 |v_i|^2 w_a)\) for both signs of the centered differences.

For a finite decision tree, the value at a leaf is \(U(x)\). A branch labeled \(i\) gives \(t_iU(x)+(1-t_i)((L(x+v_i)+R(x-v_i))/2+H_i(x))\), with \(L,R\) the two subtree values. The output is the pointwise real infimum over all finite trees. Restricting to depth at most \(n\) gives the paper's \(n\)-th iterate by induction, since the choices of left and right subtrees are independent and their means enter with nonnegative coefficients. Every tree has finite depth. This identification with the paper's specific sequence is an explanatory equivalence outside the Lean file. The tree proof establishes the displayed existence theorem directly.

The proof of WhitneyBellman.invariant works by induction on arbitrary finite trees and uses the same local decision at both translates of the center. WhitneyBellman.upperGap passes the upper bound through the infimum using only its order properties. WhitneyBellman.oneStep takes the two subtree infima independently, again by order properties. WhitneyBellman.lowerGap rearranges that inequality and applies the signed value estimates.

The construction of the upper envelopes, the analytic estimates on weights and polynomials, the passage to Fréchet regularity, the smoothing theorem, gluing and the final Whitney extension are outside this formal verification. No Lean theorem here asserts a complete extension theorem.

## Reproduction

Use Lean 4.37.1 with the Mathlib revision printed in [receipt.txt](receipt.txt). In that checkout, acquire the imported compiled dependencies if needed.

~~~sh
lake exe cache get Mathlib.Analysis.Complex.Basic Mathlib.Tactic.Linarith Mathlib.Tactic.Ring Mathlib.Tactic.Positivity Mathlib.Tactic.Abel
~~~

From this directory run the following, giving the path to that Mathlib checkout.

~~~sh
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

The script checks the Git revision, compiles in a fresh temporary directory with warnings treated as errors, verifies all eleven axiom reports and checks for unfinished proof markers. The only axioms reported are propositional extensionality, classical choice and soundness of quotients. The receipt also records the exact Lean version and source digest. The script needs Bash, Lean, Mathlib, Git and standard command line tools.
