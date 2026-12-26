# Bounded solutions of the survival equation

The [Lean source](SurvivalLimits.lean) checks the last analytic step of the [real-input converse](../../realconverse.tex) for all real times. It assumes $Y$ is nonnegative, bounded above, and has derivative $Y+Y^2/2-b$ at every real time with $b\ge0$. It proves $Y(t)=\sqrt{1+2b}-1$ everywhere. Set $b=b_*/c_G$ in the manuscript. The argument first proves that a bounded solution of $w'=a w$ with $a(t)\ge1$ vanishes identically, using the derivative of $e^{-2t}w(t)^2$.

These are analytic results. The discrete-to-continuum limit, phase argument and identification of the forcing term are outside the formal statement. The [earlier finite checks](../README.md) have separate dependencies.

Lean 4.37.1 with Mathlib v4.37.1, commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. From this directory with Lean and Lake available, obtain a clean Mathlib checkout and run the following.

~~~sh
git clone --depth 1 -b v4.37.1 https://github.com/leanprover-community/mathlib4.git /tmp/dr-mathlib
(cd /tmp/dr-mathlib && lake exe cache get Mathlib/Analysis/Calculus/Deriv/MeanValue.lean Mathlib/Analysis/Calculus/Deriv/Pow.lean Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean Mathlib/Tactic/Linarith.lean Mathlib/Tactic/Positivity.lean Mathlib/Tactic/Ring.lean Mathlib/Tactic/FieldSimp.lean)
bash check.sh /tmp/dr-mathlib | diff -u receipt.txt -
~~~

The script builds the module in a temporary directory with warnings treated as errors, checks the revision, and checks both axiom reports against the list in [the saved run](receipt.txt).
