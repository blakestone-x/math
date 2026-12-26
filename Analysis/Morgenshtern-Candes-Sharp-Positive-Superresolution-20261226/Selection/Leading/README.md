# Leading constants for stable selections of positive measures

**26 December 2026 · proposed proof and continuation record**

[14-page paper](paper.pdf) · [Editable source](paper.tex) · [Full-cone audit](REVIEW.md) · [Follow-up](FOLLOWUP.md) · [Initial power estimates](../README.md)

Given the first few moments of a nonnegative distribution, many different distributions may have exactly those moments. How stably can we choose one, as measured by the higher moments it predicts? This paper optimizes over all exact positive choices, including choices depending on the target degree \(H\). All results below use the duals of full polynomial supremum norms. They concern fixed input degree as \(H\) increases.

## Main claims

* For trigonometric input through \(r\), write \(j=2r-1\). The optimal Lipschitz constant is asymptotic to
\[
 \frac{(2H)^j}{j!}\left(\frac{j}{j+1}\right)^{j/2}\frac1{\sqrt{j+1}}.
\]
Removing a maximal uniform background and keeping the unique boundary residual is asymptotically optimal on both the full cone and the probability slice.
* For ordinary moments through \(n\ge2\) on \([-1,1]\) put \(j=n-1\). The optimal constant on the full cone is asymptotic to \(4^j\delta_n H^{2j}/(2j)!\), where \(\delta_n(1+\delta_n)^j=j^j/n^n\). A mixture of arcsine and endpoint measures attains the leading term. The pure arcsine reference gives a strictly larger constant.
* With total mass fixed to one, replace \(\delta_n\) by \(j^j/(2n^n)\). Every reference supported on both endpoints alone attains this leading term. No fixed full-support reference attains it. At \(n=2\) the two optimal coefficients are \(\sqrt2-1\) and \(1/4\).

The comparison is with all selections on the specified domain, with no regularity imposed. The result does not assert exact equality at finite \(H\). In fact the full-cone uniform selection on the circle at \(r=1\) has constant at least \(H+1/160\) for \(H\ge2\), as shown in the [audit](REVIEW.md).

## Proof and checks

[Hermite interpolation](interpolation.tex) expresses the norm exactly for full-support references. For any selection the boundary forces a quotient norm lower bound from moving the support and masses. The leading term comes from total coalescence on the [circle](circle.tex) and coalescence at either [interval endpoint](interval.tex). For [probability measures](probabilities.tex) quotient further by constants. The optimal interval reference now lies on the boundary, where the dual normalization can be singular. Interpolate using one extra endpoint at a time and combine the two interpolants with nonnegative weights. This controls the singular limit.

The [earlier review](REVIEW.md) and [follow-up](FOLLOWUP.md) concern the full cone. The [fixed-mass review](sr-review-probability-slice.md) gives an independent argument and identifies the classical upper principal representation at odd input degree. The follow-up includes literature limitations. The finite-face geometry and classical representing measures are prior mathematics. Priority for the quantitative minimax formulas remains open. There is no outside peer review or formal verification here.

Run in this folder with TeX Live and standard Python 3.

```sh
latexmk -pdf -halt-on-error -outdir=build paper.tex
python3 verify.py | diff -u checks.txt -
```

[The finite checks](checks.tex) verify circle columns through \(r=8\), interval columns and two-point lower bounds through \(n=10\) by rational arithmetic. Only the displayed decimals are rounded. Next determine whether the quotient lower bound is the exact finite-\(H\) optimum over arbitrary selections. The first case to resolve is the disk of circular first moments. Distinguish the full cone and fixed-mass domain. Follow the root instructions for publication.
