"""Standalone Decimal interval and automatic differentiation audit.

Run "python3 independent.py [path-to-input-directory]".
Only root.txt and price-matrix.txt are read. No imported verifier code.
"""
from decimal import Decimal as D, getcontext, ROUND_FLOOR, ROUND_CEILING
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Run with assertions enabled.')
getcontext().prec = 54
up = getcontext().copy()
up.rounding = ROUND_CEILING
dn = getcontext().copy()
dn.rounding = ROUND_FLOOR

class Box:
    __slots__ = ('l', 'h')

    def __init__(self, x=0, y=None):
        assert not isinstance(x,float) and not isinstance(y,float)
        self.l = D(x)
        self.h = D(y) if y is not None else self.l
        assert self.l <= self.h

    def __repr__(self):
        return f'[{self.l:.14E},{self.h:.14E}]'

    def __neg__(self):
        return Box(-self.h,-self.l)

    def __add__(a,b):
        if isinstance(b,Jet):
            return NotImplemented
        b = box(b)
        return Box(dn.add(a.l,b.l),up.add(a.h,b.h))
    __radd__ = __add__

    def __sub__(a,b):
        return a+(-b)
    def __rsub__(a,b):
        return b+(-a)

    def __mul__(a,b):
        if isinstance(b,Jet):
            return NotImplemented
        b = box(b)
        if not (a.l or a.h) or not (b.l or b.h):
            return ZERO
        return Box(min(dn.multiply(x,y) for x in (a.l,a.h) for y in (b.l,b.h)),
                   max(up.multiply(x,y) for x in (a.l,a.h) for y in (b.l,b.h)))
    __rmul__ = __mul__

    def inv(self):
        assert self.l > 0 or self.h < 0
        return Box(dn.divide(D(1),self.h),up.divide(D(1),self.l))

    def __truediv__(a,b):
        if isinstance(b,Jet):
            return NotImplemented
        return a*box(b).inv()
    def __rtruediv__(a,b):
        return b*a.inv()

    def __abs__(a):
        return Box(max(D(0),a.l,-a.h),max(a.h,-a.l))

    def exp(self):
        # Python Decimal.exp, ln are correctly rounded to nearest.
        return Box(self.l.exp().next_minus(),self.h.exp().next_plus())

    def ln(self):
        assert self.l > 0
        return Box(self.l.ln().next_minus(),self.h.ln().next_plus())

    def mid(self):
        return (self.l+self.h)/2

    def pos(self):
        return Box(max(D(0),self.l),max(D(0),self.h))


ZERO = Box(0)
ONE = Box(1)
def box(v):
    return v if isinstance(v,Box) else Box(v)

def pad(x):
    return Box(-D(x),D(x))

def F(x):
    return 1/(1+x.exp())

def dilog_half(q):
    """Series through n=190, remaining positive tail <= 2^-190."""
    assert q.l>=0 and q.h<=D('0.5')
    # Explicit remainder in ordinary units, added after Horner evaluation.
    result=ZERO
    for k in range(190,0,-1):
        result=q*(result+ONE/(k*k))
    return result+Box(0,'1e-56')

def dilog_neg_small(u):
    """Li_2(-e^-u) for u positive, by Landen reflection."""
    q=F(u)
    a=-(1-q).ln()
    return -dilog_half(q)-a*a/2

ln2=Box(2).ln()

def dilog_neg(u):
    if u.l>0:
        return dilog_neg_small(u)
    assert u.h<0
    return -PI6-u*u/2-dilog_neg_small(-u)


class Jet:
    """Scalar value, vector of first derivatives and upper triangle of Hessian."""
    __slots__=('x','d','h')

    @classmethod
    def dimension(cls,n):
        cls.n=n
        cls.pairs=[(i,j) for i in range(n) for j in range(i,n)]

    def __init__(self,x,d=None,h=None):
        self.x=box(x)
        self.d=d if d is not None else [ZERO]*Jet.n
        self.h=h if h is not None else [ZERO]*len(Jet.pairs)

    def __neg__(self):
        return Jet(-self.x,[-p for p in self.d],[-p for p in self.h])

    def __add__(a,b):
        if not isinstance(b,Jet):
            return Jet(a.x+b,a.d,a.h)
        return Jet(a.x+b.x,[p+q for p,q in zip(a.d,b.d)],[p+q for p,q in zip(a.h,b.h)])
    __radd__=__add__

    def __sub__(a,b):
        return a+(-b)
    def __rsub__(a,b):
        return b+(-a)

    def __mul__(a,b):
        if not isinstance(b,Jet):
            return Jet(a.x*b,[p*b for p in a.d],[p*b for p in a.h])
        d=[p*b.x+q*a.x for p,q in zip(a.d,b.d)]
        h=[p*b.x+q*a.x+a.d[i]*b.d[j]+a.d[j]*b.d[i]
           for (i,j),p,q in zip(Jet.pairs,a.h,b.h)]
        return Jet(a.x*b.x,d,h)
    __rmul__=__mul__

    def apply(self,val,first,second):
        return Jet(val,[first*p for p in self.d],
                   [first*p+second*self.d[i]*self.d[j] for (i,j),p in zip(Jet.pairs,self.h)])

    def inv(self):
        q=self.x.inv()
        return self.apply(q,-q*q,2*q*q*q)

    def __truediv__(a,b):
        if isinstance(b,Jet):
            return a*b.inv()
        return a*box(b).inv()

    def __rtruediv__(a,b):
        return b*a.inv()

    def matrix(self):
        H=[[None]*Jet.n for _ in range(Jet.n)]
        for (i,j),z in zip(Jet.pairs,self.h):
            H[i][j]=H[j][i]=z
        return H


PI6=2*dilog_half(Box('0.5'))+ln2*ln2

def read_data(here):
    root=[Box(x) for x in (here/'root.txt').read_text().split()]
    K=[[Box(x) for x in s.split()] for s in (here/'price-matrix.txt').read_text().splitlines()]
    assert len(root)==12 and len(K)==5 and all(len(r)==5 for r in K)
    return root,K


def benchmark():
    def objective(v):
        return (1+(-v).exp()).ln()-v*F(v)
    lo,hi=D(1),D(2)
    assert objective(Box(lo)).l>0 and objective(Box(hi)).h<0
    for _ in range(126):
        m=(lo+hi)/2
        b=objective(Box(m))
        if b.l>0:
            lo=m
        else:
            assert b.h<0
            hi=m
    v=Box(lo,hi)
    power=v*(1+(-v).exp()).ln()
    heat=2*power-3*dilog_neg(v)
    return power,heat


Pstar,Qstar=benchmark()
# Terminal order H,C,A,B. Edge order HC, HA, HB, CA, CB, AB.
EDGES=((0,1),(0,2),(0,3),(1,2),(1,3),(2,3))

def model(w):
    v,a,b,d,e,A,B,C,D,L,z,t=w
    return [(v,Box('.5'),v-2*v*L,-L),
            (v,ONE,ZERO,ZERO),
            (a,b,A,B),
            (d,e,C,D)]


def crossings(data,pair):
    i,j=EDGES[pair]
    a,b,c,d=data[i]
    e,f,g,h=data[j]
    return (e-a)/(b-f),(g-c)/(d-h)


def primitive(row,x):
    """Jet of antiderivative of F and xF, evaluated at an arbitrary jet endpoint."""
    a,b,c,d=row
    if x=='+':
        return ZERO,ZERO
    if x=='-':
        return a/b,(-PI6-a*a/2)/(b*b)
    u=a+b*x
    f=F(u.x)
    g=f*(1-f)
    L=(1+(-u.x).exp()).ln()
    assert x.x.h<0 or x.x.l>0
    step=x if x.x.h<0 else ZERO
    J=-u.apply(L,-f,g)/b
    R=x*J+u.apply(dilog_neg(u.x),L,-f)/(b*b)
    return J-step,R-step*step/2


def endpoint(data,pair,x):
    i,j=EDGES[pair]
    u,v=primitive(data[i],x)
    w,h=primitive(data[j],x)
    return (data[i][2]-data[j][2])*(u-w)+(data[i][3]-data[j][3])*(v-h)


def seed(w,K=None):
    n=12 if K is None else 7
    Jet.dimension(n)
    I=[[ONE if i==j else ZERO for j in range(n)] for i in range(n)]
    T=I if K is None else I[:5]+[r+[ZERO,ZERO] for r in K]+I[-2:]
    return [Jet(x,d) for x,d in zip(w,T)]


def raw_value(w):
    W=seed(w)
    data=model(W)
    z,t=W[-2:]
    value=W[9]*Qstar
    for n in (2,3):
        a,b=crossings(data,n)
        value+=(endpoint(data,n,b)-endpoint(data,n,'-')+endpoint(data,n,z)
                -endpoint(data,n,a)-endpoint(data,n,t))
    a,b=crossings(data,5)
    value+=endpoint(data,5,b)-endpoint(data,5,a)
    return value+endpoint(data,0,t)-endpoint(data,0,z)


def inverse_guess(H):
    n=len(H)
    A=[[x.mid() for x in row]+[D(int(i==j)) for j in range(n)] for i,row in enumerate(H)]
    for i in range(n):
        p=max(range(i,n),key=lambda k:abs(A[k][i]))
        A[i],A[p]=A[p],A[i]
        scale=A[i][i]
        A[i]=[a/scale for a in A[i]]
        for k in range(n):
            if k!=i:
                A[k]=[x-A[k][i]*y for x,y in zip(A[k],A[i])]
    return [[Box(x) for x in row[n:]] for row in A]


def root_trial(w):
    # Directly differentiate the antiderivatives and the variable cuts.
    c=raw_value(w)
    W=[x+pad('1e-19') for x in w]
    e=raw_value(W)
    M=inverse_guess(c.matrix())
    H=e.matrix()
    disp=max(abs(sum(x*y for x,y in zip(row,c.d))).h for row in M)
    norm=max(sum(abs(sum(x*y for x,y in zip(row,col))-int(i==j))
                 for j,col in enumerate(zip(*H))).h for i,row in enumerate(M))
    ratio=(e.x/Pstar-1)*100
    assert disp<D('4.7e-34') and norm<D('3.5e-10')
    assert D('.37038077406152')<e.x.l<=e.x.h<D('.37038077406154')
    assert D('17.08064624957')<ratio.l<=ratio.h<D('17.08064624959')
    print('Contraction, displacement',f'{norm:.4E}',f'{disp:.4E}')
    print('Power, gain percent',e.x,ratio)
    return W


def enlarge(W,K,r):
    return ([x+pad(r) for x in W[:5]]+
            [x+pad((sum(abs(t) for t in row)*r).h) for x,row in zip(W[5:10],K)]+
            [W[10]+pad(r*30),W[11]+pad(r*1200)])


def occ(u):
    f=F(u.x)
    g=f*(1-f)
    return u.apply(f,-g,g*(1-2*f))


def point_gain(data,pair,x):
    """Gain at fixed x, as a jet in state coordinates."""
    i,j=EDGES[pair]
    a,b,c,d=data[i]
    e,f,g,h=data[j]
    return (c-g+(d-h)*x)*(occ(a+b*x)-occ(e+f*x))


def slope(rows,pair,x,kind='free'):
    i,j=EDGES[pair]
    a,b,c,d=rows[i]
    e,f,g,h=rows[j]
    u,v=F(a+b*x),F(e+f*x)
    if kind=='price':
        return (d-h)*u*(1-v)*(1-(a-e+(b-f)*x).exp())
    p=c-g+(d-h)*x
    if kind=='occ':
        return p*(f-b)*u*(1-u)
    return (d-h)*(u-v)+p*(f*v*(1-v)-b*u*(1-u))


def joint_curvature(Z,K):
    W=seed(Z,K)
    data=model(W)
    rows=model(Z)
    z,t=W[-2:]
    H=Jet(0)
    def add(n,sign,x,kind='free'):
        nonlocal H
        if x=='-':
            H+=sign*endpoint(data,n,x)
            return
        # Integrate the fixed-coordinate Hessian up to the midpoint of
        # the endpoint range. Enclose its residual integral by the range
        # of the Hessian times the signed interval length.
        m=Box(x.x.mid())
        assert x.x.l<=m.l<=m.h<=x.x.h
        g=point_gain(data,n,x.x)
        H+=sign*(endpoint(data,n,Jet(m))+g*(x.x-m))
        s=slope(rows,n,x.x,kind)
        if kind=='free':
            assert all(h.l==h.h==0 for h in x.h)
            c=[sign*(g.d[i]*x.d[j]+g.d[j]*x.d[i]+s*x.d[i]*x.d[j]) for i,j in Jet.pairs]
        else:
            # At a moving zero g_x x' = -gradient(g) at fixed x.
            assert (sign*s).h<0
            c=[-sign*s*x.d[i]*x.d[j] for i,j in Jet.pairs]
        H+=Jet(0,h=c)
    for n in (2,3,5):
        a,b=crossings(data,n)
        add(n,+1,b,'price')
        add(n,-1,a,'occ')
        if n!=5:
            add(n,-1,'-')
            add(n,+1,z)
            add(n,-1,t)
    add(0,+1,t)
    add(0,-1,z)
    return H.matrix()


def pivots(H,target,order=(6,5,4,0,2,3,1)):
    A=[[-H[i][j]-D(target)*int(i==j and i<5) for j in order] for i in order]
    piv=[]
    for k in range(7):
        assert A[k][k].l>0,(k,A[k][k])
        piv.append(A[k][k].l)
        for i in range(k+1,7):
            for j in range(k+1,7):
                A[i][j]-=A[i][k]*A[k][j]/A[k][k]
    return piv


def edge_gains(data,x):
    f=[F(a+b*x) for a,b,c,d in data]
    p=[c+d*x for a,b,c,d in data]
    return [(p[i]-p[j])*(f[i]-f[j]) for i,j in EDGES]


def check_topology(W,Z,r):
    rows=model(Z)
    # Strict cross-order independent of the state. HC occupation crossing
    # is identically zero. Both external slopes and all six differences
    # have fixed nonzero signs.
    assert all(b.l>0 for a,b,c,d in rows)
    assert Z[0].l>0 and Z[9].l>0
    roots=[]
    for n,(i,j) in enumerate(EDGES):
        a,b,c,d=rows[i]
        e,f,g,h=rows[j]
        sign=(b-f)*(d-h)
        if n in (2,3):
            assert sign.h<0
        else:
            assert sign.l>0
        occ,price=crossings(rows,n)
        if n==0:
            assert a is e
            occ=ZERO
        roots.append((occ,price))
    order=[roots[2][1],roots[2][0],roots[3][1],roots[3][0],roots[0][0],Z[10],
           roots[4][0],roots[1][0],roots[5][0],roots[5][1],roots[1][1],
           roots[4][1],Z[11],roots[0][1],Box(23)]
    assert all(x.h<y.l for x,y in zip(order,order[1:]))
    assert Z[10].l>D('.16') and Z[10].h<D('.21') and Z[11].l>D('16.72') and Z[11].h<D('16.95')
    for n in (0,1,4,5):
        assert roots[n][1].l>D('16.95') if n==0 else roots[n][1].h<D('16.72')
        assert roots[n][0].l>D('.21') if n!=0 else roots[n][0].h==0
    # Opposite signs at both tight cut boxes.
    gaps=[]
    for j,k,orient in ((10,30,-1),(11,1200,+1)):
        for sign in (-1,1):
            x=W[j]+k*r*sign
            g=edge_gains(rows,x)
            residual=(g[2]+g[3]-g[0])*sign*orient
            gaps.append(residual.l)
            assert residual.l>0,(j,sign,residual)
    print('Cut endpoint gaps',*(f'{a:.4E}' for a in gaps))
    # Compare directly with the three families HB+CA, HC+AB, HA+CB.
    # Outside [0,23] only HB and CA have positive tails.
    cells=0
    def scan(a,b,step,goal):
        nonlocal cells
        a,b,step=map(D,(a,b,step))
        while a<b:
            x=Box(a,min(b,a+step))
            g=edge_gains(rows,x)
            if goal<2:
                score=[g[i].pos()+g[j].pos() for i,j in ((2,3),(0,5),(1,4))]
                assert score[goal].l>max(v.h for j,v in enumerate(score) if goal!=j),(x,score)
            else:
                assert all(g[n].l>0 for n in (0,2,3))
                assert all(g[n].h<0 for n in (1,4,5))
                deriv=slope(rows,2,x)+slope(rows,3,x)-slope(rows,0,x)
                assert deriv.h<0 if goal==2 else deriv.l>0
            a=x.h
            cells+=1
    scan('0','.16','.002',0)
    scan('.16','.21','.01',2)
    scan('.21','1','.002',1)
    scan('1','16','.02',1)
    scan('16','16.72','.002',1)
    scan('16.72','16.95','.01',3)
    scan('16.95','18','.002',0)
    scan('18','23','.02',0)
    print('Fixed energy partition',cells,'closed cells')


def curvature_check(H,target):
    # For a test direction w, replace H_ij by its upper endpoint if
    # w_i*w_j >= 0, lower otherwise. The resulting quadratic form is at
    # least as large. Negating w preserves all products, leaving 64 cases.
    worst=[]
    for bits in range(64):
        signs=[bool(bits&(1<<j)) for j in range(7)]
        A=[[Box(q.h if signs[i]==signs[j] else q.l) for j,q in enumerate(row)]
           for i,row in enumerate(H)]
        piv=pivots(A,target)
        worst=[min(a,b) for a,b in zip(piv,worst)] if worst else piv
    print('Minimum lower pivots over 64 sign choices',*(f'{a:.4E}' for a in worst))


def main():
    folder=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
    center,K=read_data(folder)
    W=root_trial(center)
    nominal=['1.51406771','1.19472883','0.87075601','1.65638981','0.52779851']
    assert all(abs(t-Box(n)).h<D('3e-6') for t,n in zip(W,nominal))
    for r,target in ((D('3e-6'),D('.079')),(D('3e-5'),D('.04'))):
        print('Radius',r,'curvature',target)
        Z=enlarge(W,K,r)
        check_topology(W,Z,r)
        H=joint_curvature(Z,K)
        curvature_check(H,target)
        print('Certified power penalty',target/2)


if __name__=='__main__':
    main()
