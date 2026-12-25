from itertools import product,permutations
from fractions import Fraction as Q
from functools import cache
@cache
def dyck(n,h=0):
 if n==0:return ('',) if h==0 else ()
 return tuple('+'+x for x in dyck(n-1,h+1))+(tuple('-'+x for x in dyck(n-1,h-1)) if h else ())
def decode(s):
 a=[s[i]=='+' for i in range(0,len(s),2)]
 b=[s[i]=='-' for i in range(1,len(s),2)]
 n=len(a); by={t:iter([n-j for j in range(n) if b[j]==t]) for t in (False,True)}
 return tuple(next(by[t]) for t in a),a,b
def avoid123(p):return not any(p[i]<p[j]<p[k] for i in range(len(p)) for j in range(i+1,len(p)) for k in range(j+1,len(p)))
def maximal(A,w,ideal=False):
 n=len(A); l=len(w); z=[[1]*l for _ in A]; best=1
 for i in range(n):
  for j in range(i):
   t=('U' if A[j] and not A[i] else 'D') if ideal else ('U' if A[j]<A[i] else 'D')
   for h in range(l):
    if w[h]==t:
     z[i][(h+1)%l]=max(z[i][(h+1)%l],z[j][h]+1)
     best=max(best,z[i][(h+1)%l])
 return best
def exact_complete(A,w):
 n=len(A); l=len(w); z=[[0]*l for _ in A];best=0
 for i in range(n):
  z[i][0]=1
  for j in range(i):
   t='U' if A[j]<A[i] else 'D'
   for h in range(l):
    if w[h]==t and z[j][h]:
     z[i][(h+1)%l]=max(z[i][(h+1)%l],z[j][h]+1)
   if z[i][0]>1:best=max(best,z[i][0])
 return best
def greedy(a,w):
 pos=0
 while pos<len(a) and not a[pos]:pos+=1
 if pos==len(a):return 0
 z=0
 for d in [len(b) for b in w.split('U')[1:]]*(len(a)+1):
  pos+=1
  while pos<len(a) and a[pos]:pos+=1
  if pos>=len(a):return z
  h=b=0
  while b<d:
   pos+=1
   if pos==len(a):return z
   if a[pos]:b=1+max(b,h)
   else:h+=1
  z+=1
 return z
def exact_segment(a,w):
 n=len(a);l=len(w);z=[[0]*l for _ in a]; best=0
 for i in range(n):
  if a[i]:z[i][0]=max(1,z[i][0])
  for j in range(i):
   t='U' if a[j] and not a[i] else 'D'
   for h in range(l):
    if w[h]==t and z[j][h]:
     q=(h+1)%l
     z[i][q]=max(z[i][q],z[j][h]+1)
  if a[i] and z[i][0]:best=max(best,(z[i][0]-1)//l)
 return best
words=['UD','UDD','UDDD','UDUDD','UDDUDDD','UDUDUD']
for n in range(1,9):
 seen=set();sum1=sum2=0
 for s in dyck(2*n):
  p,a,b=decode(s)
  assert avoid123(p)
  assert p not in seen;seen.add(p)
  assert a==[p[i]==min(p[:i+1]) for i in range(n)]
  sum1+=exact_complete(p,'UDD');sum2+=exact_complete(p,'UDDD')
 print(n,len(seen),Q(sum1,n*len(seen)),Q(sum2,n*len(seen)))
 if n<=7:assert seen=={p for p in permutations(range(1,n+1)) if avoid123(p)}
for n in range(1,11):
 for a in product([False,True],repeat=n):
  for w in words:
   assert greedy(a,w)//w.count('U')==exact_segment(a,w),(a,w)
 print('greedy checked',n)
