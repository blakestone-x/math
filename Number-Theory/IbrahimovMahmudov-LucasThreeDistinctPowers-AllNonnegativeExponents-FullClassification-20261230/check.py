#!/usr/bin/env python3
from math import isqrt
from fractions import Fraction

# Fixed-point enclosing intervals, exact integer arithmetic throughout.
B=1<<768
J=512
assert 3**(2*J+1)>3*B
M=10**25
MAX_M=122

def ceildiv(a,b):return -(-a//b)
def mul(lo,hi,l2,h2):return lo*l2//B,ceildiv(hi*h2,B)
def log_normalized(num,den):
    assert den<=num<=2*den
    a=num-den; b=num+den
    t0=a*B//b;t1=ceildiv(a*B,b)
    assert t0>=0 and 3*a<=b
    u0,u1=mul(t0,t1,t0,t1)
    p0,p1=t0,t1
    lo=hi=0
    for j in range(J):
        lo+=2*p0//(2*j+1)
        hi+=ceildiv(2*p1,2*j+1)
        p0,p1=mul(p0,p1,u0,u1)
    # true tail < 3 * 3^-(2J+1) < 1/B.
    return lo,hi+1

ln2=log_normalized(2,1)
s=isqrt(5*B*B)
assert s*s<=5*B*B<(s+1)*(s+1)
alo=(B+s)//2;ahi=ceildiv(B+s+1,2)
lnalpha=(log_normalized(alo,B)[0],log_normalized(ahi,B)[1])
assert 48*B<100*lnalpha[0] and 100*lnalpha[1]<49*B

def log_int(x):
    assert x>0
    h=x.bit_length()-1
    a,b=log_normalized(x,1<<h)
    return a+h*ln2[0],b+h*ln2[1]
def div_interval(a,b):
    return a[0]*B//b[1],ceildiv(a[1]*B,b[0])
def gamma(x):return div_interval(log_int(x),lnalpha)
def cf(iv):
    lo,hi=Fraction(iv[0],B),Fraction(iv[1],B)
    p0,p1,q0,q1=0,1,1,0
    while True:
        a=lo.numerator//lo.denominator
        if a!=hi.numerator//hi.denominator:return
        p0,p1=p1,a*p1+p0;q0,q1=q1,a*q1+q0
        yield a,p1,q1
        if lo==a:return
        lo,hi=1/(hi-a),1/(lo-a)
def nearint(iv,q):
    lo,hi=iv
    r=(lo*q)%B
    d=min(r,B-r); width=(hi-lo)*q
    return max(0,d-width),min(B//2,d+width)
def strict_power_bound(x,num,den=1):
    # largest nonnegative h with x^h<num/den; integer exact.
    assert x>=2 and num>den>0
    h=0;p=1
    while p*x*den<num:
        p*=x;h+=1
    return h
L=[2,1]
for i in range(MAX_M+2):L.append(L[-1]+L[-2])
bounds=[]
qcount=0
max_l=max_k=0
for m in range(2,MAX_M+1):
    x=L[m];G=gamma(x)
    cmax=0; candidates=[]; found=False
    for a,p,q in cf(G):
        if not found:cmax=max(cmax,a)
        if q>M:found=True
        if q>6*M:candidates.append(q)
        if q.bit_length()>320:break
    assert found and candidates,('insufficient CF',m)
    lmax=strict_power_bound(x,3*(cmax+2)*M)
    assert lmax>0
    max_l=max(max_l,lmax)
    km=0
    for ell in range(1,lmax+1):
        mu=gamma(1+x**ell)
        for q in candidates:
            eps=nearint(mu,q)[0]-M*nearint(G,q)[1]
            if eps>0:
                kmax=strict_power_bound(x,3*q*B,eps)
                bounds.append((m,ell,kmax))
                km=max(km,kmax);max_k=max(max_k,kmax)
                qcount+=1
                break
        else:raise AssertionError(('no BD witness',m,ell))
    print(m,lmax,km,cmax,flush=True)
assert max_l<100 and max_k<100
print('CF/BD pairs',qcount,'global ell,k',max_l,max_k)
emax=1+max_l+max_k
# t<=r/m <= ((m+1)e+3)/m <= 1.5e+1.5 for m>=2.
# x<=t+1 <=1.5e+2.5.
possible_m=[m for m in range(2,MAX_M+1) if 2*L[m]<=3*emax+5]
print('possible m after congruence',possible_m)
rmax=max(3+(m+1)*emax for m in possible_m)
while len(L)<=rmax:L.append(L[-1]+L[-2])
lookup={L[r]:r for r in range(2,rmax+1)}
sol=[]
checks=0
for m,ell,kmax in bounds:
    if m not in possible_m:continue
    x=L[m]
    for k in range(1,kmax+1):
        e=1+k+ell
        # additional bound on t from linear coefficient congruence.
        if m*(x-1)>3+(m+1)*e:continue
        target=x**e+x**(1+k)+x
        checks+=1
        if target in lookup:
            r=lookup[target]
            sol.append((r,m,1,k,ell))
print('exact integer checks',checks,'solutions',sol)
assert sol == []
