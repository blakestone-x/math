# Prior work and limits of the novelty claim

**January 1, 2027 · Literature audit for [the paper](five-questions.pdf) and [supplement](two-primes.md)**

The two claims to lead with are the unrestricted divisor bound and the explicit realization of every allowable nonabelian deficit. The separate prime-set criterion strengthens realization. I found no earlier general statement of these results in the sources searched. That is a scoped search result. Priority and independent expert assessment remain open.

## Original problems

[Burrell, Cocke and McCulloch, Arnold Mathematical Journal 10 (2024), 265–279](https://doi.org/10.1007/s40598-023-00237-2) pose five questions in [Section 6, PDF page 14](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14). Compare the [arXiv text](https://arxiv.org/pdf/2211.14910#page=14).

| Claim | Credit and boundary |
|---|---|
| Q1 | The exception at order eight was already singled out. We prove the general lower bound, with the exception isolated up to isomorphism, by transfer, descent and a weighted count in the quotient. Lean checks the unrestricted statement. |
| Q2 | The elementary abelian plane supplies a short counterexample. The observation is elementary. |
| Q3 | The divisor bound implies the sharper bound by the sum of multiplicities except at the quaternion group. This also follows from the earlier [prime multiplicities preprint](../../Chermak-Delgado-Prime-Multiplicities-20261231/README.md) by a separate argument. The subgroup version is in Lean. |
| Q4 | The sharp threshold follows from existing theorems and the familiar subgroup count of the alternating group of degree five. The earlier [small-deficits paper](../../Chermak-Delgado-Small-Deficits-20261231/README.md) has further results including uniqueness and the next extremum. |
| Q5 | Both versions quantify over $k$ and end with deficit $m$. A single example suffices literally. We explicitly address the stronger variable-target reading. The exclusions at low values are known. The proposed contribution is the uniform construction and the restrictions one can put on its witnesses. |

## Direct overlaps

* [Fasolă and Tărnăuceanu (2023)](https://doi.org/10.1017/S0004972722000806) treat deficits at most two. [Burrell, Cocke and McCulloch, Theorem C](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=2) treat values below five. In particular their classification excludes the nonabelian value three and forces the prime 3 at four. [Liu and Song (2025)](https://doi.org/10.3934/era.2025256) treat values at most six. These papers settle the small cases used here.
* [Liu and Qu (2026), Main Theorem](https://dergipark.org.tr/en/download/article-file/5944595#page=2) classify $p$-groups of deficit at most $p^2+p$. At order $p^a$ with $a\le p^2+p$ a failure of Q1 would be on their list. Its values leave just $Q_8$. This is genuine prior coverage. A bound on the deficit leaves the unbounded exponent case open by that argument. The final [article](https://doi.org/10.15672/hujms.1936953) is by **Liu and Qu**. The [2023 v1](https://arxiv.org/pdf/2307.13946v1#page=2) is by **Liu, Qu and An**. In applying the earlier displayed modular formula, beware $p=k=2$ in its notation. The resulting dihedral group of order eight has ten subgroups and five maximizers, so its deficit is five. The published statement separates this case.
* [Lu, Huang, Lian and Meng](https://doi.org/10.1515/jgth-2025-0065) define a [count of conjugacy classes](https://arxiv.org/pdf/2504.14347#page=1). A nonnormal omitted subgroup generally has several conjugates. Converting between the two counts needs an argument.
* [Richards (1984)](https://doi.org/10.1080/00029890.1984.11971498) and [Jafari and Madadi (2017)](https://www.kci.go.kr/kciportal/landing/article.kci?arti_id=ART002285003) give cyclic subgroup counts. A cyclic subgroup can itself maximize, as three of them of order four do in $Q_8$. We use the counts before constructing actual lifts. An's restriction identity is recorded in Lemma 2.9 of Burrell, Cocke and McCulloch.
* [Brewster and Wilcox (2012)](https://doi.org/10.1017/S0004972712000196) give subnormality of maximizers. [Zarrin (2013)](https://doi.org/10.1016/j.jpaa.2012.09.006) proves solvability for groups with at most 56 non-subnormal subgroups. The strict threshold 57 in Q4 follows at once after checking sharpness on $A_5$.
* The examples in Section 6 have substantial antecedents. See [Tărnăuceanu on ZM-groups](https://doi.org/10.1007/s00025-017-0735-z), his [subgroup count for groups with cyclic Sylow subgroups](https://www.math.uaic.ro/~martar/pdf/articole/articol%2033.pdf), and [Brush, Dietz, Johnson-Tesch and Power on split metacyclic groups](https://doi.org/10.2140/involve.2016.9.765). We give direct proofs of the formulas in the ranges used. The new question for those formulas is how their values cover the entire spectrum. The separate supplement combines known small-value exclusions, explicit counts and an infinite family with exactly 512 subgroups at one parameter.

## Search scope and remaining checks

The audit compared the two versions of the question list, searched title variants and author pairs, checked references in accessible papers and searched the web and arXiv full text. Terms included “proper divisors”, “cyclic minimum”, “subgroups not in”, “outside the Chermak–Delgado lattice”, “Question 5”, “nonabelian”, “metacyclic”, “spectrum”, “non-subnormal”, “multiplicity” and “conjugacy classes”. Additional searches targeted public zbMATH results, MathOverflow and GitHub. Some records were available only by abstract or metadata. Coverage does not include a comprehensive subscription MathSciNet search, private manuscripts or all non-English sources. Search results may lag recent postings.

A referee could most usefully look for equivalent results phrased as an upper bound on the size of the lattice in terms of the total subgroup count, or as an inverse problem on subgroup numbers for groups with just one maximizer. A prior formula for a family should be credited even if no one stated the coverage theorem. A negative search cannot certify priority.

The [earlier divisor manuscript](../../Chermak-Delgado-Divisor-Bound-20261231/README.md), [formal proof](../lean/Verification.md), [equality paper](../manuscript.pdf), [noncyclic minimum](../minimum-audit.md) and [center-loss examples](../center-loss.pdf) are public work in this project. The submission manuscript combines the general divisor argument with realization. It neither republishes all those classifications nor treats their proofs as machine-checked. Disclose the overlap, maintain one active submission for the shared result and update references if the status of a related manuscript changes.
