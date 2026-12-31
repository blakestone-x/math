from itertools import combinations
from collections import Counter

labels=[(part,mask) for part in range(2) for mask in range(1,7)]
def candidate(bits):
    types=[t for i,t in enumerate(labels) if bits>>i&1]
    n=4+len(types); adj=[0]*n
    def add(i,j):
        adj[i]|=1<<j;adj[j]|=1<<i
    for i in range(1,4):add(0,i)
    for i,(p,t) in enumerate(types,4):
        for j in range(3):
            if t>>j&1:add(i,j+1)
        for j,(q,u) in enumerate(types[:i-4],4):
            if p!=q and not t&u:add(i,j)
    return adj,types
def colorable(adj,k):
    n=len(adj);allv=(1<<n)-1;cm=[0]*k
    def rec(todo, used):
        if not todo:return True
        best=-1;bestkey=(-1,-1);avail=0
        l=todo
        while l:
            bit=l&-l;l-=bit;i=bit.bit_length()-1
            forbidden=sum((1<<j) for j in range(used) if adj[i]&cm[j])
            key=(forbidden.bit_count(),(adj[i]&todo).bit_count())
            if key>bestkey:
                best=i;bestkey=key;avail=((1<<min(used+1,k))-1)&~forbidden
        if not avail:return False
        bit=1<<best
        while avail:
            c=avail&-avail;avail-=c;j=c.bit_length()-1
            cm[j]|=bit
            if rec(todo^bit,max(used,j+1)):return True
            cm[j]^=bit
        return False
    return rec(allv,0)
def iso(a,b):
    if len(a)!=len(b):return False
    n=len(a);sig=lambda adj,i:(adj[i].bit_count(),tuple(sorted(adj[j].bit_count() for j in range(n) if adj[i]>>j&1)))
    sa=[sig(a,i) for i in range(n)];sb=[sig(b,i) for i in range(n)]
    if sorted(sa)!=sorted(sb):return False
    maps=[-1]*n
    def rec(todo,unused):
        if not todo:return True
        opts={}
        for i in todo:
            opts[i]=[j for j in unused if sa[i]==sb[j] and all(((a[i]>>v)&1)==((b[j]>>maps[v])&1) for v in range(n) if maps[v]>=0)]
        i=min(todo,key=lambda i:len(opts[i]))
        for j in opts[i]:
            maps[i]=j
            if rec(todo-{i},unused-{j}):return True
            maps[i]=-1
        return False
    return rec(set(range(n)),set(range(n)))
def graph6(adj):
    n=len(adj);bits=[(adj[i]>>j)&1 for i in range(n) for j in range(i)]
    bits += [0]*(-len(bits)%6)
    return chr(n+63)+''.join(chr(63+sum(bits[j+k]<<(5-k) for k in range(6))) for j in range(0,len(bits),6))
counts=Counter();survivors=[];reps=[]
for bits in range(1<<len(labels)):
    adj,types=candidate(bits);n=len(adj)
    counts['all']+=1
    if any(x.bit_count()<3 for x in adj):continue
    counts['min-degree']+=1
    if len(set(adj))!=n:continue
    counts['twin-free']+=1
    if colorable(adj,2):continue
    counts['nonbipartite']+=1
    colors=[0,2,2,2]+[p for p,_ in types]
    bad=False
    for i,j in combinations(range(n),2):
        if adj[i]>>j&1 or adj[i]&adj[j]:continue
        if colors[i]!=colors[j]:bad=True;break
        trial=adj.copy();trial[i]|=1<<j;trial[j]|=1<<i
        if colorable(trial,3):bad=True;break
    if bad:continue
    counts['maximal']+=1
    survivors.append(bits)
    g=adj
    matches=[i for i,(_,h) in enumerate(reps) if len(h)==n and iso(h,g)]
    if not matches:reps.append((bits,g))
print(dict(counts))
print('surviving labelled patterns by order',dict(sorted(Counter(len(candidate(b)[0]) for b in survivors).items())))
print('isomorphism classes',len(reps), 'orders',dict(sorted(Counter(len(g) for _,g in reps).items())))
for bits,g in sorted(reps,key=lambda z:(len(z[1]),z[0])):
    adj,types=candidate(bits)
    print('bits',bits,'n',len(g),'edges',sum(x.bit_count() for x in g)//2,'degree',sorted(x.bit_count() for x in g),'P',[m for p,m in types if p==0],'Q',[m for p,m in types if p==1], 'graph6',graph6(g))
