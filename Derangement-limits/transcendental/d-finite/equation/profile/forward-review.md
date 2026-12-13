# Independent review of forward solvability at span 70

13 December 2026 · Internal mathematical review

**Pass.** The addendum proves that the primitive degree-603 recurrence has newest-term coefficient with rational roots $0,1,\ldots,7$ and $9/2$, with multiplicity two at 2 and one at each other root. In particular it determines $d_N$ from the preceding seventy coefficients for every $N\ge71$. At $N=70$ the primitive formula has nonzero output. Its all-index multiples give only the zero equation at that step. These conclusions use the index convention $N=n+70$ and the preceding span profile.

## Algebra of the constant term

In the left-polynomial convention $P=\sum_j a_j(z)\theta^j$, the contribution to $d_N$ is $\lambda(P)(N)=\sum_j a_j(0)N^j$. Applying $\theta$ on the left differentiates each coefficient by the Euler derivative, whose constant term is zero, and raises the order of the undifferentiated term. Consequently $\lambda(\theta P)=t\lambda(P)$ and $\lambda(bP)=b(0)\lambda(P)$ for polynomial $b$. The exact division for $U$ leaves a nonzero constant quotient by

$$
L=(t-2)(2t-9)\prod_{i=0}^7(t-i).
$$

Since $G(0)\ne0$, the formula $G(0)\lambda(V_*)=(t-W(0))\lambda(U)$ gives the same divisibility for $\lambda(V_*)$. Retaining only the first eleven orders to compute the division quotients is valid because left Euler multiplication preserves the omitted subspace of terms of orders at least eleven and degrees below 70. Those higher orders can contribute to $\lambda$, as the separate accumulator correctly allows.

The matrix of 592 records is nonsingular. Cancelling the last record with coefficient one gives an operator of width at most 70 by the normal-form degree argument. The coefficient of $z^{70}\theta^{603}$ remains one, since all high-order remainder terms have degrees strictly below 70. Thus its order is 603. A common nonconstant polynomial factor of its recurrence vector would contradict the already proved optimum by division. The profile gives uniqueness of this primitive direction, including over complex coefficients.

## Separate computation

The supplied program reproduced its transcript byte for byte with python-flint 0.9.0. I also computed the recurrence in a different basis modulo $p=1000000009$. I used $P'_j=z^{70}\theta^{10+j}$ and reduced by iterating $\theta-70$ instead of $\theta$. Their triangular change of basis has diagonal one. With the 592 record columns reversed the determinant remained 646629818, as expected because the reversal has even sign. I multiplied the last record on the right by the negative inverse to obtain the relation coefficients $c_j$ with $c_{593}=1$.

For a separate way of recovering the newest coefficient, let $a_j,b_j$ be the division quotients for this basis. Set $Q_{594}=0$ and work backward by

$$
Q_j(t)=c_j+(t-70)Q_{j+1}(t).
$$

The operator obtained is $\sum_j Q_j(\theta)(a_jV_*+b_jU)$ by expanding the reductions. Thus I summed $Q_j(t)(a_j(0)\lambda(V_*)+b_j(0)\lambda(U))$ directly. Division by $L$ gave degree 593, constant coefficient 170785968 and leading coefficient 323558669. Independent binary powering and Euclidean division gave a constant gcd with $t^p-t$. The newest coefficient at 71 in this normalization reduced to 867784866.

All divisions lift because the relevant leading coefficients remain units, $H$ stays invertible modulo $G$, and the normalizing solve has unit determinant. The quotient has degree at most 593 before reduction, so the observed degree proves its leading coefficient is a unit too. A rational root in lowest terms cannot have denominator divisible by $p$, as clearing that denominator would leave only the leading term nonzero modulo $p$. Every rational root would therefore reduce to a root modulo $p$. The gcd excludes this, proving that $L$ accounts for every rational root with its exact multiplicity. A singular choice of pivot in the original pencil does not contradict forward solvability.

## The first 63 nonzero output coefficients

The polynomial output is supported in degrees 8 through 70 by the two reducing operators and the width bound. If at most 62 positions were occupied, multiplying on the left by the factors $\theta-i$ for their indices would give zero output at order at most 665 and width at most 70. Its leading term cannot disappear. This violates the zero-output threshold of 666.

As a second test, the backward construction gives a direct modular output computation. At index $i\ge8$ I summed $Q_j(i)[z^{i-8}](a_jK+b_jH)$, using $V_*y=z^8K$ and $Uy=z^8H$. Across the entire degree range of these modular products the nonzero indices were precisely $8,\ldots,70$. The coefficients at 8 and 70 were 381718721 and 546281279 respectively.

Every span-70 polynomial recurrence is a scalar polynomial multiple of the primitive vector. In the operator convention multiplication by $q(t)$ acts on output coefficient $i$ by $q(i)$. Therefore including $N=70$ requires and suffices that $t-70$ divide $q$. Zero output requires and suffices that $\prod_{i=8}^{70}(t-i)$ divide it. This agrees with least degrees 604 and 666. The proof does not give an optimal seed count across other spans or algorithms.
