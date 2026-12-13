"""Exact batch construction and the lower bound in the nine-contact cone."""
from functools import cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parent), str(HERE.parent/'tail')]
from check import signed
from inputs import order, columns
import tenth as tail
from tenth import E, model, period, system, modulus, slack, slope, require, dot

FIRST, START = 172, 23324
# Irregular old digit relations. Each is treated as its own batch.
OUTLIERS = {199,209,229,257,259,277,329,349,377,397,449,467,469,
            517,539,587,589,607,659,727,799}


# Upper candidates from an independent direct search, used only to
# accelerate some of the singleton cases. No minimality is assumed.
TRIAL = {
    589: 24661092504625890120926,
    607: 32421227816015480423652,
    659: 67992678547614245701537,
    727: 163726298871847478272809,
    799: 382441077560909294826241,
}


@cache
def contacts(j):
    c,R = system(j)
    D = modulus(j)
    M = [u for _,_,u in c]
    require(len(M)==9 and all(len(u)==9 for u in M))
    require(all(dot(u,col)==D*(i==k) for i,u in enumerate(M)
                for k,col in enumerate(zip(*R))))
    require(all(z[-1]<=1 for z,s,u in c) and min(R[-1])>0)
    return c,R


def rhs(h):
    """Right sides with the actual old weights, even before their cutoffs."""
    B = tuple(a+(-int(i==7),) for i,a in enumerate(columns(h)))
    w = order(h)
    require(len(B)==8 and all(len(a)==9 and dot(a,w)==0 for a in B))
    c,_ = contacts(model(h))
    return tuple(h+1-(s<0)-sum(k*dot(u,a) for k,a in zip(z,B,strict=True))
                 for z,s,u in c)


@cache
def prediction(h):
    j = model(h)
    c,R = contacts(j)
    b,D = rhs(h),modulus(j)
    t = -dot(R[-1],b)%D
    v = slack(j,t)
    d = tuple((dot(row,b)+x)//D for row,x in zip(R,v,strict=True))
    a = tuple(dot(u,d)-k for (_,_,u),k in zip(c,b,strict=True))
    require(min(a)>=0 and dot(R[-1],a)==t and tuple(dot(row,a) for row in R)==v)
    return dot(order(h),d)


def contact_bound(h):
    """A finite, weighted lower bound, independent of lexicographic ordering."""
    w = order(h)
    j = model(h)
    _,R = contacts(j)
    b,D = rhs(h),modulus(j)
    g = R[-1]
    c = [dot(w,a) for a in zip(*R)]
    require(min(c)>0 and 1 in g)
    # Small nonnegative shortest paths. The certificate is the final set
    # of edge inequalities, so the lower bound does not rely on optimality.
    d = [None]*D
    d[0] = 0
    seen = set()
    for _ in range(D):
        cost,k = min((v,i) for i,v in enumerate(d) if v is not None and i not in seen)
        seen.add(k)
        for a,x in zip(g,c,strict=True):
            q = (k+a)%D
            if d[q] is None or d[q]>cost+x:
                d[q] = cost+x
    require(d[0]==0 and all(d[(k+a)%D]<=d[k]+x for k in range(D)
                            for a,x in zip(g,c,strict=True)))
    return (dot(c,b)+d[-dot(g,b)%D])//D


def ids(j,lo,hi):
    return [h for h in range(lo,hi) if model(h)==j
            and (h not in OUTLIERS or hi==lo+1)]


def rows(mode,j,lo,hi,width):
    require(mode in (0,1,2) and j in E and FIRST<=lo<hi<=START)
    require((lo>=3300 if not mode else hi<=3300) and 1<=width<=60000)
    hs = ids(j,lo,hi)
    require(hs)
    L,T = period(j),E[j][-1]
    yield (len(hs),j,T,L,width)
    if lo in OUTLIERS and hi==lo+1:
        for a in columns(lo):
            yield tuple(x*L//lo for x in a)
    else:
        for a in slope(j):
            yield a[:8]
    yield (int(not mode),*E[j][:8])
    for z,s,u in contacts(j)[0]:
        yield z
    for h in hs:
        w = order(h)
        y = prediction(h)
        if not mode:
            require(y<=contact_bound(h),h)
        else:
            good = (y>w[-1] and 4*y>h*w[-1] and
                    all(signed(w,h,y,m) is None for m in (1,2,3)))
            pad = 3
            if j==1 and h<1000:
                pad = 8 if h<300 else 16
            cap = (T*h//L+pad)*w[-1]
            if h in OUTLIERS and h>209:
                cap = TRIAL[h]+1 if h in TRIAL else (33*h//100+4)*w[-1]
            if j==2 and h<2020 and h not in OUTLIERS:
                cap = min(cap, y+9*w[-1])
            y = y+1 if good else cap
        require(w[-1]<y<=h*w[-1]-10*w[-1] and w[-1]<10**33)
        require(all(10*a<b<=(h+1)*a for a,b in zip(w,w[1:])))
        yield (h,*w,y,*(x for c in columns(h) for x in c))


def payload(*args):
    return ''.join(' '.join(map(str,row))+'\n' for row in rows(*args)).encode()


if __name__=='__main__':
    if len(sys.argv)!=6:
        sys.exit('usage: python3 -B build.py MODE MODEL LO HI WIDTH')
    sys.stdout.buffer.write(payload(*map(int,sys.argv[1:])))
