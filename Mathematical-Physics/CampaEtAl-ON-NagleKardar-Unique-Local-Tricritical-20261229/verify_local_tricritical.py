#!/usr/bin/env python3
"""Exact certificate: local tricritical Nagle-Kardar chain, n>=2.

Requires SymPy for polynomial identities; finite bracket verification uses
only Python Fraction. Run: python3 verify_local_tricritical.py
No SciPy, floating arithmetic, or optimization used for validation.
"""
from fractions import Fraction as F
import sympy as s

# Formal symbolic algebra.
n,r,t,x,y=s.symbols("n r t x y",positive=True)
a0=n*r*(2*n+r*r-4*r-1)/(2*(n-1)*(1-r*r))
Q=(4*n-1)*t*t+(2*n-2)*t-1
P=-(4*n*n+7*n-2)*t**6-(8*n*n+14*n-4)*t**5-(4*n*n-11*n-2)*t**4+12*n*t**3+(3*n-2)*t*t+(2*n-4)*t+n-2
den=1-r*r-(n-1)*r/a0
D=s.factor((1/den-s.diff(a0,r)).subs(r,(1-t)/(1+t)))
assert s.cancel(D-n*P/(8*t*t*(n-1)*Q))==0
assert s.factor(P.subs(t,1))==-8*n*(2*n-1)
A=2*(n-1)/(n+2)
v=s.factor(1-n*r/a0)
w=s.factor(-r+(n+2)*v/a0)
t_r=(1-r)/(1+r)
assert s.cancel(3*t_r*t_r-1-A*(3*t_r*(1+v)/(1-v)-2))==0

def Hcoef(n):
    return [
     12*n**5+81*n**4+186*n**3+132*n*n-72*n-96,
     36*n**5+171*n**4+234*n**3-36*n*n-360*n-288,
     40*n**5+48*n**4-136*n**3-172*n*n-72*n-32,
     24*n**5-96*n**4-324*n**3-96*n*n+240*n+576,
     12*n**5-102*n**4-68*n**3+360*n*n-456*n+416,
     4*n**5-66*n**4+160*n**3+260*n*n-360*n-160,
     -24*n**4+104*n**3-92*n*n+136*n-160,
     -8*n**4+36*n**3-120*n*n+128*n,
     -3*n**4+26*n**3-68*n*n+48*n,
     -n**4+6*n**3-8*n*n]
H=sum(c*t**(9-i) for i,c in enumerate(Hcoef(n)))
B=3*n*n/((n+2)*(n+4))
X=s.Matrix([[0,1,0,0],[1,0,A,0],[0,1,0,B],[0,0,1,0]])
diag=s.diag(1,-r,v,w)
T=[diag*X**j/s.factorial(j) for j in range(7)]
cs=[s.Matrix([1,0,0,0])]; L=[s.Integer(1)]
for k in range(1,7):
    R=sum((T[j]*cs[k-j] for j in range(1,k+1)),s.zeros(4,1))-sum((L[j]*cs[k-j] for j in range(1,k)),s.zeros(4,1))
    L.append(s.factor(R[0]))
    cs.append(s.Matrix([0]+[s.factor(R[j]/(1-diag[j,j])) if j<=min(k,6-k) else 0 for j in range(1,4)]))
assert L[1]==0 and L[3]==0 and L[5]==0
assert s.cancel(L[2]-t_r/2)==0 and s.cancel(L[4]-t_r*t_r/8)==0
log6=s.factor((L[6]-L[2]*L[4]+L[2]**3/3).subs(r,(1-t)/(1+t)))
wt=s.factor(w.subs(r,(1-t)/(1+t)))
D6=n*(t-1)*(t+1)*(n*t*t+2*n*t+n+2*t*t-2*t-2)**2*(1-wt)/2
assert s.cancel(log6+t*H/(48*(n-1)*(n+2)*(n+4)*D6))==0
print("PASS Riccati crossing and symbolic sixth-order recurrence",flush=True)

# Uniform n>=100 polynomial certificate.
for i,c in enumerate(Hcoef(n)):
    coeff=s.Poly(s.expand(c.subs(n,y+100)),y).all_coeffs()
    assert all(z>0 for z in coeff) if i<6 else all(z<0 for z in coeff)
assert all(z<0 for z in s.Poly(P.subs({t:s.Rational(1,4), n:y+100}),y).all_coeffs())
A0=1+2*t+3*t*t+12*t**3
C=15*t**3-3*t*t-t-7
assert s.expand(P-(n*(A0+t**4*(11-14*t-7*t*t))-4*n*n*t**4*(1+t)**2-2*(1+t)**2*(1-t**4)))==0
R4=4*t**4*(1+t)**2*C
R3=4*(t+1)*(48*t**8+15*t**7-44*t**6-34*t**5+17*t**4+19*t**3+2*t*t+4*t+1)
R2=4*(33*t**9-9*t**8-43*t**7-24*t**6+90*t**5+65*t**4-23*t**3-30*t*t-17*t-2)
R1=-8*t*(9*t**8+45*t**7+9*t**6-30*t**5+57*t**4+45*t**3-17*t*t-16*t-6)
R0=-32*t**3*(t+1)**2*(3*t*t-5)*(t*t+t-1)
assert s.expand(H+n**3*(1+t)*(3*t*t+1)*P-(n**4*R4+n**3*R3+n*n*R2+n*R1+R0))==0
B0=(A0-(1+t)**2/s.Integer(50))*C+R3
for p in [B0+1,R2,R1-100]:
    d=s.degree(p,t)
    coeff=s.Poly(s.cancel(p.subs(t,x/(4*(1+x)))*(1+x)**d),x).all_coeffs()
    assert all(z<0 for z in coeff)
print("PASS uniform n>=100 exact polynomial signs",flush=True)

# Finite n=2,...,99 rational brackets. Guesses are not trusted:
# every inequality below is checked using Fraction only.
ks=[
61389096,100595094,144349746,192119120,243482199,298092956,355660751,415938464,
478714277,543805463,611053446,680319805,751482999,824435681,899082503,975338304,
1053126617,1132378444,1213031227,1295028001,1378316679,1462849454,1548582286,
1635474474,1723488285,1812588638,1902742826,1993920281,2086092369,2179232202,
2273314487,2368315378,2464212357,2560984120,2658610481,2757072282,2856351317,
2956430258,3057292590,3158922559,3261305112,3364425855,3468271006,3572827359,
3678082243,3784023494,3890639418,3997918771,4105850726,4214424852,4323631095,
4433459749,4543901448,4654947140,4766588074,4878815784,4991622075,5104999011,
5218938900,5333434285,5448477930,5564062812,5680182114,5796829210,5913997660,
6031681202,6149873745,6268569360,6387762274,6507446864,6627617653,6748269300,
6869396598,6990994466,7113057950,7235582210,7358562524,7481994276,7605872959,
7730194168,7854953595,7980147028,8105770348,8231819524,8358290610,8485179746,
8612483150,8740197118,8868318022,8996842307,9125766489,9255087152,9384800947,
9514904588,9645394854,9776268582,9907522671,10039154074]
assert len(ks)==98

def mul(A,B):
    vals=[a*b for a in A for b in B]
    return min(vals),max(vals)
def add(A,B): return A[0]+B[0],A[1]+B[1]
def poly(c,X):
    R=(F(c[0]),F(c[0]))
    for u in c[1:]: R=add(mul(R,X),(F(u),F(u)))
    return R
def series(n,a,M=120):
    x=a*a/4; p=F(1); total=p
    for j in range(1,M+1):
        p*=x/(j*(F(n,2)+j-1)); total+=p
    q=x/((M+1)*(F(n,2)+M))
    assert 0<q<1
    return total,total+p*q/(1-q)
def ratio(n,a):
    L,U=series(n,a);l,u=series(n+2,a)
    return a/n*l/U,a/n*u/L
def signpoly(n,a,ri):
    return poly([-n,4*n-2*(n-1)*a,-n*(2*n-1),2*(n-1)*a],ri)
for n,k in enumerate(ks,2):
    al=F(k-1,10**8);au=F(k+2,10**8)
    rl=ratio(n,al);ru=ratio(n,au)
    assert signpoly(n,al,rl)[1]<0 and signpoly(n,au,ru)[0]>0, n
    tbox=((1-ru[1])/(1+ru[1]),(1-rl[0])/(1+rl[0]))
    assert 0<tbox[0]<tbox[1]<1
    # stronger rational margin than needed; verified for every n.
    assert poly(Hcoef(n),tbox)[1]<-10, n
print("PASS all 98 finite cases n=2..99 with strict H<-10 certificate",flush=True)

