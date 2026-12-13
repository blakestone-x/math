from fractions import Fraction as Q
from itertools import product
from sympy import symbols,sin,cos,trigsimp,expand_trig
D,w,a,b,x,y,v,c,e= symbols("D w a b x y v c e",positive=True)
# Directed far endpoint, expanded real dot test for (4).
assert trigsimp(expand_trig(cos(x+v/2)-cos(x+y+v/2)-2*sin(y/2)*sin(v/2+x+y/2)))==0
assert trigsimp(expand_trig(2*sin(e/2)*sin(a/2+c+e/2)-cos(a/2)*(4*sin(c/2)*sin(e/2)*cos((c+e)/2)+1-cos(e))-sin(a/2)*(sin(c+e)-sin(c))))==0
assert trigsimp(expand_trig(sin(c/2)*cos((a+c)/2)+sin(a/2)-sin((a+c)/2)*cos(c/2)))==0
print("angular identities (4), (5)-(7) comparison and (8) pass")
eta=Q(1,25)
assert 1-(2*eta)**2/6>Q(998,1000)
p=Q(1,1)/(1-2*eta**2)-1
assert 1-p>Q(998,1000)**2
assert p<(Q(1002,1000))**2-1
assert Q(999,1000)**2*Q(199,100)**2/(8*(1+p))>Q(49,100)
r=(1-Q(49,100)*Q(4,5))*(1+Q(201,100)*Q(21,25))/((1+Q(4,5))*Q(998,1000))
assert r<Q(92,100)
print("endpoint sinc and guard; final upper ratio",r)
cnt=0
for n in range(17):
    for mask in range(1<<n):
        G=[i for i in range(n) if (mask>>i)&1]
        if any(b==a+1 for a,b in zip(G,G[1:])): continue
        gaps=list(zip(G,G[1:]))
        for large in product([True,False],repeat=len(gaps)):
            augmented=n-len(G)+sum(not x for x in large)
            assert augmented>=n-1-sum(large)
            slots=[j for a,b in gaps for j in range(a,b)]
            assert len(slots)==len(set(slots))
            cnt+=1
print("binary path/gap labels",cnt)