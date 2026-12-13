from itertools import combinations
from collections import Counter
def share(e,f):
    return bool(set(e)&set(f))
def cross(e,f):
    i,j=e
    k,l=f
    return (i<k<j) != (i<l<j)
def run(a):
    allE=list(combinations(range(a),2))
    compat={e:{f for f in allE if f>e and (share(e,f) or cross(e,f))} for e in allE}
    def gen(S,cands,V):
        if len(V)==a: yield S
        if len(S)<a:
            for e in cands:
                yield from gen(S|{e},cands&compat[e],V|set(e))
    c=Counter()
    for D in gen(set(),set(allE),set()):
        c["words"]+=1
        m=len(D)
        C=sorted([(x,y) for x,y in D]+[(y,x+a) for x,y in D])
        def pair(i,j): return tuple(sorted([i%a,j%a]))
        def cell(i):
            q,k=divmod(i,2*m)
            u,v=C[k]
            return u+q*a,v+q*a
        def jump(i):
            u,v=cell(i)
            x,y=cell(i+1)
            return {(1,0):'X',(0,1):'Y',(1,1):'B'}[x-u,y-v]
        def starts(i):
            return jump(i)!='B' and jump(i)!=jump(i-1)
        s=sum(jump(i)=='B' for i in range(m))
        b=sum(jump(i)!='B' and jump(i-1)=='B' for i in range(m))
        u=sum(jump(i)!='B' and jump(i)==jump(i-1) for i in range(m))
        L=sum(starts(i) and jump(i+1)==jump(i) for i in range(m))
        L2=sum(starts(i) and jump(i+1)==jump(i)!=jump(i+2) for i in range(m))
        c["no_B" if not s else "mixed_or_B"]+=1
        c["run_halfseam"]+=jump(-1)==jump(0)!='B'
        q={}
        for i,j in allE:
            if (i,j) in D:continue
            c["pairs"]+=1
            ok=all(share((i,j),e) or cross((i,j),e) or (lambda x: (x[0],x[2]) in D or (x[1],x[3]) in D)(sorted([i,j,*e])) for e in D)
            if ok:q[(i,j)]=None
        nslot=0
        for k in range(2*m):
            if jump(k)=='B':
                _,v=cell(k)
                w,_=cell(k+1)
            elif jump(k-1)=='X' and jump(k)=='Y':
                w,v=cell(k)
            else:continue
            nslot+=1
            empty=True
            for i in range(w-a+1,w):
                for j in range(v+1,i+a):
                    if pair(i,v) not in D or pair(w,j) not in D:continue
                    e=pair(i,j)
                    assert q[e] is None
                    empty=False
                    q[e]=w-i+j-v-2
            c['empty']+=empty
        assert None not in q.values()
        c["exposed"]+=len(q)
        n1=sum(t==1 for t in q.values())
        assert nslot==a-b-u
        assert n1<=2*b+2*L
        assert nslot+n1<=a+b+L2
        c["formal_tight"]+=nslot+n1==a+b+L2
    print(a,' '.join(f'{k}={v}' for k,v in sorted(c.items())))
for a in range(3,10):run(a)
