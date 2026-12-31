"""Exhaustive independent finite check for total n in {2,4,6}.
Brute-force OSTs vs partition/incidence criterion and universal matching theorem.
Standard library only. Uses every labeled H and every unique-attachment map.
"""
from itertools import combinations, product

def forest(n, edges):
    p=list(range(n))
    def find(x):
        while p[x]!=x:
            x=p[x]
        return x
    for u,v in edges:
        a,b=find(u),find(v)
        if a==b:return None
        p[a]=b
    return [find(i) for i in range(n)]

def degrees(n,edges):
    d=[0]*n
    for a,b in edges:d[a]+=1;d[b]+=1
    return d

def w_value(h, he):
    adj=[[] for _ in range(h)]
    for a,b in he:adj[a].append(b);adj[b].append(a)
    seen={};w=0
    for u in range(h):
        if u in seen:continue
        seen[u]=0; queue=[u];ok=True
        for v in queue:
            for z in adj[v]:
                if z not in seen:seen[z]=1-seen[v];queue.append(z)
                elif seen[v]==seen[z]:ok=False
        if len(queue)%2:w+=1
        elif ok and sum(seen[v] for v in queue)%2:w+=2
    return w

def admissible(k,h,fe,f):
    fc=forest(h,fe)
    if fc is None:return False
    comp={a:i for i,a in enumerate(set(fc))}
    incid=[(f[x],k+comp[fc[x]]) for x,d in enumerate(degrees(h,fe)) if d%2==0]
    ic=forest(k+len(comp),incid)
    if ic is None:return False
    ds=degrees(k+len(comp),incid)
    if 0 in ds[k:]:return False
    ps={a:0 for a in set(ic)}
    for j in range(k):ps[ic[j]]+=ds[j]%2==0
    B=len(ps);total=sum(ps.values())
    return total==0 if B==1 else total%2==0 and sum(p or 2 for p in ps.values())<=2*B-2

def subsets(edges):
    for r in range(len(edges)+1):yield from combinations(edges,r)

instance_count=restriction_count=universal_count=0
for n in (2,4,6):
  for k in range(2,n+1):
    h=n-k
    ce=list(combinations(range(k),2)); heall=list(combinations(range(h),2))
    for he in subsets(heall):
      w=w_value(h,he)
      universal=[True]*(k//2+1);all_edge=True
      hs=[(k+u,k+v) for u,v in he]
      forests=[frozenset(F) for F in subsets(he) if forest(h,F) is not None]
      for f in product(range(k),repeat=h):
        cross=[(f[x],k+x) for x in range(h)]
        edges=ce+hs+cross
        extensions=[False]*(k//2+1);covered=set();actual=set()
        for T in combinations(edges,n-1):
          if any(d%2==0 for d in degrees(n,T)):continue
          if forest(n,T) is None:continue
          ts=set(T);covered.update(ts);actual.add(frozenset((a-k,b-k) for a,b in T if a>=k))
          for r in range(k//2+1):
            if all((2*i,2*i+1) in ts for i in range(r)):extensions[r]=True
        predicted={F for F in forests if admissible(k,h,F,f)}
        assert actual==predicted,(k,he,f,actual,predicted)
        restriction_count+=len(forests)
        universal=[a and b for a,b in zip(universal,extensions)]
        all_edge &= len(covered)==len(edges)
        instance_count+=1
      expected=[w<(2 if k==2 and r==1 else k-2*r) for r in range(k//2+1)]
      assert universal==expected,(k,he,universal,expected)
      universal_count+=1
      if k>=h+2:
         predicted_all=(not any(sum(1 for a,b in he if x in (a,b))==sum(1 for a,b in he if y in (a,b))==1 for x,y in he)) and (k>=h+4 or k==2 or bool(he))
         assert all_edge==predicted_all,(k,he)
print(f"PASS: {instance_count} unique-attachment graphs; {restriction_count} spanning-forest restriction tests; {universal_count} (k,H) universal matching comparisons.")
