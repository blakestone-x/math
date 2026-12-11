# Exact leading constants for A243412 and A198953

We prove the two conjectures recorded by Le Duy Phuc on November 27, 2026 in [A243412](https://oeis.org/A243412) and [A198953](https://oeis.org/A198953), with the asymptotic forms and previous numerical estimates credited to Vaclav Kotesovec. Their pi normalizations differ.

## A243412: Dyck paths avoiding UDUUDU

For a fixed Dyck path, mark any subset of occurrences of UDUUDU with weight (-1) per mark. Summing over all subsets gives 1 on avoiding paths and 0 otherwise. Decompose a marked word uniquely into connected overlapping-mark clusters and individual noncovered steps, as in the [Goulden–Jackson method](https://academic.oup.com/jlms/article-abstract/s2-20/3/567/854335). Start the cluster with UDUUDU; the only proper nonempty self-overlap lengths are 1 and 3. Thus every next mark appends DUUDU or UDU, respectively. The initial cluster stays nonnegative and ends at height 2. Both extensions gain height 1 and have minimum relative prefix height at least -1. Therefore every cluster stays above its starting height. Collapsing it to a positive jump preserves nonnegativity at block boundaries, and expanding restores a nonnegative path.

Weight U by x and D by 1, and mark height gain by z within a cluster. The signed cluster series is
$$-\frac{x^4z^2}{1+(x^2+x^3)z}.$$
An excursion starting with a jump of height k decomposes uniquely into that jump, k descents by single down steps with an excursion before each, and a final excursion. Down steps never skip a level. Evaluating the jump series at the excursion generating function A therefore gives
$$A=1+xA^2-\frac{x^4A^3}{1+(x^2+x^3)A},
\qquad
F(x,A)=1+(x^2+x^3-1)A+(x-x^2-x^3)A^2+x^3A^3=0.$$
The count by number of up steps is the semilength count.

For $H(d,y)=d^3F(1/d,y)$, the resultant of $H,H_y$ in y equals $-(d^2+1)P(d)$, with
$$P(d)=d^8-2d^7-10d^6+12d^5-5d^4-2d^3-5d^2-8d-3.$$
The verifier isolates exactly one root d in $(3.88215902686285,3.88215902686286)$ and all the other roots of P in $|d|<3$ by exact rational rectangles. The extra roots of $d^2+1$ have modulus 1. Thus $\rho=1/d$ is the only possible first nonzero singularity in its closed disk (the leading coefficient vanishes only at the origin, where the relevant branch is analytic). At that isolated root,
$$
\tau=(124d^7-337d^6-952d^5+2224d^4-2717d^3+246d^2-309d-197)/1634
$$
is positive and satisfies $F=F_y=0$, by exact remainder. The remaining root in y is negative, because the product of roots is $-1/\rho^3$. The positive branch from A(0)=1 remains positive and bounded as $x\uparrow\rho$ (the positive cubic leading coefficient is bounded away from zero near $\rho$). It cannot meet any multiple root earlier. It therefore tends to the unique positive root $\tau$. Since $0<\rho<1/3$, $F_{yy}(\rho,\tau)>0$ and $F_x(\rho,\tau)>0$ by inspection of the coefficients of the derivatives. The branch is the lower square-root branch: $F_y$ is negative at x=0 and cannot change sign before the discriminant point. Its local coefficient is $\gamma=\sqrt{2\rho F_x/F_{yy}}$. The isolated algebraic square-root singularity gives $a(n)=c d^n n^{-3/2}(1+O(1/n))$ by [singularity transfer](https://ac.cs.princeton.edu/home/AC.pdf), $c=\gamma/(2\sqrt\pi)$.

The verifier cross-multiplies $\rho F_x/(2F_{yy})$ and reduces modulo P after substituting $\tau$. It gives exactly
$$c=\sqrt{\frac{-53215d^7+156201d^6+244495d^5-710022d^4+2291552d^3-713591d^2-120576d+610566}{5339912\pi}}.$$

## A198953: a different pi normalization

The [defining equation](https://oeis.org/A198953) gives $F(x,y)=(1+xy)(1+xy^3)-y$. The positive solution from A(0)=1 is characterized by $Y=A-1$ with nonnegative polynomial right side $x(1+Y)+x(1+Y)^3+x^2(1+Y)^4$. It is aperiodic (its coefficients at degrees 1 and 2 are positive). As a function of y on $[1,\infty)$, F is strictly convex at each x>0, strictly increasing pointwise in x, and coercive. Its minimum is negative for small x (test y=2), positive at x=1, and continuous for x>0. Thus there is a unique positive interior tangency since F(x,1)>0. The [smooth implicit-function schema](https://algo.inria.fr/flajolet/Publications/book.pdf#page=484) gives a square-root expansion and the same transfer, with the conjecture instead writing $a(n)=c\,d^n/(\sqrt\pi\,n^{3/2})(1+O(1/n))$. Thus here $c^2=\rho F_x/(2F_{yy})$.

Put $d=1/\rho$. The resultant of $d^2F(1/d,y)$ and its y-derivative is $d^4P(d)$, where $P(d)=4d^5-72d^4+324d^3-108d^2+108d-27$. Isolate its root in $(10.52553827766113,10.52553827766114)$. The verifier checks that
$$\tau=(-24d^4+454d^3-2006d^2-984d-171)/1275$$
gives the positive tangency, and that the exact remainder of the cross-multiplied formula is zero:
$$c=\sqrt{\frac{-1064d^4+7944d^3+34884d^2+27351d-31806}{1147500}}.$$

Run `python3 verify.py` with SymPy. It checks both resultant identities, both rational isolations, the critical-point substitutions, positivity and the conjectured constants by exact arithmetic. It compares the first generating function against a direct height-and-suffix Dyck automaton through n=28, and the second against the distinct published Manyama binomial formula through n=21. The calculations do not rely on numerical agreement. Targeted prior-art searches did not locate earlier proofs of these exact radicals; no priority claim is made.
