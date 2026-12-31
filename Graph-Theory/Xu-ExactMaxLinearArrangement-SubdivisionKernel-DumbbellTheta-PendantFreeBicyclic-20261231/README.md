# Exact maximum linear arrangements of subdivided cores

A finite endpoint-sign formula compresses every subdivision path into an exact imbalance histogram. For a multigraph core of e edges the maximum linear arrangement value is the maximum over at most 4^e sign choices, with polynomial arithmetic in the core size and the bit lengths of the path lengths.

The resulting closed formulas solve Meiping Xu's Open Problem 9.3 (every dumbbell) and extend his theta result to every simple theta graph. They also prove the pendant-free part of Lluis Eriksson's bicyclic minimality conjecture, including the all-order value of the previously proposed extremal two-triangle dumbbell and every equality case in that class.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Exact checker](check.py) · [Replay](check.log)

Run `python3 check.py` from this directory. No third-party Python libraries are required. The unrestricted leaf-bearing bicyclic conjecture remains open in this note. Figure-eight formulas, the earlier biregular counterexample, and level-signature antecedents are credited to their sources.
