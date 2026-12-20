# The exact voltage condition for confinement

Use the [grounded network](network.md) with constant scattering and fixed positive lead temperatures. Call a lead active if its column of $D$ is nonzero. Allow locally square-integrable lead voltages on a line or half-line, taking the equations for $\mu,m,m'$ in their locally absolutely continuous sense. Thus we extend the local flux equations mathematically. For smooth inputs all conclusions apply directly to the smooth model, without requiring the voltage amplitude to remain bounded.

**Proposed criterion.** A confined response exists if and only if
$$
              \sup_{[s,s+1]\text{ in the domain}}
                     \int_s^{s+1}\sum_{l\ \mathrm{active}}|V_l(t)|^2\,dt
                                                        <\infty .   \tag{1}
$$
On a half-line one can prescribe any initial probe potentials and positive temperatures. For a periodic input there is a confined response of that period. In addition, the [small-drive uniqueness theorem](network-branch.md) holds with distance in the square root of (1) in place of the uniform distance. In particular, the result allows arbitrarily high narrow pulses. Inactive leads drop out of both probe equations.

## 1. Necessity

Use the nonnegative forcing $f=K^{-1}g$ of the network theorem. For a confined solution both $z_i=T_i^{-1/2}$ and $1/z_i$ are bounded, as are all probe potentials. Without assuming a bound on velocities, write
$$
            z_i''=B z_i(f_i-u_i)+4z_i\sum_j A_{ij} z_j^{-5}z_j'.
$$
Multiply by $\eta^2 z_i$ with $\eta$ a compactly supported smooth cutoff inside the time domain, sum and integrate by parts. The second term on the right is bounded in absolute value after multiplication by $C\eta^2\sum_j|z_j'|$. Move the forcing to the same side as the squared derivatives and absorb the linear terms by completing squares, obtaining
$$
       \int\eta^2\sum_i\left[(z_i')^2+f_i\right]
                          \le C'\int(\eta^2+|\eta'|^2).
$$
Use translates of one cutoff equal to one on a unit interval. The initial compact segment of a half-line is covered by local integrability. Now $f_i\ge g_i\ge D_{il}(\mu_i-V_l)^2/v$ for every lead $l$. Bounded $\mu_i$ gives (1).

## 2. Uniform bounds from integrated drive alone

Write $\|g\|_{1,u}$ for the supremum of the integral of $|g|$ over unit intervals and use $\|V\|_{2,u}$ for the square root in (1). The stable particle equation gives bounded $\mu$ under (1) by summing the exponentially weighted unit intervals, using its prescribed initial values or its unique bounded whole-line solution. Hence $\|f\|_{1,u}\le C$, and the row-deficit lower bound for $g$ is unchanged.

We need the estimates uniform among all confined solutions, with any prescribed half-line initial potentials and temperatures in a fixed compact set at positive temperature. We spell out the changes from [Section 2 of the selection proof](network-branch.md).

First, $H_i$ is bounded below uniformly. Otherwise at some $s$ it is less than $-B\|f_i\|_{1,u}-2$, so throughout the following unit interval as long as it is negative,
$$
               H_i(t)\le-2-\int_s^t H_i(r)^2\,dr ,
$$
impossible by scalar comparison. Whenever $u$ is bounded by $L$, equation (2) of the network theorem also gives
$$
               H_i'\le B f_i+C_L-H_i^2/2.
$$
On a segment starting at $s$ subtract $\int_s^t(B f_i+C_L)$ from $H_i$. While the result is positive its derivative is at most minus half its square, so on a fixed short segment the upper estimate at the far end uses only $\|f_i\|_{1,u}$ and $L$. This bounds $H$ for each individual confined whole-line solution. On a half-line the uniform short initial bound on $u$ follows as before from the lower bound on $H$ and the prescribed initial data. It gives the upper estimate for $H$ a fixed short time after the initial endpoint.

The summed comparison is now $(\sum H_i)'\le C_1+B\sum f_i-c_1\sum H_i$, with $c_1>0$. Its exponential convolution is uniformly bounded. On the whole line start arbitrarily far back to remove the individual bound. Thus $H$ is uniformly bounded above off the initial segment, and $u$ is bounded everywhere by the forward blowup argument. The initial coefficient estimate uses only the integral bound on $f$ and the total variation of $u$ there. Away from the initial endpoint $m'$ is bounded. The normalized Lipschitz argument and cutoff proof bounding $z$ use no other upper estimate on $f$. We obtain uniform bounds on $\mu,m,m'$ for all confined solutions.

## 3. Existence and small-drive uniqueness

Approximate the voltages in $L^2$ on compact time intervals by bounded smooth voltages with a uniform bound in (1). For instance extend by zero to the left if needed, truncate amplitudes, then convolve with smooth nonnegative unit-mass kernels shrinking to a point. For periodic data perform the same construction on the periodic extension. Jensen's inequality preserves the bound.

Apply the network theorem and the uniform estimates just proved to the approximating solutions. On compact time intervals the right sides of the first-order equations are uniformly integrable, because they are bounded by a constant times $1+|V|^2$ for the respective approximants, and those squares converge locally in $L^1$. Thus the solutions are equicontinuous on compact intervals. A diagonal limit solves the integral equations, is confined by the uniform bounds and retains any prescribed initial states or common period.

For the small-drive assertion, convergence to a constant in $\|\cdot\|_{2,u}$ implies the same local convergence after arbitrary time translations within the domains. The compact-limit argument of the selection proof therefore again puts all confined responses in the small uniform ball about equilibrium. Exponential convolution maps $\|\cdot\|_{1,u}$ boundedly into the uniform norm by summing over unit intervals, also on a half-line. The nonlinear residual is smooth from the uniform state norm and $\|\cdot\|_{2,u}$ voltage norm into $\|\cdot\|_{1,u}$ by the quadratic voltage dependence and Cauchy–Schwarz. Its state derivative vanishes at the base point after removing the linearization. The same contraction and smooth dependence proof applies.

This is an AI-assisted mathematical derivation for independent review.
