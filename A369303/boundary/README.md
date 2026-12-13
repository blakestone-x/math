# Later clean records and guaranteed holes at the first crossing

**13 December 2026 · AI-assisted proof proposal · The leading-8 bit is open**

[Twelve-page proof](proof.pdf) · [LaTeX source](proof.tex) · [All exact bounds and terminal bands](verification.txt) · [Distances from checkpoint 15](progress.txt)

Scott R. Shannon’s [A369303](https://oeis.org/A369303) has a [seed-independent eventual bit](../stabilization/README.md). The decision asks whether any earlier hole remains when the output **equals** $8T$. The first output **at least** $8T$ is a different event.

## Exact progress

The eight [previous states](../exchange/README.md) advance by **41,707,605,252,385,401,166,641,012,112** further choices in aggregate. The proof forces exact endpoints across the intervening contacts. It does not enumerate the order of those choices. At each new record $Z$ the last outputs are $Z-1,Z$, all values through $Z$ are used except the individually preserved earlier holes, and nothing higher is used.

The [prior prescription](../symbolic/README.md) used fewer than $10^{28}$ outputs per trial at scale $10^{31}$. The new one uses **fewer than $9\cdot10^{26}$ per trial at scale $10^{29}$**. The active-hole bound before crossing falls from $6\cdot10^{24}$ to $1.9\cdot10^{24}$.

At the first crossing of $B=8T$, every value in

$$[B-95{,}045{,}658{,}763{,}195{,}997{,}638{,}984,B)$$

without a pair $r7$ for $1\le r\le9$ remains unused. There are **10,866,939,237,259,914,118,047** such holes, including **762,499,536,049,318,910,019** that lack 8. These are exact counts for this specified subset. The [transcript](verification.txt) gives the analogous bands at $2T$ through $7T$.

## How the proof works

* [Rank bounds](ranks.py) use the fact that every lower-ranked selector contributes nearly the same number of choices when the leading digit is among the upper selectors. This permits averaging the digit bounds over the lower ranks. A second application with slack handles singleton contact with a doubled digit.
* [Contact bounds](verify.py) follow the last shared choices backwards, enlarging a set of missing selectors up to four times. The factor two applies **only when exactly two pairs can be missing**. With a third pair the new answer can be below its cutoff. The proof uses a factor 14 and additional subintervals for the general case.
* [Decimal recursion](digits.py) keeps exact totals, prefix, suffix and subinterval maxima including after a match. A separate avoidance count uses the true join to identify the terminal holes.

## Audit and replay

With Python 3.10 or later, assertions enabled, and LaTeX for the PDF, run in this directory.

~~~sh
python3 -B verify.py | diff -u verification.txt -
python3 -B progress.py | diff -u progress.txt -
python3 -B check.py | diff -u checks.txt -
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
pdflatex -interaction=nonstopmode -halt-on-error proof.tex
~~~

[Small diagnostics](check.py) compare literal decimal strings, score extrema, restricted alphabets and 35 short artificial histories against the claimed first-crossing obstruction. [Their output](checks.txt) is separate from the main certificate. [Progress accounting](progress.py) uses the old scale to compare like offsets.

## What remains

None of the new clean records is itself the final stop. Full clearance would require at least 762,499,536,049,318,910,019 distinct earlier-output predecessors after the eighth crossing, each either a leading-7 output followed by a singleton 7 or an inherited hole. The total bound on inherited holes alone is too large. The next question is whether enough of those specific transitions are possible before $8T$ appears. The earlier [artificial clearances](../recurrence/proof.tex) show the danger of accepting an arbitrary history in place of the true one. External specialist review and formal verification are pending.
