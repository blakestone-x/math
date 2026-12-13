"""Exact squared-distance spectrum of the centered alternating-ear dodecagon."""
from fractions import Fraction as F
from collections import Counter
from itertools import combinations
from functools import cmp_to_key

# (a,b) represents a+b*sqrt(3).
def add(x,y):return x[0]+y[0],x[1]+y[1]
def sub(x,y):return x[0]-y[0],x[1]-y[1]
def mul(x,y):return x[0]*y[0]+3*x[1]*y[1],x[0]*y[1]+x[1]*y[0]
def sq(x):return mul(x,x)
def rot(p):
    x,y=p
    c,s=(0,F(1,2)),(F(1,2),0)
    return sub(mul(c,x),mul(s,y)),add(mul(s,x),mul(c,y))
def cyclic(p,k,s):
    arr=[]
    for i in range(k):
        arr.append(p)
        for _ in range(s):p=rot(p)
    assert p==arr[0]
    return arr
vertices=cyclic(((1,F(1,2)),(-F(1,2),0)),12,1)
apices=cyclic(((1,1),(0,0)),6,2)
S=vertices+apices+[((0,0),(0,0))]
assert len(S)==len(set(S))==19
spectrum=Counter(add(sq(sub(x,u)),sq(sub(y,v))) for ((x,y),(u,v)) in combinations(S,2))
assert sum(spectrum.values())==171
def sign(x):
    a,b=x
    if a>=0 and b>=0:return int(a!=0 or b!=0)
    if a<=0 and b<=0:return -1
    return (1 if a>0 else -1)*(1 if a*a>3*b*b else -1)

ordered=sorted(spectrum,key=cmp_to_key(lambda x,y:sign(sub(x,y))))
for a,b in ordered:
    print(a,b,spectrum[(a,b)])
assert ordered[:2]==[(1,0),(2,1)]
assert spectrum[(1,0)]==24
assert spectrum[(2,1)]==36
assert spectrum[(5,2)]==12
assert ordered[-1]==(16,8) and spectrum[ordered[-1]]==3

# Independent centered-case terminal integer budget and numerical guards.
from fractions import Fraction as F
assert F('1.96')**2 > 2+F('1.733') and F('1.60')**2 < 2+F('1.732')
assert F('.28')**2+(F('1.932')-1-F('.866'))**2 < F('.30')**2
x=F('3.14')/36
assert x-x**3/6 > F('.08')
assert 1+F('1.077')*F('.866')>F('1.932')
assert (1-F('.077')**2)/(4*F('2.009')**2)>F('.248')**2
assert F(1,4)-F(1,4)**3/6+F(1,4)**5/120<F('.248')
assert spectrum[(12,6)]==6
count=0
def compositions(n,k):
    if k==1:
        if n>=1:yield (n,)
        return
    for h in range(1,n-k+2):
        for a in compositions(n-h,k-1):yield (h,)+a
for t in range(1,7):
    for h in range(2,t):
        for runs in range(1,min(h,t-h)+1):
            for internal in compositions(h,runs):
                J=int(max(internal)>=3)
                lb=6390+5*t-70*h+75*runs+161*J
                assert lb*7>44000
                count+=1
print('centered-case guards PASS',count)
