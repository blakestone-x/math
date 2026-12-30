from math import comb
import sympy as s
z,t=s.symbols('z t'); a=z+1/z;b=1/z-z
g=(-1,-1,1,-1,1,1,1,-1)
M=s.zeros(4)
for w,v in enumerate(g): M[w>>1,w&3]=z**v
assert s.factor((s.ones(1,4)*(s.eye(4)-t*M).inv()*s.ones(4,1))[0]-(2-t*b)**2/((1-t*a)*(1-t*b)))==0
for n in range(1,17):
    d=0
    for w in range(1<<(n+2)):
        v=sum(g[(w>>k)&7] for k in range(n))
        d+=(v>0)-(v<0)
    m=n//2
    if n%2: target=2*comb(2*m,m) if m%2 else -2*m*comb(2*m,m)//(m+1)
    else: target=(1+(-1)**m)*comb(2*m,m)//(2*(m+1))
    assert d==target,(n,d,target)
print('symbolic transfer generating function, all 16 horizons,',sum(1<<(n+2) for n in range(1,17)),'literal strings PASS')