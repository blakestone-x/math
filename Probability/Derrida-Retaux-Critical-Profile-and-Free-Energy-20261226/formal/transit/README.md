# Propagating the geometric transit bounds

[TransitBarriers.lean](TransitBarriers.lean) formalizes the propagation from local graph and time inequalities to the two enclosures in [the mean-two certificate](../../transit-certificate.tex). It applies to an arbitrary real orbit indexed backwards, with positive $x_i\le R$, nonnegative $h_i$, both tending to zero, satisfying
$$
 x_i=x_{i+1}+h_{i+1},\qquad h_i=h_{i+1}w(x_i),\qquad
 w(t)=1+\frac{t}{2+t}.
$$
The final theorem takes $R=1/5000$ and uses exactly the polynomial centers $P,T$ of the certificate. Lean treats the base time function as a parameter. Take it to be $-4/x+2\log x$ for positive $x$. The value at zero does not enter.

## What Lean proves

* The rational expression for $w$ equals $2(1+t)/(2+t)$ on nonnegative arguments. Every such orbit satisfies $x_i^2\le6h_i$ when $R\le1$.
* Given $p=P+e x^9$ with $e=1$ or $-1$, the signed one-step graph inequality propagates to $e(h_i-p(x_i))\le0$ at every index. The formal proof controls the positive part of this signed violation times $\exp(-30 x_i)$. It is nondecreasing towards the past and tends to zero. This avoids taking an infinite product of derivative bounds.
* Given the one-step signed time inequality at the graph and monotonicity of the corrected time, the time bound propagates from the past. The normalization is $c=\lim_{i\to\infty}(\mathrm{base}(x_i)+i)$.
* Combining both signs gives $|h_0-P(x_0)|\le x_0^9$ and $|c-\mathrm{base}(x_0)-T(x_0)|\le4x_0^6$.

## Inputs and scope

The two hypotheses named Certified in the final theorem require the graph and clock signs at all $0<x\le R$, monotonicity of the corrected clock on $(0,2R]$, and elementary graph regularity and bounds. These include $0\le p(x)\le x^2$ through $R$ and $x/2-x^2\le p'(x)\le1$ through $2R$. The [rational checker](../../check-transit.py) checks polynomial inequalities implying these bounds and signs, using the alternating logarithm inequalities as justified in the manuscript. The Python calculations and their translation into these hypotheses are outside Lean. The construction of the orbit, the existence of its normalizing limit, and the directed numerical evaluation after the enclosures are also outside Lean. This is a partial formalization of the analytic argument.

## Reproduce

The checked environment is Lean 4.37.1 and Mathlib v4.37.1 at commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. From this directory with Lean and Lake available, obtain a Mathlib checkout and run the following commands.

~~~sh
git clone --depth 1 -b v4.37.1 https://github.com/leanprover-community/mathlib4.git /tmp/dr-mathlib
(cd /tmp/dr-mathlib && lake exe cache get Mathlib/Analysis/Calculus/Deriv/MeanValue.lean Mathlib/Analysis/Calculus/Deriv/Pow.lean Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean Mathlib/Tactic/Linarith.lean Mathlib/Tactic/Positivity.lean Mathlib/Tactic/Ring.lean Mathlib/Tactic/FieldSimp.lean)
bash check.sh /tmp/dr-mathlib | diff -u receipt.txt -
python3 ../../check-transit.py
~~~

The [build script](check.sh) uses a temporary directory, treats warnings as errors and verifies five axiom reports. Each report in [the receipt](receipt.txt) lists only propext, Classical.choice and Quot.sound.
