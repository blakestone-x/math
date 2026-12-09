from itertools import product,permutations,combinations
from collections import Counter
import sympy as sp
u,v=sp.symbols('u v')
m=7
def canon(w):
    return min(r[k:]+r[:k] for p in permutations('ABC') if all(w.count(a)==w.count(b) for a,b in zip('ABC',p)) for z in [''.join(dict(zip('ABC',p))[k] for k in w)] for r in (z,z[::-1]) for k in range(m))
def closure(w):
    a,b,c=map(w.count,'ABC')
    d={'A':(1,0,1),'B':(0,1,1),'C':(-a,-b,1)} if c==1 else {'A':(2,0,1),'B':(0,1,1),'C':(-3,-1,-1)}
    x=y=0; sgn=1; rows=[(x,y,sgn)]
    for s in w[:-1]:
        q,r,e=d[s]; x+=q;y+=r;sgn*=e;rows.append((x,y,sgn))
    def pp(f):
        xx=min(f*x for x,y,s in rows); yy=min(f*y for x,y,s in rows)
        return sp.Poly(sum(s*u**(f*x-xx)*v**(f*y-yy) for x,y,s in rows),u,v)
    return pp(1),pp(-1)
ws={canon(''.join(w)) for w in product('ABC',repeat=m) if set(w)==set('ABC') and w.count('A')>=w.count('B')>=w.count('C')}


# Reduced two-coordinate arithmetic in F_p[v]/(v^2+s*v+r).
p=1009
class E:
    __slots__=('a','b')
    s=r=None
    def __init__(self,a=0,b=0):
        if isinstance(a,E):self.a,self.b=a.a,a.b
        else:self.a,self.b=int(a)%p,int(b)%p
    def __add__(x,y):
        if isinstance(y,E):return E(x.a+y.a,x.b+y.b)
        return E(x.a+int(y),x.b)
    __radd__=__add__
    def __neg__(x):return E(-x.a,-x.b)
    def __sub__(x,y):return x+-E(y)
    def __rsub__(x,y):return E(y)+-x
    def __mul__(x,y):
        if not isinstance(y,E):return E(x.a*int(y),x.b*int(y))
        z=x.b*y.b
        return E(x.a*y.a-z*E.r,x.a*y.b+x.b*y.a-z*E.s)
    __rmul__=__mul__
    def __eq__(x,y):
        if not isinstance(y,E):y=E(y)
        return x.a==y.a and x.b==y.b
    def __pow__(x,n):
        if n<0:n%=p*p-1
        z=E(1)
        for j in range(n.bit_length()-1,-1,-1):
            z=z*z
            if (n>>j)&1:z=z*x
        return z
    def __hash__(x):return hash((x.a,x.b))
    def __bool__(x):return bool(x.a or x.b)
    def __repr__(x):return str((x.a,x.b))
def add(A,B):return A[0]+B[0],A[1]+B[1]
def sub(A,B):return A[0]-B[0],A[1]-B[1]
def pp(A,B):return A[0]*B[0],A[1]*B[1]
def scale(v,A):return A[0]*v,A[1]*v
def norm(A):return A[0]*A[1]
def dist(A,B):return norm(sub(A,B))
def setup(w,u0):
    F,G=closure(w);H=F.gcd(G)
    coeff=sp.Poly(H.as_expr(),v).all_coeffs()
    assert sp.gcd_list(coeff)==1
    h=sp.Poly(H.as_expr().subs(u,u0),v)
    if h.degree()!=2 or h.eval(0)%p==0:return None
    a,b,c=[int(h.nth(i))%p for i in (2,1,0)]
    if not a or pow((b*b-4*a*c)%p,(p-1)//2,p)!=p-1:return None
    E.s=b*pow(a,-1,p)%p;E.r=c*pow(a,-1,p)%p
    U,V=E(u0),E(0,1)
    a,b,c=map(w.count,'ABC')
    z={'A':U,'B':V,'C':U**(-a)*V**(-b)} if c==1 else {'A':U**2,'B':V,'C':-U**(-3)*V**(-1)}
    f0,g0=(E(0),E(0)),(E(1),E(1))
    A=[f0,g0];d=g0
    for q in w[:5]:
        d=pp(d,(z[q],z[q]**-1));A.append(add(A[-1],d))
    d=pp(d,(z[w[5]],z[w[5]]**-1))
    assert add(A[-1],d)==f0
    L=list(dict.fromkeys(dist(X,Y) for X,Y in combinations(A,2)))
    nlabel=4+len({tuple(sorted((w[j],w[(j+1)%7]))) for j in range(7)})
    assert nlabel in (7,8)
    if E(0) in L or len(L)!=nlabel:return None
    A3=list(combinations(range(7),3))
    def sys(T):
        X,Y,Z=[A[j] for j in T];B,C=sub(Y,X),sub(Z,X)
        det=B[1]*C[0]-B[0]*C[1]
        return B,C,det
    if any(not sys(T)[2] for T in A3):return None
    return A,L,A3,sys
def go(w):
    for u0 in range(2,p):
        q=setup(w,u0)
        if q is not None:break
    else:raise RuntimeError(w)
    A,L,A3,sys=q
    rows=Counter(); remain=[[],[]]; budget=8-len(L)
    for T in (A3 if budget else A3[:1]):
        X,Y,Z=[A[j] for j in T]
        B,C,det=sys(T);det2=det*det
        Q0=[scale(det,P) for P in A]
        known={det2*l for l in L};m0,m1=norm(X)-norm(Y),norm(X)-norm(Z)
        def sol(a,b):return C[0]*a-B[0]*b,B[1]*b-C[1]*a
        def novel(P):return {dist(P,S) for S in Q0}-known
        if budget:
            P=sol(-m0,-m1)
            if len(novel(P))<=budget:
                remain[0].append(T)
        for i,j,k in product(range(len(L)),repeat=3):
            a,b,c=L[i],L[j],L[k]
            P=sol(a-b-m0,a-c-m1)
            if dist(P,Q0[T[0]])!=det2*a:
                rows['absolute rejection']+=1;continue
            # A recognized anchor is justified by the matching, injective
            # old labels on the three incidences, not by coordinate coincidence.
            if any((a,b,c)==tuple(dist(S,A[q]) for q in T) for S in A):
                rows['reference']+=1;continue
            f=novel(P)
            if len(f)>budget:
                rows['novel overflow']+=1;continue
            remain[1].append((T,(i,j,k),len(f)))
    assert not any(remain)
    assert sum(rows.values())==len(L)**3*(35 if budget else 1)
    print(w,'labels',len(L),'u',u0,'quadratic',(E.s,E.r),'centers',35 if budget else 0,tuple(sorted(rows.items())),flush=True)
assert sp.isprime(p)
for w in ('AAAABCB','AAABCCB','AABACAB','AABBAAC','AABCACB','ABABACC'):
    go(w)
