# A277059: the b = 3 (mod 4) branch

Classical proof, independently audited.

For b=4m-1, m>=1, the least positive multiplier k whose product with every sufficiently long base-b repunit contains every nonzero digit is

    A(b)=(b^(2m-2)-1)(b^2+1)/(2(b^2-1))+m+b^(2m-1).

This is the third literal conjecture on https://oeis.org/A277059 and https://oeis.org/A277059/internal (Zabolotskiy and Alkan, September 26, 2016). Zeros are allowed. Preliminary priority screening is shared with the adjacent even and odd1 packets; no exhaustive novelty claim is made.

## 1. Exact eventual digits

Write k=(b-1)q+r with 0<=r<=b-2. If r=0 and q=1, the only digit is b-1. If r=0 and q>1, the digits are those of q-1, their b-1 complements, and b-1, by

    k R_N=(q-1)b^N+(b^N-1-(q-1)).

If r>0 and q=0, only r occurs. Otherwise write q in ell digits d_0,...,d_(ell-1), least significant first. Start e_0=0 and define

    e_(i+1)=1 iff d_i+e_i>r,
    t_i=r-d_i-e_i+b e_(i+1).

For N>=ell+2 the exact digit set consists of all d_i, all t_i, and r,r-e_ell. Indeed kR_N=q b^N+rR_N-q; above the ell-th subtraction column the borrow resolves at once. In particular at most 2ell+2 digits occur.

## 2. The critical-length matching lemma (all odd bases)

Write b=2h+1>=5. Suppose r>0 and q has ell<=h-1 digits and the product contains all 2h nonzero digits. Necessarily ell=h-1, e_ell=1 and r>=2: otherwise fewer than 2h distinct nonzero digits are available. All 2ell+2 displayed occurrences must be distinct and nonzero.

Put an edge between distinct x,y in {0,...,b-1} when x+y is congruent to r or r-1 modulo b. This graph is a single path. For r=2t its order is

    t,t-1,t+1,...,t-h,t+h  (mod b),

and for r=2t+1 it is

    t,t+1,t-1,...,t+h,t-h  (mod b).

These orders enumerate all b vertices; their consecutive edges give all the edges of the two reflections (loops omitted). Each connected path has a unique perfect matching if its order is even, and none if odd, as follows by matching an endpoint and induction.

The digit pairs {d_i,t_i} give a perfect matching after deleting {0,r-1,r}. If r=2t, these vertices occupy positions 2t-2,2t-1,2t (zero-based), leaving even components. If r=2t+1>=3, they occupy positions 2t-1,2t,2t+1, leaving an odd initial component. Thus r must be even.

For r=2t, the unique matching is explicitly:

* t-1 low pairs on vertices 1,...,r-2, each with sum r-1;
* h-t high pairs on vertices r+1,...,b-1, each with sum r+b.

These disjoint pairs cover every remaining vertex and are edges of the path, proving the description by uniqueness. A low pair must have (e_i,e_(i+1))=(1,0), and a high pair must have (e_i,e_(i+1))=(0,1), because d_i+t_i=r-e_i+b e_(i+1).

Carries start at zero and finish at one. Consequently the pair types alternate high,low,...,high, and their counts obey h-t=(t-1)+1=t. Hence

    h=2t, r=h.

This also proves that NO nonmultiple with ell<=h-1 can work when h is odd (b=3 mod 4); this lemma alone is only a length obstruction; Sections 3-5 below complete that branch.

## 3. Construction and comparison bound

The case b=3 is separate: k=1,2,3 give eventual digit sets {1},{2},{0,1}, while k=4 gives {1,2}. Thus A(3)=4 as stated. Now assume m>=2, b>=7, and h=2m-1.

Define

    Q=[1,1,2m+1,2,2m+2,3,...,3m-1]_b,
    K=(b-1)Q+2m.

After the two leading ones there are m-1 high digits 2m+1,...,3m-1 alternating with m-2 low digits 2,...,m-1. The digit length is h. In least-significant-first order the lower h-2 columns alternate high 0->1 and low 1->0, ending at carry one. The next digit 1 sends carry 1->0, and the top digit 1 sends 0->0. With r=2m these produce respectively:

* high pairs of sum b+r, covering vertices r+1,...,b-1;
* low pairs of sum r-1, covering vertices 2,...,r-3;
* the two top pairs {1,r-2},{1,r-1};
* the extra digit r.

Thus every nonzero digit occurs, with only digit 1 repeated. Explicitly,

    Q=b^(2m-2)+b^(2m-3)
      +sum_(j=0)^(m-2)(2m+1+j)b^(2m-4-2j)
      +sum_(j=2)^(m-1)j b^(2m-1-2j).

Telescoping this sum with b=4m-1 gives

    2(b^2-1)K=(b^(2m-2)-1)(b^2+1)
               +2(b^2-1)(m+b^(2m-1)),

the formula in the theorem.

Every successful multiple (r=0) needs one representative from each of the h-1 nontrivial complement pairs and the fixed middle digit h in q-1. The least such integer is S=[1,2,...,h]_b, by lexicographic minimization. S>Q since the second digit is 2 rather than 1. Hence its multiplier (b-1)(S+1) exceeds K. The exceptional repdigit multiplier b-1 fails.

Consider now a successful nonmultiple k<K, so q<=Q. Section 2 excludes all lengths <=h-1 because h is odd. Therefore q has h digits and leading digit 1; its second digit is 0 or 1. There are 2h required nonzero digits. If the final carry is zero there are 2h+1 available occurrences (all d_i,t_i and r), so at most one occurrence may be lost to a zero or a repetition.

## 4. Excluding small remainders and the leading-zero alternative

If the final carry is one, the leading digit 1 forces r=1 and its incoming carry to be one. The top pair is {1,b-1}; extras are {1,0}. Among 2h+2 occurrences a zero and a repeated 1 consume both available losses. All remaining h-1 pairs must therefore be distinct and cover vertices 2,...,b-2. For r=1 the path with {0,1,b-1} deleted has a unique perfect matching, namely pairs of sum b. Each such pair forces carry 1->1. This is impossible in the least significant column, whose input carry is zero. Thus the final carry is zero.

If r=1 the top pair is {1,0}, and extra digit 1 gives a second loss, impossible. If r=2, the top pair is either {1,1} or {1,0}; together with extra 2 it uses the only allowed loss. All remaining pairs must therefore match vertices 3,...,b-1. Their unique path matching consists of pairs of sum b+2, all forcing 0->1. There are h-1>=2 such columns, which cannot follow each other. Thus r>=3.

Write u for the second-most-significant digit. If u=0, its output carry is zero and its paired digit is r or r-1. The top pair is {1,r-1}; extra r is also present. Hence the zero and a repetition consume two losses, impossible. Thus u=1.

The second digit 1 has output carry zero since r>=3; consequently the top pair is {1,r-1}. The repetition of digit 1 between the two leading digits already consumes the single permitted loss. The second pair cannot also output r-1, so its input carry must be one and its paired digit is r-2. For r=3 this is a third occurrence of 1, impossible. Therefore r>=4, and the lower h-2 pairs must be distinct nonzero digits avoiding precisely {1,r-2,r-1,r}, and their carry chain starts zero and finishes one.

## 5. The five-deletion matching and lexicographic minimum

These lower pairs form a perfect matching in the odd-base path after deleting {0,1,r-2,r-1,r}. For even r=2t their positions are the five consecutive indices 2t-4,...,2t, beginning at an even index, so all remaining components have even order. For odd r=2t+1 their positions are 2t-3,...,2t+1, leaving an odd initial component, impossible.

For even r, the unique matching consists of t-2 low pairs on vertices 2,...,r-3 of sum r-1 and h-t high pairs on vertices r+1,...,b-1 of sum r+b. These are indeed disjoint allowed pairs covering the remaining vertices. Low pairs force carry 1->0, high pairs force 0->1. Because the lower chain starts at zero and ends at one, high and low pairs alternate and the number of high pairs is one greater:

    h-t=(t-2)+1,
    2t=h+1=2m,
    r=2m.

There are m-1 high slots and m-2 low slots. Each pair's orientation is free; its sum fixes its transition. Lexicographic minimization, most significant first, chooses the smaller pair representatives in increasing order within each class. These are high digits 2m+1,...,3m-1 and low digits 2,...,m-1, giving exactly Q. Thus no successful nonmultiple with k<K exists. Together with the multiple comparison and construction, this proves the claimed global minimum.

The boundary m=2, b=7 has no low lower pair: Q=[1,1,5]_7=61 and K=370, with its single high lower pair {5,6}. All arguments remain valid. The case m=1 was handled separately.

## 6. Verification and scope

The standalone standard-library checker independently compares literal products, verifies path graphs and both special and five-deletion matching facts, checks the formula/construction, and exhausts small-base multipliers. The all-base theorem is analytic, not inferred from these finite tests. No Lean/kernel formalization is claimed.
