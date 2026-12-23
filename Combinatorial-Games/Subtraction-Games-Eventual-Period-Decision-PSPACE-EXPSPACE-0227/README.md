# Eventual outcome period decision is PSPACE/EXPSPACE-complete

With moves unary, deciding whether least eventual outcome period equals, divides or is at most p is PSPACE-complete, even for fixed p. With binary moves, it is EXPSPACE-complete even for a fixed base and one varying move, fixed requested p=w, and instances with exactly two possible least periods w and 2w. Normal and misère periods agree by a finite shift.

Complete symbolic proof internally cold-audited, exact toy author regression passed. Prior circular-tape and period preservation theorem of Ananthanarayanan explicitly credited; no first exponential-period claim, no full Grundy period result or Lean formalization. External peer review and priority outstanding.

Run `python3 checker.py` for a finite direct ordinary-game regression; the complexity proof is analytic.


[Compiled proof PDF](proof.pdf) · [Independent root regression replay](independent-root-replay.txt).
