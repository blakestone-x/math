#!/usr/bin/env python3
"""Exact arithmetic companion. Run python3 -IB verify.py, without -O."""
from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O")
N = 2_000_000
ONE = F(1)
scale = 100_000
base = F('.630')
tau = F('.030')
p = F('.0049')

# Positive w10: lag (10w,t,u,r,l). Negative: profile (-10w,T,10^4 l1,10^4 l2,b).
def poly(param, s, h, C, mix, v, y):
    w10,t,u,r,l = param
    assert type(w10) is int and abs(w10) >= 10
    assert all(type(a) is int for a in (t,u,r,l))
    assert t >= 2 and s >= 1 and v >= h and y >= 0
    w = F(abs(w10),10)
    m = v + (w-1)*h
    q = v + (w*w-1)*h
    z = C-v
    assert z > 0
    if w10 > 0:
        assert min(u,r,l) >= 2
        def D(T):
            return F((T-1)*(T-2),6) + (F(T-1,T) if mix else 0)
        def Q(T):
            return F((T-1)*(4*T-5),12) + F(T-1,4*T) if mix else D(T)
        R = 4*(w*w*D(t)+2*w*(s-1)*Q(u)+(s-1)*(D(r)+(s-2)*Q(l)))/N
        assert m*m > R
        if s == 1:
            assert w == 1
            J = v*v/t
        elif w == 1 and t == r and u == l:
            assert r >= l
            J = v*v*(ONE/r+F(s-1,l))/s
        else:
            assert t >= u and r >= l and u*(l+(s-2)*r) >= (s-1)*r*l
            J = (w*h)**2/t+2*w*h*(v-h)/u+(v-h)**2*(ONE/r+F(s-2,l))/(s-1)
        E = 6*w + 21*m if mix else w*(18*s+8)
        a = ((m*m-R)*z-2*m*E/N-q*y-(2 if mix else 4)*J)*z-40*m*m/N
        return a,F(0),F(0)

    assert mix and s >= 2 and min(u,r)>0 and l in (0,1)
    if l:
        assert v <= s*h
        X, B = h, (v-h)/(s-1)
    else:
        assert w == 1
        X = B = v/s
    def young(product, k):
        lam = F(k,10_000)
        return (2*lam*product+144*y/(N*lam**2))/3
    G = ((s-1)*(2*w*young(X*B,u)+(s-2)*young(B*B,r))/2
         +10*y*(s-1)*(2*w+s-2)/N)
    K = t*(z*m-(12*w+250*m)/N)-m
    assert K > 0
    BT = F((t-1)*t*(2*t-1),6)
    # a - b F(theta) - c theta
    return K*K-z*BT*q*y, 4*z*z*BT*(w+s-1)**2/N, z*BT*G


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


def cert(param,s,h,C,mix,a,b,M,I):
    assert 0<a<b
    raw = [poly(param,s,h,C,mix,v,M*v+I)
           for v in (a+(b-a)*j/4 for j in range(5))]
    vals = []
    for A,B,G in zip(*(bern(col) for col in zip(*raw))):
        # F(theta)=1+4theta-17theta^2/2 or (2-theta)^2/2.
        assert B >= 0
        vals += [A-B,A-F(25,18)*B-G/3,A-F(9,8)*B-G/2]
        if B > 0 and 0 < 3*(4*B+G) < 17*B:
            vals += [A-B-(4*B+G)**2/(34*B)]
    return min(vals)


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


plans=[
(65,[850,1061,1290,1550,1840,2210,3000,5000,0]),
(64,[1000,1275,1540,1860,2330,3090,4200,6000,0]),
(62,[1100,1405,1705,1990,2280,2600,3070,3700,5500,0]),
(61,[1300,1690,2090,2470,2850,3220,3900,4900,0]),
(60,[1600,2120,2690,3310,4010,4750,0]),
(58,[1750,2310,2940,3620,4390,5320,0]),
(56,[2100,2780,3570,4550,5800,0]),
(53,[2400,3150,4040,5070,6360,8100,0]),
(0,[2800,3660,4680,5900,7600,20000])]

witnesses = {
65: [
    [(0,10,7,7,7,7)],
    [(0,-20,4,2038,3221,1),(0,-22,4,1413,1937,1)],
    [(0,-22,4,2038,3167,1),(0,-22,4,1502,2145,1)],
    [(0,-25,4,2038,3105,1),(0,-25,4,1537,2203,1)],
    [(0,-25,4,2038,3075,1),(0,-22,4,2038,3026,1),(1,-22,4,1815,2600,1),(1,-18,4,1213,1674,1)],
    [(0,-22,4,2038,2859,1),(0,-18,4,2038,2737,1),(0,-16,4,1567,2025,1)],
    [(0,-16,4,2038,2478,1),(0,-11,4,2038,2302,1),(0,-11,4,1575,1730,1)],
    [(0,-11,4,2038,2153,1),(2,-10,4,1874,1874,0),(2,10,11,8,11,8),(1,10,15,11,15,11)],
],
64: [
    [(0,10,8,8,8,8)],
    [(0,60,8,5,5,5)],
    [(0,-18,4,1931,2957,1),(0,-18,4,1423,2003,1)],
    [(0,-18,4,1931,2926,1),(0,-16,4,1931,2852,1),(1,-16,4,1708,2401,1),(1,-14,4,1129,1513,1)],
    [(0,-15,4,1931,2707,1),(0,-14,4,1931,2608,1),(1,-14,4,1719,2253,1),(1,-13,4,1149,1451,1)],
    [(0,-13,4,1931,2485,1),(0,-12,4,1931,2391,1),(0,-12,4,1485,1774,1)],
    [(0,-12,4,1931,2264,1),(0,-11,4,1931,2163,1),(0,-11,4,1492,1625,1)],
    [(0,-10,4,2005,2005,0),(1,10,10,8,10,8),(1,10,15,12,15,12)],
],
62: [
    [(0,10,9,9,9,9)],
    [(0,60,9,5,5,5)],
    [(0,60,9,5,5,4)],
    [(0,-18,4,1401,2062,1)],
    [(0,-20,4,1871,2893,1),(0,-20,4,1428,2117,1)],
    [(0,-20,4,1871,2874,1),(0,-18,4,1871,2831,1),(0,-20,4,1438,2085,1)],
    [(0,-18,4,1871,2760,1),(0,-16,4,1871,2705,1),(0,-18,4,1446,2021,1)],
    [(0,-18,4,1871,2508,1),(0,-13,4,1871,2363,1),(0,-13,4,1451,1787,1)],
    [(0,-10,5,2010,2010,0),(1,10,11,8,11,8),(1,10,16,12,16,12)],
],
61: [
    [(0,10,10,10,10,10)],
    [(0,40,10,5,5,5),(0,50,10,6,6,6)],
    [(0,50,10,6,5,4)],
    [(0,60,10,6,5,4)],
    [(0,-16,4,1332,1920,1)],
    [(0,-15,4,1769,2629,1),(0,-15,4,1769,2577,1),(0,-15,4,1360,1901,1)],
    [(0,-14,4,1769,2491,1),(0,-14,4,1769,2423,1),(0,-14,4,1367,1814,1)],
    [(2,-12,4,1769,2274,1),(3,-11,5,1769,2116,1),(4,-11,5,1769,2052,1),(4,16,10,7,8,6),(1,14,10,8,9,7),(0,10,14,11,14,11)],
],
60: [
    [(0,10,12,12,12,12)],
    [(0,22,12,6,6,6),(0,25,12,7,7,7)],
    [(0,25,12,7,6,5),(0,25,12,7,7,6)],
    [(0,25,12,7,6,5),(0,25,12,7,7,6)],
    [(0,25,12,7,6,5),(0,25,12,7,7,6)],
    [(2,22,12,7,7,6),(2,16,12,8,9,7),(1,12,12,9,11,8),(0,10,14,11,14,11)],
],
58: [
    [(0,10,13,13,13,13)],
    [(0,22,12,7,6,6),(1,22,12,7,7,7),(1,14,12,8,8,8)],
    [(0,22,12,7,6,5),(1,22,12,7,7,6),(1,18,12,8,8,6)],
    [(0,22,12,7,7,5),(1,22,12,7,7,6),(1,18,12,8,8,6)],
    [(0,25,12,7,7,5),(0,22,12,7,7,6),(0,22,13,8,8,6)],
    [(2,20,13,8,8,6),(2,16,13,9,9,8),(1,10,11,8,11,8),(0,10,15,12,15,12)],
],
56: [
    [(0,10,14,14,14,14)],
    [(0,18,14,8,7,7),(0,20,14,9,9,9)],
    [(0,18,14,8,8,6),(0,18,14,9,9,7)],
    [(0,18,14,8,8,6),(0,16,14,9,8,7),(0,16,14,9,9,7)],
    [(1,16,14,10,10,8),(1,12,15,11,13,10),(0,10,16,12,16,12)],
],
53: [
    [(0,10,16,16,16,16)],
    [(0,18,16,9,8,8),(1,18,16,9,9,9),(1,14,16,11,11,11)],
    [(0,18,16,9,8,6),(1,18,16,9,9,7),(1,14,16,10,10,8)],
    [(0,18,16,9,8,7),(0,18,16,9,9,7),(0,18,16,10,10,8)],
    [(0,16,16,10,9,7),(0,16,16,10,10,8),(0,16,16,10,11,9)],
    [(1,14,16,11,12,9),(1,12,17,13,15,12),(0,10,18,14,18,14)],
],
0: [
    [(0,10,21,21,21,21)],
    [(0,18,20,14,10,10),(0,18,21,16,13,13)],
    [(0,18,21,15,11,11),(0,18,21,16,13,13)],
    [(0,18,21,15,11,11),(0,16,21,16,12,12),(0,16,21,17,13,13)],
    [(1,18,21,18,15,15),(1,12,22,20,19,19),(0,10,22,22,22,22),(0,10,25,25,25,25),(0,10,26,26,26,26)],
],
-1: [
    [(2,10,60,60,60,60),(2,10,96,96,96,96),(1,10,164,164,164,164)],
    [(1,10,54,54,54,54),(1,10,106,106,106,106)],
    [(1,10,44,44,44,44),(1,10,82,82,82,82)],
    [(1,10,39,39,39,39),(2,10,61,61,61,61),(2,10,79,79,79,79)],
],
}

def verify_step(h,C,mix,s,parts,row):
    margins = []
    for low,high,M,I in parts:
        a = low
        while a < high:
            d,*param = row[len(margins)]
            assert 0 <= d <= 20
            b = a+(high-low)/(2**d)
            assert a < b <= high
            margin = cert(param,s,h,C,mix,a,b,M,I)
            assert margin > F(1,10**7)
            margins.append(margin)
            a = b
    assert len(margins) == len(row) > 0
    return margins


def verify_prefix():
    rho = F('.0273')
    assert (rho-F(2,N))**3 > F(81,2*N)
    assert F(2,3)-4*rho/3-F(30,N) > base
    assert F(5,N) < F('.00001') and p*p*N >= 48
    margins = []
    profiles = 0
    for C0,chain in plans:
        mix = C0 != 0
        C = F(C0*1000-1,scale) if mix else base
        h = F(chain[0],scale)
        assert len(witnesses[C0]) == len(chain)-1
        assert (mix and chain[-1] == 0) or (not mix and chain[-1] == 20000)
        for s,(a,B) in enumerate(zip(chain,chain[1:]),1):
            row = witnesses[C0][s-1]
            end = F(B if B else s*2800,scale)
            assert end > F(a,scale)
            parts = fields(F(a,scale),end,s,h,B != 0)
            margins += verify_step(h,C,mix,s,parts,row)
            profiles += sum(w[1]<0 for w in row)
    print("prefix intervals, profile intervals:",len(margins),profiles)
    assert len(witnesses[-1]) == 4
    for s,target in enumerate([51000,51000,50500,50000],1):
        a,b = F(20000-(5-s)*3000,scale),F(target,scale)
        margins += verify_step(F('.028'),base,False,s,[(a,b,F(0),tau)],witnesses[-1][s-1])
    print("including small-tail intervals:",len(margins))
    print("minimum Bernstein margin, floor in 1e-13:",int(min(margins)*10**13))


verify_prefix()

def verify_five():
    # x has total at most 1 and x_i >= tau, i=1..5.
    assert F('.0331')**3 > F(72,N)
    assert F(26,N)/tau < F('.00044')
    assert (F('1.24')*base-F('.24'))**3 > base**4
    margins = []
    for z in (base,ONE):
        for k in range(6):
            x = [tau+(1-5*tau)/k]*k+[tau]*(5-k) if k else [tau]*5
            u = []
            for a in x:
                r = next(i for i in range(1000,4000) if i**3*a >= 1000**3)
                u.append(F(r,1000))
            left = F('1.4')*(F('.4')*z+F('.378')-F('.00044'))-F('.49')
            right = (z/5+2*sum(i*a for i,a in enumerate(x))/25+F(40,N)
                     +F('.0331')*(F('1.24')*z-F('.24'))*(sum(u)/5)**2)
            margins.append(left-right)
    assert min(margins)>F('.03')
    print("five-shell margins:",len(margins),"all above .03")


def verify_angles():
    # Split (i,j): first child replaces vertex i by midpoint, second replaces j.
    table = [
        (2,F('.510'),[(1,0),(1,0),(104,17,34,67),(110,19,28,42),(122,22,25,29)]),
        (3,F('.505'),[(2,0),(78,21,29,39,41,54,71),(87,26,29,35,33,39,47)]),
        (4,F('.500'),[(3,0),(62,24,32,37,45,41,48,58,57,69,83),(3,1),
                      (66,29,32,39,45,34,42,49,52,60,70),
                      (71,31,35,37,42,38,41,46,44,49,55)])]
    assert F('.04161')**3 > F(144,N)
    assert F(2*N,N+2)>F('1.99')
    assert (1+p+ONE/N)/2 < F('.510')
    for k,M,data in table:
        J = comb(k+1,2)
        tags = [(i,j) for i in range(k) for j in range(i,k)]
        A = F(2,3)*(k+1)*M-2*p*J-F(20*J*(J-1),N)
        c = F('.04161')*(1-ONE/J)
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

# Controls only; the statements over all geometries and word lengths use the proof.
def controls():
    from itertools import product
    count = 0
    for size in range(3,10):
        for blocks in product((1,2), repeat=size):
            u = sum(blocks)
            t = u-size
            b = sum(max(a,c)==2 for a,c in zip(blocks,blocks[1:]+blocks[:1]))
            directed = t+2*b
            other = size-b
            theta = F(t,u)
            f = (1+4*theta-F(17,2)*theta**2 if 3*t<=u else (2-theta)**2/2)
            assert directed**2+4*directed*other+2*other**2 <= 2*u*u*f
            count += 1
    print("cyclic block controls (not proof):",count)
    # Alpha = 2. Different pin radii squared, different tags, same line.
    for R2,a in [(7,1),(13,2)]:
        assert (1-2)*(R2-2*a*a)==-5
        assert (8-(R2+a*a))**2 < 4*R2*a*a
    print("distinct-tag line control: slope 2, intercept -5")


controls()
