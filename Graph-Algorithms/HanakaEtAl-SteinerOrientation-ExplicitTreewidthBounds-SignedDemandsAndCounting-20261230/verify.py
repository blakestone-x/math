"""Exact two-sided reachability DP vs brute orientation on small graphs.
Includes proper subsets of the vertex set as bag separators, all event types,
both signs of demands and signed costs."""
from itertools import product
from random import Random
from functools import lru_cache
from collections import defaultdict
R=Random(9831452)

def closure(B,D):
    D=set(D)|{(v,v) for v in B}
    for w in B:
        D|={(u,v) for u in B for v in B if (u,w) in D and (w,v) in D}
    return frozenset(D)

def restrict(D,B):return frozenset((u,v) for u,v in D if u in B and v in B)

@lru_cache(None)
def rels(B):
    x=[(u,v) for u in B for v in B if u!=v]
    return sorted({closure(B,[a for j,a in enumerate(x) if h>>j&1]) for h in range(1<<len(x))},key=lambda d:sorted(d))

def merge(D,key,count,cost):
    if key in D:
        c,a=D[key]; D[key]=(c+count,min(a,cost))
    else:D[key]=(count,cost)

# Node tuple: bag, operation, children, edge/demand payload.
def leaf():return ((), 'leaf', (), None)
def introduce(t,v):return (tuple(sorted(t[0]+(v,))), 'intro',(t,),None)
def forget(t,v):return (tuple(x for x in t[0] if x!=v),'forget',(t,),None)
def event(t,op,p):return(t[0],op,(t,),p)
def join(a,b):assert a[0]==b[0];return(a[0],'join',(a,b),None)

def dp(t):
    B,op,ch,p=t
    if op=='leaf':return {(frozenset(),frozenset()):(1,0)}
    D=dp(ch[0]);A=ch[0][0];out={}
    if op=='join':
        E=dp(ch[1]);left={i for i,o in D};right={i for i,o in E}
        for O in rels(B):
            for I,J in product(left,right):
                l=D.get((I,closure(B,O|J)));r=E.get((J,closure(B,O|I)))
                if l and r:
                    merge(out,(closure(B,I|J),O),l[0]*r[0],l[1]+r[1])
    elif op=='intro':
        for (I,O),v in D.items():
            for Q in rels(B):
                if restrict(Q,A)==O:
                    merge(out,(closure(B,I),Q),*v)
    elif op=='forget':
        for (I,O),v in D.items():
            Q=restrict(O,B)
            if O==closure(A,Q):merge(out,(restrict(I,B),Q),*v)
    elif op=='demand':
        for (I,O),v in D.items():
            u,w,wanted=p
            if ((u,w) in closure(B,I|O))==wanted:merge(out,(I,O),*v)
    else:
        # p gives the physical edge's available arc orientations and costs.
        for O in rels(B):
            for (u,v),cost in p:
                Q=closure(B,O|{(u,v)})
                for (I,Ochild),(c,a) in D.items():
                    if Q==Ochild:
                        merge(out,(closure(B,I|{(u,v)}),O),c,a+cost)
    return out

def instance():
    # Both branch subtrees share 0,1. Each has a private vertex and optionally
    # a demand involving the separator that needs an exterior route.
    edges=[];demands=[]
    def edge(t,u,v):
        if R.random()<.7:
            p=[((u,v),R.randint(-3,5))]
            if R.random()<.75:p.append(((v,u),R.randint(-3,5)))
            edges.append(p);t=event(t,'edge',p)
        return t
    def demand(t,u,v):
        if R.random()<.6:
            p=(u,v,bool(R.randrange(2)));demands.append(p);t=event(t,'demand',p)
        return t
    branch=[]
    for a in (2,3):
        t=leaf()
        for x in (0,1,a):t=introduce(t,x)
        t=demand(t,0,1)
        t=edge(t,0,a);t=edge(t,1,a)
        for _ in range(2):
            u,v=R.sample([0,1,a],2);t=demand(t,u,v)
        branch.append(forget(t,a))
    t=join(*branch)
    t=edge(t,0,1);t=demand(t,1,0)
    t=forget(forget(t,1),0)
    return t,edges,demands

ncheck=orients=good=0
for run in range(220):
    t,edges,demands=instance()
    answers=[]
    for e in product(*edges):
        D=closure((0,1,2,3),[a for a,_ in e]);orients+=1
        if all(((u,v) in D)==b for u,v,b in demands):
            answers.append(sum(c for _,c in e))
        # Independently check the positive path-degree certificate for each pair.
        for u,v,b in demands:
            if not b or u==v:continue
            arcs=[a for a,_ in e];found=False
            for h in range(1<<len(arcs)):
                ins=[0]*4;outs=[0]*4
                for j,(x,y) in enumerate(arcs):
                    if h>>j&1:outs[x]+=1;ins[y]+=1
                if max(ins+outs)<=1 and (ins[u],outs[u])==(0,1) and (ins[v],outs[v])==(1,0) and all(ins[z]==outs[z] for z in range(4) if z not in (u,v)):
                    found=True;break
            assert found==((u,v) in D);ncheck+=1
    got=dp(t).get((frozenset(),frozenset()),(0,None))
    assert got==(len(answers),min(answers) if answers else None),(got,answers)
    good+=bool(answers)
print('two-sided DP instances:',220,'feasible:',good)
print('brute orientations:',orients)
print('positive local path-certificate checks:',ncheck)
print('PASS')
