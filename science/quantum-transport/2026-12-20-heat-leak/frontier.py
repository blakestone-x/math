"""Outward rational checker for the split-bath frontier."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

SCALE = 10**27


class B:
    """Closed intervals with outward rounding to a fixed decimal grid."""
    def __init__(self, lo, hi=None):
        lo, hi = F(lo), F(lo if hi is None else hi)
        assert lo <= hi
        self.lo = F((lo * SCALE) // 1, SCALE)
        self.hi = F(-((-hi * SCALE) // 1), SCALE)

    def __add__(self, x):
        x = box(x)
        return B(self.lo + x.lo, self.hi + x.hi)

    __radd__ = __add__

    def __neg__(self):
        return B(-self.hi, -self.lo)

    def __sub__(self, x):
        return self + (-x)

    def __rsub__(self, x):
        return -self + x

    def __mul__(self, x):
        x = box(x)
        p = [a*b for a in (self.lo, self.hi) for b in (x.lo, x.hi)]
        return B(min(p), max(p))

    __rmul__ = __mul__

    def __truediv__(self, x):
        x = box(x)
        assert x.lo > 0
        return self * B(1/x.hi, 1/x.lo)

    def __rtruediv__(self, x):
        return box(x) / self

    def __str__(self):
        return f'[{int(self.lo*SCALE)}, {int(self.hi*SCALE)}] / 10^27'


def box(x):
    return x if isinstance(x, B) else B(x)


def expminus(a):
    assert 0<a.lo<=a.hi<8
    t=s=B(1)
    for k in range(1,24):
        t=t*a/(16*k)
        s+=t
    s+=B(0,t.hi/24)
    for _ in range(4):
        s=s*s
    return 1/s

def sums(h,r):
    x,p=expminus(h),expminus(r/2)
    assert x.hi<F(1,20) and 0<r.lo<=r.hi<1
    u=w=B(1)
    k=a=m=B(0)
    for i in range(1,18):
        u,w=u*(-x),w*p
        kk=(1-w)*(1-w)/i
        aa=r/i-(1-w)*(3-w)/(i*i)
        k-=u*kk
        a-=u*aa
        m-=u*aa*i
    # The kth contribution to each sum is bounded by k exp(-k h).
    tail=B(-1,1)*F(20,20**18)
    return k+tail,a+tail,m+tail

def validate(n,lam,hh,rr):
    h0,r0=F(hh),F(rr)
    s=F(lam)
    assert 0<=s<=F(1,4)
    a=F(2,19)+s
    b=3+2*a
    eps=F(1,10**10)
    hbox=B(h0-eps,h0+eps)
    rt=[]
    for sign in [-1,1]:
        h=B(h0+sign*eps)
        l,u=r0-eps,r0+eps
        def eq(x):
            return B(x)+2*n*b*sums(h,B(x))[0]-a*h
        assert eq(l).hi<0<eq(u).lo
        for _ in range(17):
            z=(l+u)/2
            f=eq(z)
            if f.lo>0:
                u=z
            else:
                assert f.hi<0
                l=z
        k,j,m=sums(h,B(l,u))
        assert (sign*(m-a*k)).lo>0,(n,sign,str(m-a*k))
        rt.append((l,u))
    # r(h) increases. K decreases in h, and increases in r.
    l,u=rt[0][0],rt[1][1]
    vals=[sums(B(h),B(r)) for h,r in [(hbox.hi,l),(hbox.lo,u)]]
    i=n*B(vals[0][0].lo,vals[1][0].hi)
    j=n*B(vals[0][1].lo,vals[1][1].hi)
    v=hbox-2*i
    power=i*v
    assert v.lo>0 and 4*i.hi<hbox.lo
    dual=j+b*i*i-s/F(50)
    return power,dual,dual-s*(power-F(1,50))

rows="""
1 0.2285801387 3.02988847536 0.96287503768
1 0.2285801587 3.02988846457 0.96287508951
2 0.1184819546 3.16707448430 0.66490076422
2 0.1184819746 3.16707447723 0.66490081905
3 0.0742678011 3.23930595428 0.53991758742
3 0.0742678211 3.23930595163 0.53991764353
4 0.0490753643 3.28892738962 0.46721808789
4 0.0490753843 3.28892739144 0.46721814474
5 0.0323470066 3.32711040439 0.41832473782
5 0.0323470266 3.32711041060 0.41832479517
6 0.0202276092 3.35838566467 0.38258732811
6 0.0202276292 3.35838567516 0.38258738581
7 0.0109371135 3.38502799010 0.35501045727
7 0.0109371335 3.38502800474 0.35501051523
8 0.0035272185 3.40833938627 0.33290233232
8 0.0035272385 3.40833940494 0.33290239049
9 0.0000000000 3.43199815473 0.32212433452
12 0.0000000000 3.50625057011 0.32080844459
16 0.0000000000 3.59278639242 0.31939795152
24 0.0000000000 3.73615837243 0.31732263692
64 0.0000000000 4.18295580145 0.31251319672
"""
def verify():
    out={}
    for row in rows.strip().splitlines():
        n,l,h,r=row.split()
        n=int(n)
        out.setdefault(n,[]).append((F(l),*validate(n,l,h,r)))
    assert sorted(out)==list(range(1,10))+[12,16,24,64]
    print("n  lower and upper signed margin in 1e-12")
    for n,v in out.items():
        if n<9:
            assert len(v)==2 and v[0][0]<v[1][0]
            assert v[0][1].hi<F('.02')<v[1][1].lo
        else:
            assert len(v)==1 and v[0][0]==0 and v[0][1].lo>F('.02')
        lower=v[-1][3].lo
        upper=min(i[2].hi for i in v)
        assert 0<upper-lower<F('1e-9')
        assert upper<0 if n<4 else lower>0
        print(n,lower*10**12//1,-(-upper*10**12//1))
    print("PASS. Checked each root bracket and the active power constraint.")
if __name__=="__main__":
    verify()
