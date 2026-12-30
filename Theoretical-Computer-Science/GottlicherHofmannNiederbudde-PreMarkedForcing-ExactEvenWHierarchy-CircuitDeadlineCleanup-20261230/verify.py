"""Exact finite checks of membership recurrence and layered gate reduction."""
from itertools import combinations
from random import Random
from math import comb
R=Random(4317763)

def masks(xs):
    return sum(1<<x for x in xs)

def steps(g,p,S,L,k):
    a=masks(set(p)|set(S)); hist=[a]
    for t in range(L):
        nxt=a
        active=a
        while active:
            bit=active&-active; active-=bit
            ng=g[bit.bit_length()-1]
            if (ng&~a).bit_count()<=k:nxt|=ng
        a=nxt; hist.append(a)
    return hist

def formula_step(g,a,k):
    ans=0
    for v in range(len(g)):
        if a>>v&1:ans|=1<<v;continue
        for w in range(len(g)):
            if not(g[v]>>w&1) or not(a>>w&1):continue
            other=[u for u in range(len(g)) if u!=v and g[w]>>u&1]
            for excluded in combinations(other,min(k-1,len(other))):
                if (masks(other)&~masks(excluded)&~a)==0:
                    ans|=1<<v;break
            if ans>>v&1:break
    return ans

def network(C,n,d,k):
    g=[]; P=[]; copies=[]; roles=[]
    def v(c,mark=False):
        x=len(g);g.append(0)
        if c is not None:copies[c].append(x)
        if mark:P.append(x)
        return x
    def e(x,y):
        g[x]|=1<<y;g[y]|=1<<x
    L=len(C)
    def clean(x,c):
        for t in range(L):
            y=v(c,t==L-1);e(x,y);x=y
    proxies=[v(None) for _ in range(n)]
    for x in proxies:clean(x,None)
    for c in range(d+1):
        copies.append([]);roles.append([]);last=proxies
        for j,layer in enumerate(C):
            now=[v(c) for _ in layer];roles[c].append(now)
            for x,terms in zip(now,layer):
                if j<L-1:clean(x,c)
                for term in terms:
                    y=v(c,True);e(x,y)
                    for i in term:e(y,last[i])
                    for _ in range(k-1):
                        z=v(c);e(y,z);clean(z,c)
            last=now
    # independent pre-marked set and bipartition
    assert all(not(g[x]&masks(P)) for x in P)
    colors={}
    for x in range(len(g)):
        if x in colors:continue
        colors[x]=0;todo=[x]
        while todo:
            y=todo.pop(); nb=g[y]
            while nb:
                bit=nb&-nb;nb-=bit;z=bit.bit_length()-1
                if z not in colors:colors[z]=1-colors[y];todo.append(z)
                else:assert colors[z]!=colors[y]
    return g,P,list(map(masks,copies)),roles,proxies

def values(C,B):
    yield B
    for layer in C:
        B=[any(all(B[i] for i in term) for term in terms) for terms in layer]
        yield B

def sample(L,n):
    W=n; out=[]
    for j in range(L):
        layer=[]
        for _ in range(R.randint(1,2)):
            terms=[]
            for _ in range(R.randint(1,2)):
                sz=1 if j==0 else R.randint(1,W)
                terms.append(tuple(R.sample(range(W),sz)))
            layer.append(terms)
        out.append(layer);W=len(layer)
    return out

cnt=0
for _ in range(160):
    n=R.randint(1,8);g=[0]*n
    for i,j in combinations(range(n),2):
        if R.randrange(2):g[i]|=1<<j;g[j]|=1<<i
    k=R.randint(1,3)
    for a in range(1<<n):
        S=[j for j in range(n) if a>>j&1]
        assert steps(g,[],S,1,k)[1]==formula_step(g,a,k)
        cnt+=1
print('exact recurrence checks:',cnt)

cnt=timing=yes_cases=no_cases=0
# Force all L,k,d combinations to occur.
for L in range(1,5):
  for k in range(1,4):
    for d in range(1,3):
      n=3;C=sample(L,n)
      # Explicit negative circuits: require three bottom variables, propagate one conjunction.
      if d==2 and k==3:
          C=[ [[(0,)],[(1,)],[(2,)]] ] if L==1 else [[[(0,)],[(1,)],[(2,)]]] + [[[(0,1,2)]]] + [[[(0,)]]]*(L-2)
      g,P,copies,roles,proxies=network(C,n,d,k)
      possible=any(all(list(values(C,[int(i in S) for i in range(n)]))[-1]) for h in range(d+1) for S in combinations(range(n),h))
      observed=False
      for h in range(d+1):
        # Selecting pre-marked vertices is redundant.
        for S in combinations([x for x in range(len(g)) if x not in P],h):
          hist=steps(g,P,S,L,k);cnt+=1
          observed|=hist[-1]==(1<<len(g))-1
          sc=masks(S);B=[int(bool(hist[0]>>x&1)) for x in proxies]
          V=list(values(C,B))
          for c,cp in enumerate(copies):
            if sc&cp:continue
            for j,layer in enumerate(roles[c],1):
              for i,x in enumerate(layer):
                assert bool(hist[j]>>x&1)==V[j][i]
                assert not any(hist[t]>>x&1 for t in range(j))
                timing+=1
      assert observed==possible
      yes_cases+=possible;no_cases+=not possible
print('exact forcing selections:',cnt)
print('clean-copy earliest-signal checks:',timing)
print('layered formulas: yes',yes_cases,'no',no_cases)
print('PASS')
