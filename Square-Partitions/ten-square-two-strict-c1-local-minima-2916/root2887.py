#!/usr/bin/env python3
"""Rational-grid interval and differential arithmetic for a local length chart."""
from collections import deque
from fractions import Fraction as F
from math import factorial
DIMS=19
SCALE=10**72

class I:
    __slots__=("lo","hi")
    def __init__(self,lo,hi):
        assert lo<=hi
        self.lo,self.hi=lo,hi
    @staticmethod
    def q(x):
        if isinstance(x,I):return x
        x=F(x)
        a=x.numerator*SCALE;b=x.denominator
        return I(a//b,-((-a)//b))
    def __add__(self,y):
        if isinstance(y,J):return NotImplemented
        y=I.q(y);return I(self.lo+y.lo,self.hi+y.hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,y):
        if isinstance(y,J):return NotImplemented
        return self+-I.q(y)
    def __rsub__(self,y):return I.q(y)+-self
    def __mul__(self,y):
        if isinstance(y,J):return NotImplemented
        y=I.q(y)
        A=[u*v for u in (self.lo,self.hi) for v in (y.lo,y.hi)]
        return I(min(A)//SCALE,-((-max(A))//SCALE))
    __rmul__=__mul__
    def __truediv__(self,y):
        if isinstance(y,J):return NotImplemented
        y=I.q(y)
        assert y.lo*y.hi>0
        A=[(u*SCALE,v) for u in (self.lo,self.hi) for v in (y.lo,y.hi)]
        return I(min(a//b for a,b in A),max(-((-a)//b) for a,b in A))
    def __rtruediv__(self,y):return I.q(y)/self
    def mag(self):return max(abs(self.lo),abs(self.hi))
    def mid(self):return F(self.lo+self.hi,2*SCALE)
    def __repr__(self):return "I("+str((self.lo,self.hi))+")"

ZERO=I.q(0);ONE=I.q(1)
class J:
    __slots__=("a","d")
    def __init__(self,a,d=None):
        self.a=I.q(a)
        self.d=[ZERO]*DIMS if d is None else d
    @staticmethod
    def q(x):return x if isinstance(x,J) else J(x)
    def __add__(self,y):
        y=J.q(y);return J(self.a+y.a,[a+b for a,b in zip(self.d,y.d)])
    __radd__=__add__
    def __neg__(self):return J(-self.a,[-a for a in self.d])
    def __sub__(self,y):return self+-J.q(y)
    def __rsub__(self,y):return J.q(y)+-self
    def __mul__(self,y):
        y=J.q(y);return J(self.a*y.a,[a*y.a+self.a*b for a,b in zip(self.d,y.d)])
    __rmul__=__mul__
    def __truediv__(self,y):
        y=J.q(y);r=self.a/y.a
        return J(r,[(a-r*b)/y.a for a,b in zip(self.d,y.d)])
    def __rtruediv__(self,y):return J.q(y)/self

def val(x):return x.a if isinstance(x,J) else I.q(x)
def chain(x,v,d):return J(v,[d*e for e in x.d]) if isinstance(x,J) else v
def ipoly(x, coef):
    y=ZERO
    for a in coef[::-1]:y=y*x+a
    return y
def polycoef(odd,shift,degree=32):
    a=[F(0)]*(2*degree+odd-1)
    for k in range(degree): a[2*k+odd]=F((-1)**k,factorial(2*k+shift))
    return a
CS=polycoef(0,0,38)
SN=polycoef(1,1,38)
SG=polycoef(1,3,38)
SI=polycoef(0,1,38)
SIG=[k*a for k,a in enumerate(SI) if k]
SGG=[k*a for k,a in enumerate(SG) if k]

# Every trig, sinc or segment polynomial remainder used below is bounded
# by one grid unit; the asserted rational guards cover the function and
# the directly differentiated series.
assert F(1,factorial(75)) < F(1,SCALE)
assert F(240, factorial(76)) < F(1,SCALE)

def atanbox(x):
    a=sum((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(50))
    return a,a+x**101/F(101)
u,v=atanbox(F(1,5));w,z=atanbox(F(1,239))
PI=I(I.q(16*u-4*z).lo,I.q(16*v-4*w).hi)
K=PI/6
ERR=I(-1,1)
def sincos(x):
    a=val(x)
    k=round(2*a.mid()/PI.mid())
    a=a-k*PI/2
    assert a.mag()<=SCALE
    sn=ipoly(a,SN)+ERR;cs=ipoly(a,CS)+ERR
    if k%4==1: sn,cs=cs,-sn
    elif k%4==2: sn,cs=-sn,-cs
    elif k%4==3: sn,cs=-cs,sn
    return chain(x,sn,cs),chain(x,cs,-sn)
def sinc(x):
    a=val(x);assert a.mag()<=SCALE
    s=ipoly(a,SI)+ERR
    return chain(x,s,ipoly(a,SIG)+ERR)
def segmentfn(x):
    a=val(x);assert a.mag()<=SCALE
    s=ipoly(a,SG)+ERR
    return chain(x,s,ipoly(a,SGG)+ERR)
def disp(alpha,tau,length):
    s,c=sincos(alpha+tau/2)
    d=length*sinc(tau/2);return (d*c,d*s)

def linear(A,b):
    # Principal-elimination pivots are positive throughout the certified box.
    A=[row[:]+[z] for row,z in zip(A,b)]
    n=len(b)
    for j in range(n):
       assert val(A[j][j]).lo>0
       for k in range(j+1,n):
          q=A[k][j]/A[j][j]
          for l in range(j+1,n+1): A[k][l]=A[k][l]-q*A[j][l]
    x=[None]*n
    for k in range(n-1,-1,-1):
       x[k]=(A[k][-1]-sum(A[k][j]*x[j] for j in range(k+1,n)))/A[k][k]
    return x

def add(p,q):return tuple(a+b for a,b in zip(p,q))
def sub(p,q):return tuple(a-b for a,b in zip(p,q))
def det(p,q):return p[0]*q[1]-p[1]*q[0]

DATA={
14427: (
"01 02 06 07 08 09 12 23 29 34 39 45 48 49 56 58 67 68 89",
"012 029 067 086 098 239 349 458 489 568",
[-4,1,0,-1,0,-1,0,1,2,2],
"0.284364607963049909 0.075019018940982701 0.075019018940982701 0.284364607963049798 0.157386426947540931 0.157386426947541069 0.318528598782455263 0.176165628874004526 0.347887717878407776 0.218380149181117256 0.201936135228628161 0.218380149181117339 0.204697135815909398 0.204697135815909287 0.176165628874004054 0.201936135228628216 0.318528598782455263 0.347887717878408165 0.303704844000526941"),
14428:(
"01 06 07 08 09 12 19 23 29 34 39 45 48 49 56 58 67 68 89",
"019 067 086 098 129 239 349 458 489 568",
[-2,-1,2,-1,0,-1,0,1,2,0],
"0.246159702235551392 0.079037610112628429 0.295879407658071525 0.145226333063974145 0.202862843545012717 0.256896286207618729 0.129372331153864345 0.233718476449521706 0.344793564824960763 0.266153354347508309 0.125203885355438721 0.214365057482364119 0.235397716704336984 0.151439907440758775 0.194338224689220795 0.188558116100445067 0.297706954844080829 0.336724469863074971 0.303805137610652309")
}
WALL=[(1,0),(0,1),(0,1),(1,1),(1,1),(0,0),(0,0),(1,0)]
WC=[3,6,6,9,9,0,0,3] # inward wall angles in pi/6 units
CORNER={1:(1,0),3:(1,1),5:(0,1),7:(0,0)}

def setup(ID):
    e0,t0,defect,x0=DATA[ID]
    E=[tuple(map(int,e)) for e in e0.split()]
    TT=[tuple(map(int,t)) for t in t0.split()]
    x0=[F(x) for x in x0.split()]
    F0={(a,b):k for k,t in enumerate(TT) for a,b in zip(t,t[1:]+t[:1])}
    assert len(F0)==30
    F0.update({((k+1)%8,k):10+k for k in range(8)})
    ev=[(F0[j,i],F0[i,j]) for i,j in E]
    assert len(F0)==38
    D0=[0]*10
    nb=[[] for _ in range(10)]
    g=[[] for _ in range(18)]
    for k,((a,b),(i,j)) in enumerate(zip(E,ev)):
        nb[a].append((b,k,1));nb[b].append((a,k,-1))
        g[i].append((j,k,1));g[j].append((i,k,-1))
    for i in range(10):
        d=len(nb[i])
        D0[i]=(12-2*d if i>=8 else 8-2*d-(3 if i in CORNER else 0))
    assert D0==defect and sum(defect)==0
    tree=[];at={10};todo=deque([10])
    while todo:
        i=todo.popleft()
        for j,k,sgn in g[i]:
            if j not in at:
                at.add(j);todo.append(j);tree.append((i,j,k,sgn))
    extra=sorted(set(range(len(E)))-{k for i,j,k,d in tree})
    assert len(tree)==17 and len(extra)==2
    off=lambda v,l:4*TT[v].index(l) if v<10 else 0
    AB={10:[3]+[0]*19}
    for i,j,k,sgn in tree:
        a,b=E[k]
        if sgn==-1:a,b=b,a
        u=AB[i][:]
        u[0]+=off(i,a)+6-off(j,b);u[k+1]+=sgn
        AB[j]=u
    def angle(expr):
        # Coefficients of tau_e in a label-gradient cochain, evaluated
        # exactly using B tau = defect * pi/6. Angles check modulo 2*pi.
        p={0:0};todo=deque([0])
        while todo:
            a=todo.popleft()
            for b,k,d in nb[a]:
                q=p[a]-d*expr[1+k]
                if b not in p:p[b]=q;todo.append(b)
                else:assert p[b]==q
        assert len(p)==10
        assert (expr[0]+sum(p[a]*defect[a] for a in range(10)))%12==0
    for k in extra:
        i,j=ev[k];a,b=E[k]
        q=[x-y for x,y in zip(AB[i],AB[j])]
        q[0]+=off(i,a)+6-off(j,b)
        q[1+k]+=1
        angle(q)
    for w in range(8):
        q=AB[10+w][:]
        q[0]-=WC[w]
        angle(q)
    bearing=[AB[i][:] for i,j in ev]
    for k,((i,j),(a,b)) in enumerate(zip(ev,E)):bearing[k][0]+=off(i,a)
    # A direct cycle check on the labeled oriented augmented rotation system.
    paths=[[] for _ in range(10)]
    for (a,b),(i,j) in zip(E,ev):
        paths[a].append((i,j));paths[b].append((j,i))
    for i in range(8):
        g,h=10+(i-1)%8,10+i
        if i in CORNER:
            z=18+i
            paths[i]+=[(g,z),(z,h)]
        else:paths[i].append((g,h))
    for P in paths:
        nxt=dict(P);assert len(nxt)==len(P)
        s=P[0][0];z=s
        for k in range(len(P)):
            z=nxt[z];assert (z==s)==(k==len(P)-1)

    def eval0(length,deriv=False):
        ln=([J(e,[ONE if i==j else ZERO for j in range(DIMS)])
             for i,e in enumerate(length)] if deriv else length)
        # The reduced dual Laplace matrix; zero gauge is p_0.
        q=[[(J(0) if deriv else ZERO) for i in range(10)] for j in range(10)]
        for k,(i,j) in enumerate(E):
            q[i][j]-=ln[k];q[j][i]-=ln[k]
            q[i][i]+=ln[k];q[j][j]+=ln[k]
        p=[0]+linear([r[1:] for r in q[1:]],[K*b for b in defect[1:]])
        tau=[ln[k]*(p[i]-p[j]) for k,(i,j) in enumerate(E)]
        alpha=[b[0]*K+sum(a*t for a,t in zip(b[1:],tau) if a) for b in bearing]
        dd=[disp(a,t,l) for a,t,l in zip(alpha,tau,ln)]
        V={10:(0,0)}
        for i,j,k,d in tree:V[j]=add(V[i],dd[k]) if d==1 else sub(V[i],dd[k])
        V=[(V[k][0]-V[16][0],V[k][1]) for k in range(18)]
        out=[]
        for k in extra:
            i,j=ev[k];out+=list(sub(add(V[i],dd[k]),V[j]))
        for w,(coord,n) in enumerate(WALL):
            if w not in (0,6):out.append(V[10+w][coord]-n)
        A=[0]*10
        for k,((a,b),(i,j)) in enumerate(zip(E,ev)):
            t=tau[k];l=ln[k]
            z=(det(V[i],V[j])+l*l*segmentfn(t))/2
            A[a]+=z;A[b]-=z
        for i in range(8):
            a,b=V[10+(i-1)%8],V[10+i]
            A[i]+=(det(a,CORNER[i])+det(CORNER[i],b) if i in CORNER else det(a,b))/2
        out+=[5*(a-F(1,10)) for a in A[:9]]
        assert len(out)==DIMS
        return out,V,alpha,tau,A
    chart={
        'edges':[[a,b,i,j] for (a,b),(i,j) in zip(E,ev)],
        'tree_parent_arcs':list(map(list,tree)),
        'non_tree_arcs':extra,
        'start_bearing_coefficients':bearing,
        'defect_in_pi_over_six_units':defect,
        'laplace_gauge_label':0,
        'area_residual_labels':list(range(9)),
        'wall_normals':[[w,*WALL[w]] for w in range(8) if w not in (0,6)],
        'coordinate_gauges':[[0,1,0],[6,0,0]],
    }
    return x0,E,ev,eval0,chart

def certify_root(ID,radius=F(1,10**6)):
    center,E,ev,evaluate,chart=setup(ID)
    box=[I(I.q(c-radius).lo,I.q(c+radius).hi) for c in center]
    assert all(l.lo>0 for l in box)
    f,V,alpha,tau,area=evaluate(box,True)
    G=[z.d for z in f]
    fc=evaluate([I.q(c) for c in center])[0]
    datum=fixed[str(ID)]
    MS=datum['preconditioner_scale'];ints=datum['preconditioner']
    assert MS==10**12 and len(ints)==19 and all(len(row)==19 for row in ints)
    assert set(datum)==set(chart)|{'preconditioner','preconditioner_scale'}
    assert all(datum[k]==v for k,v in chart.items())
    M=[[I.q(F(x,MS)) for x in row] for row in ints]
    err=max(sum((I.q(int(i==j))-sum(M[i][k]*G[k][j] for k in range(DIMS))).mag()
                for j in range(DIMS)) for i in range(DIMS))
    correction=max(sum(M[i][k]*fc[k] for k in range(DIMS)).mag()
                   for i in range(DIMS))
    assert err<SCALE and F(correction,SCALE)+F(err,SCALE)*radius<radius
    tight=F(correction,SCALE-err)
    assert tight<radius
    length=I(I.q(sum(center)-DIMS*tight).lo,I.q(sum(center)+DIMS*tight).hi)
    assert length.lo>I.q(F(4229706,10**6)).hi
    g0=(err*10**9+SCALE-1)//SCALE
    g1=(correction*10**18+SCALE-1)//SCALE
    print(ID,'q bound',g0,'/10^9; center correction',g1,'/10^18',flush=True)
    a,b=length.lo*10**12//SCALE,(length.hi*10**12+SCALE-1)//SCALE
    assert length.lo*10**12>a*SCALE and b*SCALE>length.hi*10**12
    print(ID,'strict length [1e-12 enclosure]',a,b,flush=True)
    prove_embedding(ID,ev,box,V,alpha,tau)
    return box,evaluate

def prove_embedding(ID,ev,box,V,alpha,tau):
    V=[tuple(map(val,z)) for z in V]
    alpha=list(map(val,alpha));tau=list(map(val,tau))
    # Exact wall order and clearance of every interior vertex.
    for i,z in enumerate(V):
        if i<10:assert all(0<t.lo<=t.hi<SCALE for t in z)
        else:
            coord,n=WALL[i-10]
            assert 0<z[1-coord].lo<=z[1-coord].hi<SCALE
    assert V[11][1].hi<V[12][1].lo and V[13][0].lo>V[14][0].hi
    assert V[15][1].lo>V[16][1].hi and V[17][0].hi<V[10][0].lo
    # The reference arcs have turns <1, so arcs with a shared interior
    # triple lie permanently in their disjoint outgoing cones.
    assert all(t.mag()<SCALE for t in tau)
    M=24
    image=[]
    for k,(u,v) in enumerate(ev):
        tips=[q for q in (u,v) if q>=10]
        assert len(tips)<=1
        wall=WALL[tips[0]-10] if tips else None
        row=[]
        for j in range(M):
            t=I(I.q(F(j,M)).lo,I.q(F(j+1,M)).hi)
            Z=add(V[u],disp(alpha[k],tau[k]*t,box[k]*t))
            for c,p in enumerate(Z):
                if wall is None or c!=wall[0]:
                    assert 0<p.lo<=p.hi<SCALE,(ID,k,j,c,p)
                elif wall[1]==0:
                    assert p.hi<SCALE,(ID,k,j,c,p)
                else:
                    assert p.lo>0,(ID,k,j,c,p)
                # At the incident wall, inward-normal displacement is
                # strictly positive from the tip for every positive
                # parameter, since the tangent stays within 1 radian
                # of the inward normal in the traversal from that tip.
            row.append(Z)
        image.append(row)
    def apart(u,v):
        return any(a.hi<b.lo or b.hi<a.lo for a,b in zip(u,v))
    count=0
    for i,(u,v) in enumerate(ev):
        for j,(x,y) in enumerate(ev[:i]):
            if u in (x,y) or v in (x,y):continue
            count+=1
            assert all(apart(A,B) for A in image[i] for B in image[j]),(ID,i,j)
    print(ID,'positive 19 arcs; vertices and wall orders; nonincident tube pairs',count,flush=True)

if __name__=="__main__":
    import json,sys
    with open(sys.argv[1] if len(sys.argv)>1 else 'chart-matrices.json',encoding='utf-8') as f:
        fixed=json.load(f)
    assert set(fixed)==set(map(str,DATA))
    for ID in DATA:
        certify_root(ID)
