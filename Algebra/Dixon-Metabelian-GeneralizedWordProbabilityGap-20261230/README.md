# A uniform probability gap for every generalized word on finite metabelian groups

Dixon's 2002 word-probability gap question asks whether nonuniversal word equations on finite groups stay bounded away from probability one; MathOverflow 229525 (Adam Przeździecki, January 2016) asks the generalization with arbitrary constants.

This paper proves the complete class-restricted statement for **all finite metabelian groups**, including nonsplit extensions: every generalized word of length L either holds universally or fails on at least 2^(-2L) of all tuples. The same bound holds for metabelian profinite groups with product Haar measure. The proof uses the classical Kaloujnine–Krasner extension embedding and a finite-difference support lemma for sums of crossed homomorphisms with commuting automorphism weights.

The unrestricted Dixon question is negative by Yankovskiy; the constant is not claimed optimal. A gap for the metabelian law on arbitrary groups is distinctly different from a gap for arbitrary words on metabelian groups.

Primary sources: [Dixon (2002), Section 1.2](https://people.math.carleton.ca/~jdixon/Prgrpth.pdf), [MathOverflow 229525](https://mathoverflow.net/questions/229525), [Amir–Blachar–Gerasimova–Kozma, arXiv:2304.09144v1](https://arxiv.org/abs/2304.09144v1), Question 1.1 and 13.1.


Priority clarification: [Yankovskiy, arXiv:2612.39889v1 (December 23, 2026)](https://arxiv.org/abs/2612.39889) already gives constant-free counterexamples for every nonsquarefree positive exponent, among finite nilpotent groups of bounded derived length. The present theorem concerns a different restricted class or a specific arbitrary-constant construction.

[Full finite metabelian all-word probability theorem in Lean (36 declarations)](Lean/MetaGap/README.md).
