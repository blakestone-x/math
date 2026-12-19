from grid import *
from functools import lru_cache
def conv(P,Q):
    R=[0]*(len(P)+len(Q)-1)
    for j,p in enumerate(P):
        for k,q in enumerate(Q):R[j+k]+=p*q
    return R

def poly_product(terms):
    R=[F(1)]
    for Z in terms:R=conv(R,Z)
    return R

def split(P):
    k=len(P)-1
    a=[F(0)]*(k+1);b=a.copy()
    for j,p in enumerate(P):
        x=p/2**j
        y=p/2**(k-j)
        for i in range(k-j+1):a[i+j]+=x*comb(k-j,i)/2**i
        for i in range(j+1):b[i]+=y*comb(j,i)/2**(j-i)
    return a,b

def part(a,b,P,Q,dep):
    if dep>0 or min(Q)<=0 or max(x/y for x,y in zip(P,Q))>F("3.08"):
        assert dep>-10
        c=((a[0]+b[0])/2,(a[1]+b[1])/2)
        p,u=split(P);q,v=split(Q)
        yield from part(a,c,p,q,dep-1)
        yield from part(c,b,u,v,dep-1)
        return
    yield (a[0]/a[1] if a[1] else F(-10**9),
           b[0]/b[1] if b[1] else F(10**9),
           ceil(max(x/y for x,y in zip(P,Q))))

@lru_cache(None)
def bounds(dep=1):
    T=[(F(-1),F(0))]+[(x,F(1)) for x in X]+[(F(1),F(0))]
    out=[]
    for a,b in zip(T,T[1:]):
        def factor(c):
            return a[0]-a[1]*c,b[0]-b[1]*c
        Q=[]
        for c,z,_ in nom["poles"]:
            u,v=factor(c)
            C=[u*u+z*z*a[1]**2,2*(u*v+z*z*a[1]*b[1]),v*v+z*z*b[1]**2]
            Q+=[C]*3
        Q=poly_product(Q)
        P=[F(0)]*19
        for i,t in enumerate(X):
            C=poly_product([factor(u) for u in X if u!=t])
            P=[x+abs(y*B[i]**3/D[i]) for x,y in zip(P,C)]
        out.extend(part(a,b,P,Q,dep))
    return out
def angle():
    def phase(t):
        z=(F(1),F(0))
        for a,b,_ in nom["poles"]:
            y=t-a; b=abs(b)
            d=mul((y,-b),(y,-b))
            z=mul(z,tuple(u/(y*y+b*b) for u in d))
        return z
    T=list(map(phase,X))
    A=[u[0]*v[0]+u[1]*v[1] for u,v in zip(T,T[1:]+T[:1])]
    assert min(A)>F(".545") and max(A)<F(".55")
    print("cosines",float(min(A)),float(max(A)))
    return min(A)
def certify_leb():
    c=angle()
    assert c*F("1.84")>1
    O=bounds(4)
    L=max(z for _,_,z in O)
    assert L<F("3")
    print(len(O),"pieces, interpolation bound",float(L))
    for i in (2,3):
        scale=EPS[i]/(1-F("1.42")*DIF[i])
        assert scale>0 and scale*3<F(".001")
        print("row",i,"global power fraction deviation below",float(scale*3))

if __name__=='__main__':certify_leb()
