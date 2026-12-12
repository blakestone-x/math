"""Independent-order and labeled 8-to-7 incidence checks. Standard Python 3."""
from itertools import combinations
from collections import Counter
def crosses(p,q):
    i,j=p;k,l=q
    return i<k<j<l or k<i<l<j
def diag(p,q):
    i,j,k,l=sorted(p+q)
    return (i,k),(j,l)
def inner(n,k):
    E=list(combinations(range(n),2))
    inds=[set(T) for T in combinations(range(n),k)]
    hist=Counter()
    def visit(G,rest,L):
        def works(T):
            return sum(sum(i in e and len(T&set(e))==1 for e in G)<=2 for i in range(n) if i not in T)>=2
        if L:assert any(works(T) for T in L)
        hist[bool(L)]+=1
        if not L:yield G
        for i,p in enumerate(rest):
            yield from visit(G+[p],[q for q in rest[i+1:] if set(p)&set(q) or crosses(p,q)],
                        [T for T in L if not set(p)<=T])
    out=list(visit([],E,inds))
    print(n,'inner: with and without independent set:',hist[True],hist[False])
    return out
def canon8(E):
 return min(tuple(sorted(tuple(sorted(((u-s)*f%8 for u in p))) for p in E)) for f in (1,-1) for s in range(8))
def outer():
    V=range(7)
    P=list(combinations(V,2))
    out=[]
    for m in range(4,8):
        for G in combinations(P,m):
            if any(not 1<=sum(i in p for p in G)<=2 for i in V):continue
            if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
            choices=[p for p in P if p not in G and all(set(p)&set(q) or crosses(p,q) or all(d in G for d in diag(p,q)) for q in G)]
            for M in combinations(choices,3):
                if any(not set(p)&set(q) and not crosses(p,q) and not any(d in G for d in diag(p,q)) for p,q in combinations(M,2)):continue
                for i in V:
                    fan=[tuple(sorted((i,(i+s)%7))) for s in range(1,7)]
                    both=[p for p in fan if p in G+M]
                    if set(both[1:-1])&set(M):break
                else:out.append((G,M))
    return out
def test(E,G,M):
   N=[{j for j in range(8) if tuple(sorted((i,j))) in E} for i in range(8)]
   center=[{i,i+1} for i in range(7)]
   good=[N[i]&N[i+1] for i in range(7)]
   if any(good[i] or good[j] for i,j in M):return False
   for i,j in G:
      if good[i]-center[j] or good[j]-center[i]:return False
   for i,j in E:
      for d in [0,-1]:
         p=tuple(sorted(((i+d)%8,(j+d)%8)))
         if 7 not in p and p not in G:return False
   return True

C7=inner(7,4)
assert len(C7)==1 and len(C7[0])==7 and all(b-a in (3,4) for a,b in C7[0])
O=outer()
all8=inner(8,5)
I=[E for E in all8 if all(any(i in p for p in E) for i in range(8))]
print('inner: seven, eight, eight without isolates; outer:',len(C7),len(all8),len(I),len(O))
assert [len(all8),len(I),len(O)]==[89,81,595]
assert all(b-a not in (1,7) for E in I for a,b in E)
R=[(E,G,M) for E in I for G,M in O if test(E,G,M)]
T=Counter(canon8(E) for E,G,M in R)
print('aligned rows:',len(R))
assert len(R)==324 and len(T)==2
def fmt(E):return ' '.join(str(i)+str(j) for i,j in E)
for E,n in sorted(T.items(),key=lambda p:(len(p[0]),p[0])):
    print(fmt(E),':',n)
# Pass --rows to list every aligned triple with no further quotient.
import sys
if '--rows' in sys.argv:
    for E,G,M in R:print(fmt(E),'|',fmt(G),'|',fmt(M))

