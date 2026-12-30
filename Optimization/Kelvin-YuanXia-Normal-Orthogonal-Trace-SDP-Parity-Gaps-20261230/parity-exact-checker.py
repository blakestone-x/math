from fractions import Fraction as F
from itertools import permutations
import sympy as S

def params(n,p,q):
    u=max(p+q-n,0);w=max(n-p-q,0);k=min(p,q,n-p,n-q);return u,w,k
def fmax(n,p,q,c,v):
    u,w,k=params(n,p,q)
    if c>=-v:return c*w+v*u+(c+v)*k
    if u%2:return c*w+v*(u-1)-v*v/c
    return c*w+v*u
def witness(n,p,q,c,v):
    u,w,k=params(n,p,q)
    ts=[F(1)]*k if c>=-v else ([(-v/c)]+[F(0)]*(k-1) if u%2 else [F(0)]*k)
    X=S.zeros(n)
    for i in range(u):X[i,i]=1
    for i,t0 in enumerate(ts):
        t=S.Rational(t0.numerator,t0.denominator);h=S.sqrt(1-t*t)
        X[u+i,u+i]=t;X[u+i,q+i]=h;X[p+i,u+i]=-h;X[p+i,q+i]=t
    for i in range(w):X[p+k+i,q+k+i]=1
    for j,i in enumerate(range(u+k,p)):X[i,q+k+w+j]=1
    for j,i in enumerate(range(u+k,q)):X[p+k+w+j,i]=1
    return X
def J(p):
    a=S.zeros(p)
    for i in range(0,p,2):a[i,i+1]=-1;a[i+1,i]=1
    return a
def exact_score(X,p,q,c,v):
    n=X.rows;C=X[:p,:q];D=X[p:,q:]
    return S.simplify(S.Rational(c.numerator,c.denominator)*S.trace(D.T*D)-S.Rational(v.numerator,v.denominator)*S.trace(J(p)*C*J(q)*C.T))
wits=assigns=0
for n in range(1,10):
    for p in range(0,n+1,2):
        for q in range(0,n+1,2):
            for c0 in (-5,-3,-1,0,1,3,5):
                c=F(c0);v=F(2)
                X=witness(n,p,q,c,v)
                assert S.simplify(X.T*X)==S.eye(n)
                assert exact_score(X,p,q,c,v)==fmax(n,p,q,c,v)
                # min obtained from maximizer at -c then flip A plane structure
                Y=witness(n,p,q,-c,v)
                for i in range(1,p,2):
                    Y[i,:]=-Y[i,:]
                assert exact_score(Y,p,q,c,v)==-fmax(n,p,q,-c,v)
                wits+=2
                if n<=6:
                    # eigenvalues A: ± i, real 1; B: ± 2i, real c.
                    a=[(0,(-1)**i) for i in range(p)]+[(1,0)]*(n-p)
                    b=[(0,2*(-1)**i) for i in range(q)]+[(c0,0)]*(n-q)
                    sums=[sum(x*z-y*w for (x,y),(z,w) in zip(a,perm)) for perm in permutations(b)]
                    u,w,k=params(n,p,q)
                    assert max(sums)==c*w+v*u+max(F(0),c+v)*k
                    assert min(sums)==c*w-v*u+min(F(0),c-v)*k
                    assigns+=len(sums)
print(dict(exact_constructed_orthogonal_witnesses=wits,explicit_assignment_permutations=assigns))
