#!/usr/bin/env python3
"""Singleton special and exactly two other supports: exact N17 exclusion."""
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


from itertools import permutations

ZERO=(E(0),)*4
def vv(x,y):return tuple(a+b for a,b in zip(x,y))
def ww(x,y):return tuple(a-b for a,b in zip(x,y))
def scale(a,k):return tuple(x*k for x in a)
IUNIT=Z-Z.conjugate()
var1=(E(1),IUNIT,E(0),E(0))
var2=(E(0),E(0),E(1),IUNIT)
Dcenters=((D0[0]+D0[1])/2,None,None,(D3[0]+D3[1])/2)
FVAR=(ZERO,var1,var2,ZERO)
FCST=(Dcenters[0],E(0),E(0),Dcenters[3])
PERMS=tuple(P for P in permutations(range(4))
            if frozenset((P[0],P[3])) in (frozenset((0,3)),frozenset((1,2))))
assert len(PERMS)==8
def centered(e,dirs):
    a,b=e; u,v=dirs[a],dirs[b]
    const=FCST[b]-FCST[a]
    var=ww(FVAR[b],FVAR[a])
    bumps=((u-v)/2,(-u-v)/2,(u+v)/2,(-u+v)/2)
    out=[]
    for p in bumps:
        coeff=tuple(2*real(x*p.conjugate()) for x in var)
        c=norm(p)-Q(1,2)+2*real(const*p.conjugate())
        out.append((*coeff,c))
    return out

def reduce_rows(rows):
    rows=[list(row) for row in rows]
    rank=0
    piv=[]
    for j in range(4):
        i=next((i for i in range(rank,len(rows)) if rows[i][j]),None)
        if i is None:continue
        rows[i],rows[rank]=rows[rank],rows[i]
        w=rows[rank][j]
        iw=1/w
        rows[rank]=[x*iw for x in rows[rank]]
        for i in range(len(rows)):
            if i==rank:continue
            c=rows[i][j]
            if c:rows[i]=[a-c*b for a,b in zip(rows[i],rows[rank])]
        piv.append(j);rank+=1
    if any(row[4] and not any(row[:4]) for row in rows):return -1,None
    if rank==4:return rank,tuple(-row[4] for row in rows[:4])
    return rank,rows[:rank]

def ordered_comparisons(U,T,dirs):
    groups=[]
    for G in (U,T):
        e=G[0]
        row1=centered(e,dirs)
        c0=real(dirs[e[0]]*dirs[e[1]].conjugate())
        for f in G[1:]:
            c1=real(dirs[f[0]]*dirs[f[1]].conjugate());row2=centered(f,dirs)
            poss=[]
            for P in PERMS:
                assert c0
                if c1!=(c0 if P[0] in (0,3) else -c0):continue
                poss.append([ww(row2[j],row1[P[j]]) for j in range(2)])
            assert len(poss)==4
            groups.append(poss)
    assert len(groups)==3
    return groups

def test_solution(s,dirs,U,T):
    c=[FCST[0],s[0]+s[1]*IUNIT,s[2]+s[3]*IUNIT,FCST[3]]
    H=[(m-u/2,m+u/2) for m,u in zip(c,dirs)]
    arrays={e:cross(H[e[0]],H[e[1]]) for e in E0}
    if not all(proper(q) for A in arrays.values() for q in A):return False
    for G in (U,T):
        q0=tuple(sorted(x.a for x in arrays[G[0]]))
        if any(tuple(sorted(x.a for x in arrays[e]))!=q0 for e in G[1:]):return False
    print("valid ordinary arrays",[(e,len(set(arrays[e]))) for e in E0],
          "union",len(set(q for A in arrays.values() for q in A)|{L02}),flush=True)
    return H

def completion(E):
    P,Q,R=E[0],E[1],E[6]
    assert P==0 and Q==1
    den=Q.conjugate()*R-Q*R.conjugate()
    assert den
    pal=sorted({norm(b-a) for a,b in combinations(E,2)}-{ELEM1},key=lambda q:q.a)
    assert len(pal)==7 and all(proper(x) for x in pal)
    pts=set()
    for a,b,c in product(pal,repeat=3):
        p=((a-b+norm(Q))*R-(a-c+norm(R))*Q)/den
        if norm(p)!=a:continue
        if all(norm(p-q) in pal for q in E):pts.add(p)
    pts=sorted(pts,key=lambda q:q.a)
    edges={(j,i) for j,i in combinations(range(len(pts)),2) if norm(pts[i]-pts[j]) in pal}
    best=0
    def walk(P,left):
        nonlocal best
        best=max(best,len(P))
        for a in left:
            walk(P+[a],[j for j in left if j>a and (a,j) in edges])
    walk([],list(range(len(pts))))
    assert (len(pts),len(edges),best)==(3,2,2)
    print("unique full-palette endpoint geometry / possible isolates / edges / largest clique:",1,len(pts),len(edges),best,flush=True)
    return best

ELEM1=E(1)


def audit_orbits():
    a,b,c,d=S.symbols("a b c d"); X=(a,b,c,d)
    F=S.expand(-S.Matrix([[2,1+a-b,1+c-d],
             [1+a-b,2*a,a+c-1],[1+c-d,a+c-1,2*c]]).det()/2)
    def gram(L):return S.expand(F.subs(dict(zip(X,L)),simultaneous=True))
    counts=[]
    for I in ((0,0,0,0),(0,0,0,1),(0,0,1,1),(0,0,1,2),(0,1,2,3)):
        todo=set(permutations(tuple(X[k] for k in I)))
        reps=[]
        while todo:
            f=min(todo,key=str);reps.append(f)
            todo-={tuple(f[j] for j in p) for p in PERMS}
        ds=[X[i]-X[j] for i,j in combinations(sorted(set(I)),2)]
        R0=sum(X[k] for k in I)-3
        allowed={S.expand(sig*u*v*R0) for u,v in product(ds,repeat=2) for sig in (-1,1)}
        for p,q in combinations(reps,2):
            assert S.expand(gram(p)-gram(q)) in allowed
        counts.append(len(reps))
    assert counts==[1,1,2,2,3]
    print("four-entry multiset profiles / total D4 orbits:",len(counts),sum(counts))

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


def audit_three_labels():
    a,b,c,d,x,y,z,p,q=S.symbols("a b c d x y z p q")
    F=S.expand(-S.Matrix([[2,1+a-b,1+c-d],
                  [1+a-b,2*a,a+c-1],[1+c-d,a+c-1,2*c]]).det()/2)
    J=a+d-b-c
    def rx(x,y,z):return x*x+x*(y-z)**2-x*(y+z+2)+y*z-y-z+2
    def ox(x,y,z):return (1-x)**2-y*z
    n=0
    for L in product((x,y,z),repeat=4):
        if len(set(L))!=3:continue
        r=next(w for w in L if L.count(w)==2)
        u,v=[w for w in (x,y,z) if w!=r]
        pair=tuple(i for i,w in enumerate(L) if w==r)
        form,ang=((2*r-u-v+2)*ox(r,u,v),2*r-u-v) if pair in ((0,3),(1,2)) else (rx(r,u,v),u-v)
        sub=dict(zip((a,b,c,d),L))
        assert S.expand(F.subs(sub,simultaneous=True)-form)==0
        assert S.expand(J.subs(sub,simultaneous=True)**2-ang**2)==0
        n+=1
    assert n==36
    assert S.expand(rx(x,y,z)-rx(y,x,z)+(x-y)*((1-x)*(1-y)+2*z-z*z))==0
    assert S.expand(ox(x,y,z)-ox(y,x,z)-(x-y)*(x+y+z-2))==0
    u=rx(x,y,z).subs({x:p*p,y:1-p*q,z:q*q},simultaneous=True)
    assert S.expand(u-(p*p+p*q-1)*(p*p-1+p*q*(p*q+q*q-2)))==0
    print("ordinary three-label arrays / adjacent, opposite, mixed incompatibility identities:",n,3)

def main():
    verify_pair_types()
    audit_three_labels()
    audit_orbits()
    rows,work=axis_rows()
    assert work==960 and [(a,b,A,B) for a,b,A,B,U,T in rows]==[(7,14,1,7),(7,14,7,1),(9,12,3,6),(9,12,6,3)]
    print("axis charts / named placements:",work,len(rows))
    allH={};counts=[]
    for a,b,A,B,U,T in rows:
        dirs=(POW[0],POW[a],POW[b],POW[6])
        groups=ordered_comparisons(U,T,dirs)
        ranks={};good=set();full=set()
        for cand in product(*groups):
            r,s=reduce_rows([row for G in cand for row in G])
            ranks[r]=ranks.get(r,0)+1
            if r==4:full.add(s)
            if 0<=r<4:print("lower rank",a,b,A,B,r,flush=True)
        for w in full:
            H=test_solution(w,dirs,U,T)
            if H:
                good.add(w)
                EE=tuple(q for P in H for q in P)
                allH[frozenset(EE)]=EE
        assert ranks=={-1:48,4:16} and len(full)==2
        counts.append(len(good))
        print("chart / ranks / distinct solutions / valid:",(a,b,A,B),sorted(ranks.items()),len(full),len(good),flush=True)
    assert counts==[0,0,1,1]
    assert len(allH)==1
    assert completion(next(iter(allH.values())))<9
if __name__=="__main__":main()
