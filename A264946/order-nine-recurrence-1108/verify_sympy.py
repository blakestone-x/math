"""Independent exact characteristic-zero replay, via SymPy polynomial rings."""
import json, sys
from math import factorial
from sympy import QQ
from sympy.polys.fields import field
from sympy.polys.rings import ring

K,t = field('t', QQ)
R,X,Y,T = ring('x,y,z', QQ)
# R_0,...,R_10 via the original one-row transfer, reduced to
# elementary variables x=e1, y=e2 after e3=1.
row=[R.one,X,X*0+2*Y,3+X*Y]
for k in range(4,11):
    row.append(Y*row[k-2]+2*row[k-3])
U=t+2*t*t
w=[t*t/(1-2*t)**3,U*U/(1+2*U)**3]
D=(1-2*t)**4*(1+2*U)**3
# Only retain solid powers compatible with the three-color lattice.
# Store each surviving e1^a Q^s term of DS keyed by (a,s).
from collections import defaultdict
num=defaultdict(lambda:K.zero)
for k in range(1,11):
    for (a,b,_),coef in (row[k]**3).items():
        if (a-b)%3: continue
        for j,f in enumerate([D,-D*(w[0]+w[1]),D*w[0]*w[1]]):
            p=(f*t**k).numer
            assert (f*t**k).denom==K.ring.one
            for (n,),z in p.items():
                if n<=10: num[a,b//3+j]+=z*t**n*coef

def d(a,m):
    b=a%3+3*m
    delta=(b-a)//3
    return sum(factorial(a)//(factorial(i)*factorial(j)*factorial(a-i-j))*
               (factorial(b)//(factorial(i+delta)*factorial(j+delta)*factorial(a-i-j+delta)))
               for i in range(a+1) for j in range(a-i+1)
               if min(i,j,a-i-j)+delta>=0)

v=[K.zero]*5
C=[[K.zero]*5 for _ in range(5)]
for j,W in enumerate(w):
    B=(1-27*W)/6
    Ja=(27*W-1)/(60*W)
    Jb=((1-27*W)+B/W)/60
    kernels=[[0,1,0],[0,9,-6*B],[-2/W,3/W,-B/W],
             [0,27-12*Ja,-15*B-12*Jb]]
    i=2*j+1
    for (a,s),p in num.items():
        q=p*W**(1-s)/(6*D*(W-w[1-j]))
        z=kernels[a]
        v[0]+=q*(z[0]-sum(d(a,l)*W**l for l in range(s)))
        v[i]+=q*z[1]
        v[i+1]+=q*z[2]
    G=t*W.diff(t)
    C[i][i+1]=G
    C[i+1][i]=6*G/(W*(1-27*W))
    C[i+1][i+1]=(54*W-1)*G/(W*(1-27*W))

S=K.ring
L=S.one
for f in v+[f for z in C for f in z]:
    L=L.lcm(f.denom)
def lift(f): return f.numer*L.exquo(f.denom)
V=[[lift(f) for f in v]]
E=[[lift(f) for f in z] for z in C]
x,=S.gens
ld=x*L.diff(x)
for i in range(13):
    old=V[-1]
    V.append([x*f.diff(x)*L-(i+1)*f*ld+
              sum(old[j]*E[j][k] for j in range(5))
              for k,f in enumerate(old)])

a=[0]
for k in range(1,10):
    a.append(sum(c*d(i,j//3) for (i,j,_),c in (row[k]**3).items() if (i-j)%3==0)/6)
with open(sys.argv[1]) as f: p=[[int(x) for x in row] for row in json.load(f)]
res=[S.zero]*5
bd=S.zero
for j,coeff in enumerate(p):
    P=sum(c*x**i for i,c in enumerate(coeff))
    shifted=P.compose(x,x-j)
    for (i,),c in shifted.items():
        fac=c*x**(9-j)*L**(13-i)
        for k in range(5): res[k]+=fac*V[i][k]
    for k in range(1,j+1):
        bd+=sum(c*(k-j)**i for i,c in enumerate(coeff))*a[k]*x**(9-j+k)
res[0]-=bd*L**14
assert not any(res)
print('SymPy exact proof: lcm denominator degree',L.degree(),'; five zero polynomials.')
print('Boundary:', [str(bd.get((i,),0)) for i in range(8)])
