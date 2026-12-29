from itertools import product
from random import Random
from collections import defaultdict
R=Random(300529)
count=0; pstats=defaultdict(int); zf_cases=0
for p,mods in [(2,(2,)),(2,(4,)),(2,(8,)),(2,(4,4)),(2,(2,8)),(3,(3,)),(3,(9,)),(3,(3,3)),(3,(3,9)),(5,(5,)),(5,(25,)),(5,(5,5)),(7,(7,))]:
 U=list(product(*(range(m) for m in mods))); zero=U[0]
 D=sum(m-1 for m in mods)
 def add(x,y):return tuple((a+b)%m for a,b,m in zip(x,y,mods))
 def sub(x,y):return tuple((a-b)%m for a,b,m in zip(x,y,mods))
 def mul(k,x):return tuple(k*a%m for a,m in zip(x,mods))
 def shiftprod(F,shifts):
  ans=defaultdict(int)
  for x,c in F.items():
   for y,v in shifts:
    z=add(x,y);ans[z]=(ans[z]+c*v)%p
  return {x:v for x,v in ans.items() if v}
 def coeff(B):
  A={zero:1}
  for h in B:A=shiftprod(A,[(zero,1),(h,-1)])
  return A
 def zfree(B):
  sums={zero}
  for h in B:
   shifted={add(x,h) for x in sums}
   if zero in shifted:return False
   sums|=shifted
  return True
 for ell in {D-1,D}:
  for trial in range(140):
   base=[]
   for i,m in enumerate(mods):
    e=tuple(int(i==j) for j in range(len(mods)))
    base.extend([e]*(m-1))
   if ell==D-1:base.pop(R.randrange(len(base)))
   scale=[R.choice([i for i in range(m) if i%p]) for m in mods]
   B=[tuple(x*k%m for x,k,m in zip(e,scale,mods)) for e in base]
   R.shuffle(B)
   for _ in range(5):
    if not B:break
    idx=R.randrange(len(B));B2=B.copy();B2[idx]=R.choice(U)
    if zfree(B2):B=B2
   assert zfree(B)
   P=coeff(B)
   if ell==D:assert len(P)==len(U) and set(P.values())=={1}
   else:
    lam={h:(P.get(h,0)-1)%p for h in U}
    for _ in range(8):
     x,y=R.choice(U),R.choice(U)
     assert lam[add(x,y)]==(lam[x]+lam[y])%p
   pairs=[];K=1;PJ={zero:1}
   for h in B:
    if R.randrange(2)==0:
     PJ=shiftprod(PJ,[(zero,1),(h,-1)]);pairs.append(None)
    else:
     if p==2:
      b=mul(2,R.choice(U));a=sub(h,b);k=1
     else:
      k=R.randrange(1,p);delta=add(mul(k,h),mul(p,R.choice(U)))
      b=mul(pow(2,-1,max(mods)),sub(h,delta));a=sub(h,b)
      assert all((x-k*y)%p==0 for x,y in zip(sub(a,b),h))
     PJ=shiftprod(PJ,[(b,1),(a,-1)])
     K=K*k%p;pairs.append((a,b))
   assert PJ=={x:K*c%p for x,c in P.items()}
   S=[]
   for h,pa in zip(B,pairs):
    if pa is None:S.append((h,0))
    else:
     q=R.randrange(1,8);S.extend([(pa[0],q),(pa[1],q)])
   sums={(zero,0)}
   for a,q in S:
    shifted={(add(x,a),e^q) for x,e in sums}
    if (zero,0) in shifted:break
    sums|=shifted
   else:
    zf_cases+=1
    span={0}
    for (a,q) in S:span|={q^z for z in span}
    for x in U:
     if P.get(x,0):
      assert all((x,q) in sums for q in span)
   count+=1;pstats[p]+=1
print('group algebra pairs',count,'by primes',dict(pstats),'actual labelled zero-free cases',zf_cases)
# group algebra pairs 3640 by primes {2: 1400, 3: 1120, 5: 840, 7: 280} actual labelled zero-free cases 1943

