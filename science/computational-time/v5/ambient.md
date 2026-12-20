# Seven reference points can hide a tidal signal

**A lower bound for elapsed-time data.** Keep every pair of readings incident to a set of seven reference landmarks among $N\ge7$ sites. Keep none of the other pairs. There are $7N-28$ retained measurements. For a generic placement in four dimensions these still need not determine curvature from squared proper times, even to first order. This strengthens the lower bound in linear.md for the clock observable. The argument does not apply to the extra volume response.

## 1. A missing direction in five dimensions

Use the linearized model of erasures.md with Minkowski form $\eta$ and leading positions $x\in V=\mathbb R^4$. Homogenize each point as $X=e_0+x$ in the five-dimensional vector space $\widetilde V=\mathbb R e_0\oplus V$. Here $e_0$ denotes an extra vector, distinct from all four coordinate vectors of the original space. No metric is required on $\widetilde V$.

Algebraic curvature tensors on $\widetilde V$ have dimension 50. Indeed symmetric bilinear forms on the ten-dimensional space $\Lambda^2\widetilde V$ have dimension 55. The first Bianchi identity is the vanishing of their full alternation, a surjection to the five-dimensional space of four-forms since four-forms themselves have the pair symmetries.

For each of the seven homogeneous anchors $X_i$ require the symmetric form
$$
           B_i(Y,Z)=\widetilde R(X_i,Y,X_i,Z)
$$
to vanish. Each form descends to $\widetilde V/\langle X_i\rangle$, so each target has dimension ten. In the direct sum of the seven targets there are at least 21 independent compatibility identities
$$
              B_i(X_j,X_j)=B_j(X_i,X_i)\qquad(i<j).
$$
To see independence, for a fixed $i$ the six evaluations at the other projected vectors are independent for generic anchors. Indeed choose the six differences $x_j-x_i$ as four basis vectors and two distinct pair sums, such as the first plus the second and the third plus the fourth. Their six symmetric squares are independent. Nonvanishing of a minor is a polynomial open condition, simultaneous for all seven indices by genericity. In a linear relation among the 21 identities, look at each $B_i$ separately. Its six coefficients must vanish.

The rank of all anchor constraints is therefore at most $70-21=49$. Some nonzero $\widetilde R$ satisfies them. Its restriction $R$ to $V$ is nonzero. Otherwise for fixed $y\in V$,
$$
      \widetilde R(e_0+x,y,e_0+x,y)
$$
is affine in $x$ and vanishes at the seven affinely spanning anchor positions. Thus it vanishes for every $x,y$. This already makes every sectional numerator zero. For an arbitrary pair of vectors in $\widetilde V$ with a nonzero extra coordinate in at least one, rescale that vector and subtract a multiple of it from the other to put the pair in the displayed form. The remaining case lies in $V$. By polarization and the first Bianchi identity a curvature tensor with zero sectional numerators is zero. For example, first polarize in one slot pair to get zero whenever one vector is repeated in opposite slots. Polarizing that repetition forces alternation across those slots, hence total alternation. Bianchi then gives zero. This contradicts the choice of $\widetilde R$.

## 2. Absorbing the extra components by moving the sites

Write $d=x-y$ and $X=e_0+x$, $Y=e_0+y$. Because $X\wedge Y=x\wedge y-e_0\wedge d$,
$$
 \widetilde R(X,Y,X,Y)
  = R(x,y,x,y)-2\widetilde R(e_0,d,x,y)+\widetilde R(e_0,d,e_0,d).
$$
Define the position perturbation by
$$
 \eta(h,u(x))=-\tfrac16\left[
    2\widetilde R(e_0,x,x,h)+\widetilde R(e_0,x,e_0,h)\right]
        \qquad(h\in V).
$$
It exists by nondegeneracy. Since $x\wedge d=y\wedge d=-x\wedge y$, substitution gives
$$
 -2\eta(d,u(x)-u(y))+\tfrac13 R(x,y,x,y)
                    =\tfrac13\widetilde R(X,Y,X,Y).
$$
On every measured pair the right side vanishes by the anchor constraint. Thus a nonzero curvature change can be hidden by consistent order-$h^2$ shifts of the scaled positions. The argument works even with arbitrarily many additional landmarks reporting to the same seven anchors.

This is a local differential obstruction with uncertain positions. If positions are held fixed the nuisance motions used in the construction may be inadmissible. All genericity claims persist in the open chamber of strictly timelike ordered configurations. The strongest possible large-$N$ linear coefficient remains open.
