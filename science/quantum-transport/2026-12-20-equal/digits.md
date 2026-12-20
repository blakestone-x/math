# Quantitative separation of the attracting currents

Keep the two fixed resonances and $2N$ probes of [the multiplicity proof](multiplicity.md). One may choose the couplings so that the **minimum** distance between the hot currents of the $2^N$ displayed sinks satisfies
$$
           \min_{\sigma\ne\tau}|J_H(\sigma)-J_H(\tau)|
                     \ \ge\ \frac{C}{N\,2^N}                        \tag{1}
$$
for a single $C>0$ independent of $N$. The minimum in (1) uses only labels 0 and 2. The two extreme currents still have separation bounded below by a positive constant, and the decay times still scale linearly in $N$. In a bounded current interval the minimum gap between $2^N$ readings is at most a constant times $2^{-N}$ by summing consecutive spacings. Thus the exponential rate in (1) is sharp. Section 4 narrows the remaining factor for this family.

The proof uses weights close to binary place values, with a smaller correction that absorbs the nonlinear shift. Concretely, set
$$
       w_i=1+c(2^{-i}+4^{-i}),\qquad i=1,\ldots,N.
$$
All sufficiently small **fixed** positive $\eta,c$ work for (1), uniformly in $N$. The result gives no numerical lower bound on those constants. It addresses scalar readout spacing. Equilibration under noise is open.

## 1. Uniform sensitivities

Let $Y^\sigma(w)$ be the root in the product cube for the string $\sigma$. Use the block maximum norm and also the sum of the block norms, with four coordinates per block. Define
$$
       Z_\sigma(w)=\frac{N}{4\eta}J_H(\sigma;w)
                     =\sum_i w_i K_i(Y_i^\sigma,w) .
$$
Here $K_i$ is the hot contribution from pair $i$ divided by $4h_i$ at a fixed state. By the two explicit lead probabilities it depends only on this local state, $h_i$ and $H_0$. It equals $J(Y_i^\sigma)+O(\eta)$. We claim that throughout the weight cube
$$
       \partial_j Z_\sigma=J_{\sigma_j}+O(\eta),\qquad
       |\partial_j\partial_k Z_\sigma|\le C_1 .                  \tag{2}
$$
All constants below are independent of the string and the number of pairs.

The normalized residual of pair $i$ has a local part depending on its state, $h_i,H_0$, and a sum over $j\ne i$ of terms
$$
 h_j B_{ij}(Y_i,Y_j,h_i,h_j).
$$
Each function has bounded state derivatives through order two, uniformly on the indicated compact sets. Indeed, after extracting $\sqrt{h_i h_j}$ from an amplitude between distinct pairs, the remaining two summands use the two fixed scalar resonances and entries of the static mixers. For like ports their products of mixer entries are, up to phase, $\sqrt{(1-r_i)(1-r_j)}$ and $\sqrt{r_i r_j}$. For unlike ports they are $\sqrt{(1-r_i)r_j}$ and $\sqrt{r_i(1-r_j)}$. In energy integrals derivatives in the states are uniformly bounded by exponential tails. For derivatives with respect to weights we require some care at zero. The cross term of the squared amplitude contains $\sqrt{h_i h_j}=(\eta/N)\sqrt{w_i w_j}$, whose **weight** derivatives of orders one and two are $O(\eta/N)$ for $1\le w_i,w_j\le2$. Thus the derivative bounds just used for the pair functions in state variables hold as stated, and their first two weight derivatives are $O(\eta/N)$ after this substitution. No bound on bare derivatives in $h_i$ at $h_i=0$ is needed.

Write $M$ for the full residual derivative in the states. Its diagonal blocks are $F'(Y_i)+O(\eta)$ and its off-diagonal blocks are $O(\eta/N)$. Its inverse is uniformly bounded for **both** block norms by a Neumann series about the diagonal. At fixed states a derivative in one weight has sum norm $O(\eta)$, since $|\partial_j H_0|=\eta/N$ and differentiating the interaction sum costs $O(\eta/N)$ per row. A second such derivative has the same bound. A mixed weight and state derivative is bounded in the sum norm, and the second state derivative on vectors $u,v$ has sum norm at most $C_2\|u\|_1\|v\|_1$. The latter follows by summing the local products and the bounds
$$
       C_3(\eta/N)(|u_i|+|u_j|)(|v_i|+|v_j|)
$$
for the pair terms. Consequently implicit differentiation gives $\|\partial_j Y^\sigma\|_1=O(\eta)$ and $\|\partial_j\partial_k Y^\sigma\|_1=O(\eta)$. Applying the chain rule to the sum defining $Z$ proves (2). Its direct weight derivative contributes $K_j+O(\eta)$ and the changes in all states together cost only $O(\eta)$.

## 2. Separating different counts

First take $w_i=1$. Permuting pairs leaves the current unchanged. Change one label 0 to 2. Outside that block, the sum norm of the differences between the two roots is $O(\eta)$. Indeed, keep the changed block fixed as boundary data in the other equations. The two boundary choices change the normalized residual at each other block by $O(\eta/N)$. The iteration preconditioned by the common block inverses on those other coordinates contracts in the sum norm by a factor below $1/2$, by the same diagonal and column estimates as above. Subtract its equations at the two roots to get the stated estimate. The changed pair contributes $J_2-J_0+O(\eta)$ to the difference of $Z$. Hence for sufficiently small $\eta$ the changes at successive counts all have the same sign and magnitude greater than $0.3$. The proposed weights have $\sum_i |w_i-1|\le4c/3$. By (2), choosing $c$ sufficiently small keeps all differences between unequal counts above $0.1$ in magnitude.

## 3. Separating equal counts

Take two distinct strings with equal counts and let $D$ be the set of differing positions, $j=\min D$. Replace the weights at those positions by 1. At this intermediate vector the two currents agree exactly by permutation symmetry. Among the positions of $D$ the derivative of $Z$ has only two values, one for each label, the same in both strings. This follows by permuting equal weights and using the uniqueness of each continued root in its cube. Their difference has magnitude greater than $0.3$ by (2).

Restore the proposed weights on $D$ by Taylor expansion. The difference of linear terms has magnitude at least
$$
 0.3c \left(2^{-j}+4^{-j}-\sum_{l=j+1}^N(2^{-l}+4^{-l})\right)
    \ge 0.3c\left(2^{-N}+\tfrac23\,4^{-j}\right).
$$
The two remainders together cost at most $C_4 c^2 4^{-j}$ by (2) and the geometric series. Choose $c$ small enough independently of $N$ to absorb this into the $4^{-j}$ term. Multiplying back by $4\eta/N$ proves (1).

The simultaneous distinctness of the additional unstable currents can also be retained with weights and a scale in a sufficiently small open neighborhood for each $N$. Indeed for every finite $N$ the finitely many current differences are real analytic in weights and $\eta$ in an open connected region and none is identically zero by the distinctness proof. Their common avoidance set is dense there. The strict bounds above permit such perturbations with a fixed smaller constant in (1).

## 4. A stronger spacing obstruction for this family

For any weights in $[1,2]$ and fixed sufficiently small $\eta$, changing just one stable label changes $J_H$ by at most $C_5/N$. This uses the same boundary-data estimate in Section 2, which is uniform in the weights, followed by multiplying back by $4\eta/N$. Choose the $N$ labels independently and uniformly from the two stable choices. Reveal them one by one. The successive conditional means of $J_H$ differ by at most $C_5/N$ by coupling completions identically. The differences are pairwise orthogonal in mean square by conditional centering. Thus
$$
          \operatorname{Var}J_H\le C_5^2/N .
$$
At least half the readings fall in an interval of length $4C_5/\sqrt N$ by Chebyshev's inequality. Summing consecutive gaps there gives a minimum spacing $O(2^{-N}/\sqrt N)$ over the displayed sinks. Together with (1), this leaves at most a factor of order $\sqrt N$ in the best achievable minimum spacing in this family.

## 5. Numerical stress test

The [array calculation](array_check.py) uses $\eta=10^{-5}$ and $c=0.10$. It solves all three-label products through five pairs, then every two-label stable product through ten pairs. It forms the two residue matrices from the full coherent scattering matrix, checks them at six energies, evaluates the probe balances by the digamma formula and uses its derivative by recurrence and a finite asymptotic series. It checks the number of unstable eigenvalues against the number of labels 1 at every sampled root. These are floating-point diagnostics, with no assertion of an interval bound at these finite parameter values.

The [output](array_check.txt) reports the span and minimum gap for the stable readings, the scaled gap and the slowest absolute real part of the tested linearized spectra multiplied by $N$. At ten pairs, the 1,024 simulated stable currents span about $1.43\cdot10^{-5}$, with minimum gap about $1.38\cdot10^{-10}$. The slowest decay rate is about $1.76\cdot10^{-11}$ in the unit-density model. These are demanding signal and time scales even though the two lead resonances are broad.
