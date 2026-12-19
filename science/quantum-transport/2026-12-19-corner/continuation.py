"""Integer verification of a lower bound for the first reciprocal transition."""
from fractions import Fraction as F
from functools import lru_cache
from math import factorial, exp
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

S = 10**16   # nodes, logits, occupation enclosures
E = 10**32   # exponential tables
P = 10**13   # prices
assert S % P == 0


def ceil(u,v):
    return -(-u//v)


def scaled(x,k):
    y = F(x)*k
    assert y.denominator == 1
    return int(y)


def table(step):
    # Lower bounds on E*exp(-k*step/S).
    r = F(step,S)
    x = sum((-r)**k/factorial(k) for k in range(40))
    lo = int(E*x)
    assert r <= 1 and E*r**40 < factorial(40)
    t = [E]
    for j in range(9999):
        t.append(t[-1]*lo//E)
    return t


TAB = [table(10**(4*j)) for j in range(5)]
T0,T1,T2,T3,T4 = TAB
E4 = E**4
PAD = 160000


def neg(x):
    # Each digit table loses under 3 units per step. Five factors and one floor.
    assert 0 <= x < 100*S
    return T0[x%10000]*T1[x//10000%10000]*T2[x//10**8%10000]*T3[x//10**12%10000]*T4[x//S]//E4


def occ(x):
    if x < 0:
        return S-2-occ(-x)
    t = neg(x)
    return S*t//(E+t)


def try_shift(x,b,f):
    # Proposal only. Convention x>=0. b is the signed price.
    z = b/2
    for _ in range(16):
        u = exp(z)
        a = (1-f)*u
        c = f/u
        d = (z-b + a-c + 2*f-1)/(1+a+c)
        z -= d
        if abs(d) < 1e-13:
            break
    return round(z*S)


@lru_cache(maxsize=None)
def samples(x):
    v = neg(x)
    return occ(x),v*E//(v+E)


def whole(t,d):
    # Return intervals for A(t,d), A_t(t,d).
    assert abs(t)*10 <= 3*P and abs(d)*5 <= P
    error = F(1,10**10)
    val = cur = 0
    for i in range(-3200,3201):
        x = abs(i)*S//50
        b = t*x+(d if i>=0 else -d)*S
        f,h = samples(x)
        z = try_shift(x/S,b/(S*P),f/S)
        assert abs(z) <= 21*S
        # Real residual (z-b)+(1-F)(exp(z)-1)+F(1-exp(-z)).
        # Enclose both exponentials at scale E.
        low = neg(abs(z))
        high = low+PAD
        l,r = low,high
        a,c = E*E//high,ceil(E*E,low)
        if z<0:
            l,r,a,c = a,c,l,r
        ml = (E-h-PAD)*a-(h+PAD)*r+(2*h-E)*E
        mh = (E-h)*c-h*l+(2*(h+PAD)-E)*E
        resid = (z*P-b)*E*E//S
        assert max(abs(resid+P*ml),abs(resid+P*mh))*10**11 < E*E*P
        j = f-occ(x+z)
        val += j*(b-P*z)
        cur += x*j
    v = F(val,50*S*S*P)
    u = F(cur,50*S*S)
    return v-error,v+error,u-error,u+error


REFERENCE = [
    ("0.75","0.3006746093",".1304962586371","-.2076016868242"),
    ("0.87","0.3325007325",".1549074013241","-.2368957522869"),
    ("0.97","0.3549239467",".1761224896042","-.2604688184163"),
    ("1.060000","0.3717279263",".1959320095313","-.2810373206317"),
    ("1.065979","0.3727267041",".1972728947454","-.2823821840792"),
    ("1.065980","0.3727268699",".1972731193164","-.2823824087886"),
    ("1.066000","0.3727301858",".1972776098826","-.2823869029171"),
]


def reference():
    assert whole(P//5,0)[2] > F(".269")
    assert whole(-3*P//10,0)[3] < F("-.760")
    out = []
    for qs,ps,h,c in REFERENCE:
        q,p = F(qs),F(ps)
        reserve = q/2-p
        for T,t,u in ((2,h,q/4),(1,c,p-q)):
            low,_,l,r = whole(scaled(t,P),0)
            reserve -= T*(F(t)*u-low+max((u-z)*(w-F(t)) for z in (l,r) for w in (F("-.3"),F(".2"))))
        assert F(".33")*q < p < q/2 and reserve>0
        out.append((q,p))
        print('reference',qs,'power above',ps,'reserve',float(reserve),flush=True)
    return out



def exp_hi(x):
    y = F((abs(x)*S).__floor__(),S)
    if x >= 0:
        return F(neg(int(y*S))+PAD,E)
    return F(E,neg((abs(x)*S).__ceil__()))


def curvature(L,U,p,m):
    # Integrated lower curvature bound of the unclipped reward.
    t,d,s,e = p
    W = (t-s)*U+d-e
    r = 1+s
    J = abs((1+t)-m*r)
    return ((2*J+W+t*(1+t)+t*(U+1)+d)+(2*m*J+m*m*W)/2)*exp_hi(L) + m*m*exp_hi(r*L+e)/2


def contact_lower(x,b,f):
    # x scaled by S, b scaled by P*S, f lower Fermi bound times S.
    z = try_shift(x/S,b/(S*P),f/S)
    gap = b-z*P
    j = f-occ(x+z)
    return max(0, gap*j-2*abs(gap))


def shortcut(v,y,t,d,s,e):
    h = v+y
    x = h+y
    B = t*h+d*S
    C = s*x+e*S
    W = B-C-P*y
    if W <= 0:
        return 0
    fh = occ(h)
    fc = occ(x)
    direct = (fh-fc+2)*W
    return max(0, direct-contact_lower(h,B,fh)-contact_lower(x,C,fc))


class Panel:
    def __init__(self, p, coords):
        self.p = p
        self.ints = tuple(scaled(z,P) for z in p)
        t,d,s,e = self.ints
        assert 0<t<=P//5 and 0<d<=P//5 and -3*P//10<=s<0 and -P//5<=e<0
        assert d-e>=P//10
        self.base = 2*whole(t,d)[1]+whole(s,e)[1]
        self.coords = coords
        self.stored = {}
        self.samples = 0

    def nodes(self,v,level):
        if (v,level) in self.stored:
            return self.stored[v,level]
        dx = S//(20*2**level)
        assert 20*2**level*dx==S
        t,d,s,e = self.ints
        end = ceil((t-s)*v+(d-e)*S, P-t+2*s)
        total = 0 if level==0 else self.nodes(v,level-1)
        # True positive part is zero at y=0 and at or beyond end.
        grid = range(dx,end,dx if level==0 else 2*dx)
        self.samples += len(grid)
        total += sum(shortcut(v,y,t,d,s,e) for y in grid)
        self.stored[v,level] = total
        return total

    def extra(self,v,level):
        w = F(v,S)
        dy = F(1,20*2**level)
        error = dy**2*curvature(w,w,self.p,2)/(4*(1-2*dy))
        return 2*dy*F(self.nodes(v,level),S*S*P) + error

    def test(self,a,b):
        L,U = F(a,S),F(b,S)
        width = U-L
        t,d,s,e = self.p
        level = 0
        while F(1,20*2**level)>width/2:
            level += 1
        assert level<=14
        # For a cell touching zero, charge term bounded by its value at U.
        curve = curvature(L,U,self.p,1)*width*width/4
        bypass = (self.extra(a,level), self.extra(b,level))
        scores = []
        for q,p in self.coords:
            if q==F("1.065980") and F("3.106")<L<U<F("3.114"):
                continue
            if q==F("1.066") and F("3.095")<L<U<F("3.125"):
                continue
            charge = p*(d-e)
            err = charge*width*width/(4*L**3) if L else 0
            rest = q*(F(1,2)-t/2+s)-p*(1+s)+self.base
            score = max(bypass[0]-charge/(L or U),bypass[1]-charge/U)
            scores.append(rest+score+curve+err)
        g = max(scores)
        if g < 0:
            return 1,g
        m = (a+b)//2
        n,h = self.test(a,m)
        k,j = self.test(m,b)
        return n+k, max(h,j)


def large():
    # Direct excess at v>=10: (v/2 + .25/v)*exp(-v)
    assert ((F(".1")**2+F(".15")**2/F("1.4")) +
             100*F("5.025")*exp_hi(F(10))) < F(".25")*F(".33")*F(".75")


def main():
    large()
    ref = reference()
    left = [0,0,0]
    total = cnt = 0
    maximum = -1
    for line in Path(__file__).with_name("quadrants.txt").read_text().splitlines():
        key,l,h,*p = line.split()
        k = int(key)
        a,b = scaled(l,S),scaled(h,S)
        assert 0<=k<3 and left[k]==a<b<=10*S
        block = Panel(tuple(map(F,p)), ref[k:k+2] if k<2 else ref[k:])
        n,g = block.test(a,b)
        print("panel",k,l,h,n,block.samples,float(g),flush=True)
        total += block.samples
        cnt += n
        maximum = max(maximum,g)
        left[k]=b
    assert left==[10*S]*3
    print("cells, samples, maximum",cnt,total,float(maximum))


if __name__ == "__main__":
    main()
