# First Slepian bridge-like process: semimartingale theorem

For every fixed real level λ, let Fλ be the first time the unit Brownian increment equals λ, and let Yλ be the actual unit window shifted to start at that time. The theorem proves that Yλ is a continuous semimartingale in its own usually augmented natural filtration on the complete closed interval [0,1], with quadratic variation [Yλ]u=u. In particular Pitman–Tang (2015), EJP20, p.2's explicit question for λ=0 is answered affirmatively.

The proof localizes the first crossing, uses equivalent product local data, and represents a reference law as a concatenation of Brownian bridges and a signed translated radial three-dimensional bridge. The singular radial and pinning drifts have absolutely integrable total variation through the terminal time. A single reference mixture is constructed with scalar latent parameters initially known, then standard filtration reduction and absolutely continuous changes of law yield the original natural-filtration assertion. The theorem does not assert a Markov property or calculate its natural-filtration drift.

The [companion terminal LIL singularity theorem](https://github.com/blakestone-x/math/tree/45cf5ac32a84929f2cfe13e3b74b8abf5f970b53/Probability/Pitman-Tang-First-Bridge-Like-Terminal-LIL-Singularity-0754) already distinguishes the first-window law from standard Brownian bridge; singularity does not imply failure of the semimartingale property.

- [Proof PDF](paper.pdf)
- [TeX source](paper.tex)
- [Independent audit](AUDIT.md)
- [Prior art](PRIOR-ART.md)

Independently internally audited, not externally peer reviewed.
