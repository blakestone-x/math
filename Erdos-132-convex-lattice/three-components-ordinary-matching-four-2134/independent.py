"""Independent structural diagnostics for 2134. No realizability assertion."""
from itertools import product, combinations
from collections import Counter

def edge(a,b):
    return frozenset([a,b])

def analyze(bs,kinds):
    n=sum(bs)
    head=[sum(bs[:i]) for i in range(6)]
    blocks=[list(range(h,h+a)) for h,a in zip(head,bs)]
    D=set()
    for j,w in enumerate(kinds):
        A,B=blocks[j],blocks[j+3]
        if w==0:
            D.update(edge(x,y) for x in A for y in B)
        else:
            x,y=(A[-1],B[0]) if w==1 else (A[0],B[-1])
            D.update(edge(x,u) for u in B)
            D.update(edge(u,y) for u in A)
    M=[{y for y in range(n) if edge(x,y) in D} for x in range(n)]
    def test(x,y):
        # Strict radial scan from the row of diameter neighbors.
        return (y-1)%n in M[x] or (y+1)%n in M[x]
    AA={edge(x,y) for x,y in combinations(range(n),2)
        if edge(x,y) not in D and test(x,y) and test(y,x)}
    high=D|AA
    keep=[[a[0],a[-1]] if len(a)>1 else a for a in blocks]
    for row in [list(range(n)),sum(keep,[])]:
        for p,x in enumerate(row):
            assert edge(x,row[p-1]) not in high
            assert edge(x,row[p-2]) not in high
    for i in range(6):
        for sign in [-1,1]:
            B=lambda j: keep[(i+j*sign)%6][::sign]
            T,T1=B(-1)[-1],B(2)[-1]
            P,U=B(0)[0],B(3)[0]
            R,S=B(1)[0],B(4)[0]
            assert edge(T,T1) in D and edge(U,P) in D and edge(R,S) in D
            if len(M[U])==1 and len(M[P])==1:
                assert all(edge(a,b) not in high for a in (T,T1) for b in (R,S))
                cnt['ordinary']+=1
            if len(M[U])==1 or len(M[P])>1: continue
            Q=B(0)[-1]
            assert Q in M[U] and all(edge(t,u) not in high for t in (T,T1) for u in M[U]-{P})
            assert edge(T1,R) not in high
            if len(M[Q])==1:
                assert edge(T,R) not in high and edge(T,S) not in high
                cnt['fork']+=1
            else:
                V=B(3)[-1]
                assert V in M[Q] and edge(T,V) not in high and edge(T1,V) not in high
                assert edge(U,R) not in high
                assert edge(P,R) not in high and edge(P,S) not in high
                cnt['hinge']+=1
                if edge(T,R) in high: cnt['long']+=1
    # Candidate active-unit masks for every legal incidence pattern.
    cnt['active masks']+=2**len(AA)
    cnt['profiles']+=1

cnt=Counter()
for b in product((1,2,3),repeat=6):
    if max(b)+min(b)>4: continue
    sh=[(b[j],b[j+3]) for j in range(3)]
    r=sh.count((1,1))
    k=sum(max(0,x-2) for x in b)
    if r<=k or not any(min(pair)>1 for pair in sh): continue
    for t in product(*[(1,-1) if min(pair)>1 else (0,) for pair in sh]):
        analyze(b,t)
print(sorted(cnt.items()))
