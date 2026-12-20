# Can computational depth tell time?

**A candidate proof in a model without a spacetime metric.** Imagine an apparatus that redistributes two signals without changing what they jointly record. Watch just one number, the fraction of the total budget arriving at the first output. How much that fraction fluctuates turns out to be informative enough to reconstruct a geometry.

<!-- fig:ladder -->

## The strongest result

Two tests on this apparatus select a four-dimensional space of records. One coordinate appears with a positive sign and three with negative signs in the resulting squared duration. The same operations can generate random events and test which ones are reachable from others. The space of events, its order and its sampling law are outputs of the argument.

To turn that order into a clock, introduce a rule about what a computation must preserve. Each event can contribute a fresh bit that reaches its immediate successors. Count the fewest sequential batches that reproduce the required records, allowing free work within the simulation between batches. Relative batch counts converge to the proper-time ratios of special relativity.

> The conclusion is conditional. The model assumes real linear controls, conserved additive records, a positive budget, access to every allowed linear mixer and a particular intervention rule. Explaining why nature supplies those ingredients remains the central physical question.

## What is still open

The **Stone conjecture on minimum waiting** asks whether the resulting geometry also minimizes the risk of missing every deadline in a large class of dependency models. Some exact cases and a search over 1.6 million synthetic orders support it. A separate counterexample shows why local measurements alone can misidentify the clock.

The companion volume contains 18 technical papers. Start with Paper 1 for the main proof, Paper 7 for the conjecture and Paper 10 for the counterexample. These are mathematical drafts for independent scrutiny. Neither priority nor experimental confirmation is claimed.

# Two tests on one mixer

A signal has a label v and a record Q(v). Its budget is a positive scalar read linearly from that record. A blank contributes zero. The number of real label coordinates is unknown. The record spans a finite real space of at least two dimensions. Records add across ports.

A balanced mixer sends a pair of labels to their sum and difference, each divided by the square root of two. Assume this operation preserves the total record. With a blank in one input, this determines the scaling factor. Applying it to both outputs gives

$$Q(v+w)+Q(v-w)=2Q(v)+2Q(w).$$

Continuity then forces every component of Q to be a quadratic form. The budget becomes a squared norm on labels. A passive mixer is any linear transformation that preserves the total record for every preparation. Random settings are drawn from the invariant probability on this full group. A restricted set of controls may behave differently.

## Measure the share at the first output

Write F(v,w) for the variance of the fraction arriving there. A unit input has budget one. The first test uses a blank. The second uses three unit labels, tried two at a time.

$$A=\min_v F(v,0),\qquad B=\min_{v_1,v_2,v_3}\ \max_{i<j} F(v_i,v_j).$$

**Test 1.** The smallest blank experiment variance lies strictly between 1/16 and 1/8. This singles out a single complex representation. The proof splits the real label space into independent parts and shows how any extra parts would dilute the fluctuations or change the possible shares.

**Test 2.** B is positive. Every triple contains at least one pair whose split fluctuates. In the complex representation the variance for a pair is its squared overlap divided by twelve. A third orthogonal direction would make all three pair variances zero.

> The resulting values are A = 1/12 and B = 1/48. Three equally spaced real directions in a plane attain the second minimum. Perfectly uniform splitting and exact lossless compression of any triple into two ports follow from the tests.

In complex dimension two, observing fewer than all four independent Hermitian coordinates would leave an invariant real plane. Test 1 excludes that possibility. Thus, up to changes of coordinates, the record has to be the matrix formed by multiplying a two-component complex column by its conjugate transpose.

# A rival that passes the averages

The two tests involve all preparations. A second version uses independent, isotropically random unit inputs. Let a be the mean blank variance and b the mean variance with two occupied inputs. Let m be the number of real input coordinates. The following identity holds even for systems that fail the tests.

$$a+mb=\frac{1}{4},\qquad m=\frac{1/4-a}{b}\quad (b>0).$$

To see why, assign a fraction p of the input budget to the first port. Over independent random directions the expected squared deviation from half is a quadratic in p. Its endpoint values are a and its midpoint value is b. Choose p so the two inputs together form a uniform unit vector. Lossless mixing preserves that uniform distribution. Evaluating the quadratic gives the identity.

## The distinction that matters

The desired device and a rival made from two independent real planes both predict a = 1/12 and b = 1/24. They have the same four real input coordinates. Their outputs have four and six coordinates respectively. The extra preparation test looks at fluctuations with each input held fixed.

<!-- fig:calibration -->

Each simulation used 120,000 fresh trials for each mean, followed by 24,576 settings on each of 48 fixed inputs. The inferred input dimensions were 3.99951 and 3.99705. The repeated trials separated the systems. Paper 1 proves that only the two-plane mixing law can mimic both mean tests in the wrong model within the specified margins.

> The protocol bounds the chance of an incorrect classification below 0.000000056 under exact model, sampling and readout assumptions. The bound follows from concentration and a classification of the alternatives. It gives no confidence level for a claim about the universe.

A second protocol allows bounded readout and sampling errors with a certified set of preparations covering the unit sphere. This can require many more trials. Neither procedure establishes that an actual device exposes every allowed mixer.

# From reachability to proper time

Each allowed total is a positive semidefinite two-by-two Hermitian matrix. Such a matrix has two real diagonal entries and one complex off-diagonal entry. Write the diagonals as t + z and t − z and the upper off-diagonal as x − iy. The algebra of the record now gives

$$ \det X=t^2-x^2-y^2-z^2,\qquad t\geq\sqrt{x^2+y^2+z^2}. $$

## Build an interval

Prepare two signals with total E that cannot be compressed to one. Add two blanks. Apply a uniformly randomized lossless four-port mixer and keep the first two outputs together as the site X. Such mixers can be assembled from two-port operations with the appropriate joint distribution of settings.

The sites are uniform over the space of X for which both X and E − X are positive definite. One way to see this is to generate two independent square complex Gaussian blocks. Their matrix squares have exponential densities in the trace. Given their sum, those factors multiply to a constant across every split. Normalizing the rows recovers the random mixer exactly.

**Test precedence.** Ask whether the two labels preparing Y, with two blanks, could be remixed to produce X with a remainder that still needs two signals. This works precisely when Y − X is positive definite. In an independent simulation 5,973 of 60,000 site pairs were comparable, close to the predicted 6,000.

## Count what must wait

Connect each pair of successive sites with no intervening site. At every site a lab returns a fresh bit encoded as a signal. A balanced mixer splits it among successors. The receiving mixer adds the incoming amplitudes, and the lab records a single binned budget reading. With N sites, a bin width of 1/(2N²) suffices to distinguish each sender’s two choices when the others are fixed.

A simulator that calls a receiver before learning a required fair bit must guess. The joint records catch a wrong guess with probability at least half. At smaller error the least number of sequential batches R is exactly the length of the longest dependency chain. Paper 1 also proves a version for random mixer settings.

$$\frac{R_N(a,b)}{R_N(0,E)}\ \longrightarrow\ \sqrt{\frac{\det(b-a)}{\det E}}.$$

The right side is precisely the proper-time ratio between endpoints. This is an almost sure limit as the number N of independently generated sites grows. The unknown chain growth constant cancels. The existence of a channel for every necessary connection is an added physical postulate. The construction leaves open an absolute arrow of time and the origin of experienced passage.

# The Stone conjecture on minimum waiting

Fix a dimension D of at least three. Compare possible rules of precedence given by proper homogeneous cones. Here homogeneous means that reversible linear transformations preserving the cone can move any interior increment to any other. Sample N independent sites uniformly between two comparable endpoints. Let H be the minimum number of sequential batches when predecessors must finish first.

> **Conjecture.** For every sample size and every deadline, the Lorentz cone minimizes the probability of needing more batches than the deadline allows. This proposed name identifies the project and makes no claim of publication priority.

$$\Pr\{H_N(L_D)\geq h\}\leq\Pr\{H_N(K)\geq h\},\qquad 2\leq h\leq N.$$

## Results and an attempt to disprove it

The draft proves all thresholds through four sites, the completely serial event for every sample size, and every threshold for each fixed sample size in sufficiently high dimension. For every N the expected number of immediately executable sites is largest in the Lorentz model. The general longest-chain comparison remains open.

<!-- fig:schedule -->

The search covered 1,603,250 orders in dimensions three through six. All 49 comparisons of mean height favored Lorentz. Of 3,514 threshold comparisons, 179 favored it, 3 reversed by just one count each, and 3,332 tied. No reversal cleared a simultaneous 95% confidence bound. Much of the tail data are sparse. The simulation covers only two competitor families.

A proposed shortcut fails. There is no universal way to obtain these Lorentz dependency graphs by deleting edges of a competitor. Paper 9 gives a separating event. The conjecture concerns the height of the schedule, which is only one property of the graph.

# The local evidence can be identical

Suppose a scientist can intervene on any k sites at once, with every other site's return fixed to zero. Does learning the exact outcome of every such experiment determine the large-scale clock?

**No, for general correlated processes.** For any fixed finite k of at least two and any fixed error tolerance below one, Paper 10 constructs two processes that agree on every experiment using up to k sites. They even share the same underlying Lorentz order. Their large-scale costs are incompatible.

<!-- fig:halves -->

## Why the halves disagree

In each run, a hidden random choice determines which groups of sites receive their predecessors’ parity. The two laws for this choice agree on every group of k or fewer observed sites. Across the complete network their correlations differ. No test at the allowed size can expose that difference.

The second process has one demanding pattern early and another late. Each half, tested as its own task, must budget for its own hardest pattern. The full task faces a single pattern for the run. Both halves can therefore cost more than half of the whole.

> Any clock defined by maximizing the accumulated readings of paths must let two paths be joined. The whole interval must last at least as long as the sum of the two parts through a specified midpoint. The second model violates this requirement by about 8.03%.

This is a family of counterexamples. The pair of processes may depend on the observation limit and error tolerance. The result leaves the deterministic parity model intact. It identifies the missing control in an experiment that tries to infer a clock from local data alone.

## An observable consistency test

Check whether the full cost equals the largest sum of the two costs through an intermediate cut. Paper 10 proves this composition rule is necessary and sufficient for the particular family of limiting costs studied there, under the stated continuity assumptions.

# Other routes to the same geometry

The mixer proof is the most direct route in this collection. Independent arguments help identify which features depend on how the problem was posed.

## A resource that resets

Papers 2 and 3 start with elementary contributions that cannot be separated into nonparallel allowed changes. Add n independent contributions. Condition on having enough to pay for a request. The chance of having only a tiny budget left must stay within fixed factors of the same chance before the request, uniformly for all sufficiently small requests and resolutions.

Together with balanced mixing and ordinary input density bounds, this leaves two matrix families. Their real record dimensions grow differently with n.

$$ D_{\rm real}=n(n-1)/2\quad(n\geq3), \qquad D_{\rm complex}=n^2\quad(n\geq2). $$

For two contributions only the four-dimensional complex case survives. For three, both three and nine dimensions work. Papers 12 and 13 reach the same two families through a different experiment on a homogeneous cone and its dual, using only first and second population moments.

## A clock that permits an exchange

Paper 4 takes two increments with equal positive readings. Compare the maximum possible duration between endpoints after doubling one increment and after doubling the other. For a continuous degree-one clock positive inside an allowed cone and zero on its boundary, the exchange rule

$$T(a)=T(b)>0\quad\Longrightarrow\quad T(2a+b)=T(a+2b)$$

forces a Lorentzian quadratic form for squared duration. Iterating the averaging operation shrinks the difference between the two increments by a factor of three each time. At boundary rays this determines the product law for squared time. The argument works in every dimension.

## A system that can combine more inputs

Paper 6 studies how often several random inputs can all reach a common downstream task. Improving this probability lowers the conditional chance that every input must be processed in series. Five predetermined directions of adjustment suffice to select a Lorentz cone in four dimensions. Each direction tests a whole distribution of chords. Four directions can be fooled by a tetrahedron.

These are separate sets of sufficient conditions. Agreement between them sharpens the question of which conditions could be tested in a real system.

# What the three-body result adds

The fixed-time result of Doron-Arad and Mossel poses a useful challenge. A target time can stay constant as the encoded prediction problem becomes harder. Their reduction uses a changing ratio between masses. A measure of how many local dynamical scales fit into that interval clarifies the distinction.

For each pair of bodies, compare the relative speed divided by separation with the gravitational frequency at that separation. Integrate the largest of those rates.

$$ A=\int_0^T\max_{i<j}\max\left\{\frac{\|v_i-v_j\|}{r_{ij}},\sqrt{\frac{G(m_i+m_j)}{r_{ij}^3}}\right\}\,dt. $$

## An orbit can contain many local dynamical times

Rescale lengths, masses and elapsed time by the same positive factor. This preserves Newtonian motion, keeps velocities unchanged and leaves A invariant. Paper 18 uses the preprint’s Appendix F estimates to derive exponential growth of A in the explicitly encoded bit length L of its constructed instances, even though T is fixed.

Paper 17 gives a candidate bit algorithm for collision-free data. Its running time is polynomial in L, requested bits of relative accuracy and the rounded-up value of A. That bound can be enormous. It describes a particular prediction method. To see why it cannot establish a minimum, consider three bodies in a rigid rotating line. Their separations remain constant through arbitrarily many revolutions.

> An equation can specify the evolution completely even when prediction is costly. The complexity theorem alone supplies no observational discrepancy with gravity. Newtonian dynamics also assumes a time parameter from the beginning.

## Where the investigation now points

The hardest remaining physical step is to explain why an accessible transformation should force a fresh, independently testable influence. Without that step, the apparatus gives a geometry and a possible clock. Correlations can still defeat the inference to elapsed physical time. The most useful next test is whether a local reversible interaction law can force that information transfer and the composition rule on page 6 together.

## Selected sources

[1] Doron-Arad and Mossel, The Three-Body Problem is Computationally Hard. https://arxiv.org/abs/2612.22767

[2] Graczyk and Ishi, Riesz measures and Wishart laws associated to quadratic maps. https://arxiv.org/abs/1107.0147

[3] Bollobás and Brightwell, Box-spaces and random partial orders. https://doi.org/10.1090/S0002-9947-1991-0986685-9

[4] Antoñana et al., Global time-renormalization of the gravitational N-body problem. https://arxiv.org/abs/2001.01221
