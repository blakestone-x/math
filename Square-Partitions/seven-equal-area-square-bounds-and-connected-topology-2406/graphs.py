from itertools import combinations, combinations_with_replacement as cw, permutations
from functools import lru_cache

def canon(c,G,p):
 k=len(c)
 n=len(p)
 out=[]
 for d in (1,-1):
  for a in range(k):
   for tails in permutations(range(k,n)):
    f=tuple((a+i*d)%k for i in range(k))+tails
    cc=[0]*k; pp=[0]*n
    for i,j in enumerate(f):
     pp[j]=p[i]
     if i<k:cc[j]=c[i]
    out.append((tuple(cc),tuple(sorted(tuple(sorted((f[i],f[j]))) for i,j in G)),tuple(pp)))
 return min(out)

def diag(s):
 if len(s)==2:return [()]
 ans=[]
 for i in range(1,len(s)-1):
  for a in diag(s[:i+1]):
   for b in diag(s[i:]):
    ans.append(tuple(sorted(a+b+((s[0],s[i],s[-1]),))))
 return ans

def edges(F):
 return {e for t in F for e in combinations(t,2)}

@lru_cache(None)
def disc(k,h):
 if h==0:return set(diag(tuple(range(k))))
 n=k+h-1
 result=set()
 todo=[]
 for F in disc(k,h-1):
  for T in F:todo.append(tuple(sorted((set(F)-{T})|{e+(n,) for e in combinations(T,2)})))
 while todo:
  F=todo.pop()
  if F in result:continue
  result.add(F)
  E=edges(F)
  for T in F:
   if T[2]!=n:continue
   a,b,_=T
   for L in F:
    if L==T or a not in L or b not in L:continue
    c,=set(L)-{a,b}
    if (c,n) in E:continue
    todo.append(tuple(sorted((set(F)-{T,L})|{tuple(sorted((a,c,n))),tuple(sorted((b,c,n)))})))
 return result

def graphs(k,h):
 if k==2:
  assert h in (0,1)
  return {tuple(combinations(range(k+h),2))}
 return {tuple(sorted(edges(T))) for T in disc(k,h)}

def parts(k,s):
 for v in cw(range(k),s):
  yield tuple(v.count(i) for i in range(k))

def cases(m,h,n=7):
 k=m-h
 return sorted({canon(c,G,tuple(1+x for x in w)) for c in parts(k,4) for G in graphs(k,h) for w in parts(m,n-m)})

if __name__=='__main__':
 for m,h in [(7,0),(7,1),(7,2),(6,0),(6,1),(5,0),(5,1),(4,0),(4,1),(3,0),(3,1)]:
  print(m,h,len(graphs(m-h,h)),len(cases(m,h)),flush=True)
