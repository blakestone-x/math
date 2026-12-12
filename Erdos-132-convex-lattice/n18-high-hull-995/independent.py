from itertools import combinations
from functools import lru_cache

def generate(n,s):
    U=frozenset((0,s));E=list(combinations(range(n),2))
    def crosses(e,f):
        if set(e)&set(f):return True
        a,b=sorted(e);x,y=sorted(f)
        return (a<x<b)!=(a<y<b)
    def pair(a,b):return tuple(sorted((a%n,b%n)))
    q=[]
    for e in E:
        if frozenset(e)==U:continue
        if not crosses(e,U):continue # both diagonals cannot be the sole D edge
        if not set(e)&U and min(e[1]-e[0],n-e[1]+e[0])<n-9:continue
        q.append(e)
    forced={(0,8),(7,15)} if (n,s)==(16,7) else ({(0,9),(8,16)} if n==17 else set())
    requirements={}
    for e in q:
        if set(e)&U:continue
        a,b=e
        if (b-a)%n< (a-b)%n:a,b=b,a
        if (b-a)%n==9:requirements[e]={pair(a,b-1),pair(a+1,b)}
    def compatible(e,f):
        if crosses(e,f):return True
        a,b,c,d=sorted(e+f)
        return frozenset((a,c))==U or frozenset((b,d))==U
    adj={e:{f for f in q if f!=e and compatible(e,f)} for e in q}
    assert all(f in adj[e] for e,f in combinations(forced,2))
    free=set(q)-forced
    for e in forced:free&=adj[e]
    target=19-2*(18-n);out=set()
    def color_bound(P):
        classes=[]
        for e in sorted(P):
            for C in classes:
                if not (adj[e]&C):C.add(e);break
            else:classes.append({e})
        return len(classes)
    def go(P,S):
        if len(S)+len(P)<target or len(S)+color_bound(P)<target:return
        if any(not needs<=(S|P) for e,needs in requirements.items() if e in S):return
        if len(S)>=target and all(needs<=S for e,needs in requirements.items() if e in S):out.add(tuple(sorted(S)))
        while P:
            e=min(P);P.remove(e)
            go(P&adj[e],S|{e})
    go(free,forced)
    return out
if __name__=='__main__':
 import json,pathlib
 for n,s in [(16,7),(16,8),(17,8)]:
  data=json.loads(pathlib.Path(f'masks-{n}-{s}.json').read_text())
  actual={tuple(sorted(tuple(e) for e in row)) for row in data['D']};other=generate(n,s)
  assert actual==other,(n,s,len(actual),len(other))
  print('Independent full mask-set equality',n,s,len(actual))
