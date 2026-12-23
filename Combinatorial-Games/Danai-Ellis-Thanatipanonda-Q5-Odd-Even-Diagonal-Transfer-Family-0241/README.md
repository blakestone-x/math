# Exact Grundy values and primitive periods of an odd/even transfer family

Danai–Ellis–Thanatipanonda, arXiv:2602.14325 §10 Question 5, ask why their four-move game has diagonal period (5,4), and for a class exhibiting similar behavior. We prove a full formula for the family with signed moves (0,−b),(−c,0),(−ac,−b),(−βc,b), odd a≥3, positive even β<a, c,b positive integers. All nonnegative period vectors are precisely multiples of ((a+β)c,2b); the source example is (a,β,c,b)=(3,2,1,2). This resolves the particular example and gives an infinite class, not an exhaustive classification of every similar game or the separate horizontal Conjecture 8.3.

Status: independent internal cold proof audit and exact replay PASS; no external peer review or formalization. Eight affine threshold-gap/parity regimes reduce the unbounded mex check to 1,160 symbolic cases, all exact. Separate 399,300 ordinary Grundy entries replayed. Run `python3 checker.py`; read proof.tex for exhaustiveness proof. This stronger family includes the narrower consecutive odd-a case.


[Compiled paper PDF](proof.pdf) and [root exact replay](independent-root-replay.txt).
