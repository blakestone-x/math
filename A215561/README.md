# Late-growing multiset permutations

A215561 asks how often a shuffled multiset stays below its average prefix sum. For each fixed alphabet size $r\ge2$ and $k$ copies of each letter, Kotešovec's conjectured row asymptotic holds. Its constant is an explicit algebraic number. [Manuscript](excursions.pdf) · [LaTeX](excursions.tex) · [Original entry](https://oeis.org/A215561) · [Independent earlier Lean submission by Air-crypto](https://github.com/lefttosolve2/open-math-agents/pull/117245)

For letters with centered integer increments $d_i$ and multiplicities approaching positive frequencies $q_i$, let $p=\exp(-\sum_{m\ge1}\Pr_q(S_m=0)/m)$, where $S_m$ is the corresponding independent walk. A uniformly shuffled word of length $N$ and total increment zero stays nonpositive with probability asymptotic to $1/(Np)$. Among words that do, the limiting probability of exactly $j$ returns to zero is $jp^2(1-p)^{j-1}$, including the last return. The proof permits the content frequencies to vary with $N$.

For the fourth row the root formula simplifies to
$$
c(4)=\frac{\sqrt 2}{1+\sqrt5+\sqrt{2+2\sqrt5}}.
$$
Indeed $Q_4=(z-1)^2z^2((z+z^{-1})^2+2(z+z^{-1})+2)$. For the outside root with $z+z^{-1}=-1+i$, write $M=|z|^2$. Taking real and imaginary parts gives $1/(T+2)+1/(T-2)=1$ with $T=M+1/M>2$. Thus $T=1+\sqrt5$ and $c(4)=1/(\sqrt2 M)$.

Run `python3 -B verify.py` with GCC or Clang for the full 120-entry table, or pass the OEIS b-file to compare each index and value directly. The program also tests the formal cycle identity on 83 balanced contents and 210 exact return counts. [Verifier](verify.py) · [Prefix counter](table.cpp) · [Output](verification.txt) · [Published table](https://oeis.org/A215561/b215561.txt)
