from itertools import permutations, product
from math import factorial

def route(wires,target):
    # target maps input wire label to output wire label.
    if len(wires)<=1: return []
    pairs=[wires[i:i+2] for i in range(0,len(wires)-1,2)]
    groups=pairs+([wires[-1:]] if len(wires)%2 else [])
    gid={a:i for i,g in enumerate(groups) for a in g}
    inc={}
    for a in wires:
        for key in [(0,gid[a]),(1,gid[target[a]])]:inc.setdefault(key,[]).append(a)
    col={}
    # singleton path first, assign upper; all remaining cycles arbitrary seed.
    starts=([wires[-1]] if len(wires)%2 else [])+list(wires)
    for a in starts:
        if a in col:continue
        col[a]=0;todo=[a]
        while todo:
            b=todo.pop()
            for key in [(0,gid[b]),(1,gid[target[b]])]:
                for e in inc[key]:
                    if e==b:continue
                    if e in col:assert col[e]!=col[b]
                    else:col[e]=1-col[b];todo.append(e)
    if len(wires)%2:
        assert col[wires[-1]]==0
        assert col[next(a for a in wires if target[a]==wires[-1])]==0
    first=[(tuple(g),bool(col[g[0]])) for g in pairs]
    inner=[{},{}]
    for a in wires:
        k=col[a]
        inner[k][groups[gid[a]][k]]=groups[gid[target[a]]][k]
    last=[(tuple(g),bool(col[next(a for a in wires if target[a]==g[0])])) for g in pairs]
    return first+route(wires[::2],inner[0])+route(wires[1::2],inner[1])+last

def mul(a,b):return tuple(a[x] for x in b)
def tr(n,s):
    p=list(range(n));i,j=s;p[i],p[j]=p[j],p[i];return tuple(p)
def parity(p):return sum(p[i]>p[j] for i in range(len(p)) for j in range(i+1,len(p)))%2
def block(a,b,on):
    seq=[a,b,a,b,a,b]
    return [(s,not on or i not in (0,2),on and i in (0,2)) for i,s in enumerate(seq)]
def ts_blocks(t,s):
    if set(t)==set(s):return []
    if set(t)&set(s):return [(s,t)] # product t s
    a,b=t;c,e=s
    # (a b c)(b c e), chronological right factor first
    return [((b,c),(b,e)),((a,b),(a,c))] # b' a' = desired 3-cycle
def comp(n,ordroute,second=False):
    t=(0,1);p=0;out=[]
    for s,on in ordroute:
        for idx,rs in enumerate([ts_blocks(t,s),ts_blocks(s,t)]):
            for a,b in rs:
                out+=block(a,b,on and p==idx)
        if on:p^=1
    assert p==0
    return [(s,b,a) for s,a,b in out] if second else out
def evalnet(n,seq):
    I=tuple(range(n));P=Q=I;cost=0
    for s,a,b in seq:
        t=tr(n,s)
        if a:P=mul(t,P)
        if b:Q=mul(t,Q)
        cost+=a==b
    return P,Q,cost
def inv(p):return tuple(p.index(i) for i in range(len(p)))
def joint(n,P,Q):
    t=(0,1);T=tr(n,t);I=tuple(range(n));l=1 if n%2==0 else 2
    defect=(parity(P)^parity(Q))!=((n-1)%2)
    suffix=[(t,not(defect and j==0),False) for j in range(l)]
    U,V,a=evalnet(n,suffix);assert a==defect
    A,B=mul(inv(U),P),mul(inv(V),Q)
    assert parity(A)==parity(B)
    odd=parity(A)
    pref=[(t,True,False),(t,not odd,bool(odd))]
    if odd:A,B=mul(A,T),mul(B,T)
    return pref+comp(n,route(list(range(n)),dict(enumerate(A))))+comp(n,route(list(range(n)),dict(enumerate(B))),True)+suffix
if __name__=='__main__':
    ordinary=paircount=0
    for n in range(2,8):
        I=tuple(range(n));ps=list(permutations(range(n)));fixed=None
        for P in ps:
            rr=route(list(range(n)),dict(enumerate(P)))
            seq=[s for s,on in rr]
            if fixed is None:fixed=seq
            assert fixed==seq and evalnet(n,[(s,on,False) for s,on in rr])[0]==P
            ordinary+=1
        if n<=5:
            fixed=None
            for P,Q in product(ps,repeat=2):
                rr=joint(n,P,Q);seq=[s for s,a,b in rr]
                if fixed is None:fixed=seq
                assert fixed==seq and evalnet(n,rr)==(P,Q,(parity(P)^parity(Q))!=((n-1)%2))
                paircount+=1
        print(n, len(ps), 'ordinary', ordinary,'paircount',paircount)
    print('PASS',ordinary,paircount)
