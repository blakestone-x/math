# Two more accumulations of sharp exponents

[Manuscript](proof.pdf) · [LaTeX](proof.tex) · [Exact stage table](schedule.tsv) · [Prior table](prior.tsv)

This is an AI-assisted computer-proof proposal for specialist review. Formal verification and priority checks remain open. It concerns a hierarchy of restricted comparisons arising from [Umesh Shankar's 321-avoiding lattice words](https://arxiv.org/abs/2608.30002), equation (7.4) and Conjecture 9.3. See also [Scott Schubr's upper-edge work](https://research.luminaryoddities.org/all-research?edition=1&paper=upper-edge-log-concavity-for-descents-in-three-letter-ballot-words). The argument uses the project manuscripts [S](../six-stages/proof.pdf), [A](../accumulation/proof.pdf), [B](../beyond-omega/proof.pdf) and [T](../second-accumulation/proof.pdf). The PDF links to fixed revisions.

## Proposed result

Starting after the last stage of [T](../second-accumulation/proof.pdf), the unique equality at $\omega\cdot2+45$ is $(44,4)$, giving the sharp exponent

$$
\log_{155/122}\frac{2116563438732809275}{1325539473563033572}
=1.954746313366800\ldots.
$$

The proof classifies every stage through $\omega\cdot4+4$. The successive left limits are $\log_{5/4}(47059375/30353688)$ and $\log_{3/2}(57245/25803)$. At the limit stages themselves the exponent jumps to the value of $(1430,2142)$ and $(22,19)$ respectively.

Read [schedule.tsv](schedule.tsv) by stage. A point is a unique equality. A column or offset has a strict infimum, after which the remaining comparisons on that band are removed. For a stage absent from the table, count earlier table entries **in the same block** as $b$.

* For $\omega\cdot2+n$ with $n\ge45$, use $(44+i+4(i\bmod2),4)$ at $i=n-45-b$.
* For $\omega\cdot3+n$ with $n\ge0$, use $(1430+2i,2142+3i)$ at $i=n-b$.

All five stages of the last block in scope are listed. The rational ratio and base in the table determine each exponent exactly. The displayed decimals are truncated.

## Where the proof needs care

* Ordering the two sequences separately misses 698 upper-offset terms below the first limit. The last enters at $\omega\cdot2+1{,}985{,}454$, less than $3\times10^{-14}$ below the next column value. Pages 3–5 prove the unbounded comparisons and give the finite tests.
* The preceding central estimate at the old threshold does not establish this higher threshold. Pages 6–16 retain additional signed terms, control the atom and orientation estimates, and certify the cover. The main and alternate covers use 1,865,520 and 2,013,777 boxes. The alternate tests the implementation with a different partition and undefined-behavior checks. Both use the same analytic inequalities.
* Direct word counts through row 53, a second logarithm series, interpolation and 500 fair walks are diagnostics. They do not establish an unbounded inequality by finite sampling.

**Open at $\omega\cdot4+5$.** The proof gives strictness for every remaining comparison at $39313/20000=1.96565$. The point $(51,32)$ gives only an upper bound of $1.965654186191136\ldots$. Its sharpness is unresolved.

## Replay

Use 64-bit Linux, GCC with GMP, Python 3.10 or later and Tectonic. Keep assertions enabled. Run the row jobs sequentially with several GiB of RAM. The large row files are regenerable inputs. Reuse matching files if available. Work in a copy since [finite.py](finite.py) regenerates the table.

~~~bash
set -eo pipefail
g++ -O3 -std=c++17 rows.cpp -lgmp -o rows
./rows 285 855 896 > full.txt
./rows 706 238 1088 > wider.txt
g++ -O3 -std=c++17 lower.cpp -lgmp -o lower
./lower 406 202 1216 > lower.txt
sha256sum -c rows.sha256
cp schedule.tsv saved.tsv
python3 -B finite.py | diff -u finite.txt -
diff -u saved.tsv schedule.tsv
python3 -B checks.py | diff -u checks.txt -
g++ -O3 -std=c++17 -ftrapv grid.cpp -o grid
./grid | diff -u grid.txt -
sed -e 's/P=32, H=20, C=160/P=39, H=22, C=192/' -e 's/>B\/120/>B\/135/' grid.cpp > alt.cpp
g++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all alt.cpp -o alt
./alt | diff -u alt.txt -
tectonic proof.tex
~~~

[Row generator](rows.cpp) · [Lower columns](lower.cpp) · [Input hashes](rows.sha256) · [Finite transcript](finite.txt) · [Grid code](grid.cpp) · [Main transcript](grid.txt) · [Alternate transcript](alt.txt) · [Diagnostic code](checks.py) · [Diagnostic transcript](checks.txt)
