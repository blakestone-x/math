# Search record and limitations

The exploratory calculations suggested which prices to try. The mathematical proof uses the final rational comparisons, with no optimizer convergence or sampling assumption.

* The unrestricted contact optimization allows each lead to choose its own probe logit independently at every energy. Its bound below 0.431628 remained valid for two probes. It did not use either the shared channel constraints between the two contacts or the fact that a probe has only one affine logit.
* Fitting one affine line to each of the two unconstrained optimal contact profiles gave plausible but poorly balanced probe states. Near $v=2.14$ the two contact logit fits were about $-0.13+0.80x$ and $1.26+0.55x$ in the coordinate $x=E-v$. Assigning an intercept difference between the probe prices penalized these profiles. This required retaining the possibility of a positively rewarded internal exchange.
* An early box search used only the affine prices. Its 200 intervals passed at 0.405 on the bias range up to 10. At 0.395 it reached unresolved cells with both lines near the cold lead and with the two probe states associated with opposite leads at high bias. The binary price cut eliminated these families. Other unresolved cells near bias 1.7 motivated a common probe price with $m=0.45$, $s=-0.371$ and $r=0.07$.
* The estimate at high bias based solely on the unrestricted contacts costs about 0.40393 before any direct contribution. To lower that ceiling one must exploit the finite number of contacts. Testing the signed windows in the proof reduced the half-line to a cut between hot and cold groups.

## Final data

Every panel has width 0.05. A header in `prices.txt` gives the two endpoints in thousandths, the reciprocal energy step and the number of price rows. Each price row contains $t,\lambda,m,s,r$ in ten-thousandths followed by the fee in ten-millionths. The first choices adapt the earlier [unrestricted multipliers](../2026-12-19-contacts/prices.txt). Other choices include near-stationary prices, common prices fitted to poorly balanced states, and both signs of the probe price difference. The proof only requires that every price row be admissible and its fee be valid.

To recover a tree from scratch, first skip boxes failing the intercept ordering test. Next take the binary test if it passes, then try each listed price in order. If none passes, use the deterministic longest-coordinate split and recurse on both children in increasing order. Store the first successful test for each leaf. This produced [trees.txt](trees.txt), one preorder string per bias panel. The supplied verifier checks the chosen test at every leaf, saving the cost of rerunning unsuccessful price trials.

The remaining gap is largest near the two-probe construction relative to available local control. Closing it is likely to need sharper treatment of parameter dependence within each energy cell. Finer grids alone do not guarantee that the chosen finite set of prices can certify the desired upper bound.
