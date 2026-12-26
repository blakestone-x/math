# Continuing the escape formula along a path

This is a partial formalization of [the complex escape proof](../../Multiplier/picard.tex). Lean checks the obstruction to the first loss of escape on a whole path. It does not need a global assumption that the escaping region is connected.

[ContinueEscape.lean](ContinueEscape.lean) contains two results.

* For a continuous real height on a path, starting strictly above a threshold, any descent to or below it implies a first contact at which the preceding closed subinterval stays at or above the threshold.
* Let $\gamma$ be a continuous path in the complex plane and $f$ an analytic function near its image. Let $g$ be analytic near each path point whose height is at least $R$. Assume $f$ and $g$ agree on a neighborhood of the initial point, and $|g|<|f|$ at every path point of height exactly $R$. If the starting height exceeds $R$, the whole path stays strictly above $R$ and the two values agree everywhere on it. Lean uses the analytic identity principle on the preconnected image of each initial closed interval that stays at or above the threshold.

The code uses paths and heights defined continuously on the real line, restricted in the conclusion and the analytic hypotheses to $[0,1]$. A path and its height can be extended by constants beyond the two endpoints. In the paper the height is $|u_J|$ at a single sufficiently large generation, $f$ is the proposed extension, and $g$ is the normalized limit on the region of escape, with arbitrary values elsewhere. The gap at contact comes from $2m^{-J}R<\min|f|$ on the path. The escape estimates, construction of these functions and paths, the analytic hypotheses, Picard's theorem and consequences for the real free energy are outside this Lean file.

## Reproduce

Checked in Lean 4.37.1 with Mathlib v4.37.1 pinned to commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. Run the following from this directory with Lake available.

~~~sh
git clone --depth 1 -b v4.37.1 https://github.com/leanprover-community/mathlib4.git /tmp/dr-mathlib
(cd /tmp/dr-mathlib && lake exe cache get Mathlib/Analysis/Analytic/Uniqueness.lean Mathlib/Analysis/Complex/Basic.lean Mathlib/Topology/Order/IntermediateValue.lean)
bash check.sh /tmp/dr-mathlib | diff -u receipt.txt -
~~~

[The verification script](check.sh) checks the exact commit, builds a temporary object with warnings treated as errors and checks the two axiom reports, both listing only propext, Classical.choice and Quot.sound. The [receipt](receipt.txt) includes the source checksum.
