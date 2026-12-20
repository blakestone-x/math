# Why interval membership can be shared but full click counts cannot

**Scope.** Take the four-input qubit construction in [records.md](records.md). The four probes undergo identical local route measurements with known effects $D_1,\ldots,D_m$. A tap means a possible first-loss outcome. Write $N_j$ for the number of the four probes lost at tap $j$. For a checkpoint $A_i=\sum_{j\le i}D_j$, the cumulative count on that route is $\sum_{j\le i}N_j$.

**Question.** Can one assign a random integer $N(A)$ to each checkpoint, so that reading the differences along any selected chain gives the full unlabelled count distribution? This would require one common probability space, with the same value at a shared checkpoint independent of the rest of the route. We allow arbitrary dependence and hidden variables. The answer is negative for four explicit routes, even though their compressed interval hits admit precisely such a common description by one uniform random point. The proof uses the [CHSH inequality](https://doi.org/10.1103/PhysRevLett.23.880). It concerns simultaneous assignments, without an assumption of spacelike separation.

## 1. There is no freedom in the count distribution

For a fixed input $\rho$ satisfying the finite-record theorem, its probability generating function is
$$
\mathbb E\prod_{j=1}^m z_j^{N_j}
=\operatorname{tr}\left[\rho\left(\sum_j z_j D_j\right)^{\otimes4}\right]
=\det\left(\sum_j z_j D_j\right)^2.
$$
The first equality expands the four independent local measurements on the joint input. The second holds on $0<z_j<1$ by the invariant-sector identity, hence everywhere as a polynomial. This specifies all unlabelled probabilities. It suffices to calculate them on two independent singlets. The conclusion covers every qualifying four-input state in this measurement architecture.

**Commuting control.** If all checkpoints are diagonal in one common basis, write $A=\operatorname{diag}(u,v)$. Draw four independent uniform numbers on $[0,1]$. Let $N(A)$ count how many of the first two are below $u$ plus how many of the last two are below $v$. Its increments have the displayed generating function on every such route. The problem appears when different measurement directions are available.

## 2. Four strictly admissible circuits

Choose real numbers $a,h,b$ with $0<a<a+h<b<b+h<1$. Choose two binary settings $x,y\in\{0,1\}$. On a common great circle take unit Bloch vectors $n_x,m_y$ of angles $\alpha_x,\beta_y$. Put
$$
P_x=(I+\nu n_x\cdot\sigma)/2,\quad Q_y=(I+\nu m_y\cdot\sigma)/2,\qquad 0<\nu<1.
$$
Here $\sigma$ are the Pauli matrices. The seven tap effects are
$$
aI,\ hP_x,\ h(I-P_x),\ (b-a-h)I,\ hQ_y,\ h(I-Q_y),\ (1-b-h)I .
$$
Each is positive definite and they sum to the identity. The scalar checkpoints $aI,(a+h)I,bI,(b+h)I$ are common to all routes. The two additional checkpoints $aI+hP_x$ and $bI+hQ_y$ each depend on only their own setting. The circuit in [records.md](records.md) implements each chain.

Let $H$ be the event that exactly two clicks fall in taps 2 and 3 combined and exactly two in taps 5 and 6 combined. This uses only the four shared scalar checkpoints. Conditional on it, define binary signs $A_x=(-1)^{N_2}$ and $B_y=(-1)^{N_5}$. If common cumulative counts exist, the four signs are defined on the same event for all four settings. Pointwise
$$
A_0(B_0+B_1)+A_1(B_0-B_1)\in\{-2,2\}.
$$
Hence the conditional correlators $C_{xy}$ must satisfy $S=C_{00}+C_{01}+C_{10}-C_{11}\le2$. Conditioning is valid for this hypothesis precisely because $H$ is the same event in the proposed common model. Coincidence of its marginal probability alone would be insufficient.

## 3. Quantum prediction

The two coarse blocks each have effect $hI$. Every allocation of two labelled probes to each block has probability $h^4$. Thus $\Pr(H)=6h^4$. Conditional on a particular allocation the normalized statistics use the submeasurements $P_x,I-P_x$ and $Q_y,I-Q_y$. On each singlet the expectation of the product of the local signs for directions $n,m$ is $-\nu^2 n\cdot m$. This follows by direct evaluation on $(|01\rangle-|10\rangle)/\sqrt2$.

In two of six allocations each singlet stays in its own block, so the four-sign expectation is $\nu^4$. In four of six both split and it is $\nu^4(n_x\cdot m_y)^2$. Multiplication of all four signs gives exactly the product of the two block parities. Therefore
$$
C_{xy}=\nu^4\left[\tfrac13+\tfrac23\cos^2(\alpha_x-\beta_y)\right]
=\nu^4\left[\tfrac23+\tfrac13\cos(2\alpha_x-2\beta_y)\right].
$$
Take $\alpha=(0,\pi/4)$ and $\beta=(\pi/8,-\pi/8)$. Then
$$
S=\nu^4(4+2\sqrt2)/3 .
$$
At $\nu=0.99$ this is about $2.18645$, a contradiction. The effect matrices are strictly inside the allowed range. No null-interval limit is required.

## 4. An unconditional robustness bound

Write $s_{11}=-1$ and the other three $s_{xy}=1$. Give each unconditional observation the score
$$
f_{xy}=\mathbf1_H(s_{xy} A_x B_y-1/2).
$$
For any common count model the sum of four expectations is nonpositive pointwise before averaging over the common assignments. The ideal sum is $6h^4(S-2)$. Each score takes values in $[-1.5,0.5]$. With total variation defined as the supremum of absolute probability differences, changes in its expectation are bounded by twice total variation. Thus at least one unconditional count distribution must differ from the model by at least
$$
6h^4(S-2)/8.
$$
For $a=0.005$, $h=0.49$, $b=0.505$, $\nu=0.99$, this floor is about $0.00806$. It is a lower bound, with no claim of optimality. It applies to distributions, not individual trials or a finite-sample significance level.

## 5. What this excludes

For any route an interval hit keeps only whether **all** clicks fell inside. A shared uniform effect supplies all such hits for all routes, because their joint law on each route is fixed by intersections. Even the unlabelled full counts require more information. The proposed common cumulative count would determine all hits, and the converse fails. The contradiction does not exclude contextual models, sampling with a separate random variable for each full route, static descriptions of quantum theory, or simulation of quantum measurements. It neither proves temporal passage nor rules out computational interpretations of physics.

Direct enumeration of the $7^4$ labelled outcomes in each of four settings is in records_check.py. This is a constructed mathematical witness, not a laboratory observation.
