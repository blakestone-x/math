"""Face-by-face active order tests. Not a geometry solver."""
from itertools import combinations, product
from collections import Counter

def test(signature,counts):
    h=len(signature)
    blocks=[[] for _ in range(2*h)]
    mates={}
    def add(i):
        x=(i,len(blocks[i]))
        blocks[i].append(x)
        mates[x]=set()
        return x
    def link(x,y):
        mates[x].add(y);mates[y].add(x)
    diags=set()
    for i,tag in enumerate(signature):
        a=add(i);b=add(i+h)
        link(a,b)
        if tag>0:
            c=add(i)
            link(c,b)
            if tag==2:
                d=add(i+h);link(c,d)
                diags.add((a,d))
        elif tag<0:
            c=add(i+h);link(a,c)
            if tag==-2:
                d=add(i);link(d,c)
                diags.add((d,b))
    X=sum(blocks,[])
    ix={x:i for i,x in enumerate(X)}
    def shift(x,d):
        return X[(ix[x]+d)%len(X)]
    # From the mate block what can be first? what second, via which gate?
    near={x:{} for x in X}
    far={x:{} for x in X}
    for x in X:
        for y in mates[x]:
            for d in (-1,1):
                f=shift(y,d)
                if f in mates[x]:continue
                near[x][f]=y
                far[x][shift(f,d)]=f
        assert len(near[x])==len(far[x])==2
    legs=set()
    for i in range(h):
        x,u=blocks[i][-1],blocks[i+h][-1]
        y,v=blocks[i+1][0],blocks[(i+h+1)%(2*h)][0]
        legs|={tuple(sorted(pair)) for pair in [(x,v),(y,u)]}
    potential=legs|diags
    assert len(potential)==2*h+len(diags)
    units={(x,y) for x in X for y in near[x] if x<y and x in near[y]}
    assert units==potential
    # Delete the worst vertices via all star/hinge transversals h=4,5.
    counts['words']+=1
    if h<6:
        options=[[(x,y) for x in blocks[i] for y in mates[x]] for i in range(h)]
        for choice in product(*options):
            kept=set(z for pair in choice for z in pair)
            loss=sum(int(x not in kept or y not in kept) for x,y in units)
            doubles=sum(int(x not in kept and shift(x,1) not in kept) for x in X)
            assert loss+doubles<=len(X)
            counts['direct choices']+=1
            counts['tight bound']+=int(loss+doubles==len(X))
    if any(abs(t)==2 and (signature[i-1] or signature[(i+1)%h]) for i,t in enumerate(signature)):return
    counts['separated']+=1
    for x,y in combinations(X,2):
        if (x,y) in potential or y in mates[x]:continue
        slots=[]
        for p,q in ((x,y),(y,x)):
            if q in near[p]:continue
            if q not in far[p]:break
            f=far[p][q]
            if tuple(sorted((p,f))) not in units:break
            slots.append((f,q))
        else:
            assert 1<=len(slots)<=2
            seams=[(z,k) for z,k in slots if z[0]==k[0]]
            if len(slots)==1:
                assert len(seams)==1
                z,k=seams[0]
                assert len(mates[z])==1
                counts['one-slot']+=1
            elif seams:
                assert len(seams)==1
                z,k=seams[0]
                assert len(mates[z])==2
                a,b=next(s for s in slots if s not in seams)
                assert a[0]%h==z[0]%h and abs(signature[a[0]%h])==2
                assert tuple(sorted((a,k))) in diags
                counts['inward']+=1
            else:
                ((r,s),(u,v))=slots
                assert u in mates[r] and signature[r[0]%h]==0
                t=tuple(sorted(abs(signature[v[0]%h]) for v in (s,v)))
                counts['ordinary-pair']+=1
                if t==(2,2):
                    counts['hinge-both']+=1
                    if h==4:counts['four-cycle']+=1
                if t==(1,2):counts['mixed']+=1

c=Counter()
for h in (4,5,6):
    for word in product(range(-2,3),repeat=h):
        test(word,c)
print(dict(c))
