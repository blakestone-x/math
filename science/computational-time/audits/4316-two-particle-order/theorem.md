# All-generation selected-front comparison for two particles

Use the bounded-jump twin models of [4311](../4311-finite-height-boundary-barrier/theorem.md) and take two particles. Let `d = log 2`. Suppose the two models start from the same deterministic pair of positions whose gap is an integer multiple of (2d). Then the entire maximum-position trajectory under law A stochastically dominates that under law B: there is a coupling of the front processes such that A's maximum is no smaller at every generation. This extends the two-generation theorem of [4313](../4313-identical-marks-distinct-reach/finite-populations.md) in horizon for (N=2), not in population size. It does not imply a third-order result as (N → ∞).

Proof. Subtract the common dark drift (-d) per generation and use height units (2d); the initial maximum can be translated to zero. The dark displacement is then 0, the bright displacement is 1, and the front increment is either 0 or 1. The gap is a nonnegative integer. As in 4313, A families (bright,dark) have types ((2,0),(1,4),(0,1)) with respective probabilities (3/28,1/28,24/28), and B families ((2,0),(0,8),(0,1)) with probabilities (7/56,1/56,48/56).

## 1. First rise

If the gap is positive, a rise means the sole highest parent has a bright-bearing family. On an A step with no rise the highest parent must have exactly one dark child (probability (6/7)); the rear parent's family shrinks the gap by one with probability (1/7), independently of that event, and otherwise keeps it unchanged. This rule includes a transition from gap one to zero. For law B, at positive gap restrict the no-rise kernel to the event that the highest parent has exactly one dark child, and kill the trial on any other highest-parent family, even the possible eight-dark nonadvance. The restricted survival probability and rear catch probability are (6/7) and (1/8). At gap zero do not restrict: a no-rise step keeps the gap zero, with probability (36/49) for A and (49/64) for B.

The A no-rise chain and the restricted B no-rise chain can be coupled so that whenever A is alive, restricted B is also alive and its gap is at least A's. When both gaps are positive, use the same uniform variable for survival and the same uniform for rear bright catch; A's catch probability is larger. If A's gap is zero and B's is positive, A's survival probability is (36/49<6/7), and surviving A stays at zero. If both are zero use (36/49<49/64). These cases exhaust the invariant, including initial gap zero. By dropping B's extra killing rule the probability of its survival is at least that of the restricted chain. Hence the probability of no A rise through generation (t) is no greater than the probability of no B rise through generation (t), for every (t). A first rise occurs almost surely in either model because the probability of advance is at least the probability that one highest parent has a bright-bearing family, which is positive and independent of the past.

## 2. Conditional hazards after the first rise

A B rise always supplies two bright winners, so the gap immediately becomes zero. Once tied, the two B particles remain tied forever: either some family supplies two bright children, or enough dark children exist at the common old height. The B rises after the first rise are therefore iid Bernoulli with parameter (15/64=1-(7/8)^2).

For A, on a rise from positive gap the probability that the two winners tie, conditional on that rise, is (3/4): only a double-bright highest parent ties at the new maximum. On a rise from tied parents the analogous conditional probability is (10/13): total rise and tie-on-rise probabilities are (13/49) and (10/49) (only one mixed and one dark-only parent leaves a gap). Thus even conditioning on any past front history and the current rise, the posterior tie probability is at least (3/4).

After a first rise the gap remains in ({0,1}). Indeed a rise either produces two front bright children or comes from a mixed family with one bright and four dark exactly one unit below. A nonrise never increases the gap since each parent supplies a nondecreasing representative. If the conditional tie probability currently equals (p), after observing a no-rise step it equals

$$
 \frac{(36/49)p+(6/49)(1-p)}{(36/49)p+(6/7)(1-p)}
 =\frac{6+30p}{42-6p}.
$$

The second numerator term uses the event of a dark-only front and a bright-bearing rear at gap one. This increasing map sends (3/4) to (19/25=.76>3/4). Thus the posterior tie probability is at least (3/4) after every history containing a rise. Given any such history the next A rise probability is at least

$$
 \frac34\frac{13}{49}+\frac14\frac17=\frac{23}{98}>\frac{15}{64}.
$$


## 3. Coupling

Couple the two first-rise times by a common quantile, with A's no later than B's. Independently draw iid uniforms at each absolute generation for all further steps. After a model's first rise, generate its front increments by comparing the uniform to its conditional probability of rise given its own observed front history (including first-rise time). Generate no gains before each designated first time. This realizes both front process distributions; equivalently at a time when the law has already risen, its further evolution in this construction uses the conditional distribution given its own past. Before B's first rise A has accrued at least as many gains; at that rise A has already accrued at least one; after that time each B rise is also an A rise by the hazard bound. Undoing the common deterministic drift proves the claim.

This proof uses the two-particle tie as a regenerating state in B and a two-state filter after the first rise in A. Neither property has been established for general (N); in particular it does not promote the 4313 all-(N), two-generation result to an all-population trajectory comparison. The posterior filter, comparison of first-rise times, and marginal correctness of the shared-uniform coupling were independently reconstructed. No claim for general population size.