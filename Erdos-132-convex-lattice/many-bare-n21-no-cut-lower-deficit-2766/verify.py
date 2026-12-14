"""Exact original-population and cycle accounting diagnostics for 2766."""
from collections import defaultdict
from itertools import combinations_with_replacement, product
from math import comb

N=21
original=set()
for beta in range(6,11):
    for a in range(4):
        for R in (1,2):
            for L in combinations_with_replacement(range(4,22),R):
                k=beta+a+R
                t=2*beta+3*a+sum(L)
                rem=N-t
                if rem<0:continue
                for e,b,u,i in product(range(rem+1),repeat=4):
                    j=rem-e-u-i
                    if j<0 or beta-k+j-b-u-i<=0:continue
                    if max(L)==4 and not u:continue # all star+genuine hinges
                    assert R==1 and a==0 and beta in (6,7)
                    assert 2<=j<=5<k
                    original.add((beta,L[0],e,b,u,i,j))
weighted=set()
for beta in (6,7):
    for l in range(4,20-2*beta):
        guard=19-2*beta-l
        for e,b,u,i in product(range(guard+1),repeat=4):
            if e+b+2*u+2*i>guard or l==4 and not u:continue
            j=N-2*beta-l-e-u-i
            weighted.add((beta,l,e,b,u,i,j))
assert original==weighted and len(original)==16
data=defaultdict(list)
for beta,l,e,b,u,i,j in original:
    assert u<=1 and i<=1 and (not i or b<=1)
    bound=1+4*e+b+6*u+2*i+3*j+comb(e,2)
    data[beta,l].append(bound)
out=[(p,len(v),max(v)) for p,v in sorted(data.items())]
assert out==[((6,4),3,20),((6,5),8,16),((6,6),3,11),((6,7),1,7),((7,5),1,7)]
print("original and weighted actual-double rosters:",out)

states=transitions=two_options=0
for k in (7,8):
    for masks in product(range(4),repeat=k):
        occ=[g for g,M in enumerate(masks) if M]
        j=sum(M.bit_count() for M in masks)
        if not 2<=j<=5:continue
        states+=1
        assert len(occ)<k
        sites={}
        for g,M in enumerate(masks):
            h=(g+1)%k
            sites[g]=[{(g,c),(h,c^(h==0))} for c in (0,1) if M&(1<<c)]
        visits=set()
        for g in occ:
            h=(g+1)%k
            if not masks[h]:continue
            key=tuple(sorted((g,h)))
            assert key not in visits
            visits.add(key)
            eligible=0
            for A,B in product(sites[g],sites[h]):
                assert len(A&B)<=1
                if A&B:continue # same support end cannot give opposite-shore reading
                eligible+=1
            assert eligible<=2
            two_options+=eligible==2
        transitions+=len(visits)
        assert len(visits)<=len(occ)-1
        assert sum((M.bit_count()-1) for M in masks if M)+len(visits)<=j-1
print("signed cycle states, distinct adjacent transitions, two-option transitions:",
      states,transitions,two_options)
print("PASS exact arithmetic and role diagnostics; opposite alternatives excluded analytically")
