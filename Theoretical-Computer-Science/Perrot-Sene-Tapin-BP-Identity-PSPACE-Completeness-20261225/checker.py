import random,math
R=random.Random(314159)
checks=0
for n in range(1,5):
 for t in range(6):
  for _ in range(10):
   N=1<<n;F=list(range(N));R.shuffle(F)
   G=[0]*N
   for i,j in enumerate(F):G[j]=i
   x=R.randrange(N);h=[R.randrange(2) for _ in range(N)]
   P=4*t+4; L=1
   for q in (2,3,5,7):
    L=math.lcm(L,q)
    if L>=P:break
   assert L>=P
   # dummy blocks have identity updates, so omit untouched dummy bits
   B=1<<(L-1).bit_length()
   def sub(s):
    z,a,b,c=s
    if c>=L:return s
    if c in (0,2*t+2):
     a ^= (z==x)
    elif 1<=c<=t or 2*t+3<=c<=3*t+2:
     z=F[z]
    elif c in (t+1,3*t+3):
     b ^= a & h[z]
    elif t+2<=c<=2*t+1 or 3*t+4<=c<=4*t+3:
     z=G[z]
    return z,a,b,(c+1)%L
   states=[(z,a,b,c) for z in range(N) for a in range(2) for b in range(2) for c in range(B)]
   assert len(set(map(sub,states)))==len(states)
   image=list(range(N))
   y=x
   for i in range(t):y=F[y]
   moved=0
   for s in states:
    r=s
    for i in range(L):r=sub(r)
    assert r[3]==s[3]
    if s[3]>=L:assert s==r
    if s!=r:
     moved+=1
     q=r
     for i in range(L):q=sub(q)
     assert q==s
    checks+=1
   assert moved==4*L*h[y]
print('full configuration/phase tests',checks,'PASS')
