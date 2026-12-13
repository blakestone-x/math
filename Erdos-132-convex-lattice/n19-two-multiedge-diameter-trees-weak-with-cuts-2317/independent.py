"""Direct original-budget and parity-block check for 2317."""
from itertools import combinations,product
from collections import Counter
assert __debug__
def pair(x,y):return tuple(sorted((x,y)))
def match(a,b):
    i,j=sorted(a)
    k,l=b
    return len({i,j,k,l})<4 or (i<k<j)!=(i<l<j)
def saturation():
    cases=set(); layouts=0
    for a in range(6,18):
      for q in (1,2):
       for c in range(2*q,20-a):
        for u in range(a-5):
         for g in range(q,1+c//2):
          for i in range(20-a-c):
           for j in range(1+min(4-2*q,19-a-c-i)):
            for arms in range(4*q+1):
             for e in range(1+a-2-u-2*q):
                # Actual counts: marks, active-cut, cut, supported noncut and doubles.
                val=e+arms+c-g+(19-a-c-i)+j
                if val<20:continue
                assert e==a-2-u-2*q and a<=15
                cases.add((q,g,u,i,j,arms,val))
                layouts+=1
    assert cases=={(1,1,0,0,2,4,20)}
    print('original budgets',layouts,sorted(cases))
def inspect(p,q,b,t):
    a=p+q
    path=list(range(p));other=list(range(p,a))
    left=path[b::2]+other[t::2];right=path[1-b::2]+other[1-t::2]
    A=left+right
    D={pair(x,y) for l in (path,other) for x,y in zip(l,l[1:])}
    def lift(e):return tuple(A.index(x) for x in e)
    assert all(match(lift(x),lift(y)) for x,y in combinations(D,2))
    M=set()
    for x,y in product(left,right):
        e=pair(x,y)
        if e in D:continue
        good=True
        for d in D:
            if match(lift(d),lift(e)):continue
            r,s,v,w=sorted(d+e,key=A.index)
            if not {pair(r,v),pair(s,w)}<=D:good=False
        if good:M.add(e)
    assert len(M)==a-4
    W,R,Z,V=path[-1:-5:-1]
    N,S=(p,p+1) if ((W in left)==(p in left)) else (p+1,p)
    seq=[W,N,V,R,S,Z]
    assert sorted(seq,key=lambda v:(A.index(v)-A.index(W))%a)==seq
    highs={pair(x,y) for x,y in combinations(seq,2)}
    assert highs&D=={pair(W,R),pair(R,Z),pair(Z,V),pair(N,S)}
    assert highs&M=={pair(W,S),pair(N,R),pair(W,V)}
    assert {pair(x,y) for x,y in combinations((Z,W,N),2)}|{pair(x,y) for x,y in combinations((V,R,S),2)}|{pair(Z,S),pair(V,N)}==highs-D-M
    for x,y in ((W,N),(R,S)):
        assert A[(A.index(x)+1)%a]==y
        diameter=D&highs;one=(M&highs)|{(x,a),(y,a)}
        assert len(diameter)==4 and len(one)==5
        assert (a-6)+(19-a-1)==12
    return (p,q)
saturation()
k=Counter()
for a in range(7,16):
    for p in range(4,a-2):
        for t,z in product((0,1),repeat=2):k[inspect(p,a-p,t,z)]+=1
assert len(k)==45 and set(k.values())=={4}
print('ordered size pairs, diagrams, selected readings',len(k),sum(k.values()),2*sum(k.values()))
