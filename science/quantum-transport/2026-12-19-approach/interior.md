# Sharp three-probe correction with all temperatures between the leads

Use [the three-probe theorem](three.md), including its notation, and set $T=T_*$ and $t=\delta^{1/9}$. Here $T$ abbreviates the dimensionless constant only.

**Refinement.** The same sharp coefficient $9T$ holds under the additional condition that every floating probe temperature lies strictly between $T_C$ and $T_H$. For both the reciprocal and directional problems, an explicit common achievable power satisfies
$$
 \frac{P}{K_*\delta^2}=6-9Tt^2+\mathcal D t^4+O(t^5),
 \qquad \mathcal D\simeq301.49433734.
$$
Thus the correction of order $t^3$ can be avoided. The positive coefficient at order $t^4$ here is for a construction only. Its optimality is open.

## 1. Modified signs, offsets and currents

Use the larger group on the hot side as in Section 4 of the three-probe theorem. Choose the minimizing pair of the function $\Phi$ with $f<0$ and $r>0$, using simultaneous sign reversal of the minimizer with $f>0$, $r<0$. The signs follow from the [two-probe calculation](../2026-12-19-second-order/second-order.md), with $|r|<1$. Put
$$
 F_0=f/h,\qquad \alpha=-(4T/A_0)^2,\qquad B=L_*(4T/A_1)^2.
$$
Use the slopes $\lambda_1=-B(1+r)/F_0$ and $\lambda_2=-B(1-r)/F_0$, both strictly positive. In the logit of the cold probe $A$ replace $L$ by the signed value
$$
        L=-L_*(1+\ell t^2+t^3),\qquad \ell=-5T/18 .
$$
The hot probes have slopes strictly above $h$, and $A$ has slope strictly below $h+1$. All slopes are in $(h,h+1)$ for sufficiently small $t$. Keep the bias at $v_*$.

Define four constants
$$
 (e_0,e_A,e_R,e_B)=T(17/18,-1/6,25/36,-13/12).
$$
Use the same current units $\Gamma t^{18}$ and put $p_j=1+e_j t^2$ for these four labels. Replace the table of productive currents by
$$
 \begin{array}{c|ccc}
 &0&1&2\\ \hline
 R&p_0&p_R+tW&p_R-tW\\
 A&p_A&p_B+tU&p_B-tU
 \end{array}.
$$
Their total is six identically. Let $R_j$ be the column sums and $R_A=p_A+2p_B$. Use the internal currents $R_1+Y,R_2-Y,Y,R_A$ on $01,02,12,AR$ respectively. This enforces particle balance exactly.

Keep the four scaled equations in that section, including the signed slope convention for placing the swap bands. At $t=0$ only the singleton equation changes, to $2BU-3L_*/\alpha=0$. The derivative remains nonsingular. Thus the same implicit function argument solves all four equations smoothly near
$$
 U_0=\frac{3L_*}{2\alpha B},\qquad W_0=-U_0,\qquad
 Y_0=2r,\qquad \Gamma_*=\tfrac12 w(v_*) L_*^2 .
$$
The definitions give $3U_0^2=T$. The following calculations first treat the bands independently. The disjointness check at the end validates the resulting schedule.

## 2. Controls through quadratic order

The efficiency equation first gives $\Gamma/\Gamma_*=1+O(t^2)$ by cancellation of the opposite linear perturbations. From the weighted hot equation,
$$
 U+W=O(t^3).
$$
Indeed $\lambda_1 F_1+\lambda_2 F_2$ equals $2Bt(U+W)$ up to cross moments of order $t^4$ and internal width errors of order $t^7$. Consequently $R_1,R_2$ equal $2+(e_R+e_B)t^2+O(t^4)$. The hot crossings are fixed, so the first hot equation gives
$$
             Y=r(2+(e_R+e_B)t^2)+O(t^4).
$$
For the singleton, $A\to R$ has positive slope difference $|\alpha|t^4$. Its moment in the current units is
$$
 -\frac{Lt^5}{\alpha}R_A+t^7
        \left(2L_*\sqrt{\frac3{|\alpha|}}+O(t^2)\right).
$$
The sum of the three incoming moments is $2BU t^5+O(t^8)$. Thus
$$
 U=U_0(1+\ell_U t^2)+O(t^3),\qquad
 \ell_U=\ell+\tfrac13(e_A+2e_B)-2\sqrt{|\alpha|/3}.
$$

## 3. Entropy and power

Divide the sum of normalized edge entropies by
$(2/3)t^9\sqrt{2\Gamma/w(v_*)}$ and call the result $\Psi$. Write $D_e$ for the absolute slope difference of a pair and $X_e$ for its crossing logit. The signed-width calculation in the three-probe theorem gives
$$
 \Psi=\sum_e \sqrt{\frac{D_e w(v_*)}{w(X_e)}}|q_e|^{3/2}+O(t^9).
$$
Here $q_e$ is the full normalized current. The cross relative errors are $O(t^9)$ and the internal errors are $O(t^7)$ relative to their $O(t^2)$ contributions.

On the cross edges the slope differences are $1+(\mathbf1_{i=A}\alpha-\lambda_j)t^4$, and the crossing logits are $v_*+(h+1)b_jt^4+O(t^8)$. As $\sum_j b_j=0$, the sum of the six square-root factors is $6+(3\alpha/2+2B/F_0)t^4+O(t^8)$. The corrections to those factors can multiply the constant terms of the current expansion alone at this order.

On the three hot internal pairs the leading $t^2$ coefficient is $2T$, by the choice of $B$ and minimization of $\Phi$. The crossing logits change by $O(t^4)$, and the three signed currents are all scaled by the same factor $1+(e_R+e_B)t^2/2+O(t^4)$ from their limits. On the cold internal pair the leading coefficient is likewise $2T$, its crossing logit changes by $O(t^5)$, and the current is $3+(e_A+2e_B)t^2$.

Combining gives
$$
            \Psi=6+\tfrac92 Tt^2+C_4 t^4+O(t^5).
$$
For transparency the terms of $C_4$ before simplification are
$$
 \begin{aligned}
 C_4={}&\tfrac32\alpha+2B/F_0\\
       &+3U_0^2\ell_U
          +\tfrac38 (e_0^2+e_A^2+2e_R^2+2e_B^2)
          -\tfrac38 U_0^2(e_R+e_B)+\tfrac{3}{32}U_0^4\\
       &+\tfrac32T(e_R+e_B)+T(e_A+2e_B).
 \end{aligned}
$$
The middle line comes from the six powers $q^{3/2}$. For a pair $q=1+e t^2\pm tU$ the odd powers of the signed term cancel. The last line is from the internal pairs. Substitution yields
$$
          C_4=\tfrac32\alpha+2B/F_0
                    -2T\sqrt{|\alpha|/3}-\tfrac{335}{144}T^2 .
$$
The exact efficiency constraint gives $\Gamma/\Gamma_*=[6/((1-t^9)\Psi)]^2$. Power in the stated units is $6\Gamma/\Gamma_*$, proving the expansion with
$$
       \boxed{\mathcal D=\tfrac{133}{9}T^2-3\alpha-4B/F_0
                                      +4T\sqrt{|\alpha|/3}.}
$$
All terms are positive and $B/F_0$ is independent of the lead temperatures.

## 4. Tight separation and numerical check

The separations outside column zero hold as in the three-probe theorem since $B,\alpha,r$ are nonzero. In column zero the $A$ interval now starts to the right, at
$$
     \frac{-Lt^9}{1+\alpha t^4}
          = L_* t^9(1+\ell t^2+t^3+O(t^4)).
$$
The direct interval starts at zero and has width
$$
  L_*t^9\left(\sqrt{p_0\Gamma/\Gamma_*}+O(t^9)\right)
     =L_*t^9\left(1+\left(\tfrac{e_0}2-\tfrac{3T}4\right)t^2+O(t^4)\right).
$$
Since $e_0/2-3T/4=\ell$, the extra $t^3$ leaves a positive separation asymptotic to $L_*t^{12}$. This proves disjointness and completes the construction. The matching upper bound through order $t^2$ applies without any temperature restriction by the three-probe theorem.

The [numerical check](interior.py) solves for the finite-width controls and integrates the resulting currents separately. See the [recorded values](interior.txt). With $T_C=1$ and $T_H$ equal to $1.25,2,4$, at $t=10^{-7}$ the extracted fourth-order coefficient is about $301.49433648$ in all three cases. The numerical value of $\mathcal D$ quoted above is an estimate using the minimizing parameters. The proof uses their exact defining equations.

This is an AI-assisted research proposal for independent review.
