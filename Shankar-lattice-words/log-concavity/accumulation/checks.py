"""Independent exact diagnostics for the infinite obstruction schedule."""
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


from schedule import A, initial, isolated, odd, limit, Q
counts=Counter()
with open('full.txt') as data:
    for k in range(1,31):
        row=direct(k)
        D=3*k//2-1
        assert sorted(row)==list(range(D+1))
        number,zero,*packed=next(data).split()
        assert int(number)==k and int(zero)==0
        assert [int(s,16) for s in packed][::-1]==[row[j] for j in range(D+1)]
        if k in (10,12,14):
            print('Direct row',k,*[row[j] for j in range(D+1)])
        for j in range(1,D):
            m=D-j
            R=F(row[j]**2,row[j-1]*row[j+1])
            B=F(comb(D,j)**2,comb(D,j-1)*comb(D,j+1))
            if (k%2 and m<=17) or (k,j) in initial:
                counts['omitted']+=1
            elif (k,j) in isolated:
                assert R**16<B**31
                counts['singleton']+=1
            elif k%2 and m<=22:
                e=F(387,200) if m<22 else A
                assert (R/limit(2*m+1)[0])**e.denominator>F(j+1,j)**e.numerator
                counts['adjusted']+=1
            elif k%2==0 and m in (3,4) and k>=14:
                assert all(row[D-i]==Q(2*i,k//2) for i in range(2,6))
                assert R**16<B**31
                counts['E3 and E4']+=1
            else:
                assert R**16>B**31
                counts['ordinary']+=1
print('Independent classification through 30',dict(counts))
assert counts['singleton']==len(isolated)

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
    raw=swap=positive=0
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
            f=F(x-A,m)-F(C,t)
            g1=F(y-E,l)-F(B,t)
            i=F(x-C,l)-F(A,t)
            l1=F(y-B,m)-F(E,t)
            H,J=f+g1,i+l1
            ed2+=z*(H-J)**2
            es2+=z*(H+J)**2
            positive+=z*(u>0)
            swap+=z*(-f*i*vn*(u==0)-g1*l1*un*(v==0)
                     +f*g1*(min(u,v)>=0)+i*l1*(min(u,v)>0))
            # Strict and weak indicators differ on a tie.
            lost+=z*(H*H*(min(u,v)<0)+J*J*(min(u,v)<=0))
            eabs+=z*abs(u-v)
            raw+=z*(u-v)**2
    assert swap==weight*(moment(x,y,t+1)[0]+moment(x,y,t-1)[0])-2*euuv
    stats["second differences"]+=1
    # Check both conditional penalties before applying Cauchy-Schwarz.
    m0=2*d*y*max(t-x,0)/((U-x)*(V-x))
    for (A,C),(h,r) in g.items():
        if A<C:
            continue
        mean=F(y,U-x)*(A-C+2*d*(t-C)/(V-x))
        assert mean>=m0
        adj=F(r,h)-mean
        assert adj>=0 and 4*adj*(adj+m0)<=F(min(t,K-t),2)
        stats['conditional v penalties']+=1
    h={}
    for A,B,wi in samples(x,y,t):
        for E,C,wj in samples(y,x,t):
            if B==E:
                mass,val=h.get(B,(0,0))
                h[B]=(mass+wi*wj,val+max(0,A-C)*wi*wj)
    for B,(mass,val) in h.items():
        mean=x*(t-B)*(F(1,V-y)-F(1,U-y))
        assert mean>=m0
        adj=F(val,mass)
        assert 4*adj*(adj+m0)<=F(min(t,K-t),2)
        stats['conditional u penalties']+=1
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
    # Leave-one-out and its consequence after eliminating P(u>0).
    var_u=(xu+xd)/M
    bias=F(t*x,V)-F(t*x,U)
    assert euu+bias*eu>=var_u*positive
    assert (euu+bias*eu)*euu>=var_u*eu*eu
    stats['positive moment checks']+=1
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
    # 4 lost >= (sqrt(es2+spread) - sqrt(ed2-spread))_+^2.
    main,residual=es2+spread,ed2-spread
    if main>residual and 4*lost<main+residual:
        assert (main+residual-4*lost)**2<=4*main*residual
        stats['nontrivial orientation checks']+=1
    coef=q-p/(1-w*w)
    stats['positive coefficient' if coef>0 else
          'negative coefficient' if coef<0 else 'zero coefficient']+=1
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
            sigma=1-F(9692,10000)*psi*M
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
            cost=F(19384,10000)*psi-2*(1+p*q*M)*A0+A0*b0*b0*M/H0+D0*(z2*H0**2-E0)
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
assert min(stats['negative coefficient'],stats['positive coefficient'],
           stats['zero coefficient'])>0

# A more demanding conditional test. Given m mixed pairs, their
# contribution to the score difference is 2 times a sum of m signs.
# Only the sign-forced losses are charged. Work in units 16 times
# the actual loss. H+J=s, H-J=b*Z+c. Both signs of b matter.
cases = nontrivial = equality = 0
for m in range(13):
    scores = [(2*(2*i-m),comb(m,i)) for i in range(m+1)]
    for s in range(-4,5):
        for b in range(-4,5):
            for c in range(-4,5):
                total = 0
                for Z,weight in scores:
                    if Z<0:
                        total += weight*2*(s*s+(b*Z+c)**2)
                    elif Z==0:
                        total += weight*(s-c)**2
                a = (s*s+4*b*b*m)*2**m
                d = c*c*2**m
                if a>d and total<a+d:
                    nontrivial += 1
                    assert (a+d-total)**2<=4*a*d
                    equality += (a+d-total)**2==4*a*d
                cases += 1
assert 0<equality<nontrivial<cases
print('Conditional sign cases',cases,'nontrivial',nontrivial,'tight among these',equality)
