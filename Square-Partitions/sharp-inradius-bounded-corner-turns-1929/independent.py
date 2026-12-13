"""Exact symbolic identities, not a topology proof. Python + sympy."""
import sympy as S
x,y,p,q,R,z,H,d,b,a=S.symbols("x y p q R z H d b a",real=True)
A,B=1-p*R,1-q*R
# tangent-half-angle chart w = cot(theta/2), covering theta=pi too
C=(z*z-1)/(z*z+1); T=2*z/(z*z+1)
v,w=S.symbols("v w")
eq=S.Matrix([-v,A])-w*B*S.Matrix([-T,C])+v*S.Matrix([C,T])
sol=S.solve(eq,(v,w))
def zero(x):assert S.cancel(x)==0
zero(sol[v]+A*z);zero(sol[w]+A/B)
# d((1-R)sin(theta/2))/dt divided by sin(theta/2)
obs=-sol[v]+(1-R)*z*(q*sol[w]-p)/2
zero(obs-A*z*((1-p)/A+(1-q)/B)/2)
print("symbolic velocity / derivative (including antipodal): PASS")
# F_R'' after substituting x=sin(t/2), differentiate wrt x
g=S.sqrt(1-x*x)/S.sqrt((1-R)**2-x*x)
zero(S.diff(g,x)*S.sqrt(1-x*x)*((1-R)**2-x*x)**S.Rational(3,2)-x*R*(2-R))
print("strict convexity numerator: PASS")
# Circumcenter height and third-center exclusion
l=(x*x+y*y-d*d/4)/(2*y)
for j in (-1,1):
    zero(x*x+(y-j*H)**2-1-2*y*(l-j*H)-(H*H+d*d/4-1))
# Plug side lengths (2a,2a,2b) into Heron expression and check
# cos^2(v)=1-a^2/u^2, sin(2v)=b/u on acute branch
r2=a**4/(a*a-b*b/4)
zero(4*a*a*(1-a*a/r2)-b*b)
print("third-disk sign formula / odd root: PASS")
# each prior group's terminal comparison follows by maxima of prefix
# sums; enumerate all ordered angular blocks instead of partitions
n=0
for m in range(2,17):
    k=m//2
    for h in range(2,m+1):
        for mask in range(1,1<<(h-1)):
            e=[0]+[j+1 for j in range(h-1) if (mask>>j)&1]+[h]
            chunks=sorted((v-u for u,v in zip(e,e[1:])),reverse=True)
            if chunks[0]>k: assert sum(chunks[1:])<=k
            else:
                target=[k,k]+[1]*(m%2)
                assert all(sum(chunks[:j])<=sum(target[:j]) for j in range(1,len(chunks)+1))
            n+=1
print("ordered gap lists:",n)
