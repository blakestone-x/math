# Where the power advantage ends under uniform self-return

For each of the three fixed devices we can locate the first crossing of the reciprocal ceiling on the balanced branch in [the self-return model](design.md). The return fraction is $\delta$ and $Q_*$ is the exact direct maximum-power heat. As $\delta$ increases from zero, bias and probe states are adjusted to maintain exact heat after return and both probe balances. Pole locations and all scattering parameters stay fixed.

**Proposed result.** On the branch continued from each listed device, the advantage over the global ideal reciprocal maximum first vanishes at a unique fraction within the indicated open interval.

| Degree | Lower endpoint | Upper endpoint |
|--:|--:|--:|
| 9 | 0.000167267760649 | 0.000167267760650 |
| 11 | 0.007032599448021 | 0.007032599448022 |
| 13 | 0.008806597464907 | 0.008806597464908 |

Below that crossing the advantage is strictly positive. Above it the advantage is strictly negative throughout the verified continuation range specified below. This describes the one compensated operating branch for each scattering matrix. It gives no exclusion of other branches, other devices or other error models.

## 1. Heat coordinates

Write $t=Q_*\delta/(1-\delta)$. Use the same four probe residuals as in the design paper and put $Q(y)-Q_*$ in the last row of the residual $F(y)$. Then the five equations before return are exactly
$$
                             F(y)=t e_5.
$$
The supplied center is $y_0$, and the energy shift $2v_0$ stays fixed. Let $P_R$ be the global reciprocal maximum, using the [precision certificate](../2026-12-19-two-probe-optimum/precise.log), so
$$
   0.370380774061530942713074135615765 < P_R
         < 0.370380774061530942713074135615766.
$$
The difference in power after return has the same sign as
$$
                    D(t)=P(y(t))-P_R(1+t/Q_*).
$$
The checker proves $D'(t)<0$ on $0\le t\le0.002n$, with $n=1,6,7$ respectively, and verifies opposite signs of $D$ at the two endpoints of each tabulated fraction interval.

## 2. Continuation by contractions

Use the weighted maximum norm of the design paper. Enlarge its outer radius to $0.018$. Its strip, tail and real mesh estimates continue to hold for the five signed residuals and power throughout this enlarged box. The script checks the same intercept and slope limits and $v<1.6$. The maximum logit shift on the real mesh is below $0.39$, so the center comparison for $g$ now uses $1.68$ since
$$
                  e^{0.39}\le (1-0.39)^{-1}<1.68.
$$
Thus multiplying the second derivative bounds of [the mesh checker](certify.py) by $6/5$ covers the larger box, including the additive error allowance. Denote these enlarged bilinear bounds by $H_i,H_P$. The [residue formulas](residues.md) independently enclose $F,F',P,P'$ at each panel center, differentiating $P=vJ_H$ for its gradient.

Take panels $[t_j,t_j+h]$ of length $h=0.002$ and closed state boxes of weighted radius $r=0.003$ centered at $y_j$. For each panel put
$$
 A=F'(y_j)^{-1},\quad u=\|A(F(y_j)-t_j e_5)\|_w,\quad
 b=\|Ae_5\|_w,\quad B=\max_i\frac{\sum_k |A_{ik}|H_k}{w_i},
 \qquad \theta=rB .
$$
The checker encloses the actual inverse by interval Gaussian elimination. It verifies containment of each box in the outer one, and
$$
                  \theta<1/3,\qquad u+bh+\theta r<r.
$$
Hence $y\mapsto y-A(F(y)-t e_5)$ is a contraction of the panel box into itself for every $t$ in the panel. The next center is chosen by one linearized correction and rounded to the midpoint of the computed enclosure. At the common boundary the next box's solution is within $u_{j+1}/(1-\theta_{j+1})$ of that next center. Adding this distance to the distance between centers gives less than $r$, checked explicitly. Uniqueness in the first box then joins the two solutions. The first box contains the nominal solution of the residue proof, and nonsingular Jacobians give a smooth branch by the implicit function theorem.

On the panel $\|y'(t)\|_w\le b/(1-\theta)$ by differentiation of the contraction. Write $\lambda=P'(y_j) A$. The gradient of $P-\lambda F$ vanishes at the panel center, hence
$$
 \frac{dP(y(t))}{dt}
    \le \lambda_5+\left(H_P+\sum_i |\lambda_i|H_i\right)r\,
                         \frac{b}{1-\theta}
    < \frac15 < \frac{P_R}{Q_*}.
$$
The last comparisons are rational checks. This proves strict decrease of $D$.

## 3. The crossing

The tabulated endpoints lie in the final panel. At each endpoint perform four Newton steps with interval midpoint rounding. At the resulting center use the same contraction test with $h=0$ and radius $10^{-22}$. Containment in the last panel box guarantees it is the same branch. For this final radius $r'$ enclose the power by its center interval enlarged by
$$
                 r'\sum_i |P'_i|w_i+ H_P(r')^2/2.
$$
The sign check uses $(1-\delta)P-P_R$. Existence and uniqueness of the crossing in the certified range now follow by continuity and strict decrease of the sign test.

Run the [checker](cutoff.py) with its siblings and the integer design files in the same folder using standard Python with assertions enabled.

~~~sh
python3 -B cutoff.py
~~~

The [log](cutoff.txt) reports the panel count, upper bounds on contraction and on the unscaled power derivative, and the two fraction endpoints multiplied by $10^{15}$. The interval width is numerical precision for the specified ideal model. It is not an experimental tolerance.
