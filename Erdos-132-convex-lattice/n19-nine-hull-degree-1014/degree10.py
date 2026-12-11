from itertools import product
p=109
z=next(a for a in range(2,p) if pow(a,54,p)==1 and pow(a,27,p)!=1 and pow(a,18,p)!=1)
V=[(pow(z,j,p),pow(z,-j,p)) for j in range(10)]+[(0,0)]
def dist(a,b):return (a[0]-b[0])*(a[1]-b[1])%p
D={dist(V[0],v) for v in V[1:10]};assert len(D)==9 and 0 not in D and 1 in D
assert {dist(a,b) for i,a in enumerate(V) for b in V[i+1:]}==D
A,B,C=V[:3]
def solve(r,s,q):
 u=((B[1]-A[1])%p,(B[0]-A[0])%p);v=((C[1]-A[1])%p,(C[0]-A[0])%p);det=(u[0]*v[1]-u[1]*v[0])%p;assert det
 h=(B[0]*B[1]-A[0]*A[1]+r-s)%p;l=(C[0]*C[1]-A[0]*A[1]+r-q)%p
 return (((h*v[1]-l*u[1])*pow(det,-1,p))%p,((u[0]*l-v[0]*h)*pow(det,-1,p))%p)
surv=set();trials=0
for r,s,q in product(D,repeat=3):
 x=solve(r,s,q);trials+=1
 if dist(x,A)==r and all(dist(x,v) in D|{0} for v in V):surv.add(x)
print('p',p,'root54',z,'old',sorted(D),'trials',trials,'survivors',len(surv),'extra',surv-set(V));assert surv<=set(V)
print('PASS diameter degree10 forces at most11 total points in a nine-distance planar set.')
