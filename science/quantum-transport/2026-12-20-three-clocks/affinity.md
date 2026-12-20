# What fixed jump probabilities cost at a given cycle affinity

Use the three-state trace and notation of [the holding-time theorem](clocks.md) §3. Put $p_i=p_{i,i+1}$ cyclically and $q_i=1-p_i$. Assume nonreversibility. Define the absolute cycle affinity $\mathcal A=|\log(F/G_-)|$, taking it as infinity if one product is zero. This is the affinity of the **trace**, which can include multiple paths through eliminated states.

The familiar three-state coherence bound is
$$
          \mathcal R_{\rm aff}=\tanh(\mathcal A/6)/\sqrt3.
$$
[Barato and Seifert (2017)](https://doi.org/10.1103/PhysRevE.95.062409), Eq. (6) and [Appendix A](https://arxiv.org/abs/1701.05848), considered the maximum at fixed affinity, including the uniform three-state optimizer. [Ohga, Ito and Kolchinsky (2023)](https://doi.org/10.1103/PhysRevLett.131.077101), [Eq. (10) and Application 1](https://arxiv.org/abs/2303.13116), proved the general cycle bound. The coherence ratio here is $|\Im\lambda|/|\Re\lambda|$, so it is $2\pi$ times the number of periods per decay time in that latter convention.

For the stricter problem of varying only the holding times, let $\mathcal R_*$ denote the optimum (2) of the holding-time theorem. A quantitative comparison is
$$
             \frac{\mathcal R_*^2}{\mathcal R_{\rm aff}^2}
                \le \left(1-\frac{(\max_i p_i-\min_i p_i)^2}{144}\right)^3.
                                                               \tag{1}
$$
Equality of the two optima occurs precisely at constant forward jump probability. We give a direct proof and an exact expression for the loss, allowing one-way transitions.

## Exact loss

Write $f=F^{1/3}$, $g=G_-^{1/3}$. For each cyclic triple $i,j,k$ form a probability vector
$$
       z_i=(p_j p_k,q_j p_k,q_j q_k)/a_i,\qquad
                  a_i=1-p_j q_k .
$$
By Hölder,
$$
 S=\sum_{r=1}^3(z_{1r}z_{2r}z_{3r})^{1/3}
       =\frac{f^2+fg+g^2}{(a_1a_2a_3)^{1/3}}\le1.
$$
Put $W=(f-g)^2/(f^2+fg+g^2)>0$. Then
$$
 \mathcal R_*^2=\frac{W S^3}{4-W S^3},
 \qquad
 \mathcal R_{\rm aff}^2=\frac{W}{4-W}.
$$
Indeed the first equality uses $D=4a_1a_2a_3-(F-G_-)^2$ and $F-G_-=(f-g)(f^2+fg+g^2)$. For the second use $|(f-g)/(f+g)|=\tanh(\mathcal A/6)$. Thus the ratio in (1) equals $S^3(4-W)/(4-W S^3)\le S^3$.

## A uniform dispersion estimate

Use the arithmetic-geometric mean inequality on the three square roots in each column of the array $z$, and square. After summing,
$$
  1-S\ \ge\ \frac19\sum_{i<j}
                    \|\sqrt{z_i}-\sqrt{z_j}\|_2^2
        \ \ge\ \frac{M^2}{36},\qquad
                  M=\max_{i,j}\|z_i-z_j\|_1 .
$$
The last inequality follows by factoring the differences and using Cauchy–Schwarz.

In row one either the first two or the last two entries have sum at least $1/2$. Choose that same pair of columns in all rows. For each row $i$ denote the two entries by $b_i,c_i$. There is a fixed cyclic shift $\sigma$ with $b_i=(b_i+c_i)p_{\sigma(i)}$ in every row, including any zero pair. This uses the explicit formula for $z_i$. Hence
$$
 (b_1+c_1)(p_{\sigma(1)}-p_{\sigma(i)})
  =(1-p_{\sigma(i)})(b_1-b_i)-p_{\sigma(i)}(c_1-c_i).
$$
The right side has modulus at most $M/2$, since the coefficient range including the unused zero coefficient is one and the two probability rows have equal sum. Therefore every $p_i$ differs from $p_{\sigma(1)}$ by at most $M$, and their range is at most $2M$. This proves (1). If the forward probabilities are equal then the three rows coincide, so $S=1$ and the two optima agree.

This is an AI-assisted mathematical derivation for independent review.
