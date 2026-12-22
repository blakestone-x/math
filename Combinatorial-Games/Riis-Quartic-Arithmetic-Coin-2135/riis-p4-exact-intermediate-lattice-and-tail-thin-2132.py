"""Exact quartic arithmetic comparison separation certificate, p=q^4.
Profile generator adapted with attribution from Riis companion cubic.py.
All decisions use integer interval arithmetic; fraction inverse exact.
"""
from math import isqrt,lcm
from fractions import Fraction as F
from bisect import bisect_left
import time
k=4
D=1<<160
def I(n):return (n*D,n*D)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def scale(a,k):return (a[0]*k,a[1]*k) if k>=0 else (a[1]*k,a[0]*k)
def mul(a,b):
    p=[x*y for x in a for y in b];return min(p)//D,-((-max(p))//D)
def div(a,b):
    assert b[0]>0 or b[1]<0
    l=[x*D//y for x in a for y in b];h=[-((-x*D)//y) for x in a for y in b]
    return min(l),max(h)
def sqr(a):
    if a[0]>=0:return mul(a,a)
    if a[1]<=0:return mul(neg(a),neg(a))
    return 0,-((-max(a[0]**2,a[1]**2))//D)
def sqrt(a):
    assert a[0]>=0
    return isqrt(a[0]*D),isqrt(a[1]*D)+1
def powi(a,n):
    z=I(1)
    while n:
        if n&1:z=mul(z,a)
        n//=2
        if n:a=mul(a,a)
    return z
def root(a,b,increasing):
    def sign(x):return x**4-x**3*D-D**4
    while b-a>1:
        c=(a+b)//2
        if (sign(c)<0)==increasing:a=c
        else:b=c
    assert sign(a)*sign(b)<0
    return a,b
be=root(D,2*D,True);nu=root(-D,0,False)
q=div(I(1),be); xx=div(sub(sub(I(1),be),nu),I(2))
rho2=neg(div(I(1),mul(be,nu)));yy=sqrt(sub(rho2,sqr(xx)));rho=sqrt(rho2)
assert be[0]*100>138*D and be[1]*10000<13803*D
assert -8192*D<10000*nu[0] and 10000*nu[1]<-8191*D
assert 2194*D<10000*xx[0] and 10000*xx[1]<2195*D
assert 9144*D<10000*yy[0] and 10000*yy[1]<9146*D
assert 1000*rho[1]<941*D
# real negative conjugate width bound:
r=neg(nu)
width=add(add(r,div(powi(r,7),sub(I(1),powi(r,6)))),div(powi(r,4),sub(I(1),powi(r,4))))
assert width[1]<2*D
# conservative complex modulus bound, for tail norm separation
assert 1000*rho[1]<941*D
tail=div(powi(rho,66),sub(I(1),powi(rho,5)))
assert 1000*tail[1]<70*D
# pure-tail continuation: sum with step 1 or 4, then mixed first weight>=132
def cmul(z,w):
    return sub(mul(z[0],w[0]),mul(z[1],w[1])),add(mul(z[0],w[1]),mul(z[1],w[0]))
zp=[(I(1),I(0))]
for i in range(1,66):zp.append(cmul(zp[-1],(xx,yy)))
for a_ in [1,4]:
    dz=(sub(I(1),zp[a_][0]),neg(zp[a_][1]))
    den=sqrt(add(sqr(dz[0]),sqr(dz[1])))
    pp=add(div(scale(powi(rho,66),2),den),div(powi(rho,132),sub(I(1),powi(rho,5))))
    assert 1000*pp[1]<70*D
def contained(pair,block):
    t,h=pair;d,L=block
    return t-h<=d-L and k*h-t<=k*L-d
def generate(limit):
    out=[set() for _ in range(limit+1)]
    out[0].add(())
    for j in range(1,limit+1):
        out[j].add(tuple((i,i) for i in range(1,j+1)))
        if k*j<=limit:out[k*j].add(tuple((k*i,i) for i in range(1,j+1)))
    for ones in range(1,limit//k+1):
        for zeros in range(1,limit-k*ones+1):
            out[k*ones+zeros].add(((k*ones+zeros,ones+zeros),))
    for t in range(limit//2+1):
        for tail in out[t]:
            end=tail[-1] if tail else (0,0);h=end[1]
            if t:
                for ones in range((limit-2*t)//k+1):
                    for zeros in range(limit-2*t-k*ones+1):
                        w=2*t+k*ones+zeros;n=2*h+ones+zeros
                        if n<w<k*n:out[w].add(tail+((w,n),))
            for y,u in ((0,0),)+tail:
                for ones in range(1,(limit-y)//(2*k)+1):
                    for zeros in range(1,(limit-y)//2-k*ones+1):
                        d,L=k*ones+zeros,ones+zeros
                        if d<=t or not contained(end,(d,L)):continue
                        chain=tail+((y+d,u+L),)
                        for r in range(2,(limit-y)//d+1):
                            w=y+r*d;chain+=((w,u+r*L),)
                            if w>2*d:out[w].add(chain)
    return out

out=generate(65)
mn=[0,0];mx=[0,0]
for group in out:
    for p in group:
        u,v=I(0),I(0)
        for w,j in p:u=add(u,zp[w][0]);v=add(v,zp[w][1])
        mn[0]=min(mn[0],u[0]);mx[0]=max(mx[0],u[1])
        mn[1]=min(mn[1],v[0]);mx[1]=max(mx[1],v[1])
assert 10*(mx[0]-mn[0]+2*((7*D+99)//100))<44*D
assert 10*(mx[1]-mn[1]+2*((7*D+99)//100))<51*D
print("conjugate profiles",sum(map(len,out)),"real/im widths",
      (mx[0]-mn[0])/D+.14,(mx[1]-mn[1])/D+.14,flush=True)
del out
# Exact lattice enumeration coverage.
g=sub(scale(sqr(xx),3),sqr(yy));co=neg(add(sqr(sub(xx,nu)),sqr(yy)))
dc=sub(sub(sub(powi(xx,3),scale(mul(xx,sqr(yy)),3)),powi(nu,3)),mul(g,sub(xx,nu)))
cc=neg(div(dc,co));bc=sub(neg(scale(mul(xx,cc),2)),g)
ac=neg(add(add(mul(bc,nu),mul(cc,sqr(nu))),powi(nu,3)))
rc=add(add(add(ac,mul(bc,be)),mul(cc,sqr(be))),powi(be,3))
assert 3802*D<10000*cc[0] and 10000*cc[1]<3804*D
assert 5248*D<10000*bc[0] and 10000*bc[1]<5250*D
assert 7243*D<10000*ac[0] and 10000*ac[1]<7247*D
assert 10*rc[0]>48*D
# coefficient coverage inequalities from conjugate constraints
assert 10*yy[0]>9*D
assert 10*sub(xx,nu)[1]<11*D
assert -10*co[1]>19*D
# |e|<5.1/.914<5.6; |c-cc d|<(6.4+5.6*1.04)/1.91<7
assert 100*yy[0]>91*D and 100*sub(xx,nu)[1]<105*D and -100*co[1]>191*D
assert (F(64,10)+F(56,10)*F(105,100))/F(191,100)<7
assert F(56,10)+2*F(22,100)*7<10
assert 2+F(82,100)*10+F(82,100)**2*7<16
assert 16+F(1381,1000)*10+F(1381,1000)**2*7<44
assert F(250+44,1)/F(48,10)<64
# c,a,b center approximations have rounding padding for |d|<=64.
assert F(1,10000)*64<1 and F(2,10000)*64<1
bp=[powi(be,i) for i in range(4)];np=[powi(nu,i) for i in range(4)]
def lin(co,bas):
    z=I(0)
    for c,v in zip(co,bas):z=add(z,scale(v,c))
    return z
vals=[]
for d in range(-64,65):
    c0=3803*d//10000;b0=5249*d//10000;a0=7245*d//10000
    for c in range(c0-8,c0+9):
        for b in range(b0-11,b0+12):
            im=lin((0,b,c,d),[v[1] for v in zp[:4]])
            if im[0]*10>51*D or im[1]*10<-51*D:continue
            for a in range(a0-17,a0+18):
                if not (a or b or c or d):continue
                coeff=(a,b,c,d)
                nr=lin(coeff,np)
                if nr[0]>2*D or nr[1]<-2*D:continue
                re=lin(coeff,[v[0] for v in zp[:4]])
                if re[0]*10>44*D or re[1]*10<-44*D:continue
                v=lin(coeff,bp)
                if v[0]>250*D or v[1]<-250*D:continue
                vals.append((v[0],v[1],coeff))
vals.sort();assert all(a[1]<b[0] for a,b in zip(vals,vals[1:]))
keys=[v[0] for v in vals]
print("lattice candidates",len(vals),flush=True)
qp=[powi(q,i) for i in range(251)]
def test(target,eps):
    i=bisect_left(keys,target[0])
    # all smaller intervals end before every later interval; nearest on each side suffices.
    gap=min(max(target[0]-v[1],v[0]-target[1]) for v in vals[max(0,i-1):min(len(vals),i+2)])
    assert gap>eps[1],(target,gap,eps)
    return gap/eps[1]
minimum=[float('inf')]*2;counts=[0,0]
for h in range(-186,187,3):
    s=max(90,4*(abs(h)//3+1)+1)
    if s>=250:continue
    e=add(scale(sqrt(qp[s]),3*s),scale(qp[s],20*s*s))
    ratio=test(I(h),e);minimum[0]=min(minimum[0],ratio);counts[0]+=1
    for d in range(9,123):
        t=max(s,2*d+5)
        if t>=250:continue
        for delta in range(3,3*((d-1)//4),3):
            if h<(t//d+1)*delta-3*((d-1)//4):continue
            target=sub(I(h),scale(div(qp[d],sub(I(1),qp[d])),delta))
            e=add(scale(qp[t-d],3*t),scale(qp[t],20*t*t))
            ratio=test(target,e);minimum[1]=min(minimum[1],ratio);counts[1]+=1
print("intermediate targets",counts,"min ratios approx display",minimum,flush=True)
# Exact period nondivisibility for d<=63, beta^4=beta^3+1.
basis=[(1,0,0,0)]
for j in range(67):
    a,b,c,d=basis[-1];basis.append((d,a,b,c+d))
def inverse_coeff(d):
    A=[[F(basis[d+j][i]-(1 if i==j else 0)) for j in range(4)]+[F(1 if i==0 else 0)] for i in range(4)]
    for k in range(4):
        i=next(i for i in range(k,4) if A[i][k]);A[k],A[i]=A[i],A[k]
        z=A[k][k];A[k]=[v/z for v in A[k]]
        for i in range(4):
            if i==k:continue
            z=A[i][k];A[i]=[v-z*w for v,w in zip(A[i],A[k])]
    return [A[i][-1] for i in range(4)]
for d in range(5,64):
    den=lcm(*(v.denominator for v in inverse_coeff(d)))
    assert all(delta%den for delta in range(3,3*((d-1)//4),3)),(d,den)
# Norm divisibility threshold for d>=64; all factors increasing, exponential outruns d^4.
B0=F(69,50);r0=F(82,100);rho0=F(941,1000);d=64
assert (B0**d-1)*(1-r0**d)*(1-rho0**d)**2>(F(3,4)*d)**4
assert B0*F(d,d+1)**4>1
# Infinite near rank inequalities for s>=250, checking each residue class mod 3.
q0=F(50,69)
for s in [250,251,252]:
    assert 27*s**3*(3*s*q0**(s//3)+20*s*s*q0**((2*s)//3))<1
    assert 4*s**3*(5*s*q0**(s//3)+20*s*s*q0**s)<1
    assert F(s+3,s)**5*q0<1
# run rank separation at s>=90.
s=90
assert (s+3)*(s+9)**2*252*s*s*q0**s<1
assert F(s+1,s)**5*q0<1
print("PASS exact intermediate lattice, period nondivisibility, tail thresholds")
# Rank and scale constants and all small residual run coincidences.
c=F(13,10);E=F(364,100);qd=F(725,1000);bl=F(138,100)
assert 1+c*qd**5<c and F(5,4)<c
assert c*qd**5*4<2 and F(1,5)*(9-F(36,100))<2
assert E*qd**10*F(964,100)<2 and qd*F(1064,964)<1
s=32;lam=bl**s
assert (1-c/bl)*lam-E>E+4*c*E*s
assert (1-1/bl)*lam-E>E+4*E*E*s
xlo=(1-2*E/lam-2*E**2*s/lam)/(2*c)
assert xlo>F(373,1000)
assert (1-E/lam)*xlo-2*s*E/lam>F(35,100)
Am=(2+4*c*2/s)*c/F(35,100)
Aa=(2+4*E*(E-1)/s)*E**2*c/F(35,100)
assert Am<9 and Aa<158
for AA,LG,BB,TT in [(9,F(11,10),11,20),(158,F(13,10),160,250)]:
    assert (lam/(lam-E))*(1+AA*s/lam)/(1-s/(lam-E))<LG
    assert AA+LG<BB
    assert (BB*c+1)/(1-E/lam)<TT
assert 3*(1-11*s/lam)>2*(1+11*s/lam)
assert c*F(13803,10000)**2<3
assert (1-c/bl)*bl**47>90
assert (1-c/bl)*bl**13>F(13803,10000)
assert (1-c/bl**2)*bl**12>E
assert bl**9*(bl-1)>E-1
# p4 small pure/mixed exact mean equalities.
small=generate(20);bs=[(1,0,0,0)]
for _ in range(20):
    a,b,c0,d=bs[-1];bs.append((d,a,b,c0+d))
def mean_coord(P):return tuple(sum(bs[w][j] for w,h in P) for j in range(4))
runs={}
for i in range(1,21):
    P=tuple((j,j) for j in range(1,i+1));assert mean_coord(P) not in runs;runs[mean_coord(P)]=P
    if 4*i<=20:
        P=tuple((4*j,j) for j in range(1,i+1));assert mean_coord(P) not in runs;runs[mean_coord(P)]=P
hits=set()
for w in range(1,21):
    for P in small[w]:
        n=P[-1][1]
        if n<w<4*n and mean_coord(P) in runs:hits.add((runs[mean_coord(P)],P))
expected=set()
for z in range(4,8):
    P=tuple((j,j) for j in range(1,z+1))
    Q=tuple((j,j) for j in range(1,z-3))+((z+3,z),)
    expected.add((P,Q))
assert hits==expected,(hits,expected)
print("PASS rank constants and four exact residual mean ties")

