# A two-probe rule for the four deferred Franel residue classes

Use \(f,t\) from the [root-field classification](three-aligned-root-field-772.md). For the residue pairs \((2,0),(2,1),(7,7),(7,8)\bmod9\), the [uniform coefficient formula](three-all-aligned-second-digit-769.md) gives \(b_0,b_1,b_2\equiv0\bmod9\) for \(b_j=[h^j]f(t+h)\); see the [literal substitution check](verify-three-deferred-rule-774.js). If \(v_3(b_0)=2\), the earlier cubic conclusion applies. Otherwise \(g(w)=f(t+3w)/27\) is an integral restricted series reducing to
\[
   \bar g(w)=A+Bw-tw^3 .
\]
Indeed \(b_2\equiv0\bmod9\) kills its contribution and the first digit of \(b_3\) is \(-t\). The probes at \(t\) and \(t+3\) modulo 81 give \(A=f(t)/27\bmod3\) and \(B=t+[f(t+3)-f(t)]/27\bmod3\).

- If \(B=t\) and \(A=0\), there are three simple roots in the base field.
- If \(B=t\) and \(A\ne0\), the cubic has no root in \(\mathbb F_3\), hence all three roots are simple in the unramified cubic extension and none is in the base field.
- If \(B=-t\), the cubic takes each value of \(\mathbb F_3\) once, giving one simple base-field root and a simple unramified quadratic pair.
- \(B=0\) is an inseparable reduction; higher precision is required.

These statements follow by Hensel lifting in the indicated unramified fields, and the degree count excludes further roots in the translated disk. This rule does not assert which two-probe values occur uniformly in the deferred residue classes.

[Six independent exact examples](verify-three-deferred-examples-774.out) at depth four realize the split, both unramified cases, the valuation-2/3 cubic, and the inseparable residual branch. The [checker](verify-three-deferred-examples-774.js) uses only integer-power products for the probes.
