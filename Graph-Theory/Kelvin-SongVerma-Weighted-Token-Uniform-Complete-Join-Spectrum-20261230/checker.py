from itertools import combinations, product
from random import Random
from sympy import Matrix, eye, Poly, Symbol, ZZ
x=Symbol('x')
rng=Random(4162026)
def token(n,k,W):
    X=list(combinations(range(n),k));idx={a:i for i,a in enumerate(X)};A=Matrix.zeros(len(X))
    for p,S in enumerate(X):
        ss=set(S)
        for i in S:
            for j in range(n):
                if j in ss:continue
                w=W[i][j]
                if w:
                    q=idx[tuple(sorted((ss-{i})|{j}))]
                    A[p,p]+=w;A[p,q]-=w
    return A
def harmonic(n,W):
    last=Poly(1,x,domain=ZZ);out=[]
    for j in range(n//2+1):
        p=Poly(token(n,j,W).charpoly(x).as_expr(),x,domain=ZZ)
        h,r=p.div(last);assert r.is_zero
        out.append(h);last=p
    return out
def shift(h,d):
    return Poly(h.as_expr().subs(x,x-d),x,domain=ZZ)
def fsum(p,q):
    # exact characteristic polynomial of Kronecker sum using companion matrices
    d,e=p.degree(),q.degree()
    def comp(h):
        n=h.degree();A=Matrix.zeros(n)
        for i in range(n-1):A[i+1,i]=1
        for i,c in enumerate(reversed(h.all_coeffs()[1:])):A[i,n-1]=-c
        return A
    from sympy import kronecker_product
    return Poly((kronecker_product(comp(p),eye(e))+kronecker_product(eye(d),comp(q))).charpoly(x).as_expr(),x,domain=ZZ)
checks=total=0
for a in range(1,5):
 for b in range(a,8-a):
    n=a+b
    for _ in range(8):
        W1=[[0]*a for i in range(a)];W2=[[0]*b for i in range(b)]
        for W in [W1,W2]:
            for i,j in combinations(range(len(W)),2):W[i][j]=W[j][i]=rng.randrange(4)
        c=rng.randrange(1,5)
        W=[[0]*n for i in range(n)]
        for i,j in combinations(range(n),2):
            w=W1[i][j] if j<a else W2[i-a][j-a] if i>=a else c
            W[i][j]=W[j][i]=w
        h1,h2=harmonic(a,W1),harmonic(b,W2)
        for k in range(n//2+1):
            pred=Poly(1,x,domain=ZZ)
            for j1,p in enumerate(h1):
                for j2,q in enumerate(h2):
                    h=fsum(p,q)
                    for l in range(min(a-2*j1,b-2*j2)+1):
                        j=j1+j2+l
                        if j<=k:
                            d=c*(j*(n-j+1)-j1*(a-j1+1)-j2*(b-j2+1))
                            pred*=shift(h,d)
            act=Poly(token(n,k,W).charpoly(x).as_expr(),x,domain=ZZ)
            assert pred==act,(a,b,k,pred,act)
            checks+=1;total+=act.degree()
print('PASS',checks,total)
