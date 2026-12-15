"""Build exhaustive modular projection sets from the upstream integer q."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from math import prod, comb
from pathlib import Path
from subprocess import check_output
import sys
from flint import fmpz, fmpz_poly as Z, nmod_poly as F

if not __debug__: raise RuntimeError("Run with assertions")
T=Z([0,1])
LAM=(2*T-9)*(T-2)*prod(T-j for j in range(8))
MU=384*(2*T-135)*(2*T-137)**2*(2*T-139)*prod(T-j for j in range(65,71))
CENTERS=[list(range(0,16,2))+[9], list(range(132,144,2))+[137,139,141]]

def read(path):
    global Q,A,rad,G,special
    raw=Path(path).read_bytes()
    assert sha256(raw).hexdigest()=="4bda612cab612605ea57b12d14ae2ed195e26c1561c4ac66312fce56982d4688"
    Q=[Z([fmpz(x.decode()) for x in line.split(b",")]) for line in raw.splitlines()]
    A=Z([v[603] for v in Q])
    assert len(Q)==28 and all(v.degree()==603 for v in Q)
    fac=A.factor()[1]
    rad=prod(g for g,m in fac)
    for g,m in fac:
        for j in range(m):
            assert not Z([v[603-j] for v in Q])%g**(m-j)
    G,r=divmod(Q[0],LAM)
    assert not r and G.degree()==593 and Q[-1](T-1)==G*MU
    S=[v(T-1) for v in Q]
    assert all(not (S[0]*u-Q[1]*v)%G for u,v in zip(Q+[Z()],[Z()]+S))
    special={}
    for rev,C in enumerate(CENTERS):
        for k in C:
            # Coefficients of 2^603 q(k/2-i) in z, in the endpoint chart.
            L=[]
            for i in range(3):
                a=k-2*(2-i if rev else i)
                weights=[fmpz(a)**j<<(603-j) for j in range(604)]
                V=[sum(u*v for u,v in zip(row,weights)) for row in Q]
                L.append([0]*i + (V[::-1] if rev else V) + [0]*(2-i))
            m=next(j for j in range(30) if any(r[j] for r in L))
            assert m>=1
            special[rev,k]=(m,L)

def red(v):return F([int(x%p) for x in v],p)

def setup(prime):
    global p,X,q,U,g,symbol
    p=prime
    assert fmpz(p).is_prime()
    X=F([0,1],p)
    g=red(G); q=list(map(red,Q))
    symbol=red(A); R=red(rad)
    if g.degree()!=593 or symbol.degree()!=27 or not symbol[0]:return False
    if R.degree()!=20 or R.gcd(R.derivative())!=1:return False
    shifted=[X*0]+[v(X-1) for v in q]
    h,inv,_=shifted[1].xgcd(g)
    if h!=1:return False
    d=(inv*q[1])%g
    u=[]
    for a,b in zip(q+[X*0],shifted):
        h,r=divmod(a-d*b,g)
        assert not r
        u.append(h)
    U=[u+[0*X],[X*0]+[v(X-1) for v in u], [X*0,X*0]+[v(X-2) for v in q]]
    for C in CENTERS:
        for k in C:
            s=k*pow(2,-1,p)%p
            if not (g(s) and g(s-1)): return False
    # Infinite t with only one symbol root excluded by simple initial forms.
    for beta,m in symbol.roots():
        H=F([sum(comb(i,m-j)*int(q[i][603-j])*pow(int(beta),i-m+j,p)
                 for i in range(m-j,28))%p for j in range(m+1)],p)
        if H.degree()!=m or not H[0] or H.gcd(H.derivative())!=1:return False
    return True

def wedge(a,b,c):
    return sum(a[j]*(b[j-2]*c[j-1]-b[j-1]*c[j-2]) for j in range(3))

def endpoint_conditions(rev,k):
    # Use raw row coordinates for the leading and the second evaluations.
    m,L=special[rev,k]
    rows=list(map(red,L))
    s=k*pow(2,-1,p)%p
    R=[]
    for i in range(3):
        d=2-i if rev else i
        polys=[X*0]*i+(q[::-1] if rev else q)
        R.append(polys)
        assert all(rows[i][j]==v(s-d)*pow(2,603,p) for j,v in enumerate(polys))
    double=k in (4,139)
    def jet(a,j):
        b=R[j][a]
        return b.derivative()(s-(2-j if rev else j))
    J=[v[m] for v in rows]
    W=[jet(1,j) for j in range(3)]
    B=R[0][0]
    T0=[B.derivative()(s-2*rev),0,0]
    if not double:
        if not T0[0] or not J[1]:return None
        C=wedge(T0,rows,J)
        # degree of homogeneous test (including z=infinity)
        return C,29
    assert not T0[0] and m==(2 if rev else 3)
    T0[0]=B.derivative().derivative()(s-2*rev)/2
    J=[v/pow(2,603,p) for v in J]
    if not wedge(T0,W,J):return None
    C=wedge(rows,W,J)*wedge(T0,W,rows)
    if m==2:C-=wedge(T0,rows,J)**2
    return C,58

def finite_boundary(rows):
    tmask=set(); xmask=set()
    for rev,C in enumerate(CENTERS):
        for t,row in enumerate(rows):
            V=[r[29*rev] for r in row]
            if not any(V):
                k=2*t%p
                assert k in C
                tests=endpoint_conditions(rev,k)
                if tests is None:return None
                B,n=tests
                if B.degree()!=n:return None # mixed endpoint
                tmask.add(t)
                xmask.update(pow(int(y),-1 if rev else 1,p) for y,m in B.roots() if y)
            else:
                i=next(j for j,a in enumerate(V) if a)
                R=[F(r,p) for r in row]
                B,D=[V[i]*R[j]-V[j]*R[i] for j in range(3) if j!=i]
                assert B or D
                if not (B[29-29*rev] or D[29-29*rev]) and any(r[29-29*rev] for r in row):return None
                if not (B[1+27*rev] or D[1+27*rev]):tmask.add(t)
                for y,m in B.gcd(D).roots():
                    if y:
                        tmask.add(t)
                        xmask.add(int(y))
    return tmask,xmask

def masks(exe,folder):
    rows=[[[int(v(t)) for v in row] for row in U] for t in range(p)]
    result=finite_boundary(rows)
    if not result:return
    times,roots=result
    # Always keep zero in each projection. Denominator divisible by p is unrestricted.
    constants={0}; times.add(0); roots.add(0)
    # Infinite t: symbol pairs with repetition.
    a=[int(v) for v,m in symbol.roots()]
    roots.update(a)
    constants.update(x*y%p for x in a for y in a)
    constants.update(int(f[0]) for f,m in symbol.factor()[1] if f.degree()==2)
    data=str(p)+'\n'+'\n'.join(' '.join(map(str,row)) for point in rows for row in point)+'\n'
    raw=check_output([exe],input=data.encode())
    hits=[list(map(int,line.split())) for line in raw.splitlines()]
    for t,b,c in hits:
        times.add(t); constants.add(c)
        roots.update(int(y) for y,m in (X**2+b*X+c).roots())
    if p==293:assert len(hits)==283
    sets=(times,roots,constants)
    out=''.join(''.join('1' if i in S else '0' for i in range(p))+'\n' for S in sets)
    (Path(folder)/f'prime{p}').write_text(out)
    print(p,len(hits),*(len(S) for S in sets),sha256(raw).hexdigest(),sha256(out.encode()).hexdigest(),flush=True)

if __name__=='__main__':
    read(sys.argv[1])
    for prime in range(int(sys.argv[4]),int(sys.argv[5])+1):
        if fmpz(prime).is_prime() and setup(prime):masks(sys.argv[2],sys.argv[3])
