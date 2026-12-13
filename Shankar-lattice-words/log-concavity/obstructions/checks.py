"""Independent exact diagnostics for the nine new sharp descent exponents."""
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


c = {r:lead(r) for r in range(21,36,2)}
d = [c[r]*2**r*factorial(r) for r in c]
assert d == [1841213871449152,60929582362628968,2029522537235758912,
             67981628981161531616,2288201174354094863616,77345765854156685795506,
             2624221588297390650208144,89331496385026342303520536]
print('Vacancy differences',*d)
edge = {r:c[r]**2/(c[r-2]*c[r+2]) for r in range(23,34,2)}
for r,ratio in edge.items():
    print('Offset',r,'ratio',ratio)
assert edge[23] == F(4350485164317641032221703632123075,3692994598196175099201516939559312)

counts = Counter()
with open('full.txt') as data:
    for k in range(1,25):
        row = direct(k)
        D = 3*k//2-1
        assert sorted(row)==list(range(D+1))
        number,zero,*packed = next(data).split()
        assert int(number)==k and int(zero)==0
        assert list(map(lambda s:int(s,16),packed))[::-1] == [row[j] for j in range(D+1)]
        if k in (4,6,8,10):
            print('Direct row',k,*[row[j] for j in range(D+1)])
        for j in range(1,D):
            m = D-j
            R = F(row[j]**2,row[j-1]*row[j+1])
            B = F(comb(D,j)**2,comb(D,j-1)*comb(D,j+1))
            if (k%2 and m<=10) or (k,j) in ((2,1),(4,2),(6,2),(4,3)):
                counts['omitted'] += 1
            elif (k,j) in ((6,3),(4,1),(8,3),(8,9)):
                assert R**34 < B**65
                print("Finite obstruction",k,j,R,B)
                counts['finite obstruction'] += 1
            elif k%2 and m<=15:
                assert (R/edge[2*m+1])**34 > F(j+1,j)**65
                counts['adjusted'] += 1
            else:
                assert R**34 > B**65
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


def diagnostics(k,x,t,U,V,d,K,L,p,q,w,z2,M,stats):
    """Compute conditional slopes and both missing-sign second moments."""
    y=k-x
    weight=comb(U,t)*comb(V,t)
    g={}
    eu=ev=euu=euuv=ed2=es2=lost=eabs=0
    raw=0
    m,l=U-t,V-t
    for A,B,wi in samples(x,y,t):
        for E,C,wj in samples(y,x,t):
            z=wi*wj
            u,v=A-C,E-B
            un,vn=max(u,0),max(v,0)
            eu+=z*un
            ev+=z*vn
            euu+=z*un**2
            euuv+=z*un*vn
            h,g0=g.get((A,C),(0,0))
            g[A,C]=h+z,g0+z*vn
            fg=F(x-A,m)+F(y-E,l)-F(C+B,t)
            il=F(x-C,l)+F(y-B,m)-F(A+E,t)
            ed2+=z*(fg-il)**2
            es2+=z*(fg+il)**2
            if min(u,v)<0:
                lost+=z*(fg-il)**2
            eabs+=z*abs(u-v)
            raw+=z*(u-v)**2
    slope=F(y*y,(U-x)*(V-x))
    assert euuv*weight-eu*ev>=slope*(euu*weight-eu**2)
    for (A,C),(h,r) in g.items():
        for a,c in ((A+1,C),(A,C-1)):
            if (a,c) in g:
                h1,r1=g[a,c]
                assert F(r1,h1)-F(r,h)>=slope*(max(a-c,0)-max(A-C,0))
                stats['conditional slopes']+=1
    X,Y,R,T,N=x/K,y/K,U/K,V/K,1/K
    def var(color,r,scale):
        return scale*color*(r-color)/r**2/(r-N)
    ku=var(X+Y,R,1+w)
    kd=var(X+Y,T,1-w)
    xu,yu=var(X,R,1+w),var(Y,R,1+w)
    xd,yd=var(X,T,1-w),var(Y,T,1-w)
    P=p*p*((xu+yu)/(1+w)**2+(xd+yd)/(1-w)**2)+q*q*(xu+yu+xd+yd)
    Q=4*p*q*X*Y*(1/R**2/(R-N)+1/T**2/(T-N))
    J=M*(P-Q+2*(4*q*q*z2/R/T)**2*M)/4
    assert es2+ed2==8*J*weight
    assert es2==M*weight*((q+p/(1+w))**2*ku+(q+p/(1-w))**2*kd)
    assert raw*M==weight*(ku+kd+4*z2*(X+Y)**2/R**2/T**2)
    # For the exact orientation variance, use E|n1-n2| instead of its RMS.
    pairs=weight*(X+Y)/R/T-M*eabs/2
    spread=M*(q-p/(1-w*w))**2*8*X*Y/(X+Y)/(X+Y-N)*pairs
    assert 0<=spread<=ed2
    # 2 lost >= (sqrt(spread) - sqrt(ed2-spread))_+^2.
    if 2*spread>ed2 and 2*lost<ed2:
        assert (ed2-2*lost)**2<=4*spread*(ed2-spread)
        stats['nontrivial orientation checks']+=1
    stats['orientation configurations']+=1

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
            b0=(1+2*p)/3
            c0,H0=1+p*M,1+b0*M
            A0=1/((1+q*M)*c0)
            rho=t*(t+1)*H0/(L*(L+1))
            psi=1+max(0,p*p/2-p*q)*M/(1-p*M/2)
            sigma=1-F(1913,2000)*psi*M
            N=lambda s:comb(U,s)*comb(V,s)
            rp=rho*N(t+1)/N(t)
            rm=N(t-1)/(rho*N(t))
            assert rp==A0*H0*(1-w*w)
            assert rm==A0*c0*c0/H0/(c0*c0-w*w)
            lam=z2*(A0*H0+rm/(c0*c0))-A0*b0*(1+1/H0)
            assert M*lam==rm-rp
            D0=A0*M*z2/H0/(c0*c0-w*w)
            E0=(2*p+p*p*M)*H0**2+2*b0+b0*b0*M
            assert c0*c0*H0**2==1+M*E0
            cost=F(1913,1000)*psi-2*(1+p*q*M)*A0+A0*b0*b0*M/H0+D0*(z2*H0**2-E0)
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
            if k<=10:
                diagnostics(k,x,t,U,V,d,K,L,p,q,w,z2,M,stats)
print('Signed tilt and both first differences',dict(stats))
assert min(stats['deletion'],stats['addition'])>0
