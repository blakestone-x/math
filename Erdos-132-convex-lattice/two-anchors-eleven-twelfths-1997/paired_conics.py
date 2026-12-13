"""Independent short-bundle stress tests for the two-anchor argument.
All inputs are exact. Each unequal fixture plants a pair of related conics
with more than 4 sqrt(m) actual matched pin pairs for a genuine acute cap.
The D used below counts anchor-pin distances alone, an upper-bound stress
on the left of the theorem (no claim of general completeness).
"""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import pairwise

M=81
def norm2(x):
    return x[0]**2+x[1]**2
def add(x,y):
    return x[0]+y[0],x[1]+y[1]
def sub(x,y):
    return x[0]-y[0],x[1]-y[1]
def scaled(x,y):
    return x[0]*y[0],x[1]*y[1]
def dist(x,y):
    return norm2(sub(x,y))
def unit(t):
    return 2*t/(1+t*t),(1-t*t)/(1+t*t)
sn,cs=unit(F(1,20))
def rot(x):
    return cs*x[0]+sn*x[1],-sn*x[0]+cs*x[1]
def cross(x,y):
    return x[0]*y[1]-x[1]*y[0]
def slope(u,v):
    assert u[0]<v[0]
    return (v[1]-u[1])/(v[0]-u[0])
def intersect(u,v,p,q):
    vu,qp=sub(v,u),sub(q,p)
    return cross(sub(p,u),qp)/cross(vu,qp)
def hyper(t):
    return (1+t*t)/(1-t*t),2*t/(1-t*t)

def test(mode, offset, gap):
    # |k_a^2-1|=s_a^2; axes=1,s_x/s_y. Thus |Kx|^2-|x|^2 is
    # constant on this rational conic (parabolic case adjusted below). T=translation + rotation * K.
    h=F(mode!=0,10**(6 if mode!=3 else 11))
    kx,sx=hyper(h);ky,sy=hyper(h+F(mode==2,10**17))
    if mode==3:kx,sx=(1-h*h)/(1+h*h), 2*h/(1+h*h)
    if mode==4:kx,ky,sx,sy=1+F(1,10**22), F(1),F(0),F(0)
    stretch=(kx,ky)
    axes=(1,sx/sy if sy else F(1))
    assert (kx==ky)==(mode<2)
    def base(t):
        if mode==4:
            r=t/500
            return r,-r*r/2
        if mode!=3:return unit(t)
        t/=1000
        return 2*t/(1-t*t),-(1+t*t)/(1-t*t)
    def U(t):return scaled(base(t),axes)
    z=10**(11 if mode<3 else 24)
    trans=(F(offset,z),-F(offset,z))
    def R(x):
        if mode<3:return add(trans,rot(x))
        center=2 if mode==3 else 1
        s,c=unit(F(1,20000));a,b=add(x,(0,center))
        return add((c*a+s*b,-s*a+c*b-center),trans)
    aa=[F(-50+i,200) for i in range(4)]
    # For the parabolic source pins compensate the rank-one defect
    # of I-K^tK by moving the two anchor lists vertically.
    dy=(kx*kx-1)/2 if mode==4 else 0
    first=[add(scaled(U(t),stretch),(0,dy)) for t in aa]
    second=[R(sub(U(t),(0,dy))) for t in aa]
    if gap:
        first.insert(2,scaled(U((aa[1]+aa[2])/2),stretch))
    anchors=first+second
    anchors += [base(F(-140+i,1000)) for i in range(M+1-len(anchors))]
    source=[U(F(240+i,2000)) for i in range(40)]
    target=[R(scaled(x,stretch)) for x in source]
    pins=source+target+[base(F(27,100))]
    assert all(norm2(scaled(x,stretch))-norm2(x)+4*dy*x[1]==sx**2 for x in source)
    angles=[slope(x,y) for x,y in pairwise(anchors+pins)]
    assert 1>angles[0]>angles[-1]>-1 and all(a>b for a,b in pairwise(angles))
    sq=[[dist(a,x) for x in pins] for a in anchors]
    lens=[dist(a,b) for a,b in pairwise(anchors)]
    assert all(all(x<y for x,y in pairwise(r)) for r in sq)
    assert all(all(x>y for x,y in pairwise(r)) for r in zip(*sq))
    D=len({a for r in sq for a in r})
    inv=defaultdict(list)
    for i in range(M):
        for x in range(M):
            inv[sq[i][x],sq[i+1][x]].append((i,x))
    lists=defaultdict(list);gamma=defaultdict(set)
    eq=neq=0
    for slots in inv.values():
        for i,x in slots:
            for j,y in slots:
                if lens[i]==lens[j]:
                    eq+=1
                else:
                    neq+=1;lists[x,y].append((i,j));gamma[i,j].add((x,y))
    assert 9*D**2*(eq+neq)>=4*M**5
    if not mode:
        assert eq>=M**2+(3-gap)*80
        return eq,neq,0,0,0
    H0=40 # lower population for the planted circles only
    if mode==1:
        assert F(neq,M*M)<=F(19,18)**2*H0+6*27+F(50,9)*9+1
    chosen=Counter(); alternatives=defaultdict(set)
    for pairs in lists.values():
        pairs.sort()
        for (i,j),(k,l) in pairwise(pairs):
            assert k>i and l>j
            if max(k-i,l-j)>3:
                continue
            chosen[i,j,k,l]+=1
    ns=nd=0
    for (i,j,k,l),freq in chosen.items():
        common=gamma[i,j]&gamma[k,l]
        if len(common)<3:continue
        alternatives[i,j,k].add(l)
        assert (k==i+1)==(l==j+1)
        if k>=i+2:
            ut=intersect(anchors[i],anchors[i+1],anchors[k],anchors[k+1])
            vt=intersect(anchors[j],anchors[j+1],anchors[l],anchors[l+1])
            assert ut==vt and not 0<=ut<=1
        if len(common)>=36:
            if k==i+1:ns+=1
            else:nd+=1
    assert all(len(s)==1 for s in alternatives.values())
    assert (nd if gap else ns)>0
    j=len(first); k=2+gap; l=j+2
    common=gamma[0,j]&gamma[k,l]
    assert len(common)>=40 and all((x,x+40) in common for x in range(40))
    if mode==1:
        for i in [0,1,k,k+1]:
            other=j+(i if i<=1 else i-gap)
            assert norm2(anchors[i])==kx**2
            assert norm2(sub(anchors[other],trans))==1
    return eq,neq,ns,nd,len(common)

if __name__=='__main__':
    for q in range(5):
        for o in range(2):
            for g in range(2):
                print(('congruent','swapped circles','swapped ellipses','swapped hyperbolas','parabolas')[q],
                      'offset',o,'gap',g, 'Eeq Eneq shared disjoint planted',
                      *test(q,o,g))
