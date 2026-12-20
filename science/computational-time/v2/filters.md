# Quantum filters, simultaneous signals and a traveling pulse counter

**Scope.** Work on a complex Hilbert space of finite dimension $d\ge2$. An effect is a Hermitian matrix $0\le E\le I$. The order is operational. $E\le F$ means the outcome probability of $E$ is at most that of $F$ for every input state. An ordered pair of effects gives a positive increment $F-E$, itself an effect. This supplement assumes a device implementing that increment is available. Access to two unrelated measurement boxes for $E$ and $F$ does not by itself supply such a device.

There are two different composition rules. Filtering a retained quantum signal in succession multiplies its amplitude maps. Grouping adjacent increments on an ordered path adds their effects. The protocols below use the first rule to calibrate a scalar and the second to test its behavior along paths. Neither rule presupposes distance, a metric, a duration in seconds or a spacetime embedding.

## 1. The unique multiplicative calibration

Consider every single-Kraus filter given by a complex contraction $K$. Its pass effect is $K^\dagger K$. A scalar rating $q(K)\in[0,1]$ must reproduce a known state-independent attenuator and be multiplicative under serial filtering,

$$
q(\sqrt c I)=c \quad (0\le c\le1), \qquad q(LK)=q(L)q(K).
$$

**Proposition.** These two requirements uniquely force

$$
q(K)=(\det K^\dagger K)^{1/d}.
$$

**Proof.** For each unitary $U$, $q(U^\dagger)q(U)=1$. The range of the rating forces both factors to equal one. A singular value decomposition therefore reduces the problem to $D=\operatorname{diag}(s_1,\ldots,s_d)$ with $0\le s_i\le1$. The $d$ cyclic permutations of its diagonal all have the same rating. Their product is $(\prod_i s_i)I$. Applying the two assumptions shows that $q(K)^d=\prod_i s_i^2$. This also covers singular filters, and the proposed rating satisfies both requirements by determinant multiplicativity. No continuity or differentiability assumption is needed.

In fact it suffices to demand reversible basis invariance for effects, scalar calibration and multiplicativity on commuting effects. The same diagonal argument applies. Denote the resulting function of an effect by $T(E)=(\det E)^{1/d}$. Ordinary pass probabilities depend on the input state and generally fail the multiplicativity requirement. This is a specialized scalar rating. Its implementation is a separate question.

## 2. Measuring the rating without diagonalization

Prepare $d$ probes in the normalized fully antisymmetric state

$$
|\Omega_d\rangle=\frac{1}{\sqrt{d!}}\sum_{\pi\in S_d}
  \operatorname{sgn}(\pi)|\pi(1),\ldots,\pi(d)\rangle.
$$

Apply independent uses of the same binary measurement to the probes and record whether every one passes. Because $K^{\otimes d}|\Omega_d\rangle=(\det K)|\Omega_d\rangle$, taking $K=\sqrt E$ gives

$$
p(E)=\langle\Omega_d|E^{\otimes d}|\Omega_d\rangle=\det E.
$$

This identity follows immediately by antisymmetrizing the column expansion of $K$. Any instrument with the specified pass effect gives the same all-pass probability on these probes. The method can use destructive measurements. The scalar reference $cI$ yields $c^d$. The unique matching reference is $c=T(E)$. This is a calibration by coincidences without having to discover the eigenbasis. Matching exact probabilities presumes ensemble information. Section 5 gives a finite, random-length implementation of a single pulse.

## 3. A sharp test of blindness with exactly two simultaneous uses

Here the resource restriction is precise. Feed any fixed two-probe density matrix $\rho$ to two independent uses of the same unknown effect. Count a positive signal exactly when **both** probes pass. Define

$$
p_\rho(E)=\operatorname{Tr}[\rho(E\otimes E)],\qquad
\delta_\rho = \sup_{\|v\|=1}p_\rho(I-|v\rangle\langle v|).
$$

This is the worst false signal on a device that completely rejects at least one pure input. Indeed any singular effect vanishes on some $v$ and is then bounded above by $I-|v\rangle\langle v|$. Tensor squares preserve order on positive matrices, by expanding the difference in two positive terms. A full-strength device always gives $p_\rho(I)=1$.

**Theorem.** For the stated two-probe architecture,

$$
\min_\rho\delta_\rho=1-\frac2d.
$$

In particular $\delta_\rho<1/3$ forces $d=2$. At $d=2$ exact silence forces the singlet, and the following uniform error identities hold even for an imperfect preparation,

$$
\sup_{0\le E\le I}|p_\rho(E)-\det E|=\delta_\rho,\qquad
\sup_{0\le E\le I}|\sqrt{p_\rho(E)}-T(E)|=\sqrt{\delta_\rho}.
$$

**Proof of the dimension bound.** Measure both probes in any common orthonormal basis. On each run, at least $d-2$ of its labels are absent. The probability that label $j$ is absent equals $p_\rho(I-|j\rangle\langle j|)$. Add these probabilities and bound the largest by the average from below. Equality in the minimax problem is attained by the normalized projector onto the antisymmetric subspace. That state is invariant under common basis changes and never exhibits repeated labels. Every label has the same absence probability. This proves sharpness including the boundary $d=3$, where the optimum is exactly $1/3$.

**Proof of the uniform identities.** For $d=2$, write $E=bI+(a-b)P$ for a rank-one projection $P$ and $0\le b\le a\le1$. Write $R=I-P$. Expanding both tensor factors gives exactly

$$
p_\rho(E)-ab=(a-b)[a\,p_\rho(P)-b\,p_\rho(R)].
$$

Both probabilities in brackets are between zero and $\delta_\rho$. Thus the absolute error is at most $\delta_\rho$. Since $|\sqrt x-\sqrt y|\le\sqrt{|x-y|}$, the second absolute error is at most $\sqrt{\delta_\rho}$. A maximizing rank-one projection gives equality in both bounds.

**State check with six qubit settings.** Write $P_{j,\pm}=(I\pm\sigma_j)/2$ for the two eigenprojections of each of the three Pauli matrices. Their tensor squares sum to $2\Pi_{\rm sym}$ because $\operatorname{Swap}=(I\otimes I+\sum_j\sigma_j\otimes\sigma_j)/2$. Thus if $\bar p$ is the average of the six coincidence probabilities,

$$
F=\langle\Omega_2|\rho|\Omega_2\rangle=1-3\bar p,\qquad
\bar p\le\delta_\rho\le 3\bar p.
$$

The upper bound holds because every $P\otimes P$ for rank-one $P$ is supported in the symmetric subspace. This proves singlet uniqueness and $F\ge1-3\delta_\rho$. The state $(1-w)|\Omega_2\rangle\langle\Omega_2|+w\Pi_{\rm sym}/3$ saturates the latter bound. The six settings certify state quality **conditional on a trusted qubit model**. They cannot by themselves exclude hidden levels. The dimension test requires control over blindness across the full candidate input space. With $n$ independent repetitions per setting, the six-setting mean differs from its expectation by at most $\sqrt{\log(2/\eta)/(12n)}$ with probability at least $1-\eta$ by Hoeffding's inequality.

**Changing the number of ports.** For $m$ probes with the all-pass rule the same absence argument gives $\delta_\rho\ge\max(0,1-m/d)$. For $m\le d$ the normalized projector onto $\bigwedge^m\mathbb C^d$ attains equality. For $m>d$, put the first $d$ probes in $|\Omega_d\rangle$ and add arbitrary independent probes. When $m=d$ and leakage is zero, every possible basis measurement must give each label exactly once. In each pair of slots the support is therefore orthogonal to $v\otimes v$ for every $v$, with arbitrary other slots. These squares span the symmetric subspace by polarization. The support is antisymmetric under every transposition, forcing the unique top exterior state. Limiting the comparison to two ports is consequential. The minimax calculation alone supplies no physical principle fixing that budget.

## 4. Relating the four-event gap to directly measured outcomes

For a qubit, let the three successive positive increments be $X,Y,Z$, with $X+Y+Z\le I$. The singlet on two copies gives $T(E)^2=\det E$. Bilinearity and swap invariance give

$$
\begin{aligned}
&T(X+Y+Z)^2+T(Y)^2-T(X+Y)^2-T(Y+Z)^2\\
&\qquad=2\langle\Omega_2|X\otimes Z|\Omega_2\rangle\\
&\qquad=\operatorname{Tr}X\operatorname{Tr}Z-\operatorname{Tr}(XZ)\ \ge 0.
\end{aligned}
$$

The middle expression is twice a coincidence probability with different devices in the two ports. For $X=x_0 I+\mathbf x\cdot\boldsymbol\sigma$ and $Z=z_0 I+\mathbf z\cdot\boldsymbol\sigma$, the probability itself is $x_0z_0-\mathbf x\cdot\mathbf z$. This is the Minkowski inner product in Pauli coordinates. One must still relate these coordinates to a physical spacetime.

There is an important control. For **any** two-probe state and any dimension, replacing every $T(E)^2$ by $p_\rho(E)$ makes the same gap equal $\operatorname{Tr}[\rho(X\otimes Z+Z\otimes X)]\ge0$. Thus passing the four-event inequality alone cannot certify the singlet, qubit dimension or relativistic time. The separate sensitivity to blind directions does essential work.

## 5. How to emit literal pulses, and their cost

Let each fresh $d$-probe experiment return an independent bit of unknown bias $p=\det E$. Allow auxiliary randomness. Use the power-law Bernoulli factory of Mendo [3] with $\alpha=1/d$.

1. Start with batch number $j=1$.
2. On all-pass, emit one pulse and stop.
3. Otherwise stop without a pulse with probability $\alpha/j$. If continuing, increment $j$ and repeat step 2.

The probability of stopping without a pulse at batch $j$ is $(1-p)^j(\alpha/j)\prod_{i<j}(1-\alpha/i)$. The binomial series sums these terms to $1-p^\alpha$. The procedure terminates almost surely even when $p=0$ since $\prod_{i\le j}(1-\alpha/i)\to0$. Its expected number of batches for $p>0$ equals $p^{\alpha-1}$, because there is at most one success and each queried batch succeeds conditionally with probability $p$. At $p=0$ the expected count is infinite by the same survival formula and monotone convergence as $p\downarrow0$.

**Restricted optimality.** A procedure using only independent all-pass bits and independent auxiliary randomness, exact for every $p$, cannot emit a pulse on an all-zero finite prefix with positive probability. That would violate the zero-bias target. The expected number of successful queries must therefore be at least $p^\alpha$. Summing the success probabilities conditional on making each query gives $p\,\mathbb E N\ge p^\alpha$. The displayed algorithm attains this bound. This comparison excludes richer information from the devices, joint processing of different increments and approximate simulation.

**Path limit.** Let $X(s)$ be a continuously differentiable increasing effect path on $[0,1]$. Its parameter indexes an ordered path and need not measure time. Run one independent factory for each increment $E_i=X(s_i)-X(s_{i-1})$ along a partition. The expected count is $\sum_i T(E_i)$. Continuity and degree-one homogeneity of $T$ give, as the mesh tends to zero,

$$
\sum_i T(E_i)\longrightarrow \Lambda=\int_0^1 T(X'(s))\,ds.
$$

Indeed $E_i/(s_i-s_{i-1})$ differs uniformly from the derivative at the left endpoint by at most the modulus of continuity of $X'$ at the mesh. This integral is invariant under smooth increasing changes of parameter. Also $\max_i T(E_i)\to0$, so $\sum_i T(E_i)^2\to0$. The probability generating function $\prod_i[1+(z-1)T(E_i)]$ converges to $\exp((z-1)\Lambda)$ for $0\le z\le1$. Thus the limiting count has the Poisson distribution of mean $\Lambda$. One trajectory remains noisy. Averaging $R$ independent replicas divides the limiting variance of the mean by $R$.

**Refinement cost.** For $m$ increments, each with strictly positive rating $q_i=T(E_i)$, the expected batch budget obeys

$$
\sum_i q_i^{1-d}\ge \frac{m^d}{(\sum_i q_i)^{d-1}}
$$

by Jensen's inequality. For a straight path with $m$ equal steps $E/m$, the total is exactly $m^d/T(E)^{d-1}$ batches, each requiring $d$ probes. With $d=2$ the reading has limiting mean $\sqrt{\det E}$ while the expected work grows as $m^2/\sqrt{\det E}$. A singular increment has zero ideal signal and infinite mean cost for the stated algorithm. This is a readout construction using repeated access to local devices. It leaves unresolved the dynamics that generate the path, the availability of those devices, and the relationship between the computation spent on the readout and physical elapsed time.

## 6. Retaining a quantum reference changes the refinement cost

The preceding $m^d$ budget concerns a restricted interface. A different protocol can use the same destructive binary measurement as a local oracle and retain the other half of an entangled pair. It needs no description of the eigenbasis or spectral data of $E$.

**Theorem.** Suppose $0\le E\le I$, $\operatorname{Tr}E\le 1/2$, independent oracle uses, external fair randomness, and unrestricted processing on retained systems. Require a single binary output with probability $T(E)$ of a pulse, exactly for all effects in the promise set. Only the number $N$ of measurement queries is charged. For every positive definite $E$ the following bounds hold on the optimal expected cost, with a single algorithm satisfying the upper bound,

$$
T(E)\operatorname{Tr}(E^{-1})
\ \le\ \inf_{\mathcal A}\mathbb E_E N_{\mathcal A}\
\le\ 19d+d^2\left(\frac{\operatorname{Tr}E}{T(E)}\right)^{d-1}.
$$

For a qubit these lower and upper expressions become $r$ and $38+4r$, respectively, where $r=\operatorname{Tr}E/T(E)\ge2$. This determines the cost to within an absolute factor uniformly in the scale and eccentricity of the effect. Replacing $E$ by a positive scalar multiple within the promise does not change these bounds.

**Construction.** Put $s=\operatorname{Tr}E$ and $\lambda=s/d$. The maximally mixed input to the measurement gives a $\lambda$-coin. Use Huber's linear Bernoulli factory [5] with multiplier $d$ and margin $1/2$ to obtain a coin of bias $s$, costing at most $19d$ expected queries. If it fails, stop with zero output. If it succeeds, apply the next steps using fresh systems.

1. Prepare $d^{-1/2}\sum_j |j\rangle|j\rangle$. Send the first half through the destructive device. Upon success, the unnormalized retained state is $E^{\mathsf T}/d$ by expansion in the preparation basis. The normalized state is $R=E^{\mathsf T}/s$. Discard failed attempts and repeat until $d$ such retained states have been gathered. A batch costs $d/\lambda$ queries in expectation.
2. Project those $d$ states onto the top exterior state. The probability of a positive result is $p'=\det R$, by Section 2 with the state and measurement interchanged. Feed independent batch results to the power factory in Section 5.

The overall pulse probability is $s(p')^{1/d}=T(E)$. The case $s=0$ never enters the second stage. For $s>0$ with singular $E$ the second stage returns zero almost surely with infinite expected cost. For positive definite $E$, the expected second-stage query cost, including the activation probability, is

$$
s\frac{d}{\lambda}(p')^{1/d-1}
=d^2(s/T(E))^{d-1}.
$$

Each batch has the same expected cost conditional on the previous batches. Summing conditional expectations justifies this product without any assumption about a cost being independent of its own batch's result.

**Lower bound for arbitrary adaptive protocols in this oracle model.** Choose an eigenbasis of the effect with eigenvalues $\lambda_j>0$. Resolve every measurement privately by first measuring the sent system in this basis, drawing a hidden index $j$, and then returning one public bit of bias $\lambda_j$ with fresh independent randomness. Forgetting the index gives exactly the original instrument on the public bit and every retained system. For example the unnormalized retained state on success for joint input $\sigma$ is $\sum_j\lambda_j\langle j|\sigma|j\rangle$. The equality holds for entangled inputs and with conditioning on previous observations.

For any fixed $j$, a pulse on a finite run without a successful draw at hidden index $j$ would be a possible pulse for the singular effect obtained by setting $\lambda_j=0$. More precisely, couple the two runs by using identical randomness until they differ. Whenever the original run gets a failure at that index, the modified run also gets a failure. All hidden draws and operations can therefore agree all the way to any such pulse. Its probability must be zero by the requirement for the singular effect, which still satisfies the trace promise. Consequently a pulse requires at least one hidden success for **every** index, almost surely.

Let $N_j$ count all draws at that index and $S_j$ the successful ones. Conditioning on each draw, $\mathbb E S_j=\lambda_j\mathbb E N_j$. Since $S_j$ is at least the pulse indicator, summing gives $\mathbb E N\ge \sum_j T(E)/\lambda_j$. This argument allows arbitrary adaptive operations and quantum memory outside the oracle. It requires a purely classical output from each destructive measurement. It does not apply to coherent access to a unitary realization or to returning the measured system.

**Consequence.** For a fixed positive definite displacement $D$ divided into $m$ equal increments, $\operatorname{Tr}(D/m)\le1/2$ for sufficiently large $m$. A universal local pulse generator run separately on each increment now has optimal expected total query cost $\Theta_D(m)$. The pulse law and Poisson limit are unchanged. The all-pass-only implementation needs $\Theta_D(m^d)$ individual queries. The latter receives a single compressed classical statistic per batch. The saving depends on retaining quantum states and using single outcomes. It is not a separation between all classical and quantum algorithms.

The trace promise is a known upper bound, not a known trace. It holds eventually on any sufficiently fine subdivision of a smooth increasing finite-dimensional effect path. Exact simulation and the requirement to handle singular effects are essential to the lower bound. These bounds concern query counts. They do not bound laboratory duration, peak waiting time or the complexity of quantum memory operations.

## Prior work

1. [Zhang, Wang and Ying, *Discrimination between pure states and mixed states*, §III, Eq. 17](https://arxiv.org/pdf/quant-ph/0611122). Multiple-copy measurements and Young subspaces certify lower bounds on state rank. The top exterior power is the case relevant to full rank at the minimal copy count.
2. [Ziman, Heinosaari and Sedlák, *Unambiguous comparison of quantum measurements*, §V, Eqs. 5.7–5.9](https://arxiv.org/pdf/0905.4445). Antisymmetric inputs enable unambiguous comparisons of sharp measurements. Their Haar averages give the symmetric-subspace identity used here in discrete qubit form.
3. [Mendo, *An asymptotically optimal Bernoulli factory for certain functions that can be expressed as power series*, Algorithm 1, Theorem 2, Eqs. 8–9](https://arxiv.org/pdf/1612.08923). The pulse algorithm and mean cost for powers are established results.
4. [Gour, *Family of Concurrence Monotones and its Applications*](https://arxiv.org/abs/quant-ph/0410148). The geometric mean of Schmidt probabilities also appears in the G-concurrence of pure bipartite states. The filter normalization has related algebra.
5. [Huber, *Nearly optimal Bernoulli factories for linear functions*, Theorem 1](https://arxiv.org/pdf/1308.1562). The linear amplification step costs at most $9.5 C/\epsilon$ expected input flips for multiplier $C$ with $Cp\le1-\epsilon$.

The derivations combine these ingredients for a specific readout problem. No claim of publication priority is made.
