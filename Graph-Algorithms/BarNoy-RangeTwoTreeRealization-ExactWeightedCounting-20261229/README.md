# Exact counting and weighted sampling for distance two-range tree realization

Given labeled vertex pairs whose unweighted tree distances each lie in an interval of size at most two, count all realizing trees in polynomial time. More broadly, for arbitrary nonnegative rational edge weights, compute the exact sum of products and sample exactly from the induced distribution when positive. The new structural result is grouped 2-SAT decomposition into polynomially many cubes; the source decision algorithm's twins and compatibility tables give precisely this grouped structure. Generic #2SAT hardness does not apply to these special constraints.

Source [Bar-Noy, Kalinichev, Peleg, Ran, Rawitz arXiv:2612.41155v1](https://arxiv.org/abs/2612.41155v1), Algorithm 2 and Lemmas 4.3,4.5,5.3,6.3. Exact base graph connectivity precheck, n=1, canonical owner and rational bit lengths included. Two hard independent cold audits; a separate small semantic check of 20,000 grouped Boolean instances found no failures; computation tests the cube logic and is not the proof. No weighted-distance result or named conjecture claim. Indexed novelty gate clear, direct registry unavailable, no external peer review.

[Six-page proof](manuscript.pdf) · [TeX](manuscript.tex).


**Actual Lean proof:** [Grouped Boolean counting and weighted mass](Lean/README.md), exact literal finite pair model and local extraction. Source graph reduction and machine runtime remain prose.
