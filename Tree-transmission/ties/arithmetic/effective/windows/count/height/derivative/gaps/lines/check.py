"""Exact certificates for the corrected product, two auxiliaries, gaps and census."""
from fractions import Fraction as R
from itertools import combinations, product
from math import comb, factorial, isqrt
from pathlib import Path

import sympy as S


def radical_interval(expr):
    # Enclose a Q-linear combination of 1, sqrt(2), sqrt(3), sqrt(6)
    # by rational endpoints, retaining exact integers throughout.
    value=S.expand(expr)
    lo=hi=R()
    for d in [2,3,6]:
        c=value.coeff(S.sqrt(d))
        value-=c*S.sqrt(d)
        scale=2**120
        root=isqrt(d*scale**2)
        products=[R(c)*R(z,scale) for z in (root,root+1)]
        lo+=min(products)
        hi+=max(products)
    return R(value)+lo,R(value)+hi


def between(expr,low,high):
    a,b=radical_interval(expr)
    assert low<a<=b<high


def ranks():
    # Reduce the real embeddings of r,s simultaneously, using their sign choices.
    # Nonzero mod-p minors certify nonzero minors in characteristic zero.
    for prime in [23]:
        r=next(i for i in range(prime) if (i*i-2)%prime==0)
        s=next(i for i in range(prime) if (i*i-3)%prime==0)
        rows=[]
        for a,b in product((r,-r),(s,-s)):
            z=(4*a-3*b)%prime
            tau=(114-4*a-12*b-48*a*b)*pow(6,-1,prime)%prime
            rows.append((S.Matrix([-z,1,-tau,0]),S.Matrix([[1,z,0,a]])))
        mats=[(l*q+m*p)%prime for (l,p),(m,q) in combinations(rows,2)]
        mats += [(mats[0]*mats[i]-mats[i]*mats[0])%prime for i in (1,3)]
        cols=[0,1,3,4,7,8,9,11]
        mat=S.Matrix([[a[i] for i in cols] for a in mats])
        det=mat.det()%prime
        if det:
            print("Lie minor: prime, r, s, determinant =",prime,r,s,det)
            print("Rows of the minor:",(mat%prime).tolist())
            return
    assert False


def projection():
    r,s=S.sqrt(2),S.sqrt(3)
    alpha=(16*r-12*s-5)/3
    beta=(114-4*r-12*s-48*r*s)/9
    P,L=S.symbols('P L')
    # Recheck the identity as a polynomial over the biquadratic field.
    K,d,e,h=S.symbols('K d e h')
    tau=(3*beta-h)/2
    u0=(4*P-L-tau)/6
    c=beta+2*L/3
    Q=6*r*P**2-12*alpha*P-12*s*u0**2+12*alpha*u0+(8*r-12*s-7)*c+(6-3*s)*d+6*r*e-44*s-14+48*r
    M=P**3+(16+6*e-24*c)*P/2-4*u0**3+(12*c-20-3*d)*u0+3*c**2+6*c-9*e
    k=K/2
    p=(P+r*K)/2
    u=u0+s*k
    F=(12*(-4*k*k*p + 3*k*k*u + 2*p**3 - u**3)
       + (6*h+28)*k*k + 8*k*p + 24*k*u - 128*p*p + 96*p*u
       + (18*d-7*h-42)*k + (18*e+8*h+144)*p - (9*d+12*h+132)*u
       + h*h+6*h-27*e)
    assert S.expand(F-3*(K*(K*L+Q/2)+M))==0
    assert S.expand(Q/2).coeff(P,2)==3*r-8*s/3
    assert S.expand(M).coeff(P,3)==-R(5,27)
    Q0=S.expand(Q.subs(L,0))
    M0=S.expand(M.subs(L,0))
    # Pseudo-remainder (avoid divisions by algebraic numbers).
    a=Q0.coeff(P,2)
    for j in [3,2]:
        M0=S.expand(a*M0-M0.coeff(P,j)*P**(j-2)*Q0)
    count=0
    for i,j in product(range(2),repeat=2):
        for k in range(-18-i,3+i):
            rem=S.expand(M0.xreplace({d:i,e:j,h:k}))
            assert rem.coeff(P,1)!=0 or rem.coeff(P,0)!=0
            count+=1
    assert count==88
    center=3*beta+6*alpha/s-8*alpha/r
    between(100*center,-770,-769)
    between(100/s,57,58)
    print("Exact F, Q and M checked. All",count,"pseudo-remainders are nonzero.")
    ranks()


def auxiliary():
    # Transfer polynomial. Each coefficient equation has absolute row sum <2^120.
    n=141*21
    k=54*21 # 54*21 variables in P,Q before adding the multiple
    assert k+114*17-n==111 and n==2961 and 121*n<3230*111
    # Conditions for the local polynomial. i ranges from 0 to 25.
    rows=variables=cost=0
    def f(i):return (3*i+1)//2
    for i in range(26):
        width=27+3*i+f(i)
        rows+=width
        variables+=width-18+27*(i<=20)
        power=3**(3*i)*7**f(i) if i<=20 else 0
        # Five products at i, with H4/B, H3/(a^3 b^2), H2,H1,H0.
        terms=[1]
        for j in range(1,min(i,4)+1):
            if j==1:
                terms.append(7**(f(i)-f(i-1)-1))
            else:
                terms.append(3**(3*j-6)*7**(f(i)-f(i-j)-3))
        assert 2**119*sum(terms)<2**140
        cost+=width*(max(140,power.bit_length())+2)
    assert rows==2171 and variables-rows==99 and cost<3250*99
    print("Two pigeonhole systems (rows, surplus, output bits, input bits):")
    print(n,111,121*n,3230*111)
    print(rows,variables-rows,cost,3250*99)
    # Norms, rational root theorem and local inequalities.
    assert 27*21<2**10
    # Local directions and outer bound, all with rational intervals.
    x=S.symbols("x")
    g=2*x**3-8*x**2+14*x-9
    assert g.subs(x,4)==47 and 28**2<4*8*27
    for slope,radius,lower in [(R(1,2),R(1,128),1),(R(4,3),R(1,192),R(1,8))]:
        poly=S.Poly(g.subs(x,x+slope),x)
        assert abs(poly.nth(0))-sum(abs(poly.nth(i))*radius**i for i in [1,2,3])>lower
    assert 119+54+8<=185 and 18+185+1==204
    assert factorial(24)*2**(4*3260+20*119)<2**15699
    assert factorial(53)*2**(27*3260+26*119)<2**93000
    # At |w|<=4 and |2w-1|,|3w-4|>=1/64.
    assert 6*(9+3*25+f(25))+2*(8+3*25+f(25))+8+173+7<1750
    assert 6*3240+20*5000 < (6*88-20*26)*15699
    assert 26*15699+5000 < 6*93000
    print("Resultant and regular cases: log heights below 15699 and 93000.")


def gaps():
    m,l,q=1000,1409,357
    def dim(a): return 3*a*(a+1)//2+1
    def wt(a): return (a**3+a)//2
    assert q+4*l==6*m-7
    nf=4*comb(l+1,3)
    ng=2*l*(l-1)-dim(m-2)
    w=4*comb(l+2,4)-4*comb(l+1,4)-4*comb(l,3)+wt(m-2)-wt(m)+4*m
    n=nf+ng+dim(m)-4
    p=comb(q,2)
    gain=(l-m)*q-p
    I=sum(comb(m-j+2,3) for j in range(3))
    J=sum(j*comb(m-j+2,2) for j in range(3))
    cost=R(9,2)*nf+3*ng+6*w+R(4,3)*I+R(8,5)*J+q*((n*8*(l+4)**2).bit_length()+6*l)+(39+q.bit_length())*p
    b=R(w+l*q,3)+R(p,2)
    gamma=R(ng+p,gain)
    assert gamma==R(25614,833) and b/gain<R(32,5) and cost/gain<110108
    print("Sextic gain, height, score and binary cost:",gain,ng+p,b,cost)
    assert 24**4<2**20
    assert 16*2**16+2**15<2**36
    assert 32*R(1,2**20)+R(1,2**41)<R(1,2)
    assert 2*factorial(37)*4**37*2**(80*30)<2**2630
    B=2630+90*15700
    assert B==1415630
    T=50_000_000
    for a,c in [(31,2600),(32,180),(100,10)]:
        assert R(110108,T)+gamma/a+R(32,5*c)<1
        assert R(B,T)+R(30,a)+min(R(930000,T),R(10,c))<1
    assert 110108+gamma*1622483<T and R(110108,T)+gamma*R(50,1541)<1
    assert 32000+30*1622483<T and R(32000,T)+30*R(50,1541)<1
    print("All three gap implications and both tie bounds verified.")


def census():
    # C0 = c[d,e] + 3r*A^2 - 3s*B^2/2.
    r,s=S.sqrt(2),S.sqrt(3)
    alpha=(16*r-12*s-5)/3
    beta=(114-4*r-12*s-48*r*s)/9
    scale=2**48
    C=[[4197565796356076,5391762984954658],[4310697285404860,5504894474003442]]
    for d,e in product(range(2),repeat=2):
        c=((s-3*r)*alpha**2+(8*r-12*s-7)*beta+(6-3*s)*d+6*r*e-44*s-14+48*r)/2
        between(c*scale,C[d][e],C[d][e]+1)
        assert 14*scale<C[d][e]<20*scale-1
    between(scale*3*r,1194197188598582,1194197188598583)
    between(scale*3*s/2,731293441083183,731293441083184)
    assert 2*(2**32+2**30+40)*1024<2**45
    assert (2**32+20)*(1+R(1,2**100))+2+R(2**80*7,2**128)<2**34
    assert 2*(5+3)*6+20*(R(17,4)+R(21,8))+14<256
    assert 6*8*17+256<2048
    lines=Path(__file__).with_name("sieve.txt").read_text().splitlines()
    rows=[list(map(int,line.split())) for line in lines[1:-1]]
    assert len(rows)==202 and all(len(row)==8 and row[4]==0 for row in rows)
    assert all(row[0]==(128 if i<2 else 500000*(i//2)) and row[1]==i%2 for i,row in enumerate(rows))
    assert min(row[6] for row in rows)>3*2**21
    print("Sieve trial, retained, refined totals:",*[sum(row[i] for row in rows[-2:]) for i in (2,3,5)])
    print("Certified minimum scaled lower bounds:",rows[-2][6],rows[-1][6])


if __name__=="__main__":
    assert __debug__
    projection()
    auxiliary()
    gaps()
    census()
