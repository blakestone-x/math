"""Supplementary exact fixtures, inequalities and abstract scan tests.
Python 3 standard library. No geometric completeness inference.
"""
from fractions import Fraction as F
from itertools import product, combinations
from collections import Counter
from math import isqrt


class I:
    # Rational intervals with outward square roots at 55 decimals.
    def __init__(self, a, b=None):
        self.l, self.h = F(a), F(b if b is not None else a)
        assert self.l <= self.h

    def __neg__(self):
        return I(-self.h,-self.l)

    def __add__(self, z):
        return I(self.l+z.l,self.h+z.h)

    def __sub__(self, z):
        return self+(-z)

    def __mul__(self, z):
        V = [t*s for t in [self.l,self.h] for s in [z.l,z.h]]
        return I(min(V),max(V))

    def __truediv__(self, z):
        assert z.l > 0
        return self*I(1/z.h,1/z.l)

    def sqrt(self):
        assert self.l > 0
        n=10**55
        t,u=(isqrt(s.numerator*n*n//s.denominator) for s in (self.l,self.h))
        assert F(t*t,n*n)<=self.l<=self.h<F((u+1)**2,n*n)
        return I(F(t,n),F(u+1,n))


def dot(v,w):
    return v[0]*w[0]+v[1]*w[1]


def det(v,w):
    return v[0]*w[1]-v[1]*w[0]


def add(v,w):
    return tuple(a+b for a,b in zip(v,w))


def sub(v,w):
    return tuple(a-b for a,b in zip(v,w))


def mul(v,c):
    return tuple(a*c for a in v)


def meet(v,w,r,s,sign):
    # Exact two-circle intersection: squared radii r,s.
    # z=v+u c+t rot90(c), c=w-v has squared distances
    # (u^2+t^2)m = r, ((u-1)^2+t^2)m = s identically.
    c=sub(w,v)
    m=dot(c,c)
    u=(m+r-s)/(I(2)*m)
    t=I(sign)*(r/m-u*u).sqrt()
    return add(v,add(mul(c,u),mul((-c[1],c[0]),t)))


def fixture(kind):
    D2,d2=I(F(401,400)),I(F(199,200))
    Q,X=(I(0),I(0)),(I(1),I(0))
    P=meet(Q,X,I(F(1,100)),d2,1)
    U0=meet(Q,P,D2,D2,-1)
    U1=meet(Q,P,D2,d2 if kind=='mixed' else I(1),-1)
    if kind=='mixed':
        R=meet(X,U1,d2,I(1),1)
        ends=[meet(Q,R,D2,D2,1)]
    else:
        R=(P[0],-P[1])
        ends=[(U1[0],-U1[1])]
        if kind=='double':
            ends.append((U0[0],-U0[1]))
    fan=[U0,U1]+ends
    m=len(fan)
    pts=[X,Q,P,R]+fan
    top=[(1,4+j) for j in range(m)]+[(2,4)]
    unit=[(0,1),(3,3+m if kind=='ordinary' else 2+m)]
    third=[(0,2),(0,3)]
    (third if kind=='mixed' else unit).append((2,5))
    if kind=='ordinary':
        # 99^2+20^2=101^2, so this edge has length D.
        top.append((3,len(pts)))
        assert 99**2+20**2==101**2
        pts.append(add(R,mul((I(99),I(20)),D2.sqrt()/I(101))))
    else:
        top.append((3,3+m))
    # Extra crossing diameters. Their endpoints are antipodal in radius D/2.
    h=(D2/I(8)).sqrt()
    for u in ((h,h),(I(0),D2.sqrt()/I(2)),(-h,h)):
        top.append((len(pts),len(pts)+1))
        pts.extend((add((I(F(1,2)),I(0)),u),sub((I(F(1,2)),I(0)),u)))
    assert P[1].l>0 and R[1].h<0
    assert all(u[0].l>0 for u in fan)
    assert all(det(v,w).l>0 for v,w in zip(fan,fan[1:]))
    assert all(det(sub(P,u),sub(R,u)).l>0 for u in fan)
    j=0 if kind=='mixed' else 1
    assert fan[j][1].h<0<fan[j+1][1].l
    # Named equalities follow by meet(), reflection or the stated vectors.
    # Independently check enclosures for them and strictly separate all others.
    expect={}
    for k,L in [(D2,top),(I(1),unit),(d2,third)]:
        for a,b in L:
            assert a<b and (a,b) not in expect
            expect[a,b]=k.l
    for a,b in combinations(range(len(pts)),2):
        v=sub(pts[a],pts[b])
        q=dot(v,v)
        expected=expect.pop((a,b),None)
        assert q.l>0 and q.h-q.l<F(1,10**30)
        if expected is None:
            assert q.h < d2.l,(a,b)
        else:
            assert q.l<=expected<=q.h,(a,b)
    assert not expect
    print(kind,'sites,pairs,D,1,d:',len(pts),len(pts)*(len(pts)-1)//2,
          len(top),len(unit),len(third))


def signs():
    count=0
    for b in range(2,33):
        for a in range(1,b):
            r=F(a,b)
            for c in range(1,20):
                x2=F(c,19)/(1+r)
                p=r*x2
                h2=1+p-x2/4
                w2=1-x2*(1+r)**2/4
                q=w2-h2*(1-r)**2
                assert q==r*(2-r-x2*(2-2*r+r*r))
                assert q>=r*r*(3-2*r)/(1+r)>0
                count+=1
    print('no-skip equal-deficit identities and signs:',count)

def diagram(words,cuts,out):
    # blocks alternate active and cut words; None denotes an empty gap.
    specs=list(sum(zip(words,cuts),()))
    nblocks=len(specs)
    blocks=[[] for _ in range(2*nblocks)]
    cells,diags={},set()
    neighbors={}
    dirs={}
    for i,word in enumerate(specs):
        if word is None:
            continue
        a=b=0
        R,L=blocks[i],blocks[i+nblocks]
        seq=[]
        for ch in ' '+word:
            a+=int(ch in 'XZ')
            b+=int(ch in 'YZ')
            if len(R)==a:R.append((i,0,a))
            if len(L)==b:L.append((i,1,b))
            x,y=R[-1],L[-1]
            neighbors.setdefault(x,set()).add(y)
            neighbors.setdefault(y,set()).add(x)
            seq.append((x,y))
        cells[i]=seq
        if i%2:continue
        for t in range(len(word)-1):
            if word[t]==word[t+1]:continue
            (p,u),(q,z),(v,w)=seq[t:t+3]
            if word[t]=='Y':
                p,u,q,z,v,w=u,p,z,q,w,v
            assert u==z and q==v
            diag=frozenset([p,w])
            diags.add(diag)
            for d in ((q,p),(u,w)):
                assert d not in dirs
                dirs[d]=diag
    A=sum(blocks,[])
    N=len(A)
    step={}
    for x in A:
        ix=[i for i,y in enumerate(A) if y in neighbors[x]]
        assert max(ix)-min(ix)==len(ix)-1
        for j,sign in ((min(ix),-1),(max(ix),1)):
            y=A[(j+sign)%N]
            z=A[(j+2*sign)%N]
            assert (x,y) not in step and (x,z) not in step
            step[x,y]=None
            step[x,z]=y
    expected=set(diags)
    intern=set()
    for j in range(0,nblocks,2):
        pairs=[]
        for i in (j,j+nblocks):
            I=blocks[i][-1:]
            J=blocks[i+1]
            K=blocks[(i+2)%(2*nblocks)][:1]
            pairs.append(I+J+K)
        r,l=pairs
        intern.update(frozenset([x,y]) for x in r for y in l)
        for V,W in ((r,l),(l,r)):
            for i in (1,-1):
                expected.add(frozenset([V[0 if i==1 else -1],W[i if i==1 else -2]]))
    singles={frozenset([x,y]) for (x,y),v in step.items()
             if not(x[0]%2 and y[0]%2) and v is None and (y,x) in step and step[y,x] is None}
    assert expected==singles,(words,cuts,expected-singles,singles-expected)
    # Classify without examining the transition words, using the two pin scans.
    for (x,y),u in step.items():
        if x>=y or (y,x) not in step:
            continue
        pair=frozenset([x,y])
        if pair in intern or pair in diags:
            continue
        v=step[y,x]
        if u and frozenset([x,u]) not in singles:continue
        if v and frozenset([y,v]) not in singles:continue
        slots=[(w,z) for w,z in ((u,y),(v,x)) if w]
        assert slots and all(w[0]%2==0 for w,z in slots)
        if len(slots)==1:
            w,z=slots[0]
            assert w[0]==z[0] and len(neighbors[w])==1 and (w,z) not in dirs
            p=blocks[w[0]+w[1]*nblocks]
            out['outer-terminal' if w in (p[0],p[-1]) else 'outer-interior']+=1
        else:
            assert len(slots)==2
            used={frozenset([x,u]),frozenset([y,v])}
            ni=0
            for w,z in slots:
                if w[0]==z[0]:
                    assert dirs[w,z] in used
                    ni+=1
            if ni==1:
                w,z=next((w,z) for w,z in slots if w[0]!=z[0])
                assert len(neighbors[w])==1
                pivot,=neighbors[w]
                assert len(neighbors[pivot])==2
                contact=next(t for t in (x,y) if t!=z)
                if contact[0]%2==0:
                    row=blocks[contact[0]+contact[1]*nblocks]
                    if contact not in (row[0],row[-1]) and len(neighbors[contact])==1:
                        out['paired-interior']+=1
            out[('two-ordinary','paired','two-turn')[ni]]+=1
    out['diagrams']+=1


def diagrams():
    out=Counter()
    words=[''.join(v) for m in range(0,5) for v in product('XY',repeat=m)]
    gaps=[None,'','X','Y','XY','YX','Z','XZY']
    for a,b in product(words,repeat=2):
        for c in gaps:
            diagram([a,b,'XYXX','YYXY'],[c,'XZ','YZ',None],out)
    for a in product('XY',repeat=9):
        diagram([''.join(a),'YYXX','X','YY',''],[None,'','ZXY','YXZ','X'],out)
    assert all(out[k]>0 for k in ('two-ordinary','paired','paired-interior',
                                  'two-turn','outer-interior','outer-terminal'))
    for k in sorted(out):
        print(k,out[k])


def overlaps():
    out=Counter()
    for m in range(3,1001):
        for left,right in product('d1o',repeat=2):
            if left==right=='o':
                continue
            i=int(left=='1')
            j=m-2-int(right=='1')
            if i!=j:
                continue
            # Only P and R can be unit neighbors of intermediate leaves.
            # Contact with P possible only at index 1 and analogously R.
            us=[]
            if left=='1':us.append((1,0))
            if right=='1':us.append((m-2,m-1))
            donors=[]
            for t,w in us:
                if all(s!=t or z==w for s,z in us):
                    donors.append((t,w))
            assert len(donors)==len(us)>0
            assert len(donors)==len(set(donors))
            out[m,left,right]+=1
    assert len(out)==5
    print('dual requests with inward side:', sorted(out))


if __name__=='__main__':
    for kind in ('mixed','ordinary','double'):
        fixture(kind)
    signs()
    diagrams()
    overlaps()
