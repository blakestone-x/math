from itertools import combinations,product,permutations
from fractions import Fraction as Q
from collections import Counter
# Verify matching arithmetic both regimes.
c1=c2=0;fail1=set();fail2=set()
for t in range(2,201):
 for f in range(2,t):
  if t*f%2:continue
  al=Q(t*f,2*t+f);k=-(-al.numerator//al.denominator)
  if k>t*f//(2*(f+1)):fail1.add((t,f))
  c1+=1
  if f<t/2:
   al=Q(t*f,t+f);k=-(-al.numerator//al.denominator)
   if k>t*f//(2*(f+1)):fail2.add((t,f))
   c2+=1
assert fail1=={(4,3)} and fail2=={(5,2)}
print("arith",c1,c2,fail1,fail2)
def law(t,E,k):
 M=[m for m in combinations(E,k) if len(set(sum(m,())))==2*k]
 assert M
 C=Counter(e for m in M for e in m)
 assert all(Q(C[e],len(M))==Q(k,len(E)) for e in E)
 out=[]
 for m in M:
  blocks=list(m)+[(x,) for x in range(t) if all(x not in e for e in m)]
  for pi in permutations(blocks):
   for signs in product(*[range(len(b)) for b in pi]):
    out.append(tuple(b[::-1] if sig else b for b,sig in zip(pi,signs)))
 s=t-k
 for i in range(s):
  for end in [0,-1]:
   v=Counter(B[i][end] for B in out)
   assert all(Q(v[x],len(out))==Q(1,t) for x in range(t))
 return out
def audit(d,t,base,fiber):
 f=sum(0 in e for e in fiber);alpha=Q(t*f,t*d+f)
 lo=alpha.numerator//alpha.denominator;hi=-(-alpha.numerator//alpha.denominator)
 laws=[(lo,Q(1))] if lo==hi else [(lo,hi-alpha),(hi,alpha-lo)]
 agg=Counter();runs=0
 Ebase=set(tuple(sorted(e)) for e in zip(base,base[1:]+base[:1]))
 # special base cyclic quotient: repeating base tour s times, each edge s occurrences d2 or2s d1
 for k,w in laws:
  L=law(t,fiber,k);C=Counter();total=0;s=t-k
  for U in product(L,repeat=len(set(base))):
   v=[];used=Counter()
   for i in base*s:
    v.extend(t*i+a for a in U[i][used[i]])
    used[i]+=1
   assert len(v)==len(set(v))==t*len(set(base))
   Ed=[tuple(sorted(e)) for e in zip(v,v[1:]+v[:1])]
   assert len(set(Ed))==len(v)
   for a,b in Ed:
    if a//t==b//t:assert tuple(sorted((a%t,b%t))) in fiber
    else:assert tuple(sorted((a//t,b//t))) in Ebase
   C.update(Ed);total+=1
  for e,c in C.items():agg[e]+=w*Q(c,total)
  runs+=total
 D=t*d+f
 assert len(agg)==len(set(base))*t*D//2
 assert set(agg.values())=={Q(2,D)}
 print("full",d,t,f,runs,len(agg),Q(2,D))
audit(2,3,[0,1,2],[(0,1),(0,2),(1,2)])
audit(1,4,[0,1],[(0,1),(2,3)])
audit(1,5,[0,1],[(0,1),(1,2),(2,3),(3,4),(0,4)])

