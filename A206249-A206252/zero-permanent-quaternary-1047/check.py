from itertools import product
C={3:[19,0,-855,2025],6:[133,6888,-1340811,4226391,4180767372,-80490770091,-5217648903441,148692944523528,2437871310147447,-99376895146018923,-199651087166898780,26256479575727404800,-103833901082736072000,-2123373038352913440000,13177032454057536000000]}
TERMS={3:[361,8029,99856,1718209,26512201,434613664,6990799321],6:[47089,26512201,944701696,226637884225,14139111560401,2261195747329024,186370092021300625]}
def vectors(w,N):
 S=1<<w
 E=[[s for s in range(S) if not(s&(t<<1) or s&(t>>1))] for t in range(S)]
 W=[3**t.bit_count() for t in range(S)]
 V=[W]
 for _ in range(N): V.append([W[t]*sum(V[-1][s] for s in E[t]) for t in range(S)])
 return V,E
for w,c in C.items():
 d=len(c);V,E=vectors(w,max(d,7));a=list(map(sum,V))
 assert a[1:8]==TERMS[w]
 R=[V[d][t]-sum(c[j-1]*V[d-j][t] for j in range(1,d+1)) for t in range(1<<w)]
 print('width',w,'order',d,'edges',sum(map(len,E)),'nonzero residual',sum(x!=0 for x in R),'sum',sum(R))
 assert not any(R)
print('PASS')
# Independent literal quaternary-row transition tests, widths 1..5.
for w in range(1,5):
 rows=list(product(range(4),repeat=w)); v=[1]*len(rows)
 E=[[i for i,s in enumerate(rows) if all(s[j]*t[j+1]+s[j+1]*t[j]==0 for j in range(w-1))] for t in rows]
 V,_=vectors(w,3)
 for n in range(4):
  assert sum(v)==sum(V[n])
  v=[sum(v[i] for i in e) for e in E]
 print('literal quaternary row transfer width',w,'heights 1..4 PASS')
# Literal full grids independent of either row transition.
for h,w in [(2,2),(2,3),(3,2),(3,3)]:
 count=0
 for a in product(range(4),repeat=h*w):
  if all(a[i*w+j]*a[(i+1)*w+j+1]+a[i*w+j+1]*a[(i+1)*w+j]==0 for i in range(h-1) for j in range(w-1)):count+=1
 V,_=vectors(w,h-1);assert count==sum(V[-1])
 print('literal full grid',h,w,count)

# Exact Barker numerator convolution, A206249.
V,_=vectors(3,4)
a=[0]+list(map(sum,V[1:]));den=[1,-19,0,855,-2025]
num=[sum(a[k-j]*den[j] for j in range(k+1)) for k in range(5)]
assert num==[0,361,1170,-52695,129600]
assert [1,-19,0,855,-2025]==[1,-19,45-45,19*45,-45*45]
print("A206249 generating function PASS")
print("ALL EXACT CHECKS PASS")
