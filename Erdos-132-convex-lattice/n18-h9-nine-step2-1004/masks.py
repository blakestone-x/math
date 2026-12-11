from itertools import combinations

def solve(n,s):
 E=list(combinations(range(n),2));U={(0,s)};active={0,s}
 def ed(a,b):return tuple(sorted((a%n,b%n)))
 def cross(e,f):
  a,b=e;c,d=f
  return len(set(e+f))<4 or (a<c<b)!=(a<d<b)
 def diags(e,f):
  a,b,c,d=sorted(e+f);return {(a,c),(b,d)}
 Q=[e for e in E if e not in U and (cross(e,(0,s)) or diags(e,(0,s))<=U) and (set(e)&active or min(e[1]-e[0],n-e[1]+e[0])>=n-9)]
 forced=set()
 for a,b in [(0,s),(s,0)]:
  span=(b-a)%n
  for i,j in combinations(range(span+1),2):
   if i==0 and j==span:continue
   e=ed(a+i,a+j)
   if j-i>=9 and e not in U:raise ValueError('extra D')
   if j-i>=8 and e not in U:forced.add(e)
 qi={e:i for i,e in enumerate(Q)};k=len(Q)
 adj=[sum(1<<j for j,f in enumerate(Q) if j!=i and (cross(e,f) or bool(diags(e,f)&U))) for i,e in enumerate(Q)]
 need=[0]*k
 for i,(a,b) in enumerate(Q):
  if {a,b}&active:continue
  if (b-a)%n< (a-b)%n:a,b=b,a
  if (b-a)%n==9:
   req=[ed(a,b-1),ed(a+1,b)]
   need[i]=sum(1<<qi[e] for e in req) if all(e in qi for e in req) else -1
 target=n+1;best=target-1;wit=None;calls=0;rows=[]
 def rec(P,R):
  nonlocal best,wit,calls
  calls+=1
  if R.bit_count()+P.bit_count()<=best:return
  if any((need[i]<0 or need[i]&~(P|R)) for i in range(k) if R>>i&1):return
  if R.bit_count()>=target and all(need[i]>=0 and not need[i]&~R for i in range(k) if R>>i&1):
   row=[Q[i] for i in range(k) if R>>i&1]
   if sum(not(set(e)&active) for e in row)>=3:rows.append(row)
  if not P:return
  # Greedy proper coloring of compatibility graph bounds clique size.
  order=[];bounds=[];todo=P;col=0
  while todo:
   col+=1;av=todo
   while av:
    bit=av&-av;i=bit.bit_length()-1;todo^=bit;av^=bit;av&=~adj[i];order.append(i);bounds.append(col)
  for i,c in zip(order[::-1],bounds[::-1]):
   if R.bit_count()+c<=best:return
   bit=1<<i;rec(P&adj[i],R|bit);P^=bit
 R=sum(1<<qi[e] for e in forced);P=(1<<k)-1
 for i in range(k):
  if R>>i&1:
   if R&~(adj[i]|(1<<i)):return print('forced conflict')
   P&=adj[i]
 rec(P,R)
 print(n,s,'masks',len(rows),'calls',calls,flush=True)
 import json
 json.dump({'n':n,'U':list(U),'D':rows},open(f'masks-{n}-{s}.json','w'))
for n,s in [(9,2)]:solve(n,s)
