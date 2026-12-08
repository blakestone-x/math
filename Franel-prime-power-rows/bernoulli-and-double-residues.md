# Bernoulli-controlled Franel roots and a second lift of double residues

We use the [second-order cancellation theorem](cancelling-classes.md). Put \(P=p^q\), \(r=e+(p-1)t\) in an even residue class, and \(G(t)=p^{-(q+1)}F_{aP-1}(r)\) on a cancelling class. Its integral analytic reduction is
\[
 \overline G(t)=(1-ae+at)(A_e+B_e t).
\]

## The family \(a=p-1\)

Let \(p\ge5\), \(a=p-1\), and \(2\le e\le p-3\) be even. Denote the ordinary Bernoulli number by \(\mathcal B_e\) (in particular \(\mathcal B_2=1/6\)). Then
\[
 A_e=(1-e)\mathcal B_e,\qquad
 B_e=(e-1)\mathcal B_e/e\qquad \text{in }\mathbb F_p.
\]
The branch has an exact analytic root at \(r=0\) for every \(q\). When \(\mathcal B_e\not\equiv0\pmod p\), there is a unique second root \(\rho_{p,q,e}\equiv-1\pmod p\), and for every positive exponent \(r\equiv e\pmod{p-1}\),
\[
 v_p(F_{(p-1)p^q-1}(r))
  =q+1+v_p(r)+v_p(r-\rho_{p,q,e}).
\]
When \(\mathcal B_e\equiv0\pmod p\) we instead obtain the lower bound \(q+2+v_p(r)\). In particular \(e=2\) gives the exact two-root result for every odd prime \(p\ge5\).


Taking \(t=0\) in the reduction of \(G\) gives the integer congruence
\[
 \frac{F_{(p-1)p^q-1}(e)}{p^{q+1}}\equiv(1-e^2)\mathcal B_e\pmod p.
\]
The factor \(1-e^2\) is nonzero modulo \(p\) in this range. Thus the sum is divisible by \(p^{q+2}\) **if and only if** \((p,e)\) is an irregular pair.

**Proof.** Set \(b_{n-1}=\binom{p-2}{n-1}\), \(1\le n\le p-1\). The identity
\[
 b_{n-1}=(-1)^{n-1}n\prod_{h=2}^n(1-p/h)
\]
implies \(b_{n-1}^e\equiv n^e\pmod p\), which sums to zero modulo \(p\). Moreover, at the analytic point \(r=0\), each anchor weight is its Teichmüller \(e\)-th power. Since \(e\) is even these weights are the \(e\)-th powers of the Teichmüller representatives of all nonzero residues. Their sum is exactly zero because \(0<e<p-1\). All normalized blocks equal 1 at \(r=0\); hence this is an exact root.

Write \(H_n=\sum_{h=1}^n1/h\). The product formula gives
\[
 A_e\equiv \frac{\sum_{n=1}^{p-1}n^e}{p}
            -e\sum_{n=1}^{p-1}n^e(H_n-1)\pmod p .
\]
Faulhaber's formula gives \(\sum_{n=1}^{p-1}n^e\equiv p\mathcal B_e\pmod{p^2}\). The relevant Bernoulli numbers are \(p\)-integral by their recursion, since its denominators through index \(e\) are at most \(e+1<p\). Swapping the finite sums gives
\[
 \sum_{n=1}^{p-1}n^eH_n\equiv
 -\sum_{h=1}^{p-1}h^{-1}\sum_{n=0}^{h-1}n^e\pmod p .
\]
The polynomial \(h^{-1}\sum_{n=0}^{h-1}n^e\) has degree \(e<p-1\) and constant term \(\mathcal B_e\), again by Faulhaber. Its sum over nonzero residues is therefore \(-\mathcal B_e\). This proves the formula for \(A_e\). At the exact zero \(r=0\), \(t=-e/(p-1)\equiv e\pmod p\) and \(1-ae+at=1\); consequently \(A_e+eB_e=0\), proving the second formula.

If \(\mathcal B_e\) is nonzero, the two factors have distinct simple roots in the exponent coordinates \(r=0,-1\bmod p\). The simple-root lifting theorem gives the displayed valuation, since \(p-1\) is a unit. Otherwise the entire reduction vanishes; division by \(p\) gives another integral restricted series, still with zero at \(r=0\). It is divisible by \(r\) as a restricted series, proving the lower bound.

The [Bernoulli replay](verify_bernoulli_anchors.js) checks 141 regular anchor cases and the irregular pair \((37,32)\), recovering both residue coefficients from literal binomial sums.

## A second lift at a double residue

Suppose \(c\bmod p\) is a double root of a nonzero reduction \(\overline G\). If \(v_p(G(c))=1\), every \(t=c+pu\) in that disc has valuation \(v_p(G(t))=1\), because \(G'(c)\equiv0\pmod p\). Otherwise \(J(u)=G(c+pu)/p^2\) is an integral restricted series, and its reduction has degree at most two: the linear Taylor coefficient of \(G\) at \(c\) is divisible by \(p\) and the degree-\(i\) term for \(i\ge3\) includes \(p^i\). Values at \(u=0,1,2\) determine this reduced polynomial. In a simple root disc of \(J\), the previous Hensel argument applies again; a nonsquare discriminant rules out all roots there.

These [93 exact residue checks](verify_double_residues.js) yield the following examples, for each \(q=1,2,3\) only:

| \(p,a,e\) | Double residue \(c\) | Reduction of \(J(u)\) | Consequence |
|---|---:|---|---|
| \(7,5,2\) | 6 | \(u^2+u+4\) | no roots in the disc; the valuation of \(F\) is \(q+3\) there |
| \(11,7,2\) | 5 | \(10u^2+3u+3\) | no roots in the disc; the valuation of \(F\) is \(q+3\) there |
| \(13,9,2\) | 12 | \(5u^2+u+7\) | two simple lifts, at \(u\equiv1,4\pmod {13}\) |

These examples distinguish two possible outcomes of a double residue; they do not classify all repeated-root branches. No claim of external verification or priority is made.
