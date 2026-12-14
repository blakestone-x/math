#!/usr/bin/env python3
"""Exact arithmetic companion. Run python3 -IB verify.py, without -O."""
from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O")
N = 1_000_000
ONE = F(1)
scale = 100_000
base = F('.6207')
tau = F('.040')
p = F('.00693')


def poly(param,s,h,C,mix,refill,v,y):
    wt,t,u,r,mode,l1,l2 = param
    assert all(type(x) is int for x in param)
    assert wt>=10 and t>=u>=r>=2 and mode in (0,1)
    assert s>=1 and v>=h>=0 and v>0 and y>=0
    w=F(wt,10)
    m=v+(w-1)*h
    q=v+(w*w-1)*h
    z=C-v+(s*y if refill else 0)
    assert z>0
    if mode:
        assert s>=2 and v<=s*h
        X,B=h,(v-h)/(s-1)
    else:
        assert w==1 and t==u==r
        X=B=v/s
    G=F(0)
    if mix:
        assert refill and s>=2 and l1>0 and l2>0
        def young(product,k):
            a=F(k,10000)
            return (2*a*product+144*y/(N*a*a))/3
        G=((s-1)*(2*w*young(X*B,l1)+(s-2)*young(B*B,l2))/2
            +10*y*(s-1)*(2*w+s-2)/N)
    else:
        assert l1==l2==0

    def D(j):
        return F((j-1)*(j-2),6)+(F(j-1,j) if mix else 0)
    R=4*(w*w*D(t)+2*w*(s-1)*D(u)+(s-1)**2*D(r))/N
    assert m*m>R
    if refill and not mix:
        assert mode==0 and v>=F('.35') and v*v-R>6*v*y
    J=(w*h)**2/t+2*w*h*(v-h)/u+(v-h)**2/r if mode else v*v/t
    E=6*w+21*m if mix else w*(18*s+8)
    loss=410 if mix else 40
    swap=(2*w+s-2)*(v-X)*y*y if refill else 0
    return ((m*m-R)*z-2*m*E/N-q*y-(2 if mix else 4)*J-G/2)*z-loss*m*m/N-swap

def bern(b):
    p0,p1,p2,p3,p4 = b
    u = 256*p1-81*p0-p4
    v = 256*p3-p0-81*p4
    r = 16*p2-p0-p4
    s,d = (u+v-18*r)/48,(u-v)/96
    coeffs = (p0,(s+d)/2,(r-4*s)/6,(s-d)/2,p4)
    for j in range(5):
        assert sum(a*comb(4,i)*j**i*(4-j)**(4-i) for i,a in enumerate(coeffs)) == 256*b[j]
    return coeffs


def fields(a,end,s,h,step):
    cuts = {a,end}
    if a < s*h < end:
        cuts.add(s*h)
    forms = [(ONE/s,F(0))]
    if s>1:
        forms.append((ONE/(s-1),-h/(s-1)))
    if step:
        forms.append((-ONE,end))
        for c in [((s-1)*end+h)/s,s*end/(s+1)]:
            if a < c < end:
                cuts.add(c)
    cuts = sorted(cuts)
    for v0,v1 in zip(cuts,cuts[1:]):
        M,I = min(forms,key=lambda t:t[0]*(v0+v1)/2+t[1])
        yield v0,v1,M,I


def parts():
    for key,hh in [(560,2050),(550,2150),(540,2250),(520,2500),(500,2750),(470,3300)]:
        h=F(hh,scale)
        C=F(key,1000)-ONE/scale
        yield 1,1,7,h,C,h,7*h,ONE/6,-h/6
        yield 1,1,7,h,C,7*h,F('.355'),ONE/7,F(0)
    chain=[F(i,scale) for i in (3300,4360,5580,6900,8600,31500)]
    for s,(a,b) in enumerate(zip(chain,chain[1:]),1):
        for l,r,M,I in fields(a,b,s,chain[0],True):
            yield 0,0,s,chain[0],F('.6961'),l,r,M,I
    for s in range(1,5):
        a=F('.075')+s*tau
        yield 0,0,s,F(0),base,a,F('.35'),F(0),tau
        yield 0,1,s,F(0),base,F('.35'),F('.54'),F(0),tau

# Preorder: 0 splits the v range, 1 splits the multiplier range.
# Each leaf is [10w,t,u,r,mode,10000*l1,10000*l2].
trees=[
    [0,1,[80,11,7,5,1,1206,1915],0,[80,11,6,3,1,1740,3480],[28,11,8,6,1,1740,2413],1,[70,12,11,10,1,1206,1328],0,[22,11,10,8,1,1740,2035],[19,11,11,10,1,1740,1819]],
    [0,[10,14,14,14,0,1369,1369],[10,19,19,19,0,1186,1186]],
    [0,1,[80,12,8,5,1,1187,1885],0,[80,11,6,3,1,1713,3425],[26,12,8,6,1,1713,2375],1,[70,12,11,10,1,1187,1307],0,[22,12,10,9,1,1713,2003],[19,12,11,11,1,1713,1791]],
    [[10,17,17,17,0,1259,1259]],
    [0,1,[80,12,8,5,1,1170,1857],0,[80,12,6,3,1,1687,3374],[26,12,9,6,1,1687,2339],1,[60,12,11,10,1,1170,1287],0,[22,12,10,9,1,1687,1973],[19,12,11,11,1,1687,1764]],
    [[10,17,17,17,0,1253,1253]],
    [0,1,[80,13,8,6,1,1129,1793],0,[80,13,7,4,1,1629,3257],[26,13,9,7,1,1629,2258],1,[55,14,12,11,1,1129,1243],0,[22,13,11,10,1,1629,1905],[18,13,12,12,1,1629,1703]],
    [[10,18,18,18,0,1239,1239]],
    [0,1,[80,14,9,6,1,1094,1737],0,[80,14,7,4,1,1578,3155],[28,14,10,8,1,1578,2188],1,[50,15,14,12,1,1094,1204],0,[22,14,12,10,1,1578,1845],[17,14,13,13,1,1578,1650]],
    [[10,19,19,19,0,1226,1226]],
    [0,1,[80,16,11,7,1,1029,1634],0,[80,16,8,4,1,1485,2969],[26,16,12,9,1,1485,2059],1,[40,18,16,15,1,1029,1133],0,[20,16,14,12,1,1485,1737],[16,16,16,15,1,1485,1552]],
    [0,[10,19,19,19,0,1244,1244],1,[10,25,25,25,0,920,920],[10,21,21,21,0,1326,1326]],
    [[10,19,19,19,0,0,0]],
    [[24,18,12,9,1,0,0]],
    [[24,18,14,12,1,0,0]],
    [[24,18,13,9,1,0,0]],
    [[24,18,14,11,1,0,0]],
    [[20,18,13,10,1,0,0]],
    [[20,18,14,11,1,0,0]],
    [0,0,[16,18,14,11,1,0,0],[15,18,16,14,1,0,0],[13,19,18,17,1,0,0]],
    [[10,23,23,23,0,0,0]],
    [[10,27,27,27,0,0,0]],
    [[10,30,30,30,0,0,0]],
    [0,[10,59,59,59,0,0,0],[10,92,92,92,0,0,0]],
    [[10,145,145,145,0,0,0]],
    [[10,51,51,51,0,0,0]],
    [[10,89,89,89,0,0,0]],
    [[10,42,42,42,0,0,0]],
    [[10,66,66,66,0,0,0]],
    [[10,37,37,37,0,0,0]],
    [0,[10,47,47,47,0,0,0],[10,61,61,61,0,0,0]]
]


def verify_prefix():
    rho=F('.0344')
    assert (rho-F(2,N))**3>F(81,2*N)
    assert F(2,3)-4*rho/3-F(30,N)>base
    assert ONE-F('.47')/2-2*rho-F(30,N)>F('.6961')
    assert F(5,N)<F('.00001') and p*p*N>=48
    assert F('.355')-7*tau==F('.315')-6*tau==F('.075')
    margins=[]
    assert len(trees)==len(list(parts()))
    for part,tree in zip(parts(),trees):
        mix,refill,s,h,C,L,H,M,I=part
        it=iter(tree)
        def check(a,b,c,d):
            assert 0<a<b and 0<=c<=d<=1
            row=next(it)
            if row==0:
                check(a,(a+b)/2,c,d)
                check((a+b)/2,b,c,d)
                return
            if row==1:
                assert c<d
                check(a,b,c,(c+d)/2)
                check(a,b,(c+d)/2,d)
                return
            # Tensor degree <=(4,2), with y=q(Mv+I).
            raw=[]
            for q in (c,(c+d)/2,d):
                raw.append(bern([poly(row,s,h,C,mix,refill,v,q*(M*v+I))
                                 for v in (a+(b-a)*i/4 for i in range(5))]))
            coeffs=[]
            for e,f,g in zip(*raw):
                middle=2*f-(e+g)/2
                assert e+2*middle+g==4*f
                coeffs.extend((e,middle,g))
            assert min(coeffs)>F(1,10**10)
            margins.append(min(coeffs))
        check(L,H,F(0) if refill else ONE,ONE)
        assert next(it,None) is None
    print("prefix and tail domains:",len(trees),"leaves:",len(margins))
    print("minimum coefficient floor at 1e-13:",int(min(margins)*10**13))

verify_prefix()


def verify_five():
    # x has total at most 1 and x_i >= tau, i=1..5.
    assert F('.04161')**3 > F(72,N)
    assert F(26,N)/tau < F('.0008')
    assert (F('1.237')*base-F('.237'))**3 > base**4
    margins = []
    for z in (base,ONE):
        for k in range(6):
            x = [tau+(1-5*tau)/k]*k+[tau]*(5-k) if k else [tau]*5
            u = []
            for a in x:
                r = next(i for i in range(1000,4000) if i**3*a >= 1000**3)
                u.append(F(r,1000))
            left = F('1.54')*(F('.4')*z+F('.37242')-F('.0008'))-F('.5929')
            right = (z/5+2*sum(i*a for i,a in enumerate(x))/25+F(40,N)
                     +F('.04161')*(F('1.237')*z-F('.237'))*(sum(u)/5)**2)
            margins.append(left-right)
    assert min(margins)>F('.005')
    print("five-shell margins:",len(margins),"all above .005")


def verify_angles():
    # Split (i,j): first child replaces vertex i by midpoint, second replaces j.
    table = [
        (2,F('.54'),[[1,0],[102,17,29,47],[115,21,24,28]]),
        (3,F('.54'),[[78,22,28,34,34,42,51]]),
        (4,F('.54'),[[61,26,31,35,40,37,42,48,48,55,63]])]
    assert F('.0525')**3 > F(144,N)
    assert F(2*N,N+2)>F('1.99')
    assert (1+p+ONE/N)/2 < F('.54')
    for k,M,data in table:
        J = comb(k+1,2)
        tags = [(i,j) for i in range(k) for j in range(i,k)]
        A = F(2,3)*(k+1)*M-2*p*J-F(20*J*(J-1),N)
        c = F('.0525')*(1-ONE/J)
        assert A>0 and M>k*tau
        vals = []
        it = iter(data)
        def inspect(vertices):
            row = next(it)
            if len(row)==2:
                i,j = row
                assert 0<=j<i<k
                mid = [(a+b)/2 for a,b in zip(vertices[i],vertices[j])]
                for m in row:
                    inspect(vertices[:m]+[mid]+vertices[m+1:])
            else:
                assert len(row)==J+1 and min(row)>0
                t = F(row[0],100)
                lamps = [F(n,10) for n in row[1:]]
                for x in vertices:
                    S = sum(x[i] for i,j in tags)
                    U = sum((2*w*x[i]+1/(w*w*x[j]))/3 for w,(i,j) in zip(lamps,tags))
                    vals.append((F(8,3)-2*A*t)/S+A*t*t+c*(U/S)**2)
        inspect([[tau+(M-k*tau)/i]*i+[tau]*(k-i) for i in range(1,k+1)])
        assert next(it,None) is None and max(vals)<F('1.99')
        print(k,"shells:",len(vals)//k,"cells; upper ceil at 1e-6:",-((-max(vals)*10**6)//1))


verify_five()
verify_angles()
