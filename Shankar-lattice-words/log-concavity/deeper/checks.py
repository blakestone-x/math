"""Independent exact diagnostics for the eight new sharp descent exponents."""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from math import comb

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")


# Original words. A 32 subsequence bars every subsequent one.
def direct(k):
    @cache
    def visit(a, b, c, prev, barred):
        if a == b == c == k:
            return Counter({0:1})
        result = Counter()
        for i, ok in enumerate((a < k and not barred, b < a, c < b),1):
            if ok:
                child = visit(a+(i == 1), b+(i == 2), c+(i == 3),
                              i, barred or (i == 2 and c > 0))
                for j, count in child.items():
                    result[j+(prev > i)] += count
        return result
    return visit(0,0,0,0,False)


# Group the six vacancies into (a,c), (e,b), (f,g).
# Multiply through by (r+2)! before summing the two positive differences.
from math import factorial


def lead(r):
    n = r+2
    w = [sum((l-2*a)*comb(l,a) for a in range((l+1)//2)) for l in range(n+1)]
    total = sum(comb(n,l)*comb(n-l,m)*w[l]*w[m]*2**(n-l-m)
                for l in range(n+1) for m in range(n-l+1))
    return F(total,2**r*factorial(n))


c = {r:lead(r) for r in range(9,26,2)}
d = [c[r]*2**r*factorial(r) for r in c]
assert d == [1788368,54302712,1690193728,53588976802,1723578967056,
             56071829010968,1841213871449152,60929582362628968,2029522537235758912]
print('Vacancy differences',*d)
edge = {r:c[r]**2/(c[r-2]*c[r+2]) for r in range(11,24,2)}
for r,ratio in edge.items():
    print('Offset',r,'ratio',ratio)
assert edge[11] == F(1796915573306919,1298811411973240)

counts = Counter()
with open('full.txt') as data:
    for k in range(1,25):
        row = direct(k)
        D = 3*k//2-1
        assert sorted(row)==list(range(D+1))
        number,zero,*packed = next(data).split()
        assert int(number)==k and int(zero)==0
        assert list(map(lambda s:int(s,16),packed))[::-1] == [row[j] for j in range(D+1)]
        if k in (4,6,7):
            print('Direct row',k,*[row[j] for j in range(D+1)])
        for j in range(1,D):
            m = D-j
            R = F(row[j]**2,row[j-1]*row[j+1])
            B = F(comb(D,j)**2,comb(D,j-1)*comb(D,j+1))
            if (k%2 and m<5) or (k,j) in ((2,1),(4,2)):
                counts['omitted'] += 1
            elif (k,j) in ((6,2),(4,3)):
                assert (R,B)==((F(534361,188045),F(7,4)) if k==6 else (F(128,35),2))
                assert R**8 < B**15
                counts['finite obstruction'] += 1
            elif k%2 and m<=10:
                test = (R/edge[2*m+1])**8 > F(j+1,j)**15
                if (k,j)==(7,3):
                    assert not test and R**6>B**11
                    counts['adjusted exception'] += 1
                else:
                    assert test
                    counts['adjusted'] += 1
            else:
                assert R**8 > B**15
                counts['ordinary'] += 1
print('Direct classification through 24',dict(counts))


# Verify both signed formulas and the first-difference switch against
# independent enumeration of the two three-color samples.
def samples(x,y,t):
    return [(A,B,comb(x,A)*comb(y,B)*comb(x+1,t-A-B))
            for A in range(min(x,t)+1) for B in range(min(y,t-A)+1)
            if t-A-B<=x+1]


@cache
def moment(x,y,t):
    total = pos = vpos = 0
    for A,B,i in samples(x,y,t):
        for E,C,j in samples(y,x,t):
            total += i*j
            if A>C and E>B:
                pos += i*j*(A-C)*(E-B)
                vpos += i*j*(E-B)
    assert total==comb(2*x+y+1,t)*comb(2*y+x+1,t)
    return F(pos,total),F(vpos,total)


stats = Counter()
for k in range(2,15):
    for x in range((k+1)//2,k):
        y = k-x
        U,V=2*x+y+1,2*y+x+1
        K,d=F(U+V,2),F(U-V,2)
        for t in range(2,V):
            L=K-t
            p,q=t/K,L/K
            M=K/(t*L)
            w=d/L
            z2=w*w/M
            c0,H0=1+p*M,1+3*p*M/4
            A0=1/((1+q*M)*c0)
            rho=t*(t+1)*H0/(L*(L+1))
            sigma=1-F(189,200)*M
            N=lambda s:comb(U,s)*comb(V,s)
            rp=rho*N(t+1)/N(t)
            rm=N(t-1)/(rho*N(t))
            b0=3*p/4
            assert rp==A0*H0*(1-w*w)
            assert rm==A0*c0*c0/H0/(c0*c0-w*w)
            lam=z2*(A0*H0+rm/(c0*c0))-A0*b0*(1+1/H0)
            assert M*lam==rm-rp
            D0=A0*M*z2/H0/(c0*c0-w*w)
            E0=(2*p+p*p*M)*H0**2+2*b0+b0*b0*M
            assert c0*c0*H0**2==1+M*E0
            cost=F(189,100)-2*(1+p*q*M)*A0+A0*b0*b0*M/H0+D0*(z2*H0**2-E0)
            assert rp+rm-2*sigma==M*cost
            f,v=moment(x,y,t)
            fm=moment(x,y,t-1)[0]
            fp=moment(x,y,t+1)[0]
            assert f-fm<=2*q*M*f
            assert f-fp<=2*p*M*f/(1-w*w)+2*w*x*v/U/(1-w)
            lhs=rp*fp+rm*fm-2*sigma*f
            rhs=M*cost*f+max(rp,rm)*(fp+fm-2*f)
            rhs+=M*(max(lam,0)*(f-fp)+max(-lam,0)*(f-fm))
            assert lhs==rhs
            stats['deletion' if lam<0 else 'addition']+=1
print('Signed tilt and both first differences',dict(stats))
assert min(stats['deletion'],stats['addition'])>0
