# Exact stabilization indices for A277055 and A277058

Independently audited classical corollary and exact checker. These are sharp stationary-tail indices, not formulas for every earlier array entry.

Let F_b(N) be the least positive multiplier k for which k R_N contains all base-b digits including zero, and G_b(N) the corresponding minimum requiring only all nonzero digits, where R_N=(b^N-1)/(b-1). The primary definitions are https://oeis.org/A277055 and https://oeis.org/A277058, both by Zabolotskiy and Alkan (September 26, 2016). The printed rows support the following formulas but those pages do not state an all-base stabilization theorem. Targeted searches found no prior general proof; no exhaustive novelty guarantee is made.

Write K_F(b)=A277056(b), K_G(b)=A277059(b). Define T_F(b),T_G(b) as the LEAST positive T such that F_b(N)=K_F(b), respectively G_b(N)=K_G(b), for every N>=T. Then

    T_G(b)=ceil(b/2),  b>=2;

    T_F(2)=1, T_F(4)=3;
    T_F(b)=b/2                     for even b>=6;
    T_F(b)=(b+1)/2                 for b=1 mod4;
    T_F(b)=(b+3)/2                 for b=3 mod4.

The all-base least eventual multiplier theorems for A277056 and A277059 are dependencies. They have separate independently audited proofs: the even A277056 packet; odd A277056 packet; and three parity-class A277059 packets. The checker below is portable and has no code/data dependency on those packets. The present proof recalls exactly their digit descriptions needed here.

## 1. A finite-to-eventual containment lemma

For k=(b-1)q+r, the eventual digit set E(k) is as follows. If r=0,q=1, E={b-1}; otherwise if r=0,q>1, E is the digits of q-1, their b-1 complements, and b-1. For r>0,q=0, E={r}. For r>0,q>0 of length ell, put e_0=0 and

    e_(i+1)=1 iff d_i+e_i>r,
    t_i=r-d_i-e_i+b e_(i+1),

where d_i are the least-significant-first digits of q. Then E comprises all d_i,t_i and r,r-e_ell.

For r=0, if N is at least the length of q-1, the exact product identity

    kR_N=(q-1)b^N+(b^N-1-(q-1))

shows that its digit set is contained in E (including the q=1 exception separately).

For r>0, if N>=ell and q<=rR_N, the exact decomposition

    kR_N=q b^N+(rR_N-q),  0<=rR_N-q<b^N,

shows that the product consists of q and its N-column subtraction block. The first ell subtraction digits are t_i. If N=ell, there is no padding and the nonnegativity condition forces e_ell=0. If N=ell+1, the only padding digit is r-e_ell; if N>=ell+2, the padding also contains r. Hence in every case the finite product's digit set is a subset of E. In particular this always holds for N>=ell+1 because q<b^ell<=b^(N-1)<=R_N<=rR_N.

Consequently, at any N where this containment holds for EVERY 1<=k<K, no multiplier below a least eventual multiplier K can succeed, even temporarily. To prove stationary equality it then suffices to show K itself succeeds for every N>=T.

## 2. All-digit even bases

For b=2m>=6, the audited minimum is K=(b-1)(s+1), where s=[1,0,2,3,...,m-1]_b. The digits of s and their b-1 complements cover all b digits. Thus K succeeds for N=m and every larger N.

For every smaller multiplier, its q is at most s. If r=0, q-1 has length at most m. If r>0, q<=s<R_m (compare the second digits 0 and 1), and its length is at most m. The containment lemma therefore applies to all smaller k for EVERY N>=m, including the possibly critical case N=ell=m. None can succeed, proving stabilization by m.

Also s+1<=R_m, so K<=b^m-1. At N=m-1, K R_N<b^m b^(m-1)=b^(2m-1), so it has at most 2m-1 digits, insufficient to contain all 2m digits. Thus T_F=m exactly.

For b=2, K=2 already succeeds at N=1, and no smaller multiplier ever contains zero. For b=4, K=7 fails at N=2 (product 203 in base 4) and succeeds for every N>=3 by its length-one carry construction. All k<7 obey the containment lemma for N>=3, so T_F(4)=3.

## 3. All-digit odd bases

Write b=2h+1. The audited formulas have q-length h.

For b=4m+1, h=2m, the minimum has r=h, final carry zero, and q leading digit 1. Its h digit pairs cover all digits except r, which is supplied by the first padding column. Thus it succeeds for every N>=h+1. For every smaller multiplier q is at most this Q, so its length is at most h, and containment applies for all N>=h+1 (the multiple case is covered too). This proves stabilization by h+1.

Minimality of the index follows without borrow assumptions: Q<2b^(h-1) implies K<2b^h, and R_h<b^h/(b-1). Since b>=5,

    K R_h<2b^(2h)/(b-1)<b^(2h).

Thus at N=h the candidate has at most 2h=b-1 digits, insufficient. Hence T_F=h+1.

For b=4m-1, h is odd and the minimum has r=1 and Q=[2,3,...,h,2]_b (Q=2 when b=3). Its first carry transition is 0->1 and all later ones are 1->1. The digit pairs cover exactly 2,...,b-1; padding must supply BOTH 0 and 1. At N=h+1 only digit 0 is supplied and digit 1 is missing. At every N>=h+2 both occur, so the candidate succeeds. The containment lemma excludes all smaller multipliers for N>=h+1, in particular throughout the claimed tail. Therefore T_F=h+2 exactly, also when b=3.

## 4. Nonzero-digit even bases

For b=2m>=4 the audited minimum is K=(b-1)(s+1), s=[1,2,...,m-1]_b. Its complementary digit pairs cover exactly 1,...,b-2; digit b-1 requires a padding column. At N=m-1 there is no padding, so K fails. For every N>=m the required b-1 occurs and K succeeds.

Every k<K has q<=s of length at most m-1; thus all nonmultiples satisfy containment for N>=m, and all multiples do as well. No smaller multiplier succeeds. This proves T_G=m. For b=2, K=1 succeeds already at N=1, proving the same formula.

## 5. Nonzero-digit odd bases

Write b=2h+1. For b=4m+1 the audited candidate has q-length h-1, r=h, and final carry one. Its digit pairs cover every nonzero digit except r-1 and r, so at N=h only r-1 appears from padding and r is missing. At every N>=h+1 both occur. All smaller multipliers have q-length at most h-1, so containment applies throughout N>=h (and hence the full claimed tail). This proves T_G=h+1.

For b=4m-1>=7, the candidate has q-length h, leading digits 11, r=(b+1)/2 and final carry zero. Its pairs cover all nonzero digits except r. At N=h there is no padding and this r is missing. The decomposition is valid there because Q<2b^(h-1)<rR_h. At every N>=h+1 padding supplies r and the candidate succeeds. All smaller multipliers have q-length at most h, and containment applies for N>=h+1. Thus again T_G=h+1.

For b=3, the candidate K=4 gives base-3 product 11 at N=1, missing 2, and for every N>=2 it contains both 1 and 2 by the complementary-block identity. Smaller multipliers satisfy containment for N>=2, so T_G(3)=2.

## 6. Scope and replay

For each case the candidate fails at T-1 when T>1 and is the actual minimum at every N>=T. This proves the least permanent stabilization index; it does not assert that every earlier row entry has been evaluated or that all earlier entries are monotone. Finite minima always exist: for example a sufficiently long fixed pandigital prefix followed by a variable block gives a full interval longer than R_N and hence a multiple of R_N, preserving all required prefix digits.

The standalone checker uses Python >=3.8, standard library only. It tests the general containment lemma, confirms candidate failure at T-1 and success at several tail lengths over all bases through 200, and independently exhausts smaller multipliers at the sharp tail boundary and the next length for small bases. The analytic proof, using the separately audited eventual minimum theorems, establishes the result for every base and every tail index. No formal proof-assistant verification is claimed.
