#!/usr/bin/env python3
"""Exact arithmetic companion. Run python3 -IB verify.py, without -O."""
from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O")
N = 750_000
ONE = F(1)
scale = 100_000
base = F('.616')
tau = F('.040')
p = F('.008')


def poly(param,s,h,C,mix,refill,v,y):
    wt,t,u,r,mode,l1,l2 = param
    assert all(type(x) is int for x in param)
    assert wt>=10 and t>=u>=r>=2 and mode in (0,1)
    assert s>=1 and v>=h>=0 and v>0 and y>=0
    w=F(wt,10)
    m=v+(w-1)*h
    q=v+(w*w-1)*h
    assert (mix,refill) in [(1,1),(0,0),(0,1),(0,2)]
    z=C-v+((s-int(refill==2))*y if refill else 0)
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
    if refill==1 and not mix:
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


def parts():
    # refill=2 removes the anchors on radius 1 in the standard pool.
    for key,hh in [(560,2300),(550,2400),(540,2550),(530,2700),
                   (520,2800),(500,3050),(0,3300)]:
        h=F(hh,scale)
        mix,refill,s,C=((1,1,12,F(key,1000)-ONE/scale) if key
                        else (0,2,10,F('.674')))
        yield mix,refill,s,h,C,h,min(F('.30'),s*h),ONE/(s-1),-h/(s-1)
        if s*h<F('.30'):
            yield mix,refill,s,h,C,s*h,F('.30'),ONE/s,F(0)
    for mix,refill,C in [(1,1,F('.49999')),(0,2,F('.674'))]:
        yield mix,refill,7,F(0),C,F('.175'),F('.36'),ONE/7,F(0)
    for s in range(1,5):
        yield 0,0,s,F(0),base,F('.08')+s*tau,F('.35'),F(0),tau
        yield 0,1,s,F(0),base,F('.35'),F('.54'),F(0),tau

# Preorder: 0 splits v, 1 splits the multiplier of the y cap.
# Each leaf is [10w,t,u,r,mode,10000*l1,10000*l2].
trees=[
    [0,1,[80,11,7,5,1,1278,2029],0,[80,11,6,3,1,1843,3686],[60,11,8,6,1,1843,2556],1,[80,12,11,10,1,1278,1407],[35,11,10,9,1,1843,2029]],
    [[10,12,12,12,0,1587,1587]],
    [0,1,[80,12,7,5,1,1260,2000],0,[80,11,6,3,1,1817,3634],[55,11,8,6,1,1817,2520],1,[80,12,11,10,1,1260,1387],[35,11,10,10,1,1817,2000]],
    [[10,12,12,12,0,1577,1577]],
    [0,1,[80,12,8,5,1,1235,1974],0,[80,12,6,3,1,1781,3587],[55,12,9,6,1,1781,2487],1,[80,13,12,11,1,1235,1369],[35,12,11,10,1,1781,1974]],
    [0,1,[80,13,8,5,1,1211,1978],0,[80,12,6,3,1,1747,3594],[55,12,9,6,1,1747,2492],1,[80,14,12,11,1,1211,1371],[38,13,11,10,1,1747,1978]],
    [0,1,[80,13,8,5,1,1197,1980],0,[80,13,6,3,1,1726,3598],[50,13,9,6,1,1726,2495],1,0,[70,14,11,10,1,1197,1459],[70,15,13,12,1,1197,1304],[40,13,11,10,1,1726,1980]],
    [0,1,[80,14,8,5,1,1163,1986],0,[80,14,7,3,1,1678,3609],[45,14,9,6,1,1678,2503],1,0,[60,15,12,10,1,1163,1464],1,[60,16,15,13,1,923,1038],[32,15,14,12,1,1332,1498],0,[40,14,11,9,1,1678,2111],[35,14,13,11,1,1678,1887]],
    [0,1,[80,17,10,6,1,0,0],0,[80,16,8,4,1,0,0],[50,16,12,8,1,0,0],1,[80,18,16,14,1,0,0],0,[35,17,14,11,1,0,0],[35,17,15,14,1,0,0]],
    [0,1,[10,16,16,16,0,1149,1149],[10,14,14,14,0,1658,1658],1,[10,21,21,21,0,1023,1023],[10,18,18,18,0,1476,1476]],
    [0,[10,17,17,17,0,0,0],[10,21,21,21,0,0,0]],
    [0,[10,55,55,55,0,0,0],[10,85,85,85,0,0,0]],
    [[10,133,133,133,0,0,0]],
    [0,[10,40,40,40,0,0,0],[10,55,55,55,0,0,0]],
    [[10,81,81,81,0,0,0]],
    [0,[10,34,34,34,0,0,0],[10,44,44,44,0,0,0]],
    [[10,60,60,60,0,0,0]],
    [0,0,0,[10,29,29,29,0,0,0],[10,30,30,30,0,0,0],[10,33,33,33,0,0,0],[10,37,37,37,0,0,0]],
    [0,[10,43,43,43,0,0,0],1,0,[10,55,55,55,0,0,0],1,0,[10,65,65,65,0,0,0],[10,72,72,72,0,0,0],[10,62,62,62,0,0,0],[10,52,52,52,0,0,0]]
]

def verify_prefix():
    rho=F('.0379')
    assert (rho-F(2,N))**3>F(81,2*N)
    assert F(2,3)-4*rho/3-F(30,N)>base
    assert ONE-F('.50')/2-2*rho-F(30,N)>F('.674')
    assert F(5,N)<F('.00001') and p*p*N>=48
    assert F('.36')-7*tau==F('.08') and F('.30')*7/12==F('.175')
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
    assert F('.0458')**3 > F(72,N)
    assert F(26,N)/tau < F('.0009')
    assert (F('1.239')*base-F('.239'))**3 > base**4
    margins = []
    for z in (base,ONE):
        for k in range(6):
            x = [tau+(1-5*tau)/k]*k+[tau]*(5-k) if k else [tau]*5
            u = []
            for a in x:
                r = next(i for i in range(1000,4000) if i**3*a >= 1000**3)
                u.append(F(r,1000))
            b = F('.52')*z+F('.48')*base-F('.04')*(x[0]+x[1])-F('.0009')
            left = F('1.28')*b-F('.4096')
            right = (z/5+2*sum(i*a for i,a in enumerate(x))/25+F(40,N)
                     +F('.0458')*(F('1.239')*z-F('.239'))*(sum(u)/5)**2)
            margins.append(left-right)
    assert min(margins)>F('.003')
    print("five-shell margins:",len(margins),"all above .003")


def verify_angles():
    # Split (i,j): first child replaces vertex i by midpoint, second replaces j.
    table = [
        (2,F('.54'),[[1,0],[1,0],[99,17,31,60],[105,18,27,40],[115,21,24,28]]),
        (3,F('.54'),[[2,0],[74,20,28,36,38,49,63],[82,25,28,33,31,37,44]]),
        (4,F('.54'),[[3,0],[2,0],[1,0],[56,21,32,36,39,49,54,60,60,66,72],[58,23,29,37,41,37,47,52,60,66,72],[3,1],[1,0],[60,26,30,34,45,36,40,53,46,60,78],[60,27,29,37,46,31,40,49,52,63,78],[61,25,32,34,41,39,42,51,45,55,67],[3,1],[1,0],[63,27,31,36,40,36,40,46,46,52,59],[2,1],[61,28,29,40,43,30,41,45,57,62,67],[63,29,30,36,44,32,38,46,45,55,67],[2,0],[65,29,33,36,37,38,41,43,44,46,49],[66,32,33,35,41,35,37,43,39,46,53]])]
    assert F('.0577')**3 > F(144,N)
    assert F(2*N,N+2)>F('1.99')
    assert (1+p+ONE/N)/2 < F('.54')
    for k,M,data in table:
        J = comb(k+1,2)
        tags = [(i,j) for i in range(k) for j in range(i,k)]
        A = F(2,3)*(k+1)*M-2*p*J-F(20*J*(J-1),N)
        c = F('.0577')*(1-ONE/J)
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
