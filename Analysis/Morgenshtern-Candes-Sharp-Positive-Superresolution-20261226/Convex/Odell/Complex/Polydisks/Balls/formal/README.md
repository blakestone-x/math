# Formal scope for the parabolic cap

[Cap.lean](Cap.lean) · [Replay script](check.sh) · [Audit receipt](receipt.txt) · [Proposition 3](../construction.tex)

The formal result proves both scalar implications for arbitrary finite transverse index sets, including exact interpolation of the output. It is a partial verification of the positive direction of Theorem 1.

* Use \(D=d\), \(r=|z_0|\), \(a_i=\sqrt d\,|z_i|\), \(w_i=\sqrt d\,|w_i^{\rm paper}|\) and \(T=d\mu|t|\). The inputs named \(q,u_0,u_i\) are their scalar moduli. The common output phase and the use of either zero or the whole \(z_i\) as the auxiliary transverse variable are specified in the paper.
* **feasible** assumes \(D>0\) is the cardinality, \(0<c\le1/16\), \(0\le r\le1\), \(a_i\ge0\) and \(Dr^2+\sum a_i^2\le D\). It produces all the scalar variables, the inequalities in **Room**, and the output equation multiplied by \(D\). The lengths are at most \(2c\) before the final doubling, so \(\rho=16c\) suffices. **room** first constructs a common-phase budget at least as large as the desired output. **interpolate** spends exactly what is needed.
* **exclude** assumes the patch bounds \(1-c\le r\le1\), \(0\le a_i\le c/2\), the reverse triangle estimates in the cap inequalities, the output triangle inequality and \(T+(c/2)\sum w_i\le D(1/2-c)\). This last assumption follows from the stronger coefficient \(c/\sqrt2\) supplied by the four phases. The result is \(Dr^2+\sum a_i^2\le D\).

The complex triangle and phase arguments, the passage to a linear subquotient, the sphere covering, the construction and regularity of the norm, resolution of singularities and the entire obstruction direction are outside Lean. No claim of formal verification of the full theorem is made.

Use Lean 4.37.1 on PATH with Mathlib at commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf and its built dependencies. From the paper directory run

~~~sh
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

The script checks the version and revision, compiles with warnings as errors, records the source hash, checks the ten axiom reports, and rejects unfinished proofs and additional axiom declarations. The reported axioms are propositional extensionality, classical choice and quotient soundness. The first five lines of Cap.lean give all direct imports.
