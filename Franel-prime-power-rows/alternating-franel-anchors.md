# Alternating ordinary Franel anchors and the six-/seven-entry examples

Fix a prime \(p\ge7\), an integer \(1\le a<p\), and an even exponent class \(e\bmod p-1\). On the ordinary Franel branch take the unit interpolation \(b\mapsto\omega(b)^e\langle b\rangle^r\). With \(F_N(r)=\sum_{k=0}^N\binom Nk^r\) interpreted on this analytic branch, put
\[
 L_q(r)=(1-ap^q r)F_{ap^q-1}(r)/p^q,\qquad
 A_q(r)=(L_q(r)-L_{q-1}(r))/p^{3q}\quad(q\ge1),\quad r_0=1/a .
\]
Work coefficientwise in \(R=\mathbb Z_p\langle r\rangle\). Let \(C_j=\binom{a-1}j\), \(W_j=\omega(C_j)^e\langle C_j\rangle^r\), \(S=\sum W_j\), \(K=\sum[(j-(a-1)/2)^2-(a^2-1)/24]W_j\), and \(x=ar\). We use the short-anchor identity and comparison precise to \(p^3\):
\[
 a^4\mathcal V=x\left[\frac{3-x}{2}K+\frac{(x-1)(6x^2+2x-a^2-3)}{48}S\right],
 \qquad V\equiv\mathcal V\pmod{p^3}.\tag{1}
\]
The [normalized limit](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md) gives \(A_q\equiv a^4\eta V\pmod{p^h}\) for \(q\ge2h\) with \(\eta=\lim_i H_2(p^i)/p^i\), where \(H_b(N)=\sum_{1\le i<N,p\nmid i}i^{-b}\). The [finer transfer](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md) gives \(A_q\equiv a^4\eta\mathcal V\pmod{p^2}\) for \(q\ge1\), and modulo \(p^3\) for \(q\ge2\). For the bottom \(q=1\), the [explicit correction](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md) is, at \(p\ge11\), \(p^2a^4\sum\bar W_j[\eta_4P_4(j)+P_2(j)]\), where \(P_i\) has degree at most \(i\) in \(j\), and \(\eta_4=H_4(p)/p\bmod p\). The [preceding four-/five-entry batch](https://github.com/blakestone-x/math/blob/4c1fd228db46f169374875e6ae7b41e062871cca/Franel-prime-power-rows/franel-four-five-anchor.md) contains the smallest simultaneously collapsing alternating anchor; the quartic bottom correction there does not vanish uniformly.

## 1. Which anchors can alternate?

For odd \(a\), call the branch **alternating** if \(C_j^{e-1}\equiv(-1)^j\pmod p\) for all \(j\). For any odd anchor and fixed prime, this is possible if and only if
\[
 v_2(\operatorname{ord}_p C_j)=0\text{ for even }j,
 \qquad v_2(\operatorname{ord}_p C_j)=1\text{ for odd }j. \tag{2}
\]
Indeed an odd power acts invertibly on the 2-primary subgroup, fixes its unique element of order two, and must annihilate the odd part of every \(C_j\). Conversely pick \(e-1\) to be an odd common multiple of those odd orders and take \(e\) modulo \(p-1\). Such branches have identical full analytic row functions, as their anchor weights agree and the Lucas tail digits have only signs.

There is also a purely rational criterion for **infinitely many primes with \(p\equiv3\pmod4\)**. For each fixed odd \(a\), define the indexed list \(D_j=j(a-j)\) for \(1\le j\le(a-1)/2\). Then an eligible prime \(p>a\) with \(p\equiv3\pmod4\) exists if and only if **no odd-cardinality indexed subset of the \(D_j\) has square product**; in that case infinitely many such primes exist. In fact for \(p\equiv3\pmod4\) the only possible 2-primary orders are 1 and 2, so (2) says \((C_j/p)=(-1)^j\). Adjacent binomial ratios give the equivalent equations \((D_j/p)=-1\); symmetry gives the equations beyond the midpoint. Assign one sign to each rational prime appearing in the \(D_j\). The equation vectors over \(\mathbb F_2\) are their square classes, so the system with right sides 1 is consistent exactly when no odd number of them sums to zero. Each consistent assignment is realizable by a reduced residue class: fix \(p\bmod8\) with \(p\equiv3\pmod4\) to get the prescribed sign of 2, and use quadratic reciprocity to select a nonzero residue modulo each odd rational prime. The Chinese remainder theorem and Dirichlet's theorem produce infinitely many primes; \(e=(p+1)/2\) works. Necessity is the same square-product equation. For example \(a=13\) is obstructed on this prime class by \(D_4=36\). This does not rule out \(p\equiv1\pmod4\).

In particular **every fixed prime anchor \(a\equiv3\pmod4\)** admits an infinite progression of eligible primes: take \(p\equiv a\pmod{8\prod_{3\le\ell<a,\ \ell\text{ prime}}\ell}\). The residue class is reduced, and for integers supported on primes below \(a\), quadratic reciprocity gives \((\cdot/p)=(\cdot/a)\) there. Now \(C_j\equiv(-1)^j\pmod a\) and \((-1/a)=-1\), giving the desired alternating signs. This density/existence assertion concerns branches only and makes no assertion about harmonic units or any principal-log nonvanishing.

## 2. General transfer and exact center tests, odd \(a\ge7\)

On an alternating branch there are the exact identities
\[
 W_j=c_j\exp_p[(r-1)p\ell_j],\qquad
 c_j=(-1)^jC_j,\quad \ell_j=\log_p\langle C_j\rangle/p .
\]
Put \(d_j=c_j[(j-(a-1)/2)^2-(a^2-1)/24]\), and write
\[
 G_i=\sum_j c_j\ell_j^i,\qquad T_i=\sum_j d_j\ell_j^i\quad(i=1,2).
\]
The zeroth sums are zero, by finite differences. Taylor expansion then gives the **coefficientwise** congruences
\[
 S/p\equiv (r-1)G_1+\tfrac p2(r-1)^2G_2,qquad
 K/p\equiv (r-1)T_1+\tfrac p2(r-1)^2T_2\pmod{p^2}.\tag{3}
\]
The cut is valid since terms of degree \(n\ge3\) in the principal exponential have valuation \(n-v_p(n!)\ge3\). Thus for \(b=r_0-1\), which is a unit, the center order is exactly one if \(\bar T_1\ne0\). If \(\bar T_1=0\) and \(bT_1/p+b^2T_2/2\ne0\bmod p\), the order is exactly two with that digit. If both digits are zero then this anchor calculation gives \(K(r_0)\in p^3\); it does not determine the next shape digit. Moreover \(\bar G_1=0\) precisely when \((\prod_j C_j^{c_j})^{p-1}\equiv1\pmod{p^2}\), by taking the principal logarithm; the rational product is a \(p\)-unit. For \(T_1\) the parallel product with integer exponents \(24d_j\) gives the same criterion for \(\bar T_1=0\).

**Bottom identity.** Since \(\bar W_j=c_j\), the bottom correction is an \((a-1)\)-st finite difference of a degree-at-most-four polynomial. It is identically zero when \(a\ge7\), because \(a-1\ge6\). Therefore
\[
                  A_q\equiv a^4\eta\mathcal V\pmod{p^3}
                  \quad\text{at every }q\ge1.\tag{4}
\]
This is an identity of polynomial/series coefficients, not merely a statement about evaluation at the center.

**Actual rows.** Every ordinary row has the same exact rational root: \(L_q(1)=0\) for all \(q\ge0\). Other roots can exist. To prove it, if \(k\) has upper digit \(j=\lfloor k/p^q\rfloor\) and tail digits \(k_i\), then Lucas gives the residue \(C_j(-1)^{\sum k_i}\) for its binomial entry, which is a unit. At \(r=1\) the entry is its literal ordinary binomial coefficient times the \((e-1)\)-st power of its Teichmüller unit. That sign is \((-1)^{j+\sum k_i}=(-1)^k\), since the radix is odd; for \(q=0\) the tail is empty. Thus the alternating binomial sum vanishes on the entire ordinary row at every \(q\). This proof of the common root does not require \(\bar G_1\) or \(\eta\) to be units.

If \(g=\bar G_1\ne0\), the actual \(L_q/p\) reduces to \((1-ar)(r-1)g\) and hence has exactly two simple roots in \(\mathbb Z_p\), namely 1 and \(\rho_q\equiv r_0\bmod p\), with \(\rho_0=r_0\). Indeed \(L_0=(1-ar)S\), and (4) implies \(A_j\in pR\) for every \(j\ge1\), so \(L_q/p\equiv L_0/p\pmod{p^3}\). In particular \(\rho_q\equiv r_0\pmod{p^3}\) and \((L_q/p)'(\rho_q)\equiv-a\sigma\) with \(\sigma=bg\bmod p\). Dividing out the two simple factors leaves a unit and gives \(v_p(L_q(r))=1+v_p(r-1)+v_p(r-\rho_q)\).

If \(w=v_p(K(r_0))\in\{1,2\}\), \(k=K(r_0)/p^w\bmod p\), and \(s=v_p(\eta)<\infty\), then
\[
 v_p(\rho_{q+1}-\rho_q)=v_p(\rho_\infty-\rho_q)=3q+2+s+w,qquad
 \frac{\rho_{q+1}-\rho_q}{p^{3q+2+s+w}}\equiv
 \frac{\rho_\infty-\rho_q}{p^{3q+2+s+w}}\equiv
 \frac{\overline{\eta/p^s}k}{a\sigma}\pmod p \tag{5}
\]
at least for \(q+1\ge2(s+w+1)\). **If \(s=0\), (5) holds for every \(q\ge0\) for both \(w=1\) and \(w=2\)** by (4), including the bottom. Evaluate the finer \(L_{q+1}/p\) at \(\rho_q\): its value is \(p^{3q+2}A_{q+1}(\rho_q)\). In the stated range (1), (3), and the center precision give leading digit \(\overline{\eta/p^s}k\) for this increment after its harmonic and center powers are removed. Negate and divide by the simple unit derivative. This gives (5), and later terms have higher orders so the limit has the same digit. No drift conclusion is asserted from this law when \(g=0\), \(\eta=0\), or the center order is at least three.

**Defect roots, distinct from row roots.** Set \(t=\bar T_1\). At a harmonic unit, (1) and (4) give the first divided defect
\[
 \bar\eta\,x(r-1)
 \left[\frac{3-x}{2}t+\frac{(x-1)(6x^2+2x-a^2-3)}{48}g\right]
       =\overline{A_q/p}\qquad(q\ge1). \tag{6}
\]
Each simple residue of this displayed polynomial lifts uniquely, but a repeated residue requires a separate computation and no lifting claim is made merely from (6). Exact roots are \(r=0\) (the even branch has \(L_q(0)=S(0)\) by Lucas) and \(r=1\) (proved above). If \(s\) is finite but nonzero, the same reduction applies to \(A_q/p^{s+1}\) with harmonic factor \(\overline{\eta/p^s}\) once \(q\ge2(s+2)\). The polynomial is identically zero precisely when \(g=t=0\), by its degree; again no lifting or nonvanishing assertion follows in that case.

## 3. Exact anchor 7 applications

For \(a=7\), the ordinary coefficients are \((1,6,15,20,15,6,1)\), and (2) holds just when \(\operatorname{ord}_p(2)\) is odd and both \(\operatorname{ord}_p(3),\operatorname{ord}_p(5)\) have 2-part exactly 2. To check this, in the 2-primary group let \(X,Y,Z\) be the components of 2, 3, 5. The three required relations are \(XY=-1,YZ=1,X^2Z=-1\), giving \(X^3=1\), hence \(X=1,Y=Z=-1\); the converse is immediate. In particular for \(p\equiv3\pmod4\) these are exactly \(p\equiv7,103\pmod{120}\) (with \(p>7\)), by the quadratic reciprocity formulas for 2, 3 and 5. The logarithmic digits are explicitly
\[
 g=-52\bar\ell_2+18\bar\ell_3+10\bar\ell_5,\qquad
 t=56\bar\ell_2-54\bar\ell_3+10\bar\ell_5,
 \quad \ell_c=\log_p\langle c\rangle/p .
\]

Three independently replayable examples, with \(e=(p+1)/2\), illustrate all two-, three-, and five-simple-defect-root outcomes. The table gives \(\bar\eta,g,t\), the monic normalization of the bracket in (6), its roots in the \(x\)-coordinate (not including 0 and 7), and the actual center-drift digit:
\[
\begin{array}{r|r r r|l|l|r}
 p&\bar\eta&g&t&\text{monic cubic}&\text{residue roots}&\text{drift digit}\\\hline
103&101&65&81&x^3+68x^2+70x+12&34,38,66&13\\
223&120&161&178&x^3+148x^2+96x+214&42&219\\
967&637&719&469&x^3+644x^2+794x+823&\varnothing&830
\end{array}
\]
In each case all listed residues are simple and disjoint from \(0,7\), and the exact drift order is \(3q+3\) for every \(q\ge0\), for both next step and limit. The cubic table is checked by a full finite residue evaluation at these named primes only, with derivative checks at the listed roots. All three actual rows always have exactly two simple roots, one fixed at 1.

**A deeper split at the common exact root, on the alternating branch.** At \(p=127,e=64\), the data are \(\bar\eta=117,g=6,t=96\). The monic cubic in (6) is \(x^3+84x^2+54x+116=(x-7)(x^2+91x+56)\bmod127\); the quadratic has no residue root. Thus (6) has a double residue \(r=1\) and a simple zero residue. Both \(A_q(1)\) and \(\mathcal V(1)\) are exactly zero. For any two restricted power series vanishing at an integral \(r_*\), a coefficientwise congruence modulo \(p^h\) gains a further \(p\) on the disc \(r=r_*+pz\): their difference divided by \(p^h\) has the factor \(r-r_*\) in the restricted ring. This elementary factor argument is valid at every level here. From (4) and the exact short-anchor Taylor coefficients
\[
                  \mathcal V'(1)/p^2\equiv75\pmod p,\qquad
                  [y^2]\mathcal V(1+y)/p\equiv93\pmod p,
\]
it follows that \(A_q(1+pz)/p^3\equiv7^4\cdot117(75z+93z^2)\bmod p\). The two simple inner roots reduce to \(z=0,118\), the first being exactly zero. This proves that **every** \(A_q/p\) has three distinct simple roots, one at 0 and two in the \(1\)-disc, even though its leading residue polynomial has only two distinct residues. The actual row still has only the two roots from Section 2; its center drift has order \(3q+3\), digit 86, all \(q\ge0\).

**A separate, nonalternating double-residue split.** At \(a=7,p=13\), the balanced branches \(e=2,4\) have \(\bar S=1,9\) respectively. Both leading shapes have the double zero residue and the two simple residues \(r=2,8\), since \(a^2=-3\bmod p\). The two pairs
\[
       (\mathcal V'(0)/p\bmod p,[r^2]\mathcal V\bmod p)
                  =(10,2)\text{ at }e=2,\qquad (11,5)\text{ at }e=4
\]
and \(\bar\eta=12\) certify genuine splitting at every level. Indeed the constant term of each increment and of \(\mathcal V\) is exactly zero, so the all-\(q\) comparison modulo \(p^2\) gains one additional \(p\) on substitution \(r=pz\). The reduced divided function \(A_q(pz)/p^2\) is thus \(7^4\bar\eta(10z+2z^2)\) or \(7^4\bar\eta(11z+5z^2)\). Each has two simple inner roots: 0 and \(z\equiv8\) or 3 respectively. Thus there are four distinct simple roots of every \(A_q\) despite only three leading residue classes. This assertion is about increments, not extra actual row roots.

## 4. Separate six-entry second-order center example

At \(a=6\), write \(U=\omega(5)^e\langle5\rangle^r\), \(Z=\omega(10)^e\langle10\rangle^r\). The literal anchor is \((1,U,Z,Z,U,1)\), so
\[
                    S=2(1+U+Z),\qquad K=(115+19U-29Z)/12 .
\]
In particular simultaneous leading vanishing occurs exactly at \(\bar U=-3,\bar Z=2\); the example below instead has a nonvanishing leading row. For \(p=1619,e=592\), at \(r_0=1/6\) the exact residues modulo \(p^3\) are
\[
 U=2787958958,\quad Z=3065770263,\quad S=3220139126,\quad
 K=1286p^2=3370813046 .
\]
Here \(\bar S=1553\) and \(\bar\eta=1086\), computed from \(H_2(p)\equiv1758234\pmod{p^2}\). Therefore the actual row has one simple root \(\rho_q\equiv r_0\bmod p^3\) at every level, by \(\bar L_q=\bar S(1-6r)\) and cubic transfer. At all higher steps \(A_{q+1}(\rho_q)/p^2\equiv1086\cdot1286\bmod p\) for \(q\ge1\). The literal bottom replay at \(r_0\) instead gives \(A_1(r_0)\equiv1533p^2=4018239813\bmod p^3\). Each value is nonzero after division, and division by \(6\bar S\) gives higher digit 1134 and bottom digit 499. Consequently the actual root step and limiting displacement have exact order **\(3q+5\) for every \(q\ge0\)**, with the stated distinct digits. The bottom check is exact modular evaluation of a single length-\(6p\) row, not an invocation of the alternating correction or an extrapolation.

Run `python3 -B verify_alternating_franel_anchors.py` for the named arithmetic, literal row checks including the bottom third digit, the splitting residues, and finite checks of the square-class criterion. Infinite claims in the manuscript are consequences of the coefficientwise proofs above; no prime-search completeness, general nonvanishing, or untested higher digit is asserted.
