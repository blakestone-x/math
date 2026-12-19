---
title: "Four distinct Fermi states still leave a power gap"
date: "19 December 2026"
geometry: margin=0.95in
fontsize: 11pt
---

**Proposed computer-assisted bound.** In the setting of the [two- and three-state paper](states.md), give the probe system any finite number of modes and any finite multiplicities, with at most four distinct pairs of temperature and chemical potential. The power supremum at either the exact heat $Q_*$ or the cap $0<Q\le Q_*$ satisfies
$$
 P^{[4]}<0.431622 .
$$
Here the lead temperatures are 2 and 1, each external lead has one mode, and every probe balances particle and energy currents separately. The model allows measurable reciprocal scattering. The [unrestricted construction](../2026-12-19-contacts/README.md) exceeds $0.4316226$ at exact heat, a strict separation of more than $0.0000006$ from the four-state bound. The result concerns distinct state pairs. Two temperatures with many distinct potentials still suffice in the limit.

# A covering observation

Consider two lists of observations, hot and cold, each with at least five distinct energies. Assign each observation to one of four labels. The labels represent affine logit functions. At least one of the following statements holds.

1. One label covers a triple containing observations of both leads.
2. There is one hot observation whose deletion leaves all other hot observations on one label.
3. The assigned cold logits can be partitioned into two sets, each consistent with an affine function. One set may be empty. The two affine functions here may be arbitrary.

To prove this, assume the first statement fails. A mixed label then serves exactly one observation on each lead. Both leads need a pure label, since a lead with at least five observations cannot be covered by four mixed labels. Thus there are at most two mixed labels.

If there are two, one pure label remains for each lead. On the cold side all but two observations share the pure label. The other two assigned logits always lie on a common affine function since their energies differ. This gives the third statement. With at most one mixed label, if there is only one pure hot label the second statement holds. Otherwise there are at most two labels left for cold observations, giving the third statement. This exhausts the possibilities.

# Loss estimate

We use equations (1) and (2) of [the earlier state-count proof](states.md), with the same signs, integer scales and enclosures. At each sampled energy $x<v$ the direct reward is nonpositive. Each lead loses at least the difference between its contact envelope and the best of zero and all available affine logits. We may assign different labels at different energies, independent of routing and capacities. At a given bias take the common shift $-0.7\le\theta\le0.7$ and sample
$$
 \begin{aligned}
 x_H&=-13.3+1.4j+\theta,\qquad 0\le j\le10,\\
 x_C&=-8.7+1.4j+\theta,\qquad 0\le j\le7 .
 \end{aligned}
$$
Within each lead the translated windows have disjoint interiors. Consequently integration over the common shift bounds the total integrated loss from below without double counting.

Choose the threshold $8\cdot10^{-6}$. Keep only observations whose skip and radius penalties in the earlier proof are both at least that threshold. With fewer than five retained observations on either lead, use zero. Otherwise, if the total loss is smaller than the threshold, all retained observations are served by genuine labels and have quadratic losses bounded below by equation (1). Compute three lower bounds corresponding to the covering observation.

* For every mixed triple use equation (2) with the three-point weights annihilating constants and energy. Take the smallest value.
* Delete each single hot observation in turn and use equation (2) on the rest with the weighted least-squares relation. Again take the smallest.
* Try every partition of the cold observations into two sets, keeping the first observation in the first set to break symmetry. For each part use its own least-squares relation in (2), or zero on two or fewer observations. Sum the two lower bounds since the sets are disjoint. Take the smallest such sum.

The minimum of these three values and the threshold is valid regardless of the assignment and of whether the small-loss condition holds. In particular the third test allows the two exceptional observations to be grouped even if their labels differ. No physical state is asserted to realize this grouping.

# Replay

The [checker](four.py) uses the earlier [state checker](check.py) for contact roots, observation costs and affine relations. It recomputes every unrestricted price panel of the [contact certificate](../2026-12-19-contacts/envelope.py) and the large-bias exclusion. Only panels needing an improvement are charged a loss. On those panels the checker verifies that all sampled energies are below the bias and that the contact roots are bracketed throughout each translation cell. It uses 700 equal cells of width $0.002$. All threshold comparisons are rational. The [log](four.log) prints bias endpoints in thousandths, energy grid resolution, unrestricted panel bound, loss and corrected bound.

Use standard-library Python 3.11 or later with assertions enabled. Keep this file and the checker beside the earlier state paper and its checker. The sibling contacts directory must also be present.

~~~sh
python3 -B four.py
pandoc four.md --pdf-engine=pdflatex -o four.pdf
~~~

This AI-assisted proof proposal does not claim sharpness for any finite state count.
