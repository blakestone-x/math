#!/usr/bin/env python3
"""Three introducing supports: singleton special, small U, four-label T."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations, product
import sympy as S

# Scalar canonical quotient Q[Z]/Phi_30, with embedding Z=exp(i*pi/15).
M=(1,1,0,-1,-1,-1,0,1,1)
Zs=S.symbols("Z")
Phi=S.Poly(sum(m*Zs**i for i,m in enumerate(M)),Zs,domain=S.QQ)
assert Phi.as_expr()==S.cyclotomic_poly(30,Zs)

def red(a,m):
    a=list(a)
    n=len(m)-1
    while len(a)>n:
        c=a.pop()
        if c:
            off=len(a)-n
            for j in range(n):
                a[off+j]-=c*m[j]
    return tuple(a+[Q(0)]*(n-len(a)))

def conv(a,b):
    out=[Q(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            out[i+j]+=x*y
    return out

@lru_cache(None)
def inv(a):
    p=S.Poly(sum(S.Rational(c.numerator,c.denominator)*Zs**i for i,c in enumerate(a)),Zs,domain=S.QQ)
    q=S.invert(p,Phi)
    assert (p*q).rem(Phi).as_expr()==1
    return tuple(Q(q.nth(j)) for j in range(8))

class E:
    def __init__(self,a):
        self.a=red(tuple(Q(x) for x in a) if isinstance(a,(list,tuple)) else (Q(a),),M)
    def __add__(self,b):
        b=field(b)
        return E(tuple(x+y for x,y in zip(self.a,b.a)))
    __radd__=__add__
    def __neg__(self):return E(tuple(-x for x in self.a))
    def __sub__(self,b):return self+-field(b)
    def __rsub__(self,b):return field(b)+-self
    def __mul__(self,b):return E(conv(self.a,field(b).a))
    __rmul__=__mul__
    def __truediv__(self,b):return self*E(inv(field(b).a))
    def __rtruediv__(self,b):return field(b)/self
    def __eq__(self,b):return self.a==field(b).a
    def __hash__(self):return hash(self.a)
    def __bool__(self):return any(self.a)
    def conjugate(self):
        return sum((c*POW[-j%30] for j,c in enumerate(self.a) if c),E(0))
def field(a):return a if isinstance(a,E) else E(a)
Z=E((0,1))
POW=[E(1)]
for _ in range(1,30):POW.append(POW[-1]*Z)
assert POW[-1]*Z==1
def real(a):
    return (a+a.conjugate())/2
def norm(a):
    return a*a.conjugate()

# 2 cos(pi/15) is the root >19/10 of C^4+C^3-4C^2-4C+1.
H=(1,-4,-4,1,1)
PC=[(Q(2),0,0,0),(0,Q(1),0,0)]
for j in range(2,8):
    PC.append(red([a-b for a,b in zip([0,*PC[-1]],[*PC[-2],0])],H))
Ce=Z+POW[-1]
CP=(E(1),Ce,Ce*Ce,Ce*Ce*Ce)
assert all(sum((c*Cj for c,Cj in zip(P,CP)),E(0))==POW[j]+POW[-j%30]
           for j,P in enumerate(PC))
def evaluate(p,q):
    y=Q(0)
    for c in p[::-1]:y=y*q+c
    return y
cbr=[Q(1956295201467,10**12),Q(1956295201468,10**12)]
assert Q(19,10)<cbr[0]<cbr[1]<2
assert evaluate(H,cbr[0])<0<evaluate(H,cbr[1])
@lru_cache(None)
def rsign(a):
    q=E(a)
    assert q==q.conjugate()
    if not q:return 0
    p=tuple(sum(c*P[i] for c,P in zip(q.a,PC))/2 for i in range(4))
    assert any(p)
    for _ in range(64):
        b,c=cbr;l=h=Q(0)
        for v in p[::-1]:
            l,h=min(l*b,l*c)+v,max(h*b,h*c)+v
        if l>0:return 1
        if h<0:return -1
        m=(b+c)/2
        h0=evaluate(H,m)
        assert h0
        cbr[int(h0>0)]=m
    raise AssertionError(("unresolved real sign",a))
def sign(a):return rsign(field(a).a)
def proper(a):return sign(a)>0 and sign(1-a)>0

# Four axes: special axes are 0 and 2/5 in units of pi. Remaining are p<q.
pa,qa,alpha,beta=S.symbols("p q a b")
half=S.Rational(1,2); h=S.Rational(2,5)
DS=(pa,qa,qa-pa,pa-h,qa-h)
E0=((0,1),(0,2),(1,2),(1,3),(2,3))
def axis_rows():
    out=[]; work=0
    for lab in product((0,1),repeat=5):
        if len(set(lab))<2:continue
        for sh in product((0,1),repeat=5):
            work+=1
            eq=[(v if s==0 else 1-v)-(alpha,beta)[l] for v,s,l in zip(DS,sh,lab)]
            sol=S.linsolve(eq, (pa,qa,alpha,beta))
            if not sol: continue
            (P,Q,A,B),=sol
            assert not (P.free_symbols|Q.free_symbols|A.free_symbols|B.free_symbols)
            if h<P<Q<1 and 0<A<=half and 0<B<=half and A!=B:
                uv=tuple(e for e,j in zip(E0,lab) if j==0)
                tv=tuple(e for e,j in zip(E0,lab) if j==1)
                assert all(15*q0==int(15*q0) for q0 in (P,Q,A,B))
                out.append((int(15*P),int(15*Q),int(15*A),int(15*B),uv,tv))
    return sorted(out),work

def cross(first,last):
    a,b=first;p,q=last
    return tuple(norm(u-v) for u,v in ((a,p),(b,p),(a,q),(b,q)))

def new_segment(segment,u,v,L):
    a,b,c,d=L
    if b+c-a-d!=2*real(u.conjugate()*v):return
    su=(a+c-b-d)/4;sv=(c+d-a-b)/4
    den=u.conjugate()*v-u*v.conjugate()
    assert den
    m=(segment[0]+segment[1])/2+2*(su*v-sv*u)/den
    out=(m-v/2,m+v/2)
    if cross(segment,out)==L:return out

L02=2-2*real(POW[3])
assert L02*L02-3*L02+1==0 and proper(L02)
D0=(E(0),E(1))
PC0=1-POW[3]
D3=(PC0,PC0+POW[6])
assert cross(D0,D3).count(E(1))==1
assert set(cross(D0,D3))=={E(1),L02}

def assignments(A):
    # U's shorter angle is A*pi/15. Its duplicated-adjacent type would be pi/2.
    co=real(POW[A]);delta=2*co
    assert sign(co)>0
    rows=[]
    up,low=(1+co)/2,(1-co)/2
    # Opposite: repeat each label at opposite positions, giving four profiles.
    rows.append(("opposite",(up,low), tuple(L for L in product((up,low),repeat=4)
                                              if L[0]==L[3] and L[1]==L[2] and L[0]!=L[1])))
    for t in (-1,1):
        x=1/(2+t*delta);y=x+t*delta
        assert (1-x)*(1-x)==x*y
        if proper(x) and proper(y) and x!=y:
            rows.append((f"triple{t}",(x,y),tuple(L for L in product((x,y),repeat=4) if L.count(x)==3)))
    return rows

def search(a,b,U,T,L):
    dirs=(POW[0],POW[a],POW[b],POW[6])
    S0=set(U)
    full=hits=0
    all_state=[{0:D0,3:D3}]
    while all_state:
        H=all_state.pop()
        if len(H)==4:
            full+=1
            cc=tuple(frozenset(cross(H[j],H[k])) for j,k in T)
            print("positioned tuple: T sizes / distinct T sets:",tuple(map(len,cc)),len(set(cc)),flush=True)
            if len(cc[0])==4 and all(a==cc[0] for a in cc):
                hits+=1
                print("candidate",a,b,U,T,tuple(tuple(q.a for q in H[k]) for k in range(4)),flush=True)
            continue
        r,j=next((r,j) for e in U for r,j in (e,e[::-1]) if r in H and j not in H)
        for p in L:
            P=new_segment(H[r],dirs[r],dirs[j],p)
            if P is None: continue
            q0=True
            for k,Q in H.items():
                cr=cross(Q,P)
                if not all(proper(q) for q in cr):
                    q0=False;break
                if tuple(sorted((j,k))) in S0 and cr not in L:
                    q0=False;break
            if q0:all_state.append({**H,j:P})
    return full,hits


def verify_pair_types():
    x,y,A,B,C,D=S.symbols("x y A B C D")
    M=S.Matrix([[2,1+A-B,1+C-D],[1+A-B,2*A,A+C-1],[1+C-D,A+C-1,2*C]])
    F=S.expand(-M.det()/2);J=A+D-B-C
    def val(f,L):
        return S.expand(f.subs(dict(zip((A,B,C,D),L)),simultaneous=True))
    assert val(F,(x,x,x,x))==2-4*x
    r=(1-x)**2-x*y
    q=(1-y)**2-x*y
    d=(x-y)**2-2*(x+y)+2
    for L in product((x,y),repeat=4):
        if len(set(L))<2:continue
        if L.count(x)==3 or L.count(y)==3:
            u,v=(x,y) if L.count(x)==3 else (y,x)
            assert val(F,L)==S.expand((u-v+2)*((1-u)**2-u*v))
            assert val(J,L)**2 in ((x-y)**2,(y-x)**2)
        elif L[0]==L[3]:
            assert val(F,L)==S.expand(2*(x-y-1)*(x-y+1)*(x+y-1))
            assert S.expand(val(J,L)**2-4*(x-y)**2)==0
        else:
            assert val(F,L)==S.expand(d)
            assert val(J,L)==0
    assert S.expand(d-r-q)==0
    assert S.expand(r-q-(x-y)*(x+y-2))==0
    for f,e in ((r,(1-x)*(1-2*x)),(q,x*(2*x-1)),(d,(2*x-1)**2)):
        assert S.expand(f.subs(y,1-x)-e)==0
    print("ordinary singleton / 14 two-label array identities and incompatibilities: verified")

def main():
    verify_pair_types()
    rows,work=axis_rows()
    assert work==960
    assert [(a,b,A,B) for a,b,A,B,U,T in rows]==[
        (7,14,1,7),(7,14,7,1),(9,12,3,6),(9,12,6,3)]
    assert all(2*A!=15 for a,b,A,B,U,T in rows)
    print("axis charts / distinct placements with named supports:",work,len(rows),flush=True)
    counts=[]
    for a,b,A,B,U,T in rows:
        print("axes, angles U/T:",a,b,A,B,"; U pairs:",U,flush=True)
        assert U and T
        for mode,lab,L in assignments(A):
            out=search(a,b,U,T,L);counts.append(out)
            print("reconstructed / constant T supports:",mode,*out,flush=True)
    assert counts==[(1,0)]+[(0,0)]*6
    print("special singleton with ordinary supports U<=2 and T=4: impossible")
if __name__=="__main__":main()
