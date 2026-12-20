# Why one reversible interaction selects three coordinates

## A theorem about information carriers

Fix a finite number $n\ge 2$ of identical wires. The following assumptions concern the ability to prepare, read and transform records. They contain no duration variable.

1. Each normalized wire state is $(1,x)$ with $x$ in the closed unit ball of $\mathbb R^d$, $d\ge 2$. For every unit $a$, the binary test $(1\pm a\cdot x)/2$ is available. Every such state can be prepared.
2. The joint state space is compact and convex. It contains the independent preparations. Local tests can be performed jointly, with nonnegative, normalized, nonsignaling probabilities. These joint probabilities determine a state uniquely. This last assumption is called local tomography. Thus the state space spans $V=(\mathbb R\oplus\mathbb R^d)^{\otimes n}$, with normalization given by its all-scalar component. Products of tests act by tensor products of their linear functionals.
3. Reversible gates act affinely and bijectively on this state space and can be composed and inverted. Independent single-wire rotations from $\mathrm{SO}(d)$ are available, or can be approximated arbitrarily well. A reversible gate may belong to a disconnected component of the gate group.

**Claim.** If $d\ne3$, every reversible gate acts by permuting wires and applying an orthogonal map on each wire. The conclusion allows a reflection in such a description without asserting that an isolated reflection or a wire swap must be physically available. In particular, a single reversible gate producing correlations from a product input forces $d=3$. The converse existence assertion holds by the example of complex qubits with an entangling unitary.

**Input from previous work.** Krumm and Müller [1, Theorem 1] proved that under these assumptions a *closed connected* group containing all the local rotations is exactly the local rotation group when $d\ne3$. Their discussion in §II.B sets disconnected components aside. The argument below removes the global connectedness restriction under the stated local symmetry assumption. This is a consequence of the cited classification. We make no claim of priority.

## Proof

Work on the linear span $V$. The affine action extends linearly using the scalar normalization coordinate. Close the gate group in $\mathrm{GL}(V)$ and call the result $G$. Limits and their inverses preserve the compact state space. Indeed, images of a basis of normalized product states are bounded, and likewise for the inverses. The connected local group
$$
K=\bigotimes_{i=1}^n\{\operatorname{diag}(1,R_i):R_i\in\mathrm{SO}(d)\}
$$
lies in the identity component $G^\circ$. For $d\ne3$, [1] applied to $G^\circ$ gives $G^\circ=K$. Every $g\in G$ therefore normalizes $K$, since conjugation preserves the identity component.

**Recover the wire factors.** Choose $r=\lfloor d/2\rfloor$ disjoint coordinate planes on each wire. Their independent rotations form a maximal torus $T$ in $K$. After multiplying $g$ on the left by a local rotation we may assume $gTg^{-1}=T$, by conjugacy of maximal tori in a compact connected group. For this particular group, commuting rotations can be simultaneously decomposed into real rotation planes and fixed lines on each wire. Choosing oriented frames gives the same conclusion directly.

Complexify the representation. A rotation plane contributes two characters with opposite unit frequencies, and the scalar component contributes zero. On the tensor product, frequencies add across wires. Thus the set of **distinct** torus weights is
$$
S=\{0,\pm e_1,\ldots,\pm e_r\}^{\,n}\subset\mathbb R^{rn}.
$$
Conjugation by $g$ induces a linear automorphism $L$ of the character space preserving $S$, since it permutes the weight spaces. The matrix $\sum_{s\in S}ss^\mathsf{T}$ is a positive scalar multiple of the identity by sign and permutation symmetries. Hence $LL^\mathsf{T}=I$. The shortest nonzero weights are precisely the signed coordinate axes. For different axes $e,f$, the sum $e+f$ belongs to $S$ exactly when the axes belong to different wires. Thus $L$ permutes entire wire blocks. The same holds on the dual torus coordinates. The conjugates within $K$ of a single wire's torus generate precisely that wire's $\mathrm{SO}(d)$, since they include rotations in all its planes. Consequently $g$ permutes the local subgroups $K_i$ by some permutation $\pi$. Undoing the extra local rotation preserves this conclusion. This argument covers $d=2$ and $d=4$ without a simplicity assumption on the rotation groups.

**Recover the action on states.** Average over all the local groups except $K_i$. The resulting projection $P_i$ retains the $i$th marginal and replaces every other wire by $(1,0)$ independently. This follows because averaging the standard vector representation of $\mathrm{SO}(d)$ gives zero. Invariance of normalized Haar measure gives $gP_i=P_{\pi(i)}g$. The restriction to these projected normalized state spaces is an affine bijection of balls, so it preserves their centers and acts by $O_i\in\mathrm{O}(d)$. For every input, output marginal $\pi(i)$ is therefore $O_i$ applied to input marginal $i$.

A joint state with all marginals pure is necessarily their product. To see this, condition a given marginal on any joint test of the other wires. Each conditional functional of positive weight is a ball state, by positivity on all local binary tests. The marginal is their convex average by nonsignaling. Extremality makes every positive-weight conditional equal to the marginal. This factors out that wire from the joint probabilities. Repeat and apply tomography. Thus $g$ acts as the claimed permutation and orthogonals on all pure product inputs. They span $V$ since sums and differences of antipodal pure states span each factor. This proves the claim on the full state space.

## What the assumptions buy

For $d=1$, classical reversible gates such as controlled-NOT can correlate independent bits. The connected local rotation group then acts trivially. With $d=2$, real quantum bits permit reversible interactions by dropping local tomography. The two-bit real symmetric matrix space has dimension ten, whereas tensor products of single-bit symmetric matrices span only nine. One cannot omit these hypotheses without analysis.

The theorem selects the dimension of a normalized **state space**. A further physical rule is needed to identify its unnormalized positive cone with possible event increments. If that identification is made, positivity gives $t\ge\|x\|$ in one scalar and three vector coordinates. This argument alone does not explain the identification, supply an elapsed time, or show that events in nature are organized in this manner. Earlier direction-bit work [2] begins with a spatial rotation action. That is a distinct starting point.

## References

[1] M. Krumm and M. P. Müller (2019). [Quantum computation is the unique reversible circuit model for which bits are balls](https://doi.org/10.1038/s41534-018-0123-x). See [preprint](https://arxiv.org/pdf/1804.05736), §II.B and Theorem 1.

[2] M. P. Müller and L. Masanes (2013). [Three-dimensionality of space and the quantum bit](https://arxiv.org/abs/1206.0630).

[3] L. Masanes, M. P. Müller, D. Pérez-García and R. Augusiak (2014). [Entanglement and the three-dimensionality of the Bloch ball](https://arxiv.org/abs/1111.4060). See the two-wire classification and Appendix A on transitive compact groups.
