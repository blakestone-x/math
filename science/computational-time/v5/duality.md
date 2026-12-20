# Arbitrary quantum call budgets as a finite classical optimization

**Candidate theorem.** For Weyl errors with an arbitrary joint distribution on a finite acyclic network, the optimal error at every batch budget is a distance to a classical polytope. There is a single diagnostic experiment that witnesses the optimum. An ordinary adaptive schedule with quantum memory attains the same optimum as the coherent order model of quantum.md. This is a statement about preserving all final lab records in the presence of arbitrary local interventions.

## 1. A game on a graph

Take any finite directed acyclic multigraph, with a separate wire of dimension $d_e$ and error label in $G_e=\mathbb Z_{d_e}^2$ for each edge $e$. The ideal network draws a vector $z$ from a law $P$ independent of its labs, and applies the unitary $W_{z_e}$ of oneround.md to each wire. Different wires may have correlated errors. The law is a classical mixture, with no coherent superposition of errors or accessible record of the draw. Give the simulator the known law, one call to each unknown lab, unrestricted external memory and computation, and at most $r\ge1$ batches as in quantum.md. Every lab may retain private systems and share an arbitrary initial state with the others. The target is their joint final private state. The simulator has no access to these systems.

Play this classical game. Initially no vertex is called. With called set $S$, the assigned labels are exactly those of the edges internal to $S$.

1. Select a nonempty batch $A$ from the remaining vertices. Assign arbitrary labels on all edges from $S$ to $A$.
2. Draw fresh independent uniform labels on every edge from $A$ to $S\cup A$. Record all these labels.
3. Update $S$ to $S\cup A$. Finish within $r$ batches. Choices can depend on the earlier history and private randomness.

Write $\mathcal Q_r$ for the set of terminal laws of the game. With empty padding rounds allowed the same laws result. Randomization makes this the convex hull of finitely many deterministic policies with the uniform draws left to chance.

**Theorem.** With trace distance normalized to $[0,1]$, the minimum worst-case error satisfies
$$
 E_r(P)=\min_{Q\in\mathcal Q_r}\tfrac12\sum_z|P(z)-Q(z)| .          \tag{1}
$$
In particular exact simulation is equivalent to membership. For a given $Q$ the upper construction uses a classical adaptive schedule with entangled pairs. The lower bound includes coherent control with interference between histories as defined in Section 2 of quantum.md. No assertion is made for arbitrary process matrices or repeated invocations.

## 2. A single lower-bound experiment

For every edge pre-share a maximally entangled pair between its two labs. The sender chooses an independent uniform classical symbol $x_e\in G_e$, records it privately and sends its half encoded with $W_{x_e}$. The receiver performs a full Bell measurement with its own half and records $y_e$, in the basis $(W_y\otimes I)|\Phi\rangle$. Each lab first measures all incoming edges, before using any of its own outgoing symbols. In the ideal network the vector $y-x$ has law $P$, since Weyl multiplication adds indices up to a phase.

For any simulator the batch lemma of quantum.md gives the same classical records by guessing each batch's incoming symbols $y$ before revealing its outgoing symbols $x$. For any selected batch $A$, all the differences on $S\to A$ are therefore determined before seeing $x_A$. On edges $A\to S\cup A$ the receiver guesses are already fixed and the corresponding outgoing symbols are newly revealed independent uniforms. Subtracting them gives precisely the random step in the game. Unused fresh symbols for later receivers can be sampled as private randomness, and any partial guesses can be remembered. Conditioning on the public game history only randomizes the choice of action. Thus $y-x$ in the simulated experiment has a law in $\mathcal Q_r$. Reading this vector from the final private records lower-bounds trace distance by the right side of (1). This step uses the batch lemma even when the original schedule was not measured.

## 3. Attainment by delayed Bell measurements

Implement any policy of the game as follows. Keep each wire whose sender has already returned and whose receiver is still pending. On a step, select $A$ and the labels on $S\to A$ before its calls, apply the designated unitaries to the retained wires and send them to their receivers. Whenever a new receiver has a sender outside $S$, supply half of an independent maximally entangled pair and keep the other half. Call all members of $A$ in parallel.

For each edge $A\to S\cup A$ now Bell-measure its just-returned sender system with the retained half for that edge. This includes the case when both labs were called in this very batch. Use the convention of Section 3 of oneround.md so the result inserts $W_z$ on that edge in the circuit contraction. Record the outcomes as the uniform labels for the policy. All other returned wires remain available for later steps.

To justify both the probabilities and the records, fix all private random coins of the policy. Follow a single complete branch of the instrument without renormalizing. Purify the labs, initial state and unused environments. Contracting the Bell bras gives the ordinary directed network with the assigned unitaries on **all** edges, multiplied by $\prod_{e\in C}d_e^{-1}$, where $C$ is the set of edges receiving random labels in the game. The equality is a tensor identity on all free record systems. Contractions can be taken in any order. Acyclicity ensures the ordinary network for fixed labels is a normalized isometric experiment. The branch probability is therefore $\prod_{e\in C}d_e^{-2}$, exactly the classical leaf probability, independently of the labs. This also proves the uniform draws for adaptive trees by summing the probabilities over descendants. No conditioning on a desired outcome or postselection is used.

Mix the coins. For each lab strategy the resulting private state is the mixture of its fixed-label ideal states under $Q$. Its trace distance from the target is bounded by total variation from $P$. This proves (1). Earlier calls with still-unmeasured partners pose no difficulty because the proof uses complete branch contractions.

## 4. How to compute and disprove candidate schedules

With a terminal score $0\le f(z)\le1$ let $V_r(f)$ be the maximum expected score in the game. Finite linear programming duality gives
$$
 E_r(P)=\max_{0\le f\le1}\left(\mathbb E_P f-V_r(f)\right).
$$
Compute $V_r$ backwards. At a state with remaining budget and $(S,z_{E[S]})$ maximize over admissible batches and labels on the forward edges from the called set. For each such action take the uniform average of the next values over all labels on edges emitted into the new called set by the batch. Terminal values equal $f$. Equivalently use nonnegative probability flows, with one variable per reachable state and action, fixed uniform transition probabilities and absolute deviations at leaves. Both descriptions can grow exponentially. The result removes the optimization over unknown quantum lab strategies for this model. It makes no efficiency guarantee.

When $P$ is invariant under independent permutations of the nonidentity labels on each wire, the game reduces exactly to binary labels. Map a nonidentity to one and identity to zero. On a random edge the identity probability is $1/d_e^2$. Conversely lift a binary policy by drawing uniform nonidentity labels for its chosen ones and ignoring the fine labels of prior chance draws. The resulting law is uniform conditional on each binary string, as is $P$, so the distance is unchanged. This includes independent depolarizing channels.

**Two controls.** For one batch all labels must be independent uniform. At or beyond the length in vertices of the longest path, every label can be freely assigned by first sampling $P$. Both statements agree with direct physical implementations. For a path at one batch below full height see oneround.md and syndrome.md. The code duality_check.py uses the binary flow formulation and compares finite instances against analytic formulas and independent certificates.

## 5. Scope and sources

The necessity argument uses superdense coding [1] and the causal-correlation principle for controlled quantum orders [2] in the batched form proved in quantum.md. The construction uses the teleportation identity [3]. The question for review is the exact conversion to this finite game with a fixed batch budget, global error, and correlated labels. A quantum memory is still used to implement the policy. The theorem supplies no simulation of arbitrary quantum lab contents by classical computation.

[1] C. Bennett and S. Wiesner, [Communication via one- and two-particle operators on Einstein-Podolsky-Rosen states](https://doi.org/10.1103/PhysRevLett.69.2881).

[2] J. Wechs et al., [Quantum circuits with classical versus quantum control of causal order](https://arxiv.org/abs/2101.08796).

[3] C. Bennett et al., [Teleporting an unknown quantum state via dual classical and Einstein-Podolsky-Rosen channels](https://doi.org/10.1103/PhysRevLett.70.1895).
