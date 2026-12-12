# A245212: dyadic exponent 35 with exactly three odd prime divisors

**Theorem (computer-assisted, exact arithmetic).** There is no integer \(n=2^{35}p^bq^cr^d\), with distinct odd primes \(p<q<r\) and \(b,c,d\ge1\), satisfying \(\sum_{e\mid n}e\tau(e)+\sigma(n)=2n\tau(n)\). This is an exclusion for **exactly three distinct odd prime divisors and exactly \(v_2(n)=35\)**. It is not an exclusion for every integer of dyadic exponent 35, and it is not a claim about higher dyadic exponents.

## Exhaustion of the support partition

The [dyadic-35 scope proof](https://github.com/blakestone-x/math/blob/1d3523648e9d3b15355794a3be873c676aef7734/A245212/v2-thirtyfive-scoped.md) fixes \(A=36,\ t=2^{36},\ G=35t+1,\ J=t-1\) and yields the exact ordered support partition. The first excluded ordered triple is \((107,109,113)\), so \(p\le103\); 35 and 36 are not prime, hence neither resonant first-prime case intervenes. The strict nominal integer last bound \(R_0=\lfloor(N-1)/D\rfloor\) in the negative-mixed branch is proved in the [nominal-prime support lemma](nominal-prime-upper-support.md), which treats the sole raw integer endpoint overshoot by an explicit compositeness check. For this argument all bounded support lists are generated symbolically before exact exponent tests.

Every possible solution belongs to one of the following disjoint classes:

| Class | Exact coverage |
|:---|:---|
| Prescribed first prime \(p\le31\) | [Scoped certificate](https://github.com/blakestone-x/math/blob/1d3523648e9d3b15355794a3be873c676aef7734/A245212/v2-thirtyfive-scoped.md). \(p=3,5,7,11,13,17\) are excluded by the first-axis condition. For \(p=19,23,29,31\) the respective \(b\) caps are \(1,1,4,6\), and all prescribed rows are excluded by their exact replay. |
| Upper negative-near, \(R_0\ge5000\) | All **66** pairs in the [negative-near certificate](https://github.com/blakestone-x/math/blob/1d3523648e9d3b15355794a3be873c676aef7734/A245212/v2-thirtyfive-negative-near.md), including the critical \((37,1297)\) only once. |
| Upper positive-near | All **81** pairs by the [positive-near certificate](https://github.com/blakestone-x/math/blob/af414047a0fe6fd30a8b17d92ab10679541b34ee/A245212/v2-thirtyfive-positive-thin.md): 80 remaining pairs plus the earlier critical \((37,1291)\), only once. |
| Upper ordinary positive mixed | All **245** pairs by the [ordinary-positive remainder](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/v2-thirtyfive-ordinary-remainder.md) and its separate four-pair pilot: 241 + 4. |
| Upper negative-mixed fixed, \(R_0<5000\) | All **31,000** fixed ordered triples, below. |

The counts in the middle rows count prime *pairs* with the whole remaining last-prime and exponent domain excluded; they must not be added to the number of fixed ordered triples. The two critical pairs are included in their respective near classes rather than counted as additional cases.

## Exact coverage of the 31,000 fixed triples

| Smallest prime(s) | Fixed triples | Certificate |
|:---|---:|:---|
| \(37\) | 15,903 | [Read-only gap-free union of all 646 exact shards](v2-thirtyfive-fixed-p37-union.md), including all four tranches and the one immutable pilot |
| \(41\) | 4,827 | [All fixed \(p=41\) rows](v2-thirtyfive-fixed-p41-remainder.md) |
| \(43\) | 3,650 | [All fixed \(p=43\) rows](v2-thirtyfive-fixed-p43-remainder.md) |
| \(47\) | 1,949 | [All fixed \(p=47\) rows](v2-thirtyfive-fixed-p47-remainder.md) |
| \(53\) | 1,174 | [All fixed \(p=53\) rows](v2-thirtyfive-fixed-p53-remainder.md) |
| \(59\) | 802 | [All fixed \(p=59\) rows](v2-thirtyfive-fixed-p59-remainder.md) |
| \(61\) | 923 | [All fixed \(p=61\) rows](v2-thirtyfive-fixed-p61-remainder.md) |
| \(67\) | 796 | [All fixed \(p=67\) rows](v2-thirtyfive-fixed-p67.md) |
| \(71,73,79\) | \(390+318+142=850\) | [Intermediate-band completion](v2-thirtyfive-fixed-intermediate-remainder.md) |
| \(83,89,97,101,103\) | \(76+33+11+5+1=126\) | [High-band completion](v2-thirtyfive-fixed-high-remainder.md) |
| **Total** | **31,000** | Exact symbolic partition matched |

The analytic and arithmetic methods in these certificates bound every infinite positive-exponent domain of the listed supports before the finite checks. All cases above are excluded, so **nothing remains outside the 31,000 fixed class within the precise \(v_2(n)=35\), exactly-three-odd-prime-divisor theorem**. Integers with another number of distinct odd prime divisors, or a different dyadic exponent, are outside this theorem. In particular \(2^{35}\) itself does satisfy the identity, as every pure power of two does; this proof must not be described as excluding all \(n\) at \(v_2(n)=35\). No new search in any other scope is asserted.

## Independent coverage verification

The pinned symbolic support checker was independently reproduced: first excluded smallest prime 107, 245 ordinary positive pairs, 81 positive-near pairs, 66 negative-near pairs and 31,000 fixed triples. The last fixed first-prime class, p=37, was independently replayed across all 646 guarded shards. All prerequisite case notes were checked against the scope of the stated theorem.
