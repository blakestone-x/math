from itertools import combinations
from collections import deque

P=7
# (column vectors of Q, type index A=0 B=1 C=2, scalar)
TABLE={
2:[
 [((0,0,1),1,2),((1,0,0),0,1),((1,3,2),2,6)],
 [((0,1,0),1,1),((0,1,3),1,6),((1,3,2),2,2)],
 [((0,0,1),1,2),((1,0,3),2,3),((1,2,0),2,4)]],
3:[
 [((0,0,1),1,3),((1,0,0),0,1),((1,2,4),2,6)],
 [((0,1,0),1,1),((0,1,2),1,6),((1,2,4),2,3)],
 [((0,0,1),1,3),((1,0,5),2,5),((1,3,0),2,2)]],
4:[
 [((0,0,1),1,4),((1,0,0),0,1),((1,5,4),2,6)],
 [((0,1,0),1,1),((0,1,5),1,6),((1,5,4),2,4)],
 [((0,0,1),1,4),((1,0,5),2,5),((1,4,0),2,2)]],
5:[
 [((0,0,1),1,5),((1,0,0),0,1),((1,4,2),2,6)],
 [((0,1,0),1,1),((0,1,4),1,6),((1,4,2),2,5)],
 [((0,0,1),1,5),((1,0,3),2,3),((1,5,0),2,4)]]}

def det(M):
    M=[[v%P for v in r] for r in M]
    z=1
    for i in range(len(M)):
        j=next((j for j in range(i,len(M)) if M[j][i]),None)
        if j is None:return 0
        if j!=i:M[i],M[j]=M[j],M[i];z=-z
        v=M[i][i];z=z*v%P
        for j in range(i+1,len(M)):
            b=M[j][i]*pow(v,-1,P)%P
            for k in range(i,len(M)): M[j][k]=(M[j][k]-b*M[i][k])%P
    return z%P

def matadd(A,B,d):
    return [[(x+d*y)%P for x,y in zip(a,b)] for a,b in zip(A,B)]

def bil(u,M,v):
    return sum(u[i]*M[i][j]*v[j] for i in range(3) for j in range(3))%P

def validate(c):
    d=pow(c,3,P)
    R0=[[1,c,0],[c,0,0],[0,0,0]]
    S0=[[0,0,0],[0,0,1],[0,1,c]]
    R1=[[c,0,0],[0,0,0],[0,0,0]]
    S1=[[0,0,1],[0,1,c],[1,c,0]]
    pencils=[(R0,S0),(R1,S1),(matadd(R0,R1,d),matadd(S0,S1,d))]
    coefficients=[(1,0),(0,1),(1,d)]
    for q,(R,S) in zip(TABLE[c],pencils):
        assert det([v for v,_,_ in q])!=0
        for i,(vi,ti,si) in enumerate(q):
            for j,(vj,_,_) in enumerate(q):
                a,b=coefficients[ti] if i==j else (0,0)
                assert bil(vi,R,vj)==si*a%P
                assert bil(vi,S,vj)==si*b%P

def value(c,m,F,G,r):
    # only m mod 6 matters, F=D(m), G=D(m+1).
    N=(m+(r!=0))%6
    removed=() if r==0 else tuple(range(r,3))
    ans=[]
    for q in TABLE[c]:
        dd=det([v for v,_,_ in q])
        factor=pow(dd,-2*N,P)
        z=0
        for I in combinations(range(3),len(removed)):
            minor=det([[q[i][0][j] for i in I] for j in removed])
            term=minor**2
            for i,(_,t,s) in enumerate(q):
                if r==0 or i in I:term*=pow(s,m,P)*F[t]
                else:term*=pow(s,N,P)*G[t]
            z=(z+term)%P
        ans.append(factor*z%P)
    return tuple(ans)

def step(c,state,r):
    m,F,G=state
    L=[value(c,m,F,G,i) for i in range(3)]
    L.append(value(c,(m+1)%6,G,None,0))
    return ((3*m+r)%6,L[r],L[r+1])

def initial(c):
    return (0,(1,1,1),(1,c,(1+c*pow(c,3,P))%P))

def certify(c):
    validate(c)
    root=initial(c)
    assert step(c,root,0)==root
    Q=deque([root]);seen={root}
    while Q:
        x=Q.popleft()
        assert all(x[1]) and all(x[2])
        for r in range(3):
            y=step(c,x,r)
            if y not in seen:
                seen.add(y);Q.append(y)
    assert len(seen)==91
    return len(seen)

def read(c,n):
    state=initial(c)
    for d in ternary(n):state=step(c,state,d)
    return state[1]

def ternary(n):
    if not n:return [0]
    a=[]
    while n:a.append(n%3);n//=3
    return a[::-1]

def direct(c,n):
    a=[1]
    for k in range(1,2*n+1):
        j=k%3
        a.append((a[k//3]*(1,c,0)[j])%P)
    A=[[a[i+j] for j in range(n)] for i in range(n)]
    B=[[a[i+j+1] for j in range(n)] for i in range(n)]
    return det(A),det(B),det(matadd(A,B,pow(c,3,P)))

if __name__=="__main__":
    for c in (2,3,4,5):
        states=certify(c)
        # Diagnostic only: global proof is reachability closure.
        assert all(read(c,n)==direct(c,n) for n in range(48))
        print(c,states,"all six determinant coordinates nonzero")

