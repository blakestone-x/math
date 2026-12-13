"""Independent diagnostics for 1933. Python 3 standard library, exact integers."""
from itertools import combinations_with_replacement, product
from collections import Counter
from fractions import Fraction as R
from random import Random

def mul(A,B):
    return tuple(tuple(sum(x*y for x,y in zip(r,c)) for c in zip(*B)) for r in A)
def tm(A):
    return tuple(zip(*A))
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))
def plus(x,y):
    return tuple(u+v for u,v in zip(x,y))
def minus(x,y):
    return tuple(u-v for u,v in zip(x,y))
def sq(x):
    return dot(x,x)
def av(A,x):
    return tuple(dot(a,x) for a in A)
def det(A):
    (a,b),(c,d)=A
    return a*d-b*c

def polar():
    cnt=Counter()
    for d in range(1,5):
        for a,b,c,e in product(range(-5,6),repeat=4):
            A=((a,b),(c,e))
            if not det(A):continue
            G=mul(tm(A),A)
            H=tuple(tuple(G[i][j]-d*d*(i==j) for j in (0,1)) for i in (0,1))
            U=mul(tm(A),mul(H,A))
            h,u=sum(H,()),sum(U,())
            if not any(h):
                cnt['orthogonal']+=1; continue
            k=next(i for i,t in enumerate(h) if t)
            if any(x*h[k]!=y*u[k] for x,y in zip(u,h)):
                cnt['independent']+=1;continue
            m,n=u[k],h[k]*d*d # lambda=m/n
            assert m
            if G[0][0]==G[1][1] and G[0][1]==0:
                assert G[0][0]!=d*d
                cnt['similarity']+=1
            elif not det(H):
                # Null-axis eigenvalue is a sign and cannot equal lambda.
                assert m*n>0 and m!=n
                kernel=(-H[0][1],H[0][0]) if any(H[0]) else (H[1][1],-H[1][0])
                v=av(A,kernel)
                assert any(kernel) and min(sum(abs(t-s*d*x) for t,x in zip(v,kernel)) for s in (-1,1))==0
                cnt['rank-one']+=1
            else:
                assert m==-n
                S=mul(A,A)
                assert S[0][1]==S[1][0]==0 and abs(S[0][0])==d*d and S[0][0]==S[1][1]
                cnt['order-two' if S[0][0]>0 else 'order-four']+=1
    print('quadratic proportionality:',sum(cnt.values()),sorted(cnt.items()))

def panels():
    count=0
    for k in range(2,21):
        a,b=R(k*k-1,k*k+1),R(2*k,k*k+1)
        A=((a,-b),(b,a))
        for s in (-1,1):
            D=A if s==1 else tm(A)
            o=(k-8,2*k+1)
            def orbit(x,M,n):
                z=[plus(o,x)]
                for _ in range(n-1):z.append(plus(o,av(M,minus(z[-1],o))))
                return z
            X=orbit((2,1),tm(D),4)
            Y=orbit((1,3),D,7)
            z=[[sq(minus(x,y)) for y in Y] for x in X]
            assert all(z[i+1][j]==z[i][j+1] for i in range(3) for j in range(6))
            U=[minus(x,y) for x,y in zip(X[1:],X)]
            assert det(U[:2]) and det(U[1:])
            a0,b0=U[0];c0,d0=U[1]
            I=((d0,-b0),(-c0,a0))
            A0=mul(I,U[1:])
            assert all(A0[i][j]==det(U[:2])*D[i][j] for i,j in product(range(2),repeat=2))
            B=minus(Y[1],av(D,Y[0])); C=minus(X[1],av(tm(D),X[0]))
            assert plus(av(tm(D),B),C)==(0,0)
            assert all(minus(Y[j+1],av(D,Y[j]))==B for j in range(6))
            assert all(minus(X[i+1],av(tm(D),X[i]))==C for i in range(3))
            count+=1
    print('rational 4x7 panels:',count)

def probe(z):
    p,q=len(z),len(z[0])
    ranks={a:i for i,a in enumerate(sorted(set(sum(z,[]))))}
    S=len(ranks)-p-q+1
    assert S>=0
    R0=[[ranks[t] for t in row] for row in z]
    assert all(i+j<=R0[i][j]<=i+j+S for i in range(p) for j in range(q))
    F=[[int(R0[i+1][j]!=R0[i][j+1]) for j in range(q-1)]for i in range(p-1)]
    dp=[[0]*q for i in range(p)]
    for i in range(p-1):
        for j in range(q-1):
            dp[i+1][j+1]=max(dp[i+1][j],dp[i][j+1],dp[i][j]+F[i][j])
    assert dp[-1][-1]<=S
    for m,n in ((3,6),(6,3)):
        a,b=p-m,q-n
        if min(a,b)<=0:continue
        W=[[any(any(t[j:j+n]) for t in F[i:i+m]) for j in range(b)] for i in range(a)]
        w=sum(map(sum,W))
        assert w<=S*(n*a+m*b)
        if min(p,q)>18*S+6:
            assert 2*w<a*b
    for M in (R0,tm(R0)):
        l=len(M[0])
        for i in range(len(M)-1):
            shared=set(M[i]).intersection(M[i+1])
            s=sum(t+1 in shared and t+2 in shared for t in shared)
            assert s>=l-5*S-3
            if l>22*S+6: assert 2*(s-6*S)>l
    return S

def small():
    for p,q,s in ((4,7,2),(5,7,2),(4,5,3),(7,7,1)):
        rows=list(combinations_with_replacement(range(s+1),q))
        inc={r:[t for t in rows if all(x<=y for x,y in zip(r,t))] for r in rows}
        ct=Counter()
        def go(u):
            if len(u)==p:
                z=[[i+j+t for j,t in enumerate(row)]for i,row in enumerate(u)]
                ct[probe(z)]+=1
            else:
                for t in (inc[u[-1]] if u else rows):go(u+[t])
        go([])
        print('all weak-slack arrays:',(p,q,s),sum(ct.values()),sorted(ct.items()))

def long():
    rng=Random(1933); ct=Counter()
    for s in range(5):
        for a,b in ((18*s+7,19*s+8),(22*s+7,23*s+8)):
            for _ in range(11):
                h=[[0]*b for i in range(a)]
                for _ in range(s):
                    t=sorted(rng.choices(range(b+1),k=a),reverse=True)
                    for i in range(a):
                        for j in range(t[i],b):h[i][j]+=1
                S=probe([[i+j+h[i][j] for j in range(b)]for i in range(a)])
                assert S<=s
                ct[S]+=1
    print('long cuts:',sum(ct.values()),sorted(ct.items()))

if __name__=='__main__':
    polar()
    panels()
    small()
    long()
