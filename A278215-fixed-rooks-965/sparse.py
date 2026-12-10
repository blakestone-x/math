from itertools import combinations

def score(n,B):
 b=set(B)
 return sum(1 for x,y in b for dx,dy in [(1,0),(-1,0),(0,1),(0,-1)] for i in range(1,n) if 0<=x+i*dx<n and 0<=y+i*dy<n and all((x+h*dx,y+h*dy) not in b for h in range(1,i+1)))

def witness(n,t):
 if n==t and t%2:
  a=(t-3)//2
  return {(x,y) for i in range(a) for x in (i,n-1-i) for y in (i,n-1-i)}|{(x,y) for x in range(a,a+3) for y in range(a,a+3) if x!=y}
 s=t//2
 b={(x,y) for i in range(s) for x in (i,n-1-i) for y in (i,n-1-i)}
 free=set(range(s,n-s))
 if t%2:
  z=s+1
  b.update({(s,z),(n-1-s,z),(z,s),(z,n-1-s)})
  free-= {z,s,n-1-s}
 b.update((a,a) for a in free)
 return b

def predicted(n,t):
 return 2*n*(n+1)-4*(n+t)+2*sum(min(t,2*j,2*(n-j)) for j in range(1,n))

if __name__=='__main__':
 for n in range(1,17):
  for t in range(1,n+1):
   if n==1 or 3*((t-1)//2)>n-1: continue
   b=witness(n,t); assert len(b)==n+t
   assert score(n,b)==predicted(n,t),(n,t,b,score(n,b),predicted(n,t))
 for n in range(2,5):
  for t in range(1,n+1):
   if n==1 or 3*((t-1)//2)>n-1: continue
   obs=max(score(n,((i//n,i%n) for i in c)) for c in combinations(range(n*n),n+t))
   assert obs==predicted(n,t)
   print(n,t,obs)
 print('all constructive ray replays n<=16 and exhaustive subset checks n<=4 passed')
