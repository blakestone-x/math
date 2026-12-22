# Exact best reachable spread in the doubling game

Primary source Torben Schürenberg and Tom Freudenberg, *Fair balancing of numbers under the doubling rule*, arXiv:2612.34504v1, 21 December 2026, https://arxiv.org/html/2612.34504v1. Section 6, fourth listed open problem (lines 491–493) asks for the smallest difference of max and min reachable from an initial distribution that cannot be made fair. Exact rule: positive initial counts on k fields, choose two counts a≥b≥1, replace by a−b and 2b; zero fields can never recover. Target is any ordering of a distribution. Targeted title/author search on 22 Dec found no other answer to this new question. We credit Theorem 2 and Lemmas 4.3–4.7 of the primary source. This is a direct extension of their constructive tools, not a solution to separate shortest-move complexity questions.

## 1. Full formula

**Theorem.** Let k≥3, positive initial counts d=(d_1,…,d_k), G=gcd(d_1,…,d_k), normalized e=d/G, M=Σ e_i, q=floor(M/k), r=M−kq, o=#odd e_i. Let normalized fair target have r fields of q+1 and k−r fields of q. Its odd count f is r if q even and k−r if q odd. Then the exact minimum reachable difference max d'−min d' is:
- 0 if r=0 and q is a power of 2 (including 1);
- G if r>0 and o≥f;
- 2G otherwise.

In particular every initial distribution on at least three fields can reach spread at most twice its full initial gcd. If it cannot be made fair and its gcd is 1, the optimal spread is exactly two.

**Lower bound.** Every move preserves divisibility by G and divides through by G, so all reachable differences are G times normalized differences. It is enough to consider e with gcd1. Zero-field states cannot have spread 0 or 1 since M≥k, there are at most k−1 positive fields, and therefore a positive field has count≥2. On positive states, spread≤1 forces the unique fair multiset. The source Theorem 2 says such a target is reachable iff the odd parts of gcd(initial) and gcd(target) agree and the target odd count is at most initial odd count. For r=0 the target gcd=q, so equality requires q a power of 2; if q=1 the initial state is already all ones, if q≥2 a power of 2 target has no odd fields. For r>0 target gcd1 and reachability is precisely o≥f; spread0 impossible by divisibility of M by k. This proves both attainments in the first two cases by Theorem 2 and the lower bound 2 in all other cases.

## 2. Construct a near-fair target when the normalized fair target fails

Now assume gcd1, fair impossible. There is at least one odd field. If every field is odd, not all can be equal (equal gcd1 would mean all ones and already fair), so choose two unequal odd counts and perform a move from larger to smaller. Both resulting counts are positive even, leaving exactly k−2 odd fields. The odd gcd invariant and the presence of at least one odd field imply gcd remains 1. Call the resulting number of odd fields o; it satisfies 1≤o≤k−1 and o≡M mod 2. If some even field was present originally, make no initial move. Construct a target multiset of spread≤2 and exactly o odd fields as follows.

* r>0, q even: original fair fails only by o<r. Take o odd fields q+1, (r−o)/2 even fields q+2, and k−o−(r−o)/2 even fields q. All counts≥2 and total M.
* r>0, q odd: fair fails by o<k−r. In this case q≥3: if q=1 then M=k+r and at least k−r initial counts are one, so fair cannot fail. Take o odd fields q, (k−r−o)/2 even fields q−1 and the remaining even fields q+1.
* r=0, q even: equality fails only when q has an odd factor, so q≥6. Here o even since M even. Take o/2 odd fields q−1, o/2 odd fields q+1, and k−o even fields q.
* r=0, q odd: q≥3 because equality with q=1 is already true. Since k−o even and positive, take half of the k−o even fields at q−1 and half at q+1, and take all o odd fields at q.

The displayed multiplicities are nonnegative integers by parity and strict inequalities, and all targets are at least 2. In each construction, after all but one odd target have been retired, the remaining targets consist of one odd count and one or two adjacent even values (even difference 2), with the odd count differing by at most 1 from each even value. This is the structure needed below.

## 3. Reach the target using the source's tools

First retire o−1 odd targets, if o≥2. At least one even field is present and gcd1. The source Lemma 4.7 produces a field Z with exactly two tokens without reducing the odd count or emptying any field. Source Lemma 4.5 permits transferring exactly two tokens from any donor F with count>2 to an odd receiver P, using Z as a measuring cup and returning Z to two, without reducing the odd count or emptying any field.

Assign arbitrary odd fields P to the o−1 designated odd targets one at a time. To lower P to its target, transfer pairs from P to a different unretired odd field, using Z; both counts are odd so no overshoot, and donor remains positive. To raise P to its target, take pairs from any unretired field F other than P,Z with count≥3. There is always such a donor while P is below target: otherwise the total unretired mass is at most current P plus twice the number of other unretired fields, strictly smaller than the prescribed target P plus twice that number and therefore strictly smaller than the sum of its remaining targets, a contradiction. All prescribed remaining counts are≥2. Every cup use preserves parity of the donor and receiver and the cup count. Retire P, never touch it later. There is always another odd field during this process because only o−1 odd fields are retired. At the end the active fields have one odd field, odd total and gcd1 (gcd divides 2 on Z, but is odd). Z is a power-of-two field. When o=1, omit these operations; the active full state already has odd total and gcd1, though a power-of-two count need not yet be present.

We next need a retirement algorithm for a lower even target L when the active target contains one odd value O∈{L−1,L+1}, and all remaining even targets are either L or L+2. If all even targets are equal (no split), go directly to fair completion below. Otherwise there is at least one L and one L+2; the active field count k'≥3. The active total is at least k'L−1. By source Lemma 4.6, using gcd1 and odd total, obtain a one-token field P without emptying any field. Let U,V be the two largest other active fields, U≤V. If U<L, all other k'−3 counts are at most L−1, so U+V≥k'L−2−(k'−3)(L−1)=3L+k'−5≥3L−2. Repeatedly have V pay U, doubling U, while U<L. Before each move V≥3L−2−(L−1)=2L−1>U. At termination U≤2L−2 and V≥L. Relabel U,V so L≤U≤V. This relabeling also holds when U was initially≥L.

Put D=U−L. If D>0, use source Lemma 4.3 binary absorption by the one-token P, with U paying exactly D tokens and V supplying the remaining binary digits, at most D−1 tokens. Indeed U>D and V≥U>D−1, so no empty field. Now U=L, retire it; P holds a power of 2. If D=0 simply retire U and P remains one. Removing an even field leaves active total odd, and since a power-of-two field remains, active gcd1. Iterate this step until all prescribed lower even targets have been removed. Each time two different even targets remain the active count≥3; following the last such retirement some active high even target remains. If all even targets were equal from the outset there were no retirement steps.

The remaining targets are fair: all even prescribed counts agree and the single odd count differs by 1, with active odd total and gcd1. For at least three active fields apply source Theorem 2 (or explicit §4.5 algorithm), as odd target count1 equals or is at most the active odd count. For exactly two active fields, one holds a power of two, because either a measuring cup was used to retire at least one odd field or a lower even target was retired by binary absorption. If neither happened the initial active count would still be k≥3. Their total is odd, so source Lemma 4.4(c) reaches the consecutive pair by iterating the two-field doubling map. This reaches precisely the desired target multiset (all already retired fields stay fixed).

This proves the upper bound 2 in all remaining normalized cases and hence the theorem.

## 4. One and two fields

Single field always spread zero.

For two fields, divide by full gcd G, write normalized positive counts x,M−x, gcd(x,M)=1. If M is a power of 2, equality reachable by doubling x mod M until residue M/2, so optimum zero. Otherwise write M=2^a S with S>1 odd, and let s=ord_S(2). The forced move between unequal positive counts maps the first count to the least positive representative of 2x mod M. It never becomes zero since gcd(x,M)=1 and S>1; equality also impossible since that would give residue M/2 divisible by S. After a moves the residues are multiples of 2^a, and thereafter the sequence is periodic of period s (because 2^a invertible cancellation in the mod S cycle and x coprime S). Thus the exact optimal spread is G times min_{0≤j<a+s} |M−2[2^j x]_M|, where [ ] denotes least positive residue. This finite modular orbit formula is in the spirit of, and essentially immediate from, the source's two-field analysis §5; no new priority claim. Together with §1 it answers the fourth listed open problem at all k.

## 5. Scope and significance

A closed formula in full gcd, quotient/remainder and odd-count data solves the best-achievable spread problem for arbitrary k≥3, including initially non-fairable states. It does not resolve shortest solution complexity, the two-player game, or arbitrary prescribed target reachability. No external verification yet; send fresh worker audit especially regarding parity, the two-active-field terminal power-of-two guard and whether the target conditions ensure each retired field can be adjusted.
