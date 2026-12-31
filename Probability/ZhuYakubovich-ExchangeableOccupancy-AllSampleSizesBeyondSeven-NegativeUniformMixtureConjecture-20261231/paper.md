# Uniform-support mixtures do not describe exchangeable occupancy laws for any sample size at least six

Blake Stone — 31 December 2026

## Abstract

Theodore Zhu's original conjecture on the distribution of the number of distinct observations in an exchangeable sample was disproved at sample size seven by Yuri Yakubovich, and the author's subsequent dissertation also records a sample-size-six counterexample. The dissertation leaves the general negative assertion for all larger sample sizes conjectural. We prove it for every n>=8 using only four atoms: take three equal large atoms and a sufficiently small fourth atom. A signed Stirling-number occupancy statistic separates the resulting iid occupancy law from every mixture of discrete uniform laws. The sign reduces to a ratio of elementary Stirling numbers, which we establish uniformly beyond a finite four-case calculation. In particular this resolves the entire negative half of the revised conjecture, when combined with the previously recorded n=6,7 cases. The conjectural positive cases n=4,5 are not addressed.

## 1. Exact source and statement

Let K_n be the number of distinct values in the first n terms of an infinite exchangeable sequence of real random variables. Write v_{n,m} for the distribution of K_n when the sequence is iid uniform on an m-element support, and v_{n,infty} for the point mass at n, from a nonatomic distribution. Define H_n to be the convex hull of all these distributions for m in {1,2,...,infty}.

In Zhu [1], Conjecture 2(ii) asks whether H_n is exactly the set of possible K_n laws. The later dissertation [2, Chapter 2, p. 8 and §2.3] explicitly records the independent earlier n=7 negative answer from Yakubovich [3, unpublished 2021], then gives a counterexample for n=6. The revised conjecture posits equality for n=4,5 and failure for all n>=6. The discussion after the n=6 example reports computational evidence for larger n, rather than a proof for all n.

**Theorem.** For every integer n>=8, there is an iid law on exactly four atoms for which the law of K_n is not in H_n. In fact, the family
\[
 (p_1,p_2,p_3,p_4)
 =\left(\frac{1-\varepsilon}{3},
         \frac{1-\varepsilon}{3},
         \frac{1-\varepsilon}{3},\varepsilon\right)
 \tag{1}
\]
gives a counterexample for every sufficiently small positive epsilon. A rational value of epsilon depending explicitly on n is specified below.

Consequently, together with the dissertation's recorded n=6 and Yakubovich n=7 cases, the uniform-support convex-hull description fails at every n>=6. We prove the entire previously unresolved larger-n range, not a new claim of first failure at n=6 or n=7. Iid laws are a subclass of infinite exchangeable laws, so they suffice for this negative result.

## 2. A separator on occupancy laws with bounded support

Denote by S(n,r) the Stirling number of the second kind. For any m<infty and 1<=r<=n, counting set partitions of the n labelled draws into r nonempty groups and assigning distinct support labels to the groups gives
\[
 v_{n,m}(r)=\frac{S(n,r)(m)_r}{m^n}
 =\frac{S(n,r)r!\binom mr}{m^n},
 \tag{2}
\]
where (m)_r is the falling factorial (zero if r>m).

For any fixed n>=8 and a distribution vector u=(u_1,...,u_n) define the linear statistic
\[
 L_n(u)=\sum_{r=1}^4
         \frac{(-1)^{r-1}u_r}{(r-1)!\,S(n,r)}.
 \tag{3}
\]
Its coefficients have absolute value at most one, so on probability vectors |L_n|<=1.

For m between 1 and 4, (2) gives
\[
 L_n(v_{n,m})=\frac1{m^n}\sum_{r=1}^m
       (-1)^{r-1}r\binom mr
 =\begin{cases}1,&m=1,\\0,&2\le m\le4.\end{cases}
 \tag{4}
\]
For m>1, the alternating binomial sum vanishes by differentiating (1-z)^m at z=1; for m=1 it equals one directly. The nonnegativity in (4) is enough for our argument.

Indeed any distribution in H_n that is supported on {1,2,3,4} can use only m<=4 uniform-support laws in its convex decomposition. Every uniform law on m>=5 and also the nonatomic limit m=infty has a strictly positive probability of observing at least five distinct values when n>=5: for finite m there is positive probability of the first five draws taking five different labels. A nonnegative mixture with a positive weight on any such law therefore cannot be supported on {1,2,3,4}. Thus L_n is nonnegative on the entire portion of H_n with this support. The same conclusion holds even for arbitrary probability mixtures of all the uniform-support laws: an integrable nonnegative random variable that is strictly positive wherever m>4 can have expectation zero only if those values have mixture mass zero. In particular there is no loophole involving infinitely many mixture components.

For clarity, H_n is already closed: its generating set is compact (the sequence of v_{n,m} converges to v_{n,infty}), and the convex hull of a compact set in finite-dimensional Euclidean space is compact, by Caratheodory's theorem. Thus this support obstruction also excludes its closure. We will exhibit an occupancy law supported on {1,2,3,4} with strictly negative L_n.

## 3. The small-atom perturbation

Consider iid sampling from the four-atom family (1), with epsilon in [0,1). Let u(epsilon) be the occupancy law and let D count how many of the n draws use the fourth, small atom. Then D has the binomial Bin(n,epsilon) law.

Conditional on D=0, all draws are independently uniform on the first three atoms, and the occupancy distribution is v_{n,3}, having L_n=0 by (4). Conditional on D=1, the one small-atom draw adds exactly one distinct value and the remaining n-1 draws are independently uniform on three atoms. Relative positions of the rare draw are immaterial for K_n; this conditional distribution follows from the independent per-draw small/large choice. Thus the L_n value of the conditional occupancy law for D=1 is
\[
 A_n=\frac1{3^{n-1}}\sum_{h=1}^3
      (-1)^h\binom3h\frac{S(n-1,h)}{S(n,h+1)}
     =\frac{B_n}{3^{n-1}},
 \tag{5}
\]
where
\[
 B_n=-3\frac{S(n-1,1)}{S(n,2)}
       +3\frac{S(n-1,2)}{S(n,3)}
       -\frac{S(n-1,3)}{S(n,4)}.
 \tag{6}
\]
To derive (5), use r=h+1 in (3) and insert
v_{n-1,3}(h)=S(n-1,h)h!binom(3,h)/3^{n-1}.
The h! cancels the (r-1)! denominator.

The key is B_n<0 for every n>=8. Once this is proved, the slope of L_n(u(epsilon)) at epsilon=0 is n A_n<0, since the probability of D>=2 is O(epsilon^2). We will also give an explicit rational choice with a quantitative negative bound, avoiding any reliance on a numerical derivative or unspecified sufficiently small parameter.

## 4. Sign of the Stirling expression for all n>=8

For n=8,9,10,11, the precise values of (6), computed by the integer Stirling recurrence S(a,b)=b S(a-1,b)+S(a-1,b-1) with S(0,0)=1 and the standard zero values, are

| n | B_n (exact) |
|---:|---:|
| 8 | -6991/1419606 |
| 9 | -19291/1902725 |
| 10 | -27260315/2168000282 |
| 11 | -15404593/1170678575 |

For explicit reproducibility, one may instead use the elementary identities (from inclusion-exclusion over the target labels)
\[
 S(N,1)=1,\quad S(N,2)=\frac{2^N-2}{2},\quad
 S(N,3)=\frac{3^N-3\,2^N+3}{6},\quad
 S(N,4)=\frac{4^N-4\,3^N+6\,2^N-4}{24}.
 \tag{7}
\]

For all n>=12 we prove a stronger inequality, namely that the last ratio in (6) is more than three times the middle ratio. These ratios are positive. Write
\[
 R_n=\frac{S(n-1,3)S(n,3)}
            {S(n,4)S(n-1,2)}.
\]
By (7),
\[
 \begin{aligned}
 S(n-1,3)&\ge \frac{3^{n-1}}6
             \left(1-3(2/3)^{n-1}\right),\\
 S(n,3)&\ge \frac{3^n}6
             \left(1-3(2/3)^n\right),\\
 S(n,4)&\le \frac{4^n}{24},\qquad
 S(n-1,2)\le 2^{n-2}.
 \end{aligned}
\]
For the third bound, the number 24 S(n,4) counts surjections onto four elements and is at most the number 4^n of all functions. All quantities used in the lower bounds are positive for n>=12. Hence
\[
 R_n\ge \frac89\left(\frac98\right)^n
          \left(1-3(2/3)^{n-1}\right)
          \left(1-3(2/3)^n\right).
 \tag{8}
\]
The right-hand side is the product of positive increasing factors in n for n>=12. At n=12 it is strictly greater than three. For example the exact integer comparison after clearing its positive denominator is
\[
 8\,9^{12}(3^{11}-3\cdot 2^{11})(3^{12}-3\cdot2^{12})
 -27\,8^{12}3^{23}
 =25909654420421351264088>0.
\]
Thus R_n>3 throughout this range, equivalently
S(n-1,3)/S(n,4)>3 S(n-1,2)/S(n,3).
The remaining first term of (6) is strictly negative. This proves B_n<0 for every n>=12, and the four rational base cases complete all n>=8.

No asymptotics in n are required for the conclusion.

## 5. Explicit rational family and contradiction

Set a=|A_n|, which is positive by the preceding section and at most one because A_n is the value of L_n on a probability vector. Choose
\[
 \varepsilon_n=\frac{|A_n|}{2(n-1)}
              =\frac{|B_n|}{2(n-1)3^{n-1}}.
 \tag{9}
\]
This is a positive rational number at most 1/[2(n-1)]. More generally the following estimate works for every 0<epsilon<=epsilon_n.

By Bernoulli's inequality,
(1-epsilon)^{n-1}>=1-(n-1)epsilon>=1/2.
The probability that the binomial rare count D is at least two is at most binom(n,2)epsilon^2, by the union bound over pairs of draw indices. Since L_n has absolute value at most one on every conditional occupancy law, the contributions of the three cases D=0, D=1, D>=2 give
\[
 \begin{aligned}
 L_n(u(\varepsilon))
 &\le -n\varepsilon(1-\varepsilon)^{n-1}a
                   +\binom n2\varepsilon^2\\
 &\le -\tfrac12 n\varepsilon a
                   +\tfrac12 n(n-1)\varepsilon^2\\
 &\le -\tfrac14 n\varepsilon a<0.
 \end{aligned}
\]
The last inequality follows from (n-1)epsilon<=a/2. This rigorous estimate is uniform over the stated interval of perturbations, with no unresolved remainder term.

But u(epsilon) is supported on {1,2,3,4}, being the occupancy law of a four-atom distribution. Equations (3) and (4) showed L_n is nonnegative on every such law in H_n, because a mixture cannot hide its positive mass above four. The strict negative value therefore proves u(epsilon) is not in H_n, for every n>=8 and every 0<epsilon<=epsilon_n. This supplies an explicit rational iid witness and a strictly separating statistic on the pertinent face of the probability simplex.

## 6. Scope and context

The mechanism is a single rare atom added to a discrete uniform background, but the choice of three background atoms and the sign comparison of Stirling ratios work for *every* sample size n>=8. The existing dissertation and Yakubovich counterexamples cover n=6 and n=7, respectively. Thus the full negative half of the revised conjecture is settled when these are taken together. The large-n proof does not depend on those finite counterexamples or on any conjectural pattern of facets.

We do not assert a new original disproof of Zhu's conjecture, whose first negative instance is explicitly credited to Yakubovich, nor a first result at n=6, which the dissertation already treats. The discrete-uniform extreme-point result for arbitrary n is also already due to Yakubovich and is not part of our novelty claim. The open positive cases n=4 and n=5, and the more comprehensive characterization of all possible K_n laws in those and higher dimensions, are not settled here.

## References

[1] Theodore Zhu, "The distribution of the number of distinct values in a finite exchangeable sequence", Electronic Journal of Probability 27 (2022), 1–25, DOI https://doi.org/10.1214/22-EJP815 ; initial version https://arxiv.org/abs/2103.07518 (Conjecture 2(ii), printed p. 2).

[2] Theodore Zhu, *Some Problems on the Convex Geometry of Probability Measures*, University of California, Berkeley dissertation, Chapter 2, especially printed pp. 8, 19–23, revised conjecture and finite counterexamples. Full primary text: https://escholarship.org/content/qt8001f519/qt8001f519_noSplash_f6aa1c07889b907c7801a1bd12785354.pdf . The direct source reports that (ii) should hold for n=4,5 and fail for all n>=6, and its §2.3 describes negative n=6,7 and computational larger-n evidence.

[3] Yuri Yakubovich, "On the distribution of the number of distinct values in a finite sample", unpublished (2021), as explicitly reported in [2, reference 77 and §2.3]. The primary unpublished manuscript was not separately accessed; credit for the extreme-point theorem and n=7 counterexample is based on the author's dissertation's detailed account.
