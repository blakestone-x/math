# Exponentially many attracting powers at the same matched heat

## 1. Result

Take the fixed leads, matched voltage and unit flat-density dynamics of [the attraction theorem](attract.md). Use a single fixed device with at most $N$ one-mode probes in isolated four-cycles, one mode per lead, and at most one lead per probe.

**Proposed theorem.** For all large $N$, such a device with $O(N)$ bands of swaps and reflection has at least $2^{cN}$ locally exponentially attracting equilibria with
$$
               Q=Q_*,\qquad 0<P_m-P\le C N^{-2}
$$
for absolute constants $c,C>0$. Their powers form an **exact arithmetic progression** of total length at least $c' N^{-2}$. This is the sharp loss order for each state.

These equilibria lie on a larger two-dimensional array of attracting outputs. Write coordinates in the order $(P,Q)$. For some $L=2^{\Theta(N)}$, constants $B>0$ independent of size, and numbers $0<r_1<r_2<1$ separated by a fixed positive amount, the device has all outputs
$$
       (P_{\rm top},Q_{\rm top})-\frac{B}{L}
             \big(l(r_1,1)+m(r_2,1)\big),
             \qquad l,m=0,\ldots,L .                         \tag{1}
$$
The bounding parallelogram has area bounded below independently of size. The corner $Q_{\rm top}$ is slightly **above** the heat cap. The heat constraint concerns the selected equilibria. All indices with $l+m$ at or above the matched row give positive-power engines at or below the cap, including a square array with exponentially many points along each side.

The equilibria are stable for the same device also under any time-independent storage densities in a prescribed compact positive range, as in the attraction theorem. There is no claimed uniform noise margin, settling time, selection protocol or precision guarantee for physical fabrication. The exact output spacings shrink exponentially.

## 2. Two stable states of a private four-cycle

Use the four-vertex extension of [the attracting triangle](attract.md), Section 6. In particular we split the shared vertex **after** allocating four labeled amounts in [the triangle proof](triangles.md). Each vertex then has just one ordinary lead, and each lead meets two vertices at separated ordinary energies. Use the notation $x=E-v_m$, with $v_m$ the bias. For a group the hot signed moments at constant logits are
$$
                  (J,XJ),\qquad J>0,\qquad 2.86<X<15.2 .
$$
These are the secant-intersection data of that proof. The cold moments in actual signs are $(-J,-XJ)$. Define
$$
             V=(v_m J,(v_m+X)J)
$$
as the ideal power and heat contribution. The entropy reserve $R>0$ can be taken as small relative to the group's absolute private hot mass as required for the attraction theorem.

**Claim.** At each fixed sufficiently fine mesh with sufficiently small positive reserve, the device can have two attracting equilibria per group, called high and low. The difference of their hot outputs is **exactly** $V$. The low output can be made arbitrarily close to zero. Here and below the hot output of a group excludes the common direct lead swaps.

### A low equilibrium

The high state in the previous proof uses logits $A_i+\theta c_i x$ with $1<c_i<2$, including the small intercept corrections. In this paragraph instead work on a fixed neighborhood of the positive-temperature states where each probe has the logit of its own lead. As $\theta\downarrow0$ all internal windows and the added cold window go to positive infinity. Their moments and first state derivatives tend to zero on this neighborhood. Indeed the slopes are bounded below there, so even polynomial factors in $1/\theta$ are absorbed by exponential tails. At fixed mesh the finitely many limiting widths are finite.

The remaining ordinary balances have a zero at the specified lead states. Their incoming-current derivative in physical affine logit coefficients is block diagonal with blocks
$$
           \int_{I_i} g(a_{\rm lead}(x))
                          (1,x)^{\mathsf T}(1,x)\,dx .
$$
Each is positive definite by the positive length of $I_i$. The implicit function theorem gives nearby low states whose hot outputs tend to zero. The symmetric part remains positive definite, so the dynamics are locally exponentially stable under every positive definite capacity, by the sign of the inventory derivative. These states differ from the high states by their temperatures.

### Prescribing the output difference

Use all four intercepts as controls at the high state. Choose the auxiliary removal $\eta>0$ of the extra cold contact as in the attraction theorem. At $\theta=0$ adjust only the two cold intercepts to set the cold ordinary moments to
$$
                        (-J,-XJ+\eta)
$$
and keep the hot moments unchanged. The two cold Lebesgue centroids are separated, so these shifts are possible and arbitrarily small as $\eta\downarrow0$. This implements exactly the adjustment in Section 2 of that proof. Then choose the circulation, scaled points and widths there. Choose $S$ large enough to damp the last mode. The additional contact has limiting moments $(0,-\eta)$, with intercept derivative of norm at most $\eta$ at the chosen state.

For small positive $\theta$ solve jointly for the four high intercepts, eight internal widths and eight physical logit coefficients of the low state. Use the following equations.

* The two hot moments of the high state minus those of the low state equal $(J,XJ)$.
* The total high exterior moments, including the added cold contact, are zero in the ordinary coordinate $x$.
* Each internal edge supplies its two high-state cumulative targets in coordinate $\theta x$, as in Section 4 of the attraction theorem.
* The eight low-state particle and energy balances vanish in physical coordinates.

The contact width in (4) of the attraction theorem uses the fixed limiting intercept in its denominator, and is held fixed in state derivatives. The equations extend smoothly to zero. For the low state the remote contributions extend by zero with all derivatives locally, by the exponential estimate above. The same estimate applies uniformly for widths varying near their fixed limiting values. The high unscaled contact at $S/\theta$ has the smooth extension already proved there.

The Jacobian is invertible. Order the low balances first, then the two hot differences, then the two total exterior equations, then the internal equations. Order the variables as low coefficients, high hot intercepts, high cold intercepts, internal widths. At zero this is block triangular. The low diagonal block was computed above. The two high intercept blocks are invertible by separated ordinary centroids on each lead, with a perturbation of norm at most $\eta$ on the cold block. Finally each edge has two independent width columns. Thus the equations continue exactly.

The high-state stability proof is unchanged. It uses the limiting intercepts and widths, and its simple eigenvalue derivative formula contains **no derivatives** of those parameters. The low states are attracting by the preceding argument. Taking the common $\theta$ sufficiently small proves the claim for all finitely many groups at once.

## 3. Keeping two classes with distinct power per heat

We need a positive amount of heat in groups of two distinct directions, uniformly in mesh size. This is where the full product allocation of the triangle proof is useful.

For now let the preliminary total heat target in the mesh be $Q_*+u_k$ for any $|u_k|\le k^{-2}$, and use any sufficiently small reserve $0<\rho\le k^{-2}$. All estimates are uniform over these choices. Indeed the [four corrections](../2026-12-19-resource-rates/resources.md), Section 4, solve for this extra shift with the same $O(k^{-1})$ bounds by invertibility. The exterior loss is still $O(k^{-2})$ by the quadratic error estimate, and the matched linear support then gives $|P_m-P|=O(k^{-2})$ since both $\rho$ and the heat shift are $O(k^{-2})$. The preliminary data in (1) of [the allocation proof](triangles.md) have unchanged three moment sums. Its limiting fractions and fixed-point argument apply without alteration.

### Distinct limiting intersections

In the product allocation use a shared bin of class $P$ with logit near a fixed interior point of $I_P$. Choose the private cold point in a bounded open interval of the last ray strictly outside the direct band. Let the private hot point range over another such interval. In the limit the cold secant is fixed, and all hot secants pass through the fixed shared hot point. Their abscissas $X$ of intersection with the cold secant cannot all coincide. Otherwise all private hot points in this interval would lie on one affine line, as the intersection lies strictly to the right of the shared point. The hot profile is analytic and nonaffine on every open interval by the [profile equation and tail asymptotics](../2026-12-19-resource-rates/resources.md), Sections 1 and 4.

Hence there are two disjoint compact boxes of positive side lengths in the three variables (shared logit, private hot energy, private cold energy) where the two ranges of
$$
                           r(X)=v_m/(v_m+X)
$$
are strictly separated. Choose the boxes inside the indicated open intervals. Continuity and the uniform mesh and accounting errors ensure a fixed positive separation also for the actual groups for large $k$. Call the two families 1 and 2 in increasing order of $r$.

In each box the total heat is bounded below by a positive constant independent of $k$. To verify this use (4) of the triangle proof. The absolute private hot amount for a triple is
$$
             \frac{p_P(z)|b_i|\,|b_j|\,|t_j-z|}{\gamma_P}.
$$
The last-ray private labels have no shared portions. The sum of their absolute amounts on each chosen interval has positive limit by the contact integrals. The sum of the shared probabilities on the chosen logit interval also has positive limit. The factor $|t_j-z|$ is bounded below and $\gamma_P$ is bounded above. Summing over triples gives a positive lower bound on absolute private hot mass. By affine interpolation with separated abscissas on the boxes, $J$ is bounded below by a fixed positive multiple of that mass. This proves the heat assertion.

In the conic elimination of the triangle proof append two coordinates recording the heat contributed by each group to families 1 and 2, with zero outside the corresponding family. These coordinates scale linearly with a positive group scaling. Elimination preserves both family sums and leaves at most the number of labels plus two groups. All individual ratios and strict reserves are preserved. We can therefore fix a constant $0<B<1$ below both family heat bounds, small enough also that $2B<\min(P_m,Q_*)/2$.

## 4. Exact binary weights with a linear number of groups

Set
$$
                  L=2^k-1,\qquad J_0=\lfloor L/k^2\rfloor,
                  \qquad u_k=B J_0/L .
$$
Use this preliminary heat shift in Section 3. In each family retain a proportional share of its groups giving total heat $B$ and leave the rest as background. This at most doubles the group count by splitting groups. The background and groups outside the two families will stay in the high states.

For family $i$ write $r_i$ for the ratio of total power to total heat of the retained shares. The two $r_i$ are separated by the uniform gap of Section 3. Within family $i$ organize its shares into packages with ratio exactly $r_i$, using at most as many packages as shares and at most two shares per package. Indeed the quantities
$$
                  (r(X)-r_i)(v_m+X)J
$$
sum to zero. Retain zeros separately. Pair opposite signs, taking proportional parts so one is exhausted and their sum is zero, and continue. Each step exhausts a share. The resulting packages all have positive heat.

Lay out these packages consecutively in total heat and partition at the cumulative sums of
$$
                     \frac{B}{L},\ \frac{2B}{L},\ \ldots,\
                     \frac{2^{k-1}B}{L}.
$$
Split a package proportionally whenever a cut falls inside it. This adds at most $k-1$ packages in each family. Each of the $k$ resulting blocks thus has exactly its target heat and ratio $r_i$. All operations used only positive group scalings. The number of resulting individual four-cycles is $O(k)$.

Only now partition the physical contact labels into their shares by the two-piece construction. All signed particle and energy moments remain as assigned. Because (1) in the attraction theorem is invariant under proportional splitting in its mass estimates, the same choice of sufficiently small reserve works for these groups, including arbitrarily small fractions. Apply Section 2 with the final groups.

## 5. Exact outputs

The sum of the ideal contributions and direct transfer had heat $Q_*+u_k$. With every group in its high state, each group differs from its ideal contribution by exactly its low output. These errors can be made arbitrarily small over the finite collection at fixed $k$. As in [the direct heat adjustment](four.md), use a tiny direct swap on the unused negative tail or remove a tiny part of the active direct band to restore **exactly** $Q_{\rm top}=Q_*+u_k$. This does not change either equilibrium of any group. The associated power change may be made smaller than $k^{-2}$, so $|P_{\rm top}-P_m|=O(k^{-2})$.

For any integer $l\in[0,L]$, write its binary expansion. In the first family take the low equilibrium on exactly the blocks selected by its bits. Use the same rule with $m$ for the second family. The high-minus-low differences from Section 2 give (1) exactly. Since the leads are fixed and the groups interact only through those leads, all these products are locally exponentially attracting. The direct correction and the common refinement of endpoints still use only $O(k)$ bands.

On the row $l+m=J_0$ all heats are exactly $Q_*$. The $J_0+1$ distinct powers have common spacing $B(r_2-r_1)/L$, spanning length $B(r_2-r_1)J_0/L\asymp k^{-2}$. Each differs from $P_m$ by at most $O(k^{-2})$, and the deficit is strictly positive by [the loss bound](four.md). For $l+m\ge J_0$ the cap holds and positivity of both outputs follows from the choice of $B$ for large $k$. In particular both indices may range independently from $\lceil L/2\rceil$ to $L$. Finally take $k$ the integer part of a sufficiently small fixed multiple of $N$. This proves the stated counts and rates.

## 6. Passive rational approximation

The same number of probes and modes suffices for a **single passive rational device** with locally attracting equilibria arbitrarily close in both outputs to every indicated grid point, keeping the cap on the selected states. In particular the matched row gives exponentially many distinct near-optimal powers with arbitrarily small heat shortfall. We allow extra probe links, unrestricted rational degree and arbitrarily small output errors. This approximation alone does not imply exact coincidences of the heats. A [separate construction](exact_grid.md) enforces the coincidences with additional probes.

At fixed $N$ first shorten the active direct band very slightly to give strict cap slack at the matched row. This changes no probe equations. Use the [rational gates](../2026-12-19-contacts/rational.md), Section 3, on the one fixed pattern of bands. The symmetric rational matrices are unitary on the real line and analytic and contractive in the upper half plane. Their transmission probabilities converge away from the finitely many endpoints. The probe balances and hot outputs converge in $C^1$ on small compact neighborhoods of the finite list of grid states. Indeed the integrands and their state derivatives have uniform integrable exponential tails there, and on compact energy sets the transmission errors multiply uniformly bounded terms.

Every indicated equilibrium has an invertible balance derivative since its linearization is strictly stable. Each thus persists under sufficiently close $C^1$ approximation, for example by contraction with the fixed inverse derivative in a small neighborhood. Strict stability and cap slack persist by continuity. This works simultaneously over the prescribed density range by compactness of the admissible capacity matrices at each state and uniform continuity of their defining integrals in state under the density bounds. Take errors small relative to the slack and the finite minimum spacing of distinct outputs. This proves the assertion without a rational order estimate.

## 7. A matching counting bound with finite local complexity

Fix any constants $d,b$. Suppose each component has at most $d$ probes and that its transmissions between probes or to the leads are piecewise constant on at most $b$ common energy intervals for that component. The locations, values and states are unrestricted. There is a constant $C_{d,b}$ such that the number of locally asymptotically stable equilibria is at most
$$
                             C_{d,b}^{\,N}.
$$
The exact construction above uses $d=4$ and one can take $b=35$. Indeed each component has at most eight ordinary lead intervals, eight internal intervals and one extra cold interval. Refining locally at their endpoints gives at most 35 pieces. Thus the exponential order in the number of probes is sharp in this class, even at exact matched heat and inverse-square loss. Merely bounding the number of probes without bounding intervals allows [arbitrarily many stable equilibria at two probes](../2026-12-20-multistability/many.md).

For the upper bound use the o-minimal structure $\mathbb R_{\mathrm{an},\exp}$ of the real field with restricted analytic functions and the exponential, by van den Dries, Macintyre and Marker, *The elementary theory of restricted analytic fields with exponentiation* (1994). We explain why no closure under arbitrary integration is required. For $t\ge0$ let
$$
        U(t)=\int_t^\infty F(y)\,dy,\qquad
        W(t)=\int_t^\infty yF(y)\,dy .
$$
These are analytic near $[0,1]$. For $t\ge1$,
$$
 U(t)=\log(1+e^{-t}),\qquad
 W(t)=t U(t)+\sum_{n\ge1}(-1)^{n+1} e^{-nt}/n^2 .
$$
The series follows by termwise integration of the geometric expansion and defines an analytic function of $e^{-t}$ on a neighborhood of $[0,e^{-1}]$. Thus both functions are definable. The same holds for all finite-band moments of affine Fermi functions by changing variables, splitting at zero and using $F(-y)=1-F(y)$. On infinite tails take differences of occupations before integrating, so the constant terms at the negative end cancel. This gives definable balances jointly in all probe states, endpoints and constant transmissions, including unbounded outer bands by finite cases.

At fixed $d,b$ this is a finite list of definable families. By cylindrical cell decomposition with the parameter coordinates first, the number of isolated points of each balance fiber is uniformly bounded. Indeed each fiber is a union of at most the fixed number of cells from the decomposition, and an isolated point must be a singleton cell. Every locally attracting equilibrium must be isolated among equilibria. The full equilibrium set is a product across components, so every isolated equilibrium projects to an isolated point in each factor. Multiplication gives the claimed bound.

This is an AI-assisted mathematical derivation for independent review.
