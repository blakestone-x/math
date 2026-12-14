#!/usr/bin/env python3
"""2991: original no-cut vacancy and defect roster (no geometry search)."""
from itertools import combinations

def roles(t, side, minpins):
    for j in range(2,t-1):
        for z in combinations(range(1,t-1),j):
            S=set(z)
            if any(set(range(k,k+4)) <= S for k in range(1,t-4)):
                continue
            adjacency=sum(x+1 in S for x in S)
            for i in range(minpins,j+1):
                for u in range(j-i+1):
                    for L in range(j-i-u+1):
                        if side=="wide" and u+L<adjacency:
                            continue
                        # Unit surplus >=1, j_s <= j+s, exact p vacancies <=2.
                        v=2+u+i+L-j
                        assert 1<=v<=2
                        yield z,i,u,L,v

w=list(roles(6,"wide",2))
assert {(i,len(z),u,L,v) for z,i,u,L,v in w}=={
    (2,2,0,0,2),(2,3,0,1,2),(2,3,1,0,2)}
assert {z for z,i,u,L,v in w if len(z)==2}=={(1,3),(1,4),(2,4)}
assert {z for z,i,u,L,v in w if len(z)==3}=={(1,2,4),(1,3,4)}
print("P6 strict-wide unit roster:",len(w),"literal rows; two true positive vacancies")
eq=list(roles(6,"equal",2))
assert {(i,len(z),u,L,v) for z,i,u,L,v in eq}=={
    (2,2,0,0,2),(2,3,0,0,1),(2,3,0,1,2),
    (2,3,1,0,2),(3,3,0,0,2)}
assert sum(1 for z,i,u,L,v in eq if len(z)==2)==6
print("P6 equality unit roster:",len(eq),"literal rows; at least one true positive vacancy")
for t in (7,8):
    a=list(roles(t,"wide",3)); assert all(i==3 and v==2 for z,i,u,L,v in a)
    ii={z for z,i,u,L,v in a if len(z)==3}
    dd={z for z,i,u,L,v in a if len(z)==4}
    if t==7:
        assert ii=={(1,3,5)} and not dd
    else:
        assert ii=={(1,3,5),(1,3,6),(1,4,6),(2,4,6)}
        assert dd=={(1,2,4,6),(1,3,4,6),(1,3,5,6)}
    assert all(u+L==1 for z,i,u,L,v in a if len(z)==4)
    print("P"+str(t),"strict-wide high-pin original rows:",len(a),
          "independent selectors",sorted(ii),"one-defect selectors",sorted(dd))
