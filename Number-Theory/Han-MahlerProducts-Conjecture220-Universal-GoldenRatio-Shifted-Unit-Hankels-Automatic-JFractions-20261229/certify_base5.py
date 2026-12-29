from collections import deque
from itertools import combinations
P=11; b=5
# Column vectors, type (A=0,B=1,C=2), scalar
TABLE=[
 [((1,0,0,0,0),0,1),((0,0,0,1,0),1,3),((0,0,0,1,8),1,8),
  ((0,1,8,8,1),2,1),((1,0,10,3,3),2,10)],
 [((0,0,0,1,0),1,1),((0,0,1,8,0),1,3),((0,0,1,8,8),1,8),
  ((1,0,10,3,3),2,3),((1,8,8,1,0),2,8)],
 [((0,0,0,1,0),1,4),((0,0,0,1,7),1,7),((0,1,0,7,4),2,1),
  ((1,7,0,4,10),2,10),((1,7,1,0,0),2,1)]]
def det(M):
    M=[[x%P for x in row] for row in M];D=1
    for i in range(len(M)):
        j=next((j for j in range(i,len(M)) if M[j][i]),None)
        if j is None:return 0
        if j!=i:M[i],M[j]=M[j],M[i];D=-D
        d=M[i][i];D=D*d%P
        for j in range(i+1,len(M)):
            k=M[j][i]*pow(d,-1,P)%P
            for l in range(i,len(M)):M[j][l]=(M[j][l]-k*M[i][l])%P
    return D%P
def bil(u,M,v):
    return sum(u[i]*M[i][j]*v[j] for i in range(b) for j in range(b))%P
def matadd(A,B):
    return [[(a+c)%P for a,c in zip(r,s)] for r,s in zip(A,B)]
def pencils():
    a=[1,3,1,0,0]
    R=[];S=[]
    for k in (0,1):
        R.append([[a[i+j+k] if i+j+k<b else 0 for j in range(b)] for i in range(b)])
        S.append([[a[i+j+k-b] if i+j+k>=b else 0 for j in range(b)] for i in range(b)])
    return list(zip(R+[matadd(*R)],S+[matadd(*S)]))
def validate():
    for q,(R,S),expected in zip(TABLE,pencils(),(3,2,4)):
        assert det([v for v,_,_ in q])==expected
        for i,(u,t,s) in enumerate(q):
            assert s%P
            for j,(v,_,_) in enumerate(q):
                assert bil(u,R,v)==(s if i==j and t!=1 else 0)
                assert bil(u,S,v)==(s if i==j and t!=0 else 0)
# Precompute small Cauchy-Binet minors; no Hankel values are involved.
TERMS=[]
for q in TABLE:
    D=det([u for u,_,_ in q])
    L=[]
    for r in range(b):
        E=() if not r else tuple(range(r,b))
        L.append([(I,det([[q[j][0][i] for j in I] for i in E])**2%P)
                  for I in combinations(range(b),len(E))])
    TERMS.append((D,L))
def value(k,F,G,r):
    N=(k+(r!=0))%10
    out=[]
    for q,(D,L) in zip(TABLE,TERMS):
        z=0
        for I,coef in L[r]:
            v=coef
            for i,(_,t,s) in enumerate(q):
                small=(not r or i in I)
                v=v*pow(s,k if small else N,P)*(F if small else G)[t]%P
            z=(z+v)%P
        out.append(z*pow(D,-2*N,P)%P)
    return tuple(out)
ROOT=(0,(1,1,1),(1,3,4))
def transitions(state):
    k,F,G=state
    L=[value(k,F,G,r) for r in range(b)]
    L.append(value((k+1)%10,G,None,0))
    return [((b*k+r)%10,L[r],L[r+1]) for r in range(b)]
def certify():
    validate()
    assert transitions(ROOT)[0]==ROOT
    Q=deque([ROOT]);seen={ROOT}
    while Q:
        state=Q.popleft()
        assert all(state[1]) and all(state[2])
        for S in transitions(state):
            if S not in seen:seen.add(S);Q.append(S)
    assert len(seen)==1401
    print('Base 5, mod 11, c=3: 1401 reachable states; no zero coordinate')
def read(n):
    digits=[]
    while n:digits.append(n%b);n//=b
    S=ROOT
    for r in reversed(digits):S=transitions(S)[r]
    return S[1]
def direct(n):
    a=[1];digit=[1,3,1,0,0]
    for k in range(1,2*n+1):a.append(a[k//b]*digit[k%b]%P)
    A=[[a[i+j] for j in range(n)] for i in range(n)]
    B=[[a[i+j+1] for j in range(n)] for i in range(n)]
    return det(A),det(B),det(matadd(A,B))
if __name__=='__main__':
    certify()
    assert all(read(n)==direct(n) for n in range(60))

