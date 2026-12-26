# History from a blurred street

**26 December 2026 · Probability · Proposed theorems with proofs and reproducible checks**

[Read the paper](paper.pdf) · [Editable source](paper.tex) · [Discovery log](checkpoint.md) · [Experiments](checks/README.md) · [Lean](formal/README.md) · [Previous exact-photograph study](../Renyi-Parking-Last-Car-Inference-and-Sharp-Time-Transition-20261226/README.md)

Cars try to park at random on a street. Each one stays if it fits. You arrive after the last space has been filled. A camera tells you where every car is, to limited precision.

How often can you name the last car? How much of the history could you reconstruct if the camera were perfect? **These two questions can have opposite answers.** With just two possible position errors, a poor camera can match the best last-car guess of a perfect camera and still lose almost all the information needed to reproduce its probability law for the full history.

The paper gives optimal decisions, including an upper bound that allows the observer to use every position on the street. The most surprising result is a second time cutoff. At that cutoff a camera with four possible position errors can have **16 distinct changes in optimal recovery** as a single reliability parameter varies.

## Why one small opening matters

Take a car and add the two empty gaps beside it. If it came late, that sum is the length of the tiny target its driver had to hit. Halving the target doubles the average wait. A street twice as long has about twice as many chances to produce an exceptionally tiny target. This is why the important observation error shrinks in inverse proportion to street length.

Use car lengths as units and Poisson attempts of intensity one per unit length per unit time. Write

$$
 A=e^{-2\gamma}L,\qquad \lambda=Ad ,
$$

where γ is Euler's constant, L is street length and d is the pixel width or the error scale. The camera measures **after** parking. We retain the number of cars and their spatial indices. The street itself is continuous.

| Observation scale | Best probability of naming the last car | Recovering the joint law of all arrival times |
| --- | --- | --- |
| λ tends to zero | Approaches the perfect-picture value 0.55522846… | Error tends to zero |
| Fixed positive λ | An explicit competition between posterior clock distributions | Best mean Hellinger affinity is exp(−λJ), with J calculated from one triple |
| λ tends to infinity, rounded positions or errors with a density | Tends to zero | Error becomes maximal |
| λ tends to infinity, fixed finite set of possible errors | Returns to 0.55522846… | Error still becomes maximal |

The additive rows assume independent nonconstant errors, d tending to zero and the paper's moment conditions at bounded λ. Affinity ranges from zero to one, with one meaning exact agreement. The target is the **conditional distribution of every accepted time given a perfect photograph**. A decoder uses the imperfect photograph to report a distribution. Even perfect positions leave randomness in the actual history.

## The second transition

Ignore arrivals at or before time b, keeping the remaining times and car identities. For a fixed finite error alphabet, a new cutoff occurs at

$$
 b=z\, A/\sqrt{\lambda}.
$$

For positive fixed z, the best mean Hellinger affinity and minimum mean total variation error tend respectively to

$$
 \exp(-C_* I_*/z^2),\qquad 1-\exp(-C_*/z^2),
 \qquad I_*=0.543383238748\ldots .
$$

The constant C* counts competing corrections, weighted by their probabilities and separations. It is 3/2 for two equally likely errors 0 and d. At z = 1 the two results are 0.442606 and 0.776870. Above the cutoff by a diverging factor recovery becomes accurate. Below it by a vanishing factor the error becomes maximal. For a fixed bounded error law, **finite support is necessary and sufficient** for positive limiting affinity at any fixed positive z. Even a countably infinite set of possible errors can change the answer.

A wrong correction can make a wider opening look tiny. At sensor width s near zero, the chance of this mistake is proportional to s. Roughly λ/q late openings have widths of order 1/q, where q = db. Their combined uncertainty is of order λ/q². That balance gives the square root. The proof also shows why an observer coordinating decisions across the street cannot beat the limiting law.

## Sixteen transitions from four possible errors

Give the sensor error sizes 0, d, 3d and 9d with probabilities proportional to

$$
 1,\quad\lambda^{-a},\quad\lambda^{-3a},\quad\lambda^{-9a}.
$$

The positive parameter a controls reliability. Errors become rare for **every** fixed a as λ grows. At the second time cutoff the best limiting affinity nevertheless changes at 16 distinct values of a. Figure 1 in the paper plots the exact limiting steps. There are 16 sorted triples of these four numbers after removing the four constant triples. Each has a distinct sum D in sensor units. Each can explain a different misleading measurement. Its contribution changes at a = 1/(2D).

For the same one-parameter family with n possible errors, the sharp maximum number of jumps is

$$
 \binom{n+2}{3}-n .
$$

The proof gives the value at every jump and the profile on a shrinking neighborhood. The [supplement](atomic-extensions.md) characterizes maximizing alphabets using distinct sums and relates them to classical Sidon sets. These are asymptotic phenomena. Several steps can merge at ordinary sizes.

## Why slightly larger pixels can help

A single grid measures all cars. The fraction of a pixel left over after measuring one car length affects how often an apparently tiny opening is reported. Too many cars in the smallest class force an almost blind guess. Too few leave that class empty. The optimal adjustment keeps about 1.256 cars in that class on average, even as the street grows.

| Sensor | Sharp leading success for large λ |
| --- | --- |
| Integer pixels per car | 2/λ |
| Optimally adjusted fractional part | 0.90251247…/√λ |
| Independent uniform errors on [0,d] | 1.490…/λ^(2/3) |
| Independent Gaussian errors with standard deviation d | √(log λ)/λ |

The common grid's origin can be randomized without destroying the effect. The improvement compares nonnested grids. If every coarse pixel is a union of finer ones, finer data can always emulate the coarse camera.

On 5,000 new paired streets of length 65,536, the same simple smallest-span rule scored **1.92% at 207 pixels per car and 8.47% at 206.42074 pixels per car**. The second grid has slightly larger pixels. This is an empirical check of a particular decision. The analytic result compares optimal decisions. A [rational certificate](checks/affinity_bound.txt) also shows that integer and half-integer phases have distinct whole-history losses despite identical corrected outer-span likelihoods. A [second certificate](checks/reversal.txt) shows that adding one contender can reverse the best choice between two gap patterns.

## Scope and evidence

- [The 26-page paper](paper.pdf) gives the assumptions and proofs. It includes a channel-independent result when even the best last-index success vanishes, quantitative bounds for using the entire photograph and a variational law for TV recovery at the jumps.
- The sharp coarse results hold in the limiting Poisson experiment. Sufficient simultaneous street conditions are (1+λ)²(1+log L)¹⁰ = o(L) for the second time cutoff and (1+λ)³(1+log L)¹⁰ = o(L) for the displayed sharp success equivalents. The unrestricted conclusions at bounded λ and the zero-success results have their own hypotheses. No finite-size guarantee with evaluated constants is claimed.
- [34,800 simulated street layouts](checks/README.md), two arithmetic certificates and [the replay log](checks/replay.txt) are included. At λ = 400 a diagnostic of the bit-error law on streets over a million units long still differs from the corresponding Poisson prediction by about four standard errors. The check is reported in full.
- [107 Lean statements](formal/README.md) cover deterministic rounding, finite decision theory and the sharp combinatorial count, including the four-error table. The stochastic limit proofs and numerical calculations are outside Lean.
- The [observation audit](observation-audit.md), [quantitative transfer](quantitative-transfer.md), [sensor audit](sensor-audit.md) and [discrete and singular extensions](atomic-extensions.md) contain internal checks and further results, including a singular distribution with no single limiting recovery value on a prescribed intermediate time scale.
- The [parking and measurement review](literature.md) and [information-theory comparison](atomic-literature.md) credit previous work on disturbed point patterns, latent times, Hellinger prediction, extremal concurrence, sparse errors and unique sums. The formulas connecting them to these parking transitions are candidates for new results. Priority and external peer review remain open.

## Replay

From this directory with the documented dependencies on the path, run

~~~sh
sha256sum -c SHA256SUMS
sh build.sh
sh checks/replay.sh
sh formal/check.sh
~~~

The PDF build uses latexmk and pdfLaTeX with a fixed source date. The experimental and Lean instructions give the tested versions. The [research log](checkpoint.md) records the predictions, failed shortcuts and next questions.
