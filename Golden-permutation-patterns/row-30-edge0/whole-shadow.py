from translation import N,perm
from shadow import BDD
from pathlib import Path
from sys import argv

def counts(q,cap):
    n=len(q)
    pos={x:i for i,x in enumerate(q)}
    events=set()
    for a in range(1,n):
        for b in range(a+1,n+1):
            lo,hi=sorted((pos[a],pos[b]))
            z=set(q[lo+1:hi])|set(range(a,b))
            if len(z)<=cap:
                events.add((1<<(b-1),sum(1<<(x-1) for x in z)))
    bdd=BDD(n)
    root=0
    for one,zero in sorted(events,key=lambda e:((e[0]|e[1]).bit_count(),e)):
        root=bdd.add(root,one,zero)
    return bdd.poly(root),len(events)

def run():
    e=int(argv[1]) if len(argv)>1 else 0
    cap=int(argv[2]) if len(argv)>2 else 6
    rec=Path(__file__).with_name("edge-0-cyclic.txt")
    # For this replay the circles are oriented as the parent with e inserted.
    qs=perm(0,e)
    for line in rec.read_text().splitlines():
        a,_,_=line.partition("|")
        c,v,k,s,tail,upper=map(int,a.split())
        assert qs[c]==v
        q=qs[c:]+qs[:c]
        p,r=counts(q,cap)
        loss=sum(p[k+1:])
        print(c,v,k,s,tail,upper,loss,upper-loss,r)
if __name__=="__main__":run()
