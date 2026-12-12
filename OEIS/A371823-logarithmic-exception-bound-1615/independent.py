"""Delete labels from terminal circles to check two pruning identities."""
from random import Random
from itertools import permutations,chain
R=Random(371823)
def trials():
    yield (1,2,*range(12,25),3,11,4,*range(25,38),5,6,7,8,9,10),11,2
    yield (1,2,*range(12,25),3,11,*range(25,38),4,5,6,7,8,9,10),11,2
    for q in permutations(range(2,9)): yield (1,*q),6,2
    for n in (21,31,52,86):
        for _ in range(25):
            x=list(range(2,n+1));R.shuffle(x)
            yield (1,*x),n//2,R.randint(2,6)
def diag(term,base,S):
    N=len(term); pos={x:i for i,x in enumerate(term)}
    arc=lambda a,b:(pos[b]-pos[a])%N
    row=[x for x in term if x<=base-1]
    root=(base-1)
    hf=lambda v:[arc(x,v[(i+1)%len(v)])>=S for i,x in enumerate(v)]
    scans=checks=pair_count=deaths=branches=0
    flags0=hf(row); previous={}
    for t in range(base,N+1):
        idx=sum(pos[x]<pos[t] for x in row); k=(idx-1)%len(row)
        old=list(row);fa=hf(old);oh=fa[k];a,b=old[k],old[(k+1)%len(old)]
        row.insert(idx,t);fb=hf(row)
        th=arc(a,t)>=S;uh=arc(t,b)>=S
        assert not (th or uh) or oh
        branch=th and uh; death=oh and not (th or uh)
        branches+=branch;deaths+=death
        def phi(flag,P):
            h=[i for i,v in enumerate(flag) if v]
            return sum(min(((b-a)%len(flag) or len(flag)),P+1) for a,b in zip(h,h[1:]+h[:1]))
        for P in range(1,6):
            assert phi(fb,P)-phi(fa,P)>=(-2*(P+1) if death else 0)
            if not(branch or death) and P<len(old):
                for off in range(P):
                    offstart=(k-off)%len(old)
                    start,end=old[offstart],old[(offstart+P)%len(old)]
                    if arc(start,t)>P*S and arc(t,end)>P*S:
                        assert phi(fb,P)-phi(fa,P)==1
                        checks+=1
        for x in old:
            for direction in (-1,1):
                oldx=old.index(x); newx=row.index(x)
                for width in range(1,min(7,(len(old)-1)//2+1)):
                    key=(x,direction,width)
                    def slots(v,p):
                        return tuple(arc(*( (v[(p+i*direction)%len(v)],v[(p+(i+1)*direction)%len(v)]) if direction==1 else (v[(p+(i+1)*direction)%len(v)],v[(p+i*direction)%len(v)]) ))>=S for i in range(width))
                    A=slots(old,oldx); B=slots(row,newx)
                    if not(branch or death):
                        weight=lambda z:sum(width-i for i,v in enumerate(z) if v)
                        assert weight(B)<=weight(A) and (A==B or weight(B)<weight(A))
                    if branch or death or A!=B:
                        previous.pop(key,None); continue
                    nt=((row.index(t)-newx)*direction)%len(row)
                    if not(1<=nt<=width):continue
                    if key in previous:
                        before=previous[key]
                        bp=((row.index(before)-newx)*direction)%len(row)
                        assert bp<=width+1
                        distance=arc(before,t) if (nt>bp)==(direction==1) else arc(t,before)
                        assert distance<=width*(S-1)
                        pair_count+=1
                    previous[key]=t
        scans+=1
    assert not any(hf(row)) and deaths>=branches+sum(flags0)
    return scans,checks,pair_count
tot=[0]*3;n=0
for term,start,S in trials():
    vals=diag(term,start,S);n+=1
    for i,v in enumerate(vals):tot[i]+=v
print(n,*tot,'PASS: deletion-built histories')
