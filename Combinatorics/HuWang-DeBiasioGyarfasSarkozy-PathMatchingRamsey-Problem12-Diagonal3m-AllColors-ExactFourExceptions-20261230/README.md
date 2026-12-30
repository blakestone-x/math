# Diagonal path-matching Ramsey numbers divisible by three

This settles the remaining diagonal case of DeBiasio–Gyárfás–Sárközy Problem 1.2, as restated in Hu–Wang arXiv:2612.46101v1.

For m,r ≥ 2, put A=m−1, and let N(d) be the least integer n ≥ 2 with C(n,2)>d. Then

R_PM(r,3m) = rA + max{N(r), N(r−1+C(3A+2,2))−A} + ε,

where ε is **1 only for (m,r) = (2,11), (2,18), (3,27), (3,38)**, and zero otherwise.

The argument uses the exact one-core reduction of DeBiasio–Gyárfás–Sárközy, explicitly credited, combines weighted uncovered-incidence and duplicated-edge bounds, and resolves all actual maximum budgets at least 30 analytically. The remaining budgets 1–29 are handled by the attached finite exact checker. It enumerates 320 candidate partitions, with 13 requiring full incidence-class recursion; nine are impossible and four give the stated exceptions.

Run with Python 3:
```sh
python checker.py
```
The complete expected output is `EXPECTED_OUTPUT.txt`. The checker uses no external packages.

As an additional robustness check, disable just the initial F-prune:
```sh
sed 's/if F>0 and T+x<=3\*a:continue/if False:continue/' checker.py | python -
```
This enumerates 17,159 candidate partitions and produces the same thirteen exact recursion cases and exactly the same four exceptions.

The result extends Hu–Wang's large-r formula to every remaining diagonal case. It does not assert a new off-diagonal formula.
