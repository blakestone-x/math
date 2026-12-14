# Sources and scope

The proof joins the four exact sources linked in [theorem.md](theorem.md); the overlap window arguments are in the separate cylindrical results, not assumed for arbitrary toroidal lengths. [Takeshita](https://arxiv.org/abs/cs/0601048) and [Boutillon et al.](https://labsticc.univ-ubs.fr/~boutillon/articles/IEEE_COM_spread.pdf) are primary predecessors on toroidal spread and upper bounds, notably exact constructions at lengths (2t^2). Searches on December 14, 2026 did not settle the literature priority of the specific one-site gap. No priority or coding performance claim is made.

Run `python3 -IB verify.py | diff -u replay.txt -`. It tests exact modular constructions for (2\le t\le100). The general proof has no computational premise apart from the published even threshold-four small case in its cited classification.
