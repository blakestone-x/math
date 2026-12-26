# Rigidity of the contrast

This is a Lean proof of the real variable argument in [the contrast theorem](../../Multiplier/contrast.tex), in a form that also applies without a periodicity assumption. The polynomial recursion, its growth function, the strict convexity proof, the complex argument excluding a pure exponential and the transfer to the free energy are outside this formalization.

Suppose $G$ on the real line is positive, strictly increasing and differentiable, with nondecreasing derivative $D$. Let $L>0$. If

$$
\max_{0\le v\le1}\left(v-\frac{G(x+v)/G(x)-1}{L}\right)=C
$$

is independent of $x$ and always attained at an interior point, then $G(x)=G(0)\exp(cx)$ for some $c>0$. [Contrast.lean](Contrast.lean) assumes the equivalent upper bound on the open interval and interior equality, with both denominators cleared. The upper bound extends to the two endpoints by continuity.

The formal proof uses a second route after differentiating the two supporting inequalities. Write $u(x)$ for an interior maximizer. The first derivative identities make $x\mapsto x+u(x)$ increasing with $u(x+u(x))=u(x)$. Its iterates are $x+nu(x)$. These preserve order for every $n$, so $u$ is nondecreasing. Each forward orbit moves arbitrarily far to the right with fixed displacement, forcing $u$ to be constant. The derivative identities now imply $G'=cG$. This gives the exponential formula by a zero-derivative argument.

## Verification

Run from this directory with Lean 4.37.1 and Lake. The Mathlib tag v4.37.1 is pinned to commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf.

~~~sh
git clone --depth 1 -b v4.37.1 https://github.com/leanprover-community/mathlib4.git /tmp/dr-mathlib
(cd /tmp/dr-mathlib && lake exe cache get Mathlib/Analysis/Calculus/LocalExtr/Basic.lean Mathlib/Analysis/Calculus/MeanValue.lean Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean Mathlib/Tactic/Linarith.lean Mathlib/Tactic/Ring.lean)
bash check.sh /tmp/dr-mathlib | diff -u receipt.txt -
~~~

The [check script](check.sh) builds a temporary object with warnings treated as errors. Both printed declarations depend only on propext, Classical.choice and Quot.sound. See the [receipt](receipt.txt) for the exact build version and source hash.
