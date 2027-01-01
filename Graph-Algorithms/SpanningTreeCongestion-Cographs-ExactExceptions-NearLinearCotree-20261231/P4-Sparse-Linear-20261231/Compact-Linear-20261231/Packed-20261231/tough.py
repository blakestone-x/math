"""Stress the compressed path updates at many levels and thresholds."""
from verify_packed import code,graph,labels,loads,optimum,gen,rng
import subprocess,sys
def explicit(G,D,t):
    # For each center sort requests by number of available neighbors.
    # Common-neighbor sets need not be nested inside spiders. Use explicit
    # augmenting paths, independent of the marked representation.
    from verify_packed import oracle
    return oracle(G,D,t)
def generate(i):
    if i%3==0:
        q=rng.randint(20,60)
        t=('J',('U',)+((),)*q,('U',)+((),)*(q+1))
        for j in range(20):
            x=gen(rng.randint(1,4),True)
            t=('U',x,t) if j%2==0 else ('J',('U',x,()),t)
        return ('J',('U',(),(),()),('U',(),t))
    if i%3==1:
        n=rng.randint(50,130)
        t=('F',rng.randint(12,40),gen(n,0))
        return ('J',t,('U',(),gen(23,1)),('U',)+((),)*rng.randint(10,40))
    return ('J',)+tuple(('U',(),gen(rng.randint(4,28),1)) for _ in range(rng.randint(3,9)))
def check(exe,count):
    trees=[generate(i) for i in range(count)]
    batch='\n'.join(map(code,trees))+'\n'
    for opt in ([],['--force']):
        run=subprocess.run([exe,'--stats']+opt,input=batch,capture_output=True,text=True,check=True)
        rows=[list(map(int,r.split())) for r in run.stderr.splitlines()]
        print('mode',opt or 'default','graph count',len(rows),'meter sums',*[sum(c) for c in zip(*rows)],flush=True)
        for t,r in zip(trees,run.stdout.splitlines(),strict=True):
            val,*T=map(int,r.split())
            assert optimum(t,'dense')[0]==val==max(loads(graph(t),list(zip(T[::2],T[1::2]))))
    query=[];answers=[]
    for i,t in enumerate(trees[:60]):
        G=graph(t)
        for g in (1,4,16,32,64,128,256):
            d=labels(t,g)
            k=rng.randrange(2*max(d)+2)
            answers.append(explicit(G,d,k));query.append(f'{g} {k} : {code(t)}')
    for opt in ([],['--force']):
        p=subprocess.run([exe,'--threshold']+opt,input='\n'.join(query)+'\n',capture_output=True,text=True,check=True)
        for j,(a,b) in enumerate(zip(answers,p.stdout.splitlines(),strict=True)):
            assert a==int(b),(query[j],a,b)
    print('larger matching comparisons in each mode',len(query))
if __name__=='__main__':check(sys.argv[1],int(sys.argv[2]))
