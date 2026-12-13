"""Rational guards and exact angular diagnostic for strict-gap matched seams.
Run python3 -IB verify.py and compare standard output with replay.txt.
These checks supplement, and do not replace, the proofs.
"""
from fractions import Fraction as F
from math import factorial, isqrt

def low(x):
    r = F(x) * 10**24
    return F(isqrt(r.numerator // r.denominator), 10**12)
def high(x): return low(x)+F(1,10**12)
def trig(x,n):
    return sum(F((-1)**(j//2),factorial(j))*F(x)**j
               for j in range(n%2,n+1,2))
def coslo(x): return trig(x,10)
def sinlo(x): return trig(x,11)

slack = []
def check(x,y):
    assert x < y, (x,y)
    slack.append(y-x)

D=F('1.16')
m=F('.181')
q=F(1,4)
pi0=F('3.1415')
pi1=F('3.1416')
r3=low(3)
check(high(D*D-q)-low(3*q),m)
check(2/r3,F('1.155'))
check(D/2+2*m,F('.94201'))
check(F('.33')**2,1-F('.942')**2)
check(F('.814')**2,1-D*D/4)
check(2*(D-1)/r3,F('.185'))
check(F('.643')**2,1-(D/2+F('.185'))**2)
check(F('1.155')+F(4,3),F('2.489'))
check(F('1.155')/F('1.457')+(D-1)*(F('2.489')/F('1.457')-F(2,3)),1)
check(1-r3/2,F('.134'))
check((D-1)*F('.155'),F('.025'))
check(F('.78')**2,1-D*D/4-2*F('.025'))
check(F('.155')**2*(1+(2/F('1.594'))**2),1)
check(F('.36'),1-2*F('.025')-(D/2+m)**2)
check(F('.49'),1-D*D/4-D*m/2-m*m/4-F('.268')*m)
check(F('.894')/F('1.514'),r3/2)
check(F('.155')**2+4*F('1.155')**2*(pi1/12)**2,1)
check(F('.134')/r3,F('.08'))
check(1/(2*F('.975')),F('.513'))
check(1,F('1.17')**2*(1-F('.513')**2))
check(F('1.17')*F('.134')/F('.975'),F('.2'))

for d,y in [(D,m),(F('1.20'),F('.165'))]:
    check((d+y)**2,2)
    check((d+3*y)**2,3)
    check(11*y+pi1*d,4*low(2))
check((1+2*m)**2,2)
check(F('.20'),(1-F('2.268')*m-F('3.25')*m*m)/(2*D))
check(pi1*11/180,F('.20')) # cos79=sin11
check(F('1.543'),2*sinlo(pi0*52/180))
check(F('-.27'),1/(2*D)-3*m-9*m*m/2)
check(F('.27'),sinlo(pi0*22/180)) # -cos112=sin22
check(1-r3/2,sinlo(pi0*8/180))

for d,x,y in [(F('1.2'),F('.585'),F('.411')),
              (F('1.16'),F('.531'),F('.373')),
              (F('1.12'),F('.466'),F('.327'))]:
    check(1/d,coslo(x))
    check((1+1/d)/2,coslo(y))
check(pi1,4*F('.585')+2*F('.411'))
check(pi1,8*F('.531'))
check(pi1-4*F('.531')-2*F('.373'),F('.272'))
check(F('.272')*F('1.2')/2,F('.165'))
check(F('.272'),2*(1-1/D))
check(pi1,4*(F('.466')+F('.327')))
check(high(F('1.12')**2-q)-low(3*q),F('.14'))
for d,y,L in [(D,m,6),(F('1.12'),F('.14'),8)]:
    check((L-1)*y,1)
    check(L*2*(1-1/d)/r3,1)
check(F('1.155')**2,2)
check(F('1.155')**2,4-m*m)
check(F('.70'),(1-2*(D-1)/r3)/D)
check(m,F('.70')**2*r3/2)
print('strict scalar comparisons:',len(slack))
print('minimum positive slack, floor at 1e9:',min(slack)*10**9//1)

# Rational P4s with scaled opposite marked edge one, plus
# rational instances of the weighted chord interpolation.
h=0
for i in range(1,50):
    a=F(i,100)
    x0,y0=(1-a*a)/(1+a*a),2*a/(1+a*a)
    for j in range(1,50):
        b=F(j,100)
        x1,y1=(1-b*b)/(1+b*b),2*b/(1+b*b)
        square=(1-x0-x1)**2+(y0-y1)**2
        assert 1-square == 8*a*b*(1-a*b)/((1+a*a)*(1+b*b))
        if square>0 and 1 < 1/square <= D**2:
            h+=1
print('marked hinge identities:',49**2,'with D in range:',h)
n=0
for d in (F('1.01'), F('1.08'), F('1.16')):
    for i in range(20,50):
        u=F(i,100)
        a=(1-u*u)/(1+u*u)-d/2
        y=2*u/(1+u*u)
        for j in range(20,50):
            r=F(j,100)
            b=(1-r*r)/(1+r*r)-d/2
            z=2*r/(1+r*r)
            if min(a,b)<0:continue
            c=2*d*a*b/(a+b)
            v=a*b*((a+b)**2+(y-z)**2)/(a+b)**2
            assert ((b*y+a*z)/(a+b))**2 == 1-d*d/4-c-v
            n+=1
print('chord identities:',n)
