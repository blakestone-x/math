# How many waiting times must change, and by how much?

[Plain-language brief](brief.pdf) · [Complete paper](paper.pdf) · [Previous theorem and literature](../2026-12-20-three-clocks/README.md) · [Exact construction](construct.py) · [Four-state input](four.json)

An irreducible finite continuous-time Markov chain breaks detailed balance. Keep the next-state probabilities fixed, and increase mean holding times in selected states. The earlier theorem showed that three states suffice to make **every transition probability cross its new stationary value infinitely often**. The same settings work for every pair of nonconstant binary observations in stationary cross-covariance. Here we ask how fast the oscillation dies, how large the changes must be and what happens with signed observations.

## Proposed results

1. Measure the strength of irreversibility by $\chi$, the norm of the stationary skew part in the symmetric energy metric. Every oscillatory eigenmode at any holding times has frequency divided by decay rate at most $\chi$. Three changes can give a visible leading mode with ratio at least $c_n\chi^{3/2}$. The [exponent is sharp](sector.md) even allowing all holding times to change. In the sharp example, the original chain has a faster mode reaching $\chi$.
2. If positive rates have bounded ratio, the guarantee improves to $c\chi$ with [bounded real multipliers](bounded.md). With [integer multipliers](integers.md) the necessary worst-case order is $1/\chi$ as $\chi$ tends to zero. Constants depend on dimension, rate ratio and, for the integer budget, the number of prescribed initial laws. The real multipliers may require fine tuning.
3. For rational data there is a [deterministic polynomial-time algorithm](algorithm.md) that achieves arbitrarily close to the largest coherence of a three-state trace in the allowed family. It avoids cancellations in all binary observations simultaneously without listing them. The [four-state output](four.txt) has multipliers longer than **three million bits**. This is an existence and complexity bound. Much smaller multipliers can work.
4. For $m$ additional [signed observations](clock-contrast.md), the least universal number of real changes is $n-\alpha(n-2,m)$, where $\alpha(q,m)$ is the smallest possible independence number of a graph with $q$ vertices and at most $m$ edges. For example, on eight states, one signed observation costs three changes, two cost four and three cost five. For integer changes take the larger of the formula and three. The lower bound uses observables that compare two states.

In each period the envelope is multiplied by $\exp(-2\pi/\text{ratio})$. Near detailed balance this makes the intervention a poor way to measure weak irreversibility. What can be inferred from a small number of short-time measurements?

## Reproduction

Use Python 3.11 or later with assertions enabled. The [example checker](examples.py) compares inverse and trace formulas at 64 scales on all four triples, tries 45,010 integer settings via a discriminant, and exhausts graphs on up to six vertices for the minimum independence number. See [results](examples.txt). The [construction output](construct.txt) summarizes four examples. The code implements the three-state algorithm. The count for general signed lists is proved analytically.

~~~sh
python3 -B examples.py | diff -u examples.txt -
python3 -B construct.py | diff -u construct.txt -
python3 -B construct.py four.json | diff -u four.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The last two commands require Pandoc and pdfLaTeX. For independent review focus on the small-cut bound in the first chapter, the separation from fixed eigenvalues in the second, and the distinguishing-triple replacement in the last. All chapters are AI-assisted research drafts.
