"""Differential tests independent of the packed data structures."""
import sys,subprocess
from pathlib import Path
from random import Random
from itertools import islice
sys.path.insert(0,str(Path(__file__).resolve().parents[2]))
from census import shapes,graph
from verify import loads
from solve import cover
from p4 import prepare,optimum

def code(t):
    if not t:return 'V'
    if t[0] in 'TF':return ('E' if t[2] is None else code(t[2]))+' '+t[0]+str(t[1])
    return code(t[1])+''.join(' '+code(i)+' '+t[0] for i in t[2:])

def labels(t,g):
    # Reconstruct the level partition. Every constituent step keeps its
    # endpoint degrees until merged into a group with its predecessor.
    root,d=prepare(t);z=list(d)
    def visit(u,p):
        events=[]
        while not u.terminal():
            a,b=u.left,u.right
            if len(a)<len(b):a,b=b,a
            events.append((u,b,p))
            if u.join:p+=len(b)
            u=a
        groups=[[s] for s in events]
        for j in range(g.bit_length()):
            new=[]
            for group in groups:
                size=sum(len(x[1]) for x in group)
                if new and new[-1][0]+size<=2**j:
                    new[-1][0]+=size
                    new[-1][1]+=group
                else:new.append([size,group])
            groups=[x[1] for x in new]
        for group in groups:
            y,_,low=group[0]
            for a,b,p in group:
                if len(b)>g:visit(b,p+a.join*(len(a)-len(b)))
                else:
                    for i in b.vertices():z[i]=low+(len(y)-1 if a.join else 0)
    visit(root,0)
    assert all(-2*(g-1)<=g*(j//g)-i<=g-1 for i,j in zip(d,z))
    return [i//g for i in z]

def oracle(G,D,cap):
    n=len(G)
    for r in range(n):
        miss=set(range(n))-G[r]-{r}
        if len(miss)>len(G[r]):continue
        a={v:[w for w in G[r]&G[v] if D[v]+D[w]<=cap] for v in miss}
        if cover(a,n) is not None:return True
    return False
rng=Random(919384)
def gen(n,j,sp=True):
    if n==1:return ()
    if sp and n>=4 and rng.randrange(6)==0:
        k=rng.randint(2,n//2)
        return ('T' if k==2 or rng.randrange(2) else 'F',k,gen(n-2*k,rng.randrange(2)) if n>2*k else None)
    a='J' if j else 'U'
    if rng.randrange(9)==0:return (a,)+((),)*n
    s=rng.choice([1,n//2,rng.randrange(1,n)])
    x,y=gen(s,not j),gen(n-s,not j)
    if rng.randrange(2):x,y=y,x
    return (a,x,y)
def difficult(i):
    if i%4==0:return gen(rng.randint(12,92),1)
    if i%4==1:return ('J',)+tuple(gen(rng.randint(3,24),0,False) for _ in range(rng.randint(2,5)))
    if i%4==2:
        t=gen(7,1)
        for j in range(rng.randrange(5,22)):
            t=('J' if j%2 else 'U',t,gen(rng.randrange(1,5),j%2==0))
        return ('J',('U',(),(),()),('U',(),t))
    return ('J',('U',(),gen(rng.randrange(3,20),1)),('F',rng.randint(3,10),gen(9,0)))
def run(lines,forced,decision=False):
    cmd=[exe]+(['--force'] if forced else [])+(['--threshold'] if decision else [])
    p=subprocess.run(cmd,input='\n'.join(lines)+'\n',capture_output=True,text=True)
    out=p.stdout.splitlines()
    if p.returncode or len(out)!=len(lines):
        for x in lines:
            test=subprocess.run(cmd,input=x+'\n',capture_output=True,text=True)
            if test.returncode:raise RuntimeError((cmd,x,test.stderr))
        raise RuntimeError((cmd,p.stderr))
    return out

def check(cases,dp=None,random=False):
    a=b=0
    while batch:=list(islice(cases,256)):
        graphs=list(map(graph,batch));lines=list(map(code,batch))
        values=[]
        for forced in (False,True):
            for j,z in enumerate(run(lines,forced)):
                k,*edges=map(int,z.split())
                tr=list(zip(edges[::2],edges[1::2]))
                G=graphs[j]
                assert len(edges)==2*(len(G)-1) and max(loads(G,tr),default=0)==k,(lines[j],forced,z)
                if forced:assert values[j]==k,(lines[j],k,values[j])
                else:
                    values.append(k)
                    if dp:print(len(G),k,*(sum(1<<v for v in g) for g in G),file=dp)
                    if random:assert optimum(batch[j],'dense')[0]==k,(lines[j],k)
        a+=len(lines)
        queries=[];wanted=[]
        for t,G,s in zip(batch,graphs,lines):
            if len(G)>10 and not random:continue
            for g in ([1,2,4,8,16,32] if random else [1,2,4,8,16]):
                D=labels(t,g)
                caps=range(2*max(D)+1) if not random else [rng.randrange(2*max(D)+2)]
                for k in caps:
                    queries.append(f'{g} {k} : {s}')
                    wanted.append(oracle(G,D,k))
                if g>=len(G):break
        if queries:
            for forced in (False,True):
                for i,r in enumerate(run(queries,forced,True)):
                    assert int(r)==wanted[i],(queries[i],r,wanted[i],forced)
        b+=len(queries)
    print('graphs',a,'thresholds',b,'each in both modes',flush=True)
if __name__=='__main__':
    exe=sys.argv[1]
    order=int(sys.argv[2])
    if order:
        with open(sys.argv[3],'w') as dp:check((t for row in shapes(order) for t in row),dp)
    if int(sys.argv[4]):check((difficult(i) for i in range(int(sys.argv[4]))),random=True)
