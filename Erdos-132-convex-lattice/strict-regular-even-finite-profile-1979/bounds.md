# Absolute integer bounds for a strict regular even diameter layer

The definitions, hypotheses and notation are those of the [profile theorem](theorem.md), including $k=2h\ge6$ and $r>1/2$. Suppose the diameter is the only rare length. The saturated pair of gaps in §1 supplies a cut, so the open-cut conclusion of [1957, Theorem B](../sharp-chain-angular-rigidity-1957/theorem.md) applies. Its $W=n-|B|$ is exactly $2h+i$. Using $0\le i\le h-1$, we obtain
\[
 \begin{split}
 (2h-2)q+2h+3&\le n\le W+32\lfloor W/2\rfloor-4\\
              &\le U(h):=3h-5+32\lfloor(3h-1)/2\rfloor
                  \le51h-21.
 \end{split}
\]
The first inequality is the strict lower bound on $n$ in (1) of the profile theorem, using integrality.

Now $q\ge(h-3)/2$ by the same (1). Thus $h^2-2h+6\le n$, implying $h^2-53h+27\le0$. This excludes $h\ge53$. At $h=52$ we would have $q\ge25$ and $n\ge2657>2615=U(52)$, also impossible. Hence
\[
                     h\le51,\qquad k\le102,\qquad n\le U(51)=2580.
\]
Finally $q\le(49h-24)/(2h-2)$, decreasing for $h\ge3$ and starting at $123/4$. Thus $3\le q\le30$.

The integer inventory in `verify.py` keeps all these necessary conditions with the individual $i$ and also uses $b\le kq$. It counts parameter tuples only. It does **not** imply that a surviving tuple has a geometric realization, nor reduce the search over coordinates to a discrete problem. No restrictions on the sites outside $A\cup B$ are added. This result does not include the square case or a non-strict lens.

## Reproduction

Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). Only the Python standard library is needed. The angle guards and finite arithmetic checks are auxiliary to the analytic proof. They use exact rational or integer operations, with the elementary inequality $\pi<22/7$.
