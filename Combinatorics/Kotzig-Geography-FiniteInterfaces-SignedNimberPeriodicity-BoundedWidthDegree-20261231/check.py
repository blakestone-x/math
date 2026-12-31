"""Diagnostic: finite-port composition versus original bitmask mex.
Uses only realized exit keys and drops functionally irrelevant variables.
No finite test substitutes for the signature proof."""
from functools import lru_cache
from itertools import product
from random import Random
D=2; A=tuple(range(D+1))
def mex(values):
    v=set(values)
    return next(i for i in range(len(v)+1) if i not in v)

def model(adj,b):
    @lru_cache(None)
    def sig(free,U):
        restrictions=tuple((j,sig(free,U|1<<j)) for j in range(b) if not U>>j&1)
        funs=[]
        for e in range(b):
            if not U>>e&1: continue
            @lru_cache(None)
            def tree(v,f):
                children=[]
                for y in adj[v]:
                    if y<b:
                        if not U>>y&1:
                            children.append(('E',y,sig(f,U|1<<y)))
                    elif f>>y&1:
                        children.append(tree(y,f^(1<<y)))
                return ('M',tuple(children))
            t=tree(e,free)
            def vars(t):
                if t[0]=='E': return {t}
                return set().union(*(vars(c) for c in t[1]))
            keys=tuple(sorted(vars(t),key=repr))
            if len(keys)>10: raise OverflowError
            def val(t,x):
                if t[0]=='E':return x[t]
                return mex(val(c,x) for c in t[1])
            table={a:tuple(sorted({val(c,dict(zip(keys,a))) for c in t[1]})) for a in product(A,repeat=len(keys))}
            j=len(keys)-1
            while j>=0:
                if all(table[a]==table[a[:j]+(0,)+a[j+1:]] for a in table):
                    table={a[:j]+a[j+1:]:v for a,v in table.items() if a[j]==0};keys=keys[:j]+keys[j+1:]
                j-=1
            funs.append((e,keys,tuple(sorted(table.items()))))
        return (restrictions,tuple(funs))
    return sig(sum(1<<j for j in range(b,len(adj))),1)

@lru_cache(None)
def combine(H,K,e):
    Hr,Hf=map(dict_like,H); Kr,Kf=map(dict_like,K)
    def evaluate(F,R):
        keys,t=F
        a=tuple(combine(t1,R[b],b) for _,b,t1 in keys)
        return dict(t)[a]
    return min(D,mex(evaluate(Hf[e],Kr)+evaluate(Kf[e],Hr)))
def dict_like(items):
    return {a:v[0] if len(v)==1 else tuple(v) for a,*v in items}

def union(H,K,b):
    def remap(v):return v if v<b else len(H)+v-b
    G=[set(row) for row in H]+[set() for i in K[b:]]
    for x,row in enumerate(K):G[remap(x)].update(remap(v) for v in row)
    if max(map(len,G))>D:return None
    return tuple(tuple(sorted(row)) for row in G)
def brute(G):
    @lru_cache(None)
    def f(v,U):return mex(f(y,U|1<<y) for y in G[v] if not U>>y&1)
    return f(0,1)

def sample(r,b,n):
    return tuple(tuple(sorted(r.sample([y for y in range(n) if y!=x],r.randrange(D+1)))) for x in range(n))

def main():
    rng=Random(418530);count=skip=0;reps={};replacement=0;maxkeys=0
    for b in (1,2,3):
        for trial in range(600):
            H=sample(rng,b,b+rng.randrange(2,5));K=sample(rng,b,b+rng.randrange(2,5))
            G=union(H,K,b)
            if G is None:continue
            try: ht,kt=model(H,b),model(K,b)
            except OverflowError:skip+=1;continue
            a,z=combine(ht,kt,0),brute(G)
            assert a==z,(b,H,K,a,z);count+=1
            # A second piece of equal signature has equal value in this context.
            aug=(b,ht,tuple(tuple(y for y in row if y<b) for row in H[:b]),tuple(sum(y>=b for y in row) for row in H[:b]))
            if aug in reps:
                G2=union(reps[aug],K,b);assert G2 is not None;assert brute(G2)==z;replacement+=1
            else:reps[aug]=H
    print('PASS finite-interface exact value, independent brute:',count,'compatible pairs; large table skipped:',skip)
    print('PASS same-signature substitution:',replacement,'pairs')
    print('Stored augmented signatures:',len(reps))
if __name__=='__main__':main()
