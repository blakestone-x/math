"""Independent interval checks at the eight matched-heat transitions.

Run python3 endpoints.py with assertions enabled. Optional argument gives
the folder containing the original root.txt and price-matrix.txt.
"""
from decimal import Decimal as Q,getcontext,ROUND_CEILING,ROUND_FLOOR
from pathlib import Path
import sys
if not __debug__:raise RuntimeError('Enable assertions')
getcontext().prec=55
up=getcontext().copy();up.rounding=ROUND_CEILING
dn=getcontext().copy();dn.rounding=ROUND_FLOOR

class I:
    def __init__(self,a,b=None):
        self.lo=Q(a);self.hi=Q(a if b is None else b)
        assert self.lo<=self.hi
    def __add__(self,a):
        a=box(a)
        return I(dn.add(self.lo,a.lo),up.add(self.hi,a.hi))
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,a):return self+(-box(a))
    def __rsub__(self,a):return box(a)+(-self)
    def __mul__(self,a):
        a=box(a)
        pairs=[(x,y) for x in (self.lo,self.hi) for y in (a.lo,a.hi)]
        return I(min(dn.multiply(x,y) for x,y in pairs),max(up.multiply(x,y) for x,y in pairs))
    __rmul__=__mul__
    def __truediv__(self,a):
        a=box(a)
        assert a.lo>0 or a.hi<0
        return self*I(dn.divide(1,a.hi),up.divide(1,a.lo))
    def __rtruediv__(self,a):return box(a)/self
    def exp(self):return I(self.lo.exp().next_minus(),self.hi.exp().next_plus())
def box(x):return x if isinstance(x,I) else I(x)

# endpoints in units of .001, active pair and sign of its slope.
# For the two hard changes use HC-HB-AC.
zones=[
    (-5236,-5214,'HB',-1,'1e-5'),
    (-5131,-5109,'HB',1,'1e-5'),
    (-2710,-2680,'AC',-1,'0.0003'),
    (-2490,-2450,'AC',1,'0.0003'),
    (170,200,'hard',1,'0.07'),
    (1330,1360,'AB',1,'0.015'),
    (5120,5160,'AB',-1,'0.0014'),
    (16750,16900,'hard',-1,'0.000003')]
def gains(state,x):
    v,a,b,d,e,A,B,C,D,lam=state
    r=[v*(1-2*lam),A,C,I(0)]
    price=[-lam,B,D,I(0)]
    shift=[v,a,d,v];slope=[I('.5'),b,e,I(1)]
    p=[u+j*x for u,j in zip(r,price)]
    f=[1/(1+(u+j*x).exp()) for u,j in zip(shift,slope)]
    df=[-s*o*(1-o) for s,o in zip(slope,f)]
    g={};dg={}
    for i in range(4):
        for j in range(i+1,4):
            pair='HABC'[i]+'HABC'[j]
            g[pair]=(p[i]-p[j])*(f[i]-f[j])
            dg[pair]=(price[i]-price[j])*(f[i]-f[j])+(p[i]-p[j])*(df[i]-df[j])
    for t in (g,dg):t['hard']=t['HC']-t['HB']-t['AC']
    return g,dg
def load(path):
    z=[Q(l) for l in (path/'root.txt').read_text().split()]
    k=[[Q(t) for t in row.split()] for row in (path/'price-matrix.txt').read_text().splitlines()]
    # Guard the identification of the local theorem.
    assert len(z)==12 and len(k)==5 and all(len(r)==5 for r in k)
    r=Q('3e-5')
    h=Q('1e-19')
    rad=[h+r]*5+[h+r*sum(abs(a) for a in row) for row in k]
    outer=[I(x-s,x+s) for x,s in zip(z,rad)]
    centre=[I(x-h,x+h) for x in z]
    assert outer[9].lo>0
    return outer,centre

# Signs evaluated at limiting root, rounded down in units 1e-12.
def limiting_weights(centre):
    out=[]
    for point in centre[-2:]:
        g,_=gains(centre[:10],point)
        w=tuple(int(x.lo*10**12) for x in (g['HB'],g['AC'],-g['AB'],-g['HA'],-g['BC']))
        assert min(w)>0
        out.append(w)
    return out
def verify(path):
    outer,centre=load(path)
    for l,r,pair,direction,bound in zones:
        left=gains(outer,I(Q(l)/1000))[0][pair]*direction
        right=gains(outer,I(Q(r)/1000))[0][pair]*direction
        assert left.hi<0<right.lo,(l,left.hi,right.lo)
        slope=gap=Q(1)
        for scale in range(l*10,r*10):
            x=I(Q(scale)/10000,Q(scale+1)/10000)
            g,dg=gains(outer,x)
            floor=(dg[pair]*direction).lo
            slope=min(slope,floor)
            if pair=='hard':
                tests=[g['HB'].lo,g['AC'].lo,g['HC'].lo,-g['AB'].hi,-g['HA'].hi,-g['BC'].hi]
            elif pair=='AB':
                tests=[dn.subtract(dn.subtract(g['HC'].lo,max(0,g['HA'].hi,g['HB'].hi)),max(0,g['AC'].hi,g['BC'].hi))]
            else:
                tests=[g['HB' if pair=='AC' else 'AC'].lo]+[-g[t].hi for t in ('HC','HA','BC','AB')]
            gap=min(gap,*tests)
        print(f'{l/1000:8.3f} to {r/1000:8.3f}  {pair:>4s}   |slope| >= {float(slope):.8g}  auxiliary margin {float(gap):.8g}')
        assert slope>Q(bound) and gap>0,(slope,gap)
    weights=limiting_weights(centre)
    print('Hard-transition weights rounded down at scale 1e12')
    print(*weights,sep='\n')
    return weights

def folder():
    if len(sys.argv)>1:return Path(sys.argv[1])
    parent=Path(__file__).resolve().parent
    if (parent/'root.txt').exists():return parent
    return parent.parent/'2026-12-19-local'
if __name__=='__main__':verify(folder())
