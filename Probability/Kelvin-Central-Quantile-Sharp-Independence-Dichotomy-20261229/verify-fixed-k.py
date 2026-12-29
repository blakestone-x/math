from fractions import Fraction as F
from math import comb
def solve(A,b):
    M=[row[:]+[v] for row,v in zip(A,b)];d=len(b)
    for i in range(d):
        j=next(j for j in range(i,d) if M[j][i]);M[i],M[j]=M[j],M[i];v=M[i][i];M[i]=[x/v for x in M[i]]
        for j in range(d):
            if j!=i:
                v=M[j][i];M[j]=[x-v*y for x,y in zip(M[j],M[i])]
    return [row[-1] for row in M]
for p,n,mu in ((F(1,3),81,9),(F(2,3),121,11)):
    q=F(mu,n);theta=(p-q/2)/(1-q)
    for k in (3,4,6,8):
        total=F(0); count=0
        for m in (mu//2,mu-1,mu,mu+1,2*mu):
            N=n-m; xs=[(F(l)-N*theta)/mu for l in range(N+1)]
            ws=[comb(N,l)*theta**l*(1-theta)**(N-l) if abs(xs[l])<=2 else F(0) for l in range(N+1)]
            h=[min(F(1,2),max(-F(1,2),x)) for x in xs]
            moms=[sum(w*x**a for w,x in zip(ws,xs)) for a in range(2*k+1)]
            A=[[moms[i+j] for j in range(k+1)] for i in range(k+1)]
            b=[sum(w*x**i*y for w,x,y in zip(ws,xs,h)) for i in range(k+1)]
            pol=solve(A,b)
            g=[(y-sum(a*x**i for i,a in enumerate(pol))) if abs(x)<=2 else F(0) for x,y in zip(xs,h)]
            K=max(F(1),max(abs(v) for v in g));g=[v/K for v in g]
            assert all(abs(v)<=1 for v in g)
            for l in range(k+1):assert sum(comb(N,i)*theta**i*(1-theta)**(N-i)*x**l*v for i,(x,v) in enumerate(zip(xs,g)))==0
            val=sum(w*v*y for w,v,y in zip(ws,g,h));assert val>0
            assert val==K*sum(w*v*v for w,v in zip(ws,g))
            total+=val;count+=k+1
        print('PASS p',p,'n',n,'k',k,'5 means',count,'moment equalities',flush=True)


