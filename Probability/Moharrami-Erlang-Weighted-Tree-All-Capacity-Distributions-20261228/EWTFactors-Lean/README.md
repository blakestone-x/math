# EWTFactors: exact survival-map, path-exponent and harmonic-tail factors

## Mathematical scope and source

Moharrami, Subramanian, Liu and Sundaresan, *The Erlang Weighted Tree, A New Branching Process*, arXiv:2002.03993v5, §4 Q3–4, Theorem 5.2 and Theorem 5.6; source finite mean and positive-exponential-moment assumptions are not silently imposed in the new all-capacity manuscript and growth companion. The finite-mean giant/survival/growth results of He WRS-P012243-v1 and the existing internal antecedents are credited. The two new manuscripts extend to arbitrary finite-a.s. positive integer capacities, including infinite mean, via the min-kernel spectral criterion and the exact generation-moment path integral. This module verifies **load-bearing analytic and finite combinatorial identities** in these manuscripts, not the whole infinite branching-process, operator spectral, random-graph or regular-variation limit theorem.

### 1. Uniform strict offspring survival gap and gamma linearization

The actual scalar function is F(m,t)=1−(1−t)^m, 0≤t≤1. Checked: monotonicity, nonnegative and ≤1, union/product addition and one-offspring recurrence, radial concavity r F(m,t)≤F(m,rt), and the two-block strictness inequality
[
 F(a+b,rt)-r F(a+b,t)\ge r(1-r) F(a,t)F(b,t),
]
for arbitrary nonnegative integer a,b and 0≤r,t≤1. The proof uses only the exact scalar product recurrence and radius scaling, avoiding introducing an unspecified binomial probability model. The elementary exponential lower bound F(m,t)≥1−exp(−mt) and m≥2 imply a uniform inequality on the heavy sector m t≥b≥0:
[
 F(m,rt)-r F(m,t)\ge r(1-r)(1-e^{-b/3})^2.
]
The coefficient on the right is strictly positive for 0<r<1 and b>0. This is exactly the key inequality for comparison of two nonzero infinite-mean fixed points on the manuscript's good Gamma sector. The splitting proof uses a=⌊m/2⌋ and c=m−a, both ≥m/3, valid including m=2.

The module also checks F(m,u)≤m u, strict for m≥2 and 0<u≤1, and actual gamma density algebra. Let p_n(z)=e^{-z}z^n/n!, which is the Gamma(n+1,1) density at positive z and also the Poisson(z) mass at n. Then
[
 (m+1)p_{m+1}(z)=z p_m(z)
]
and
[
 p_{m+1}(z)F(m+1,u)\le p_m(z)(zu),
]
strict when m≥1 and u>0. With manuscript capacity k=m+2, these precisely express conversion from nonlinear survival-map integrand to linear min-kernel term for H(z)=zu. Integration, Hilbert-space comparison and global fixed-point proof remain prose.

### 2. Exact dyadic path exponent, all lengths and all configurations

The source's actual generation-integrand factor indices for nonempty list of levels r_1,…,r_l are
[
 r_1,\max(r_1,r_2),\ldots,\max(r_{l-1},r_l),r_l.
]
They form the computed recursive list pathFactors 0 l of length l+1, including two distinct terminal factors when length is one. The proof checks exact level-set run identity: for every integer j>0, the count of these factor indices ≥j equals the number of vertex levels ≥j plus the number of contiguous maximal nonempty runs of levels ≥j. Every list is allowed, including nonmonotone configurations.

A second exact alternative proof uses the total positive rises V of the levels from starting boundary zero:
[
 \sum\text{factor indices}=\sum_i r_i+V,\qquad V\ge R
]
when R occurs as a level. The actual exponent of 2 in the dyadic term is F_α(r)=∑r_i−α∑factor indices = (1−α)∑r_i−αV. If all r_i≤R and R occurs, the sharp strict-subcritical bound is F_α≤[(1−α)l−α]R for α∈[0,1], while α≥1 gives F_α≤−αR. For α>l/(l+1), the explicit positive exponential-decay coefficient exists. If some m occurs in the list, then ∑r_i+(R−m)≤lR, and at critical α=l/(l+1)
[
 F_α(r)\le -(R-m)/(l+1).
]
This is precisely the summability-driving off-diagonal gap in the analytic proof, not merely an illustrative special case. All-equal lists achieve F_α=[l−α(l+1)]R exactly, and below threshold that coefficient is strictly positive. Potter bounds, dyadic integral comparability, and series summability with slowly varying factors remain prose.

### 3. Exact harmonic-tail Poisson series

For the explicit capacity tail P(D≥n+2)=c/(n+1), the interior acceptance probability is
[
 B(t)=\sum_{n=0}^\infty p_n(t)\frac{c}{n+1}
       =c\frac{1-e^{-t}}{t}.
]
The actual infinite series is defined and verified over real numbers, using the Mathlib exponential power series, factorial recurrence, summability, and the exact shifted summation. The Poisson weights are nonnegative for t≥0 and have sum one. The harmonic weighted series is summable for c,t≥0; equality holds for all nonzero real t (probabilistic interpretation t>0). For c,t>0, checked 0<t B(t)<c and checked via actual filter convergence t B(t)→c as t→∞. These are exactly the strict homogeneous-Hardy comparison and limiting coefficient inputs; spectral norm 4c, nonattainment and population consequences are not separately Lean-verified.

## Pinned reproducible isolated proof

Rename these files to `EWTFactors.lean`, `Check.lean`, `build.sh` in one directory. Use Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and the nine prebuilt dependency libraries pinned in the build wrapper, including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run:

```sh
LEAN_BIN=/path/to/lean EWTFACTORS_DEPS=/path/to/.lake/packages bash build.sh
```

The shell wrapper enforces compiler/dependency commits, isolated fresh proof object and separate importer. Public CI is not claimed.

Exact SHA-256:
- EWTFactors.lean 20452 B e4198737fc9a5e15b6430bcd46b2e75eae6e18a8feb1dc97d4fea5cdab5a6b5b
- Check.lean 4018 B fc62805840d8c2ab4fb0c53d0559fd379c883233b945cc913a7eeff95a83ff50
- build.sh 1632 B b15b04e5e0dc88bb2d236b20b91491c8afeafdf0ea8aa857634d6d0ccf4046c7

Author isolated module and importer EXIT0/EXIT0; 110 axiom reports for 55 distinct declarations. 44 standard full [propext, Classical.choice, Quot.sound], 4 [propext, Quot.sound], 3 [propext], 4 axiom-free. No warnings, errors, admissions, sorry, native_decide, custom or untrusted axioms. Exact author replay log SHA-256 00baef38c2627e1f98adee333b9b771055c56f74a18467b54aeb8ce8d00e1ff5. Independent root replay separate and pending at author freeze.

Independent fresh root module and importer passed 110 reports (88 standard full,8 propext/Quot.sound,6 propext,8 axiom-free), zero warnings/errors. [Replay log](root-replay.log), SHA256 `33cb9e9abbabaaeb210cd9dcafb0704c15afe35b84be9bc77180491dc60ebb88`.
