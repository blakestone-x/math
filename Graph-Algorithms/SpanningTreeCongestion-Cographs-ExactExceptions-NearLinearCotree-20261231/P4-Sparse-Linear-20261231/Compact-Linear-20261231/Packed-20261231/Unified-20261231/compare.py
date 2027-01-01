"""Compare every represented center with explicit graph matching."""
import sys
from pathlib import Path
from subprocess import run
from itertools import islice
from random import Random
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from verify_packed import graph, shapes, code, cover, difficult

def order(line):
    # Reconstruct the oriented numbering while retaining original IDs.
    stack = []
    for op in line.split():
        if op in ('V','E'):
            stack.append((1,[(0,0)]) if op=='V' else (0,[]))
        elif op in ('J','U'):
            m,b=stack.pop()
            n,a=stack.pop()
            if n<=m:
                L=a+[(x+n,y+n) for x,y in b]
            else:
                L=[(x,y+n) for x,y in b]+[(x+m,y) for x,y in a]
            stack.append((n+m,L))
        else:
            n,_ = stack.pop()
            stack.append((n+2*int(op[1:]),[(0,0)]))
    assert len(stack)==1
    return stack[0]

def good(g,d,r,T):
    miss=set(range(len(g)))-g[r]-{r}
    if len(miss)>len(g[r]):return False
    A={x:[y for y in g[r]&g[x] if d[y]+d[x]<=T] for x in miss}
    return cover(A,len(g)) is not None

def examples(n,extra):
    for row in shapes(n):
        for t in row:
            k=len(graph(t))
            yield t,range(2*k+1)
    rng=Random(834461)
    for i in range(extra):
        t=difficult(i)
        n=len(graph(t))
        yield t,sorted({0,n,2*n,rng.randrange(2*n+1)})
    for k in [2,3,7]:
        for mode in ['F','T']:
            t=('J',('U',(),(),()),(mode,k,('F',2,('U',(),()))))
            yield t,range(2*len(graph(t))+1)

def check(lean,cpp,n,extra):
    it=examples(n,extra)
    num=queries=candidates=ticks=bulk=forks=success=0
    while items:=list(islice(it,100)):
        batch=[]
        for t,caps in items:
            g=graph(t)
            d=list(map(len,g))
            s=code(t)
            k,layout=order(s)
            assert len(g)==k
            for T in caps:
                hits=[i for i,r in layout if good(g,d,r,T)]
                batch.append((T,s,hits,k))
                candidates+=len(layout)
                # Also check that bodies suffice for the yes/no answer.
                assert hits or not any(good(g,d,r,T) for r in range(k)),(s,T)
        lines=''.join(f'{T} {s}\n' for T,s,_,_ in batch)
        out=run([lean],input=lines,text=True,capture_output=True,check=True).stdout.splitlines()
        ask=''.join(f'1 {T} : {s}\n' for T,s,_,_ in batch)
        def replay(args):
            return run([cpp,'--threshold']+args,input=ask,text=True,capture_output=True,check=True).stdout.splitlines()
        for row,a,b,(T,s,expect,k) in zip(out,replay([]),replay(['--force']),batch,strict=True):
            t,u,f,*got=map(int,row.split())
            assert got==expect and int(a)==int(b)==bool(got),(T,s,got,expect,a,b)
            assert f<k and t<=2*u+4*f and t<=20484*k,(s,T,t,u,f)
            ticks+=t
            bulk+=u
            forks+=f
            success+=bool(got)
        num+=len(items)
        queries+=len(batch)
    print(f'census_n={n} extra={extra} cases={num} thresholds={queries} accepts={success} candidate_checks={candidates}')
    print(f'cursor_iterations={ticks} bulk={bulk} visited_forks={forks}')
    print('PASS explicit matching, full center lists, C++ threshold in both modes, accounting inequalities')
if __name__=='__main__':
    check(sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]))
