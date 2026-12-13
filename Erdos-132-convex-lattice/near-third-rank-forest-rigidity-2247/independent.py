# Finite checks supplemental to the analytic review; not the proof.
import sympy as sp
from itertools import product
x,y,D,w=sp.symbols('x y D w',positive=True)
def rot(t):
    return sp.Matrix([[(1-t*t)/(1+t*t),-2*t/(1+t*t)],[2*t/(1+t*t),(1-t*t)/(1+t*t)]])
def sn(t): return 2*t/(1+t*t)
def cs(t): return (1-t*t)/(1+t*t)
def n(v): return v.dot(v)
# x=tan(alpha/4), y=tan(beta/4), w arbitrary
e=sp.Matrix([1,0])
A=rot(x);B=rot(y)
X=sp.zeros(2,1); Y=D*e
J=w*A.T*e
P=D*(A.T**2)*e
Z=Y-D*(B**2)*e
T=Z+D*(B**2)*(A**2)*e
ph=8*D**2*sn(x)*sn(y)*(cs(x)*cs(y)-sn(x)*sn(y))
assert sp.factor(sp.together(n(P-Z)-D**2+ph))==0
assert sp.factor(sp.together(n(T-X)-D**2+ph))==0
delta=n(T)-n(T-J)
r0=n(Y)-n(Y-J)
assert sp.factor(sp.together((r0-delta)-ph*(w/D)*(cs(x)+cs(y)*sn(x)/sn(y))))==0
print("signed chord and mixed junction identities verified in Q(x,y,D,w)")
# Bad = 0, good = 1
s=t=0
for v in range(2,20):
    for tests in product(range(2),repeat=max(0,v-4)):
        g=tests.count(0)
        runs=sum(x==1 and (i==0 or tests[i-1]==0) for i,x in enumerate(tests))
        assert runs<=g+1
        assert sum(tests)>=v-4-g
        s+=1
        if runs==sum(tests):
            assert 2*g>=v-5
            t+=1
print("single-path bad-row words",s,"without consecutive good",t)
count=0
for h in range(2,14):
    for singles in range(30*h):
        for detected in range(singles+1):
            slack=min(singles,12*h)-min(singles-detected,12*h)
            assert slack+max(0,singles-12*h)>=detected
            count+=1
print("single-slack cases",count)