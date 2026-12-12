# One-file proof of the seventh-term reversal

[Python certificate](pair.py) · [Expected output](pair.txt)

This verifies a negative answer to the question of [Nathanson and O'Bryant, p. 3](https://cs.uwaterloo.ca/journals/JIS/VOL27/OBryant2/obryant4.pdf#page=3), repeated in [O'Bryant, §7](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v32i2p39/pdf/#page=12). Start from zero and repeatedly append the least larger integer preserving uniqueness of the sums of $h$ members, up to permutation and allowing repetition. Subscripts count positive terms.

$$
\gamma_7(245)=14\,981\,306\,408\,989
>14\,962\,890\,868\,513=\gamma_7(246).
$$

Run `python3 pair.py` with Python 3. The two proposed rows are in the file. It verifies all twelve successive choices after 1 from the definition, using no external data, formulas, solvers or third-party packages. It shares the box method of the C++ generator. This calculation by itself makes no claim about earlier or later orders.

## The test at one point

Assume the previous positive terms $w_0=1,\ldots,w_s$ are correct. By canceling common terms, a candidate $x>w_s$ fails exactly when

$$
mx=\sum_i d_i w_i,\qquad m\ge1,\qquad
\sum_i (d_i)_+\le h,\qquad \sum_i (-d_i)_+\le h-m,
$$

where $a_+=\max(a,0)$. Equal multiplicities of $x$ would contradict the earlier uniqueness after padding with zeros. Conversely separate signs, add $m$ copies of $x$ to the negative side and pad both sides with zeros. See [O'Bryant, §3](https://arxiv.org/pdf/2312.10910). For the proposed next term $y$, try every positive $m\le\lfloor hw_s/y\rfloor$. Larger multiples cannot occur.

## Certifying many exclusions at once

For nonnegative integer widths $a_i$, consider all $x+\sum_i t_iw_i$ with integers $0\le t_i\le a_i$. A representation of $mx$ extends to the entire box by taking $d_i+mt_i$ as coefficients if

$$
\sum_i(d_i+ma_i)_+\le h,\qquad \sum_i(-d_i)_+\le h-m.
$$

The two costs attain their maxima at opposite corners. With zero widths this test is exact at a single point.

The recursive function `fits` starts with value $v=mx$ and remaining budgets $P=h$ and $N=h-m$. When the largest remaining weight is $w_i$ with $i>0$, the lower weights can contribute only between $-Nw_{i-1}$ and $Pw_{i-1}$ to $v$. Hence every possible choice $d=d_i$ satisfies

$$
\max\!\left(-N,\left\lceil\frac{v-Pw_{i-1}}{w_i}\right\rceil\right)
\le d\le
\min\!\left(P-ma_i,\left\lfloor\frac{v+Nw_{i-1}}{w_i}\right\rfloor\right).
$$

Try all such integers, subtracting $dw_i$ from $v$ and charging $(d+ma_i)_+$ and $(-d)_+$ to the two budgets. At $w_0=1$ the last coefficient is forced to be $v$. The test is then $-N\le v\le P-ma_0$.

The function `blocks` partitions the $y-w_s-1$ smaller candidates beginning at $w_s+1$. At weight $w_i$ write the number of remaining offsets as $q w_i+r$, with $0\le r<w_i$. Use a digit range from $0$ to $q-1$ with lower offsets $0,\ldots,w_i-1$, then a fixed digit $q$ with lower offsets $0,\ldots,r-1$. Skip empty pieces and descend to weight one.

The function `cover` tries $m=1,2$ on each box. If neither works, bisect a longest digit interval and verify both halves. An unresolved singleton raises an exception. Thus the use of two multiplicities to exclude smaller candidates needs no assumption of completeness. At the proposed term the test uses every feasible multiplicity. The output counts successful boxes under each multiplicity, which does not imply that every box recorded under two needs two copies at every point.
