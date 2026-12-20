# 5. Quantum clocks on event orders

**Finding.** An internal register can record causal depth. In a concurrent circuit the same number can correspond to different observable transformations. We can characterize exactly when this happens, and quantify how much more memory an observer needs in a worst-case family. Even the complete sequence of accessible transformations can leave ratios of elapsed durations undetermined.

## What the model assumes

Take a finite partially ordered set of events \(P\), with a specified direction of dependence and unit cost per event. Each event \(x\) applies a unitary \(U_x\) to the common finite work space. Incomparable events commute as operators. Disjoint gates satisfy this assumption. A possible completed set \(I\) is an **ideal**, meaning that it contains all predecessors of each of its events. Allow every ideal, as in an asynchronous circuit without deadlines. Define

\[
 d(x)=1+\max_{z<x}d(z),\qquad h(I)=\max_{x\in I}d(x),\qquad \max\varnothing=0.
\]

Here \(d\) counts events on a longest chain. The number \(h\) is the depth of one completed set. Neither definition minimizes over equivalent implementations. Write \(U_I\) for the product in any legal execution order and \(\Phi_I(\rho)=U_I\rho U_I^\dagger\). The product is well defined. One can bring the first event of a desired order to the front by swapping it past incomparable events, then repeat on the remainder. Every swap preserves the product.

No spacetime coordinates enter. The relation “depends on,” a decomposition into events, the quantum registers and the unit weights enter as assumptions. An execution order here is a device for evaluating a product.

## Recording depth internally

Provide a zeroed register per event with capacity \(0,\ldots,|P|\). At event \(x\), use the records of its immediate predecessors as controls and add one plus their maximum modulo \(|P|+1\) into its own register. Run the work gate independently. This is reversible because the controls are retained. Two incomparable updates may share controls but neither writes the other's controls or target. Induction on any legal order gives the same record for each ideal, with zero exactly at unexecuted events. A reversible maximum into a fresh register returns \(h(I)\).

This construction costs memory and logic. Gathering a global maximum needs access to the records. An event can learn its own rank locally without learning how far independent branches have progressed. The construction treats bookkeeping as an augmentation and makes no claim that its own gates have zero physical cost.

A passive measurement on the original work system need not suffice. If a fixed isometry leaves each possible pure work state unchanged while appending a record, then
\[
 \langle\psi_i|\psi_j\rangle =
 \langle\psi_i|\psi_j\rangle\langle r_i|r_j\rangle .
\]
Nonzero overlap forces identical records. Perfect nondisturbing depth readout for a known pure-state family is possible exactly when the spans for different depths are orthogonal. Projecting on these spans proves sufficiency for the specified alternatives. A superposition across the alternatives can lose coherence upon readout. Even two successive bit flips return a qubit to its initial state, making depths 0 and 2 indistinguishable from that qubit alone.

## Theorem 1. When does depth determine the work channel?

Suppose the initial state can be chosen freely and the entire output can be measured. Say depth suffices if \(\Phi_I=\Phi_J\) whenever \(h(I)=h(J)\). Then

\[
 \boxed{\text{Depth suffices}\iff
 U_x\text{ is a scalar phase for every }x
 \text{ with some }y\parallel x\text{ and }d(y)\ge d(x).}
\]

Here \(y\parallel x\) means incomparable. In particular, if every event acts nontrivially as a channel, sufficiency is equivalent to a chain.

**Proof.** Given such a pair, form \(I=\{z:z\le y\}\cup\{z:z<x\}\). It omits \(x\), and \(I\cup\{x\}\) is legal at the very same depth \(d(y)\). Equality of the two channels, composed with the inverse of \(\Phi_I\), implies that conjugation by \(U_x\) is the identity. Only scalar unitaries commute with every matrix.

Conversely take any nonempty ideal of height \(k\) and choose \(y\in I\) of rank \(k\). Complete the ideal in legal order to \(M_k=\{x:d(x)\le k\}\). Every missing event is incomparable with \(y\). A predecessor would already belong to the ideal and a successor would have higher rank. Hence each addition acts by a phase and \(\Phi_I=\Phi_{M_k}\). Depth zero has only the empty ideal. This proves the criterion. ∎

The quantifiers matter. A rule permitting observations only at the complete layers \(M_k\) gives a unique channel per depth by that rule. A restricted observable can also be insensitive to the differences. The theorem tests whether entire asynchronous snapshots can be predicted from depth and initial data. A local clock need not meet that stronger requirement.

## Theorem 2. Sharp memory cost of the ambiguity

At fixed depth \(k\), allow a supplementary quantum record of dimension \(m\) prepared from the ideal independently of the fresh work input. One fixed deterministic decoder, knowing \(k\), must use the record to reproduce the work channel for any input, including inputs entangled with a reference. It has no other information about the ideal. This is a test of how much information specifies a transformation, separate from storing the current work state.

For zero error the minimum \(m\) is the number of distinct channels at that depth. This is the Nielsen–Chuang programming argument. For pure program states \(p_i\), a dilation of the decoder sends \(|\psi\rangle|p_i\rangle\) to \(U_i|\psi\rangle|e_i\rangle\). Purity gives the product and linearity on superpositions makes the environment independent of the input. Taking inner products gives
\[
 \langle p_i|p_j\rangle\mathbf{1}=\langle e_i|e_j\rangle U_i^\dagger U_j.
\]
Distinct channels force orthogonal programs. For mixed programs each eigenvector of positive weight must give the same pure output on each pure input, so the supports are orthogonal too. A classical label in an orthogonal basis attains the bound.

Now take \(n\) incomparable events, each flipping a distinct qubit. At depth 1 there are \(N=2^n-1\) nonempty subsets. Write \(\widehat\Phi_I\) for the decoded channel. The optimal worst-case error obeys
\[
 \boxed{\inf_{\text{records, decoder}}\max_{I\ne\varnothing}
 \tfrac12\|\widehat\Phi_I-\Phi_I\|_\diamond
 =\max(0,1-m/N).}
\]
Half the diamond distance is the maximum output trace distance, allowing a reference system.

**Lower bound.** On the all-zero input the target outputs are orthogonal bit strings identifying the subset. Error at most \(\epsilon\) therefore gives a way to decode each record correctly with probability at least \(1-\epsilon\). For any such measurement with effects \(E_i\) and records \(\sigma_i\), uniform average success is at most
\[
 N^{-1}\sum_i\operatorname{Tr}(E_i\sigma_i)
 \le N^{-1}\sum_i\operatorname{Tr} E_i\le m/N.
\]

**Attainment.** For \(1\le m\le N\), encode subset index \(j=0,\dots,N-1\) as
\[
 |v_j\rangle=m^{-1/2}\sum_{a=0}^{m-1}e^{2\pi i a j/N}|a\rangle .
\]
Measure with effects \((m/N)|v_j\rangle\langle v_j|\). The geometric sum over \(j\) makes the effects sum to the identity. Each correct outcome has probability \(m/N\). Apply the indicated flip pattern. The resulting channel is a mixture with the target carrying weight at least \(m/N\). Convexity and the unit upper bound on half diamond distance give the claimed error. For \(m\ge N\) use orthogonal labels. ∎

**Two-qubit check.** At depth 1 the outputs on 00 can be 10, 01 or 11. Guessing uniformly attains worst-case error \(2/3\). One auxiliary qubit with three equatorial states spaced by 120 degrees reduces this to \(1/3\). Three orthogonal labels suffice for zero error. The bound concerns a single use of a record, with unrestricted preparation and decoding and no preshared correlated memory.

## What a static history encodes

A history over ideals can be written for any strictly positive normalized weights \(p_I\),
\[
 |\Psi\rangle=\sum_I\sqrt{p_I}|I\rangle U_I|\psi\rangle .
\]
For every legal single addition \(J=I\cup\{x\}\) define
\[
 B_{IJ}=\frac{\langle J|\otimes\mathbf{1}}{\sqrt{p_J}}
       -\frac{\langle I|\otimes U_x}{\sqrt{p_I}}.
\]
Each term annihilates the history, so \(\sum B_{IJ}^\dagger B_{IJ}\) has it as a zero-energy ground state. This is a finite algebraic construction with no locality or efficient preparation claim. The propagation conditions allow arbitrary input unless a boundary condition selects it.

Reading only depth and discarding the ideal register yields the normalized mixture of \(\Phi_I(|\psi\rangle\langle\psi|)\) weighted by \(p_I\) at that depth. Independence of these weights for every input is equivalent to Theorem 1, by taking weights arbitrarily concentrated on each ideal. Changing the weights generally changes the constraint operator. A static representation can encode a prescribed ordering and its correlations. The construction supplies neither a reason for that ordering nor an observer's sequence of interventions or a rate for its realization.

## Why intervention records can leave duration ambiguous

Suppose accessible slots are ordered, with arbitrary adaptive quantum instruments, retained ancillas and final measurements. Between slots only a specified unitary channel is accessible. For any positive candidate intervals \(\tau_j\), choose dimensionless Hermitian logarithms \(K_j\) with \(U_j=e^{-i K_j}\) and let \(H_j=\hbar K_j/\tau_j\). Every slot channel is unchanged. Induction on the sequence of outcomes gives identical unnormalized conditional states and therefore identical joint probabilities for every strategy. This comparison uses external Hamiltonian models solely to test identifiability.

Even fixing the generator can leave aliases. With \(H=\hbar\omega X/2\), durations \(\pi/\omega\) and \(3\pi/\omega\) both induce the bit-flip channel. In units of \(\pi/\omega\), two gaps of lengths \((1,1)\) and \((1,3)\) have unequal ratios yet identical slot statistics. The accessible ancillas here have no independent drift carrying timing information. A calibrated reference, finer intervention access or an injective duration range for a known generator changes this inference. The argument excludes a universal identification of duration from the stipulated records. It leaves room for physical models that explain why clocks agree within a specified regime.

## Reproduction and prior work

Run `python3 quantumclocks.py` with Python 3.10 or later. It checks the criterion on 12,130 combinations of naturally labelled orders through five events and identity or shared-qubit flip gates, including cancellation. It verifies all 120 Fourier measurements with \(1\le m\le N\le15\). These are finite checks of the formulas. The proofs carry the general claims.

- [Lamport, 1978](https://lamport.org/pubs/time-clocks.pdf) develops logical clocks for partially ordered distributed events.
- [Page and Wootters, 1983](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.27.2885) describe relational dynamics through internal clock readings in a stationary setting.
- [Breuckmann and Terhal](https://arxiv.org/abs/1311.6101) construct circuit Hamiltonians with local clocks. [Bausch and Crosson](https://arxiv.org/abs/1609.08571) analyze weighted histories, including prescribed distributions for linear clocks.
- [Koashi and Imoto](https://arxiv.org/abs/quant-ph/0101144) treat information accessible without disturbance. [Nielsen and Chuang](https://arxiv.org/abs/quant-ph/9703032) prove the exact programming obstruction used above.
- [Pollock et al.](https://arxiv.org/abs/1512.00589) develop the operational description of multiple interventions, including processes with memory.

The criterion and error calculation are derived here for the declared model. We make no claim of priority.
