"""Independent F_1013 saturation check for regular eleven-gon and eight distances."""
from itertools import combinations,product
from math import isqrt
n,p,w=11,1013,114
assert all(p%d for d in range(2,isqrt(p)+1))
assert pow(w,n,p)==1 and len({pow(w,k,p) for k in range(n)})==n
V=[(pow(w,k,p),pow(w,-k,p)) for k in range(n)]
def d(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
D={d(V[0],y) for y in V[1:]}
assert len(D)==5 and 0 not in D and 1 not in D
count=0;out=set()
for (a,b),(c,e),(f,g) in combinations(V[:9],3):
    A,B,C,E=b-e,a-c,b-g,a-f
    det=(A*E-B*C)%p
    assert det
    inv=pow(det,-1,p)
    for t,u,v in product(D,repeat=3):
        q=(inv*(E*(u-t)-B*(v-t))%p,inv*(A*(v-t)-C*(u-t))%p)
        # Require the original equations, not merely their differences.
        if (d(q,(a,b)),d(q,(c,e)),d(q,(f,g)))==(t,u,v) and len({d(q,y) for y in V}-D)<=3:
            out.add(q)
        count+=1
assert count==10500 and out==set(V)
print('PASS 10500 old-triple assignments, only the eleven vertices; center separate via equal-new triple.')
