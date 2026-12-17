# When the uncapped two-set Pollard bound is exact

The [proof](theorem.md) gives a necessary and sufficient equality criterion in arbitrary abelian groups for the two-set uncapped quadratic bound, at integer thresholds below both input sizes. All equality cases are closed perturbation windows around a normalized tight model in a quotient. In particular a strict tangent has periodic output, and if both adjacent output levels are aperiodic the model must be exact, without edits.

This answers the two-set uncapped equality question in the general-abelian direction suggested by Nazarewicz, O’Brien, O’Neill and Staples, not the capped or multi-summand inverse problems. Two supporting proofs are [boundary changes](boundary.md) and [the proper-transform step](strict-transform.md). The [independent internal audit](independent-audit.md) includes exact small-group stress testing reproducible with `python3 stress.py`; the proof does not rely on enumeration.

[SHA-256 manifest](3430.sha256)
