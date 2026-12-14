# Exact rational Python 3 diagnostics for spectral compression and component ranks.
from fractions import Fraction as F
def rank(rows):
    bas={}
    for row in rows:
        v=list(map(F,row))
        for j,b in sorted(bas.items()):
            if v[j]:
                c=v[j]
                v=[x-c*y for x,y in zip(v,b)]
        j=next((i for i,x in enumerate(v) if x), None)
        if j is not None:
            bas[j]=[x/v[j] for x in v]
    return len(bas)
def matrix(parts):
    n=sum(h for h,cyc in parts)
    A=[[0]*n for _ in range(n)]
    i=0
    for h,cyc in parts:
        for p in range(i,i+h-1):
            A[p][p+1]=A[p+1][p]=1
        if cyc:
            A[i][i+h-1]=A[i+h-1][i]=1
        i+=h
    return A
def check(parts):
    A=matrix(parts); n=len(A)
    assert rank(A)==sum(h if cyc else 2*(h//2) for h,cyc in parts)
    H=[[F(i==j)-F(1,n) for j in range(n)] for i in range(n)]
    HA=[[sum(H[i][z]*A[z][j] for z in range(n)) for j in range(n)] for i in range(n)]
    HAH=[[sum(HA[i][z]*H[z][j] for z in range(n)) for j in range(n)] for i in range(n)]
    plus=0
    for theta in map(F,(-2,-1,0,1,2,F(1,3))):
        P=[[A[i][j]-theta*(i==j) for j in range(n)] for i in range(n)]
        Q=[[HAH[i][j]-theta*(i==j) for j in range(n)] for i in range(n)]
        m=n-rank(P)
        cent=n-rank(Q+[[1]*n])
        assert cent<=m+1
        if rank(P+[[1]*n])>rank(P):
            assert cent==m-1
        if theta and all(not cyc for _,cyc in parts):
            assert m<=sum(h>=2 for h,_ in parts)
        if theta in (-1,1) and all(not cyc for _,cyc in parts):
            assert m==sum((h+1)%3==0 for h,_ in parts)
        plus+=cent==m+1
    return plus
boards=[[(2,False),(1,False)]]
for h in range(2,10):
    boards.append([(h,False),(2,False),(1,False),(1,False)])
for h in (3,5,7,9):
    boards.append([(h,True),(1,False),(1,False)])
print("graphs, exact compression comparisons, plus-one cases:")
print(len(boards),6*len(boards),sum(map(check,boards)))
