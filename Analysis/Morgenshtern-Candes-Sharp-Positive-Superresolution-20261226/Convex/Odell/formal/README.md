# Exact scalar reconstruction and the metric subquotient

[Odell.lean](Odell.lean) verifies two parts of the real subquotient construction. The first recovers a contractive metric quotient from exact scalar pairings. The second verifies the clipping estimates and the weighted series that produce those pairings. The statements use Mathlib's real normed spaces, Banach completeness, closed linear subspaces, continuous linear maps and quotient norm.

## What the file proves

Let \(E,X\) be real Banach spaces and let \(e_n\in E,\ y_n\in X\). Suppose \(\|e_n\|\le1\) and that for every unit vector \(x\in X\) and every \(\epsilon>0\) some \(n\) has \(\|x-y_n\|<\epsilon\). The \(y_n\) may be taken in the open unit ball. The exact pairing hypothesis says that for every norm-one \(b\in X^*\) some \(\Lambda\in E^*\) of norm at most one satisfies \(\Lambda(e_n)=b(y_n)\) for all \(n\).

**Pairing.subquotient** constructs a closed subspace \(M\subset E\) containing all \(e_n\) and a continuous linear surjection \(Q:M\to X\) with \(\|Q\|\le1\) and \(Qe_n=y_n\). For every real \(r\), the image of the open ball of radius \(r\) is exactly the open ball of radius \(r\). The kernel is closed and the Lean result includes a linear isometry equivalence
\[
                        M/\ker Q \simeq X.
\]
The proof requires no regularity of \(n\mapsto(e_n,y_n)\), no linear dependence of the lifts on \(b\), and no assumption that an optimal representative of a quotient class exists.

The proof takes the closed span of all pairs \((e_n,y_n)\) in the product with its maximum norm. A scalar pairing identity extends from those pairs to the closed span because a continuous linear kernel is closed. Hahn–Banach applied to the second component shows \(\|x\|\le\|e\|\) for every pair \((e,x)\) in that span. Hence first projection is a linear isometry onto a closed subspace. Second projection gives the desired map after this identification. Pairing.residualSeries proves that geometric decay of residuals yields a convergent lift, using the residual method of the Banach open mapping theorem. Pairing.exactLift first chooses one sufficiently accurate lift and then corrects the residual to obtain a lift of norm \(<\|x\|+\epsilon\) for every \(\epsilon>0\). Pairing.quotientIsometry proves equality of norms for the induced algebraic quotient equivalence, in both directions.

## Clipping and scalar pairings

The Lean sequences begin at zero. For each error sequence \(a_n\) and residual \(r_n\), put
\[
 h_n=\max(-1,\min(1,2r_n+a_n)),\qquad
 r_{n+1}=2r_n-h_n,\qquad |a_n|\le2^{-n}/32.
\]
Thus Lean's \(h_n\) is the entry at level \(n+1\) of the manuscript. **Clipping.uniformVanishing** proves that for every \(R<1\) the sequence \(h_n\) tends to zero uniformly over all such recursions with \(|r_0|\le R\). It uses the estimate
\[
 |r_n|\le\max(3/4,\ 1-(n+1)(1-R)).
\]
After the residual enters the interval \([-3/4,3/4]\), the next two absolute values are bounded by \(17/32\) and \(3/32\). Thereafter the error bound controls the absolute residual. The proof of **Clipping.recovers** separately verifies
\[
              \lim_{N\to\infty}\sum_{n<N}2^{-n-1}h_n=r_0
                  \qquad (|r_0|\le1)
\]
by telescoping and the residual bound. The strict initial inequality is needed for the uniform vanishing statement.

**Clipping.subquotient** gives the metric quotient conclusion under a scalar recursion hypothesis. For each norm-one \(b\) there must be a sequence \(f_k\in E^*\), \(\|f_k\|\le1\), such that each label \(n\) admits a recursion as above beginning at \(r_0=b(y_n)\in[-1,1]\), with \(f_k(e_n)=h_k\) for all \(k\). The functionals can depend on \(b\), and the scalar recursions can depend on \(b,n\). Clipping.average constructs \(\Lambda=\sum_{k\ge0}2^{-k-1}f_k\) in operator norm, proves \(\|\Lambda\|\le1\), and recovers all exact scalar pairings.

## Scope

In the manuscript one can take \(E=C(L)\), the \(y_n\) dense in the open unit ball and the \(e_n\) their compatible clipped functions. For each \(b\) the functionals \(f_k\) are evaluations at its chosen compatible prefixes. These choices explain how the two formal statements apply. Constructing \(L\), obtaining those labels from the Szlenk hypothesis, the argument with the added point of \(L\), the ordinal classification and the converse are outside this verification. The file does not formalize an unconditional solution of Odell’s problem, the general operator factorization, or the complex case.

## Replay and audit

Use Lean 4.37.1 and Mathlib revision 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf. From the Mathlib checkout, if compiled dependencies are missing, obtain the imports with

~~~sh
lake exe cache get Mathlib.Analysis.Normed.Module.HahnBanach Mathlib.Analysis.Normed.Group.Quotient Mathlib.Analysis.Normed.Operator.Banach Mathlib.Analysis.Normed.Operator.Prod Mathlib.Tactic.Linarith Mathlib.Tactic.Abel
~~~

From this directory run

~~~sh
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

The script verifies the revision, records the exact compiler and source digest, compiles with warnings promoted to errors in a fresh temporary directory, checks the output object and compares the reported dependencies of all 28 theorem declarations against the standard axioms of propositional extensionality, classical choice and quotient soundness. It also checks for unfinished proofs and additional axiom declarations in the source. The [receipt](receipt.txt) records the run.
