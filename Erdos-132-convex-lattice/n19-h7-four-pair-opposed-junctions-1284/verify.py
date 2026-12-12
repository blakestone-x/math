"""Four hull d-marks: recheck the two prior lists and give local certificates."""
from collections import Counter
from ast import literal_eval
from pathlib import Path
import subprocess,sys

root=Path(__file__).resolve().parent.parent
def replay(batch,script,*flags):
    run=subprocess.run([sys.executable,str(root/batch/script),*flags],
                       text=True,capture_output=True,check=True)
    return run.stdout.splitlines()

def data(n):
    if n==16:
        for line in replay('n19-h7-active-shorter-spoke-nonvertices-1281','verify.py','--ledger'):
            if not line.endswith(' | None'):continue
            assert line.startswith('row: 4 16 2 ')
            yield line[len('row: 4 16 2 '):-len(' | None')]
    else:
        for line in replay('n19-h7-active-seventeen-spoke-trapezoids-1276','lift.py',sys.argv[1],'--residual'):
            if line.startswith('4 '):yield line[2:]

def pq(i,j):return tuple(sorted((i,j)))
def opposed(C,E,G,M):
 N=[[j for j in range(7) if pq(i,j) in G] for i in range(7)]
 for p,q in G:
  if len(N[p])!=2 or len(N[q])!=2:continue
  a,=set(N[p])-{q}
  b,=set(N[q])-{p}
  if a==b or pq(a,q) in G+M or pq(b,p) in G+M:continue
  for x in set(C[a])&set(C[q]):
   for y in set(C[b])&set(C[p]):
    if pq(x,y) in E:return a,p,q,b,x,y


def marks(C,E,G,M):
    # Two radius-one circle centers at each end of the inner diameter.
    found={}
    for z,w in E:
        L=[i for i,t in enumerate(C) if z in t]
        T=[i for i,t in enumerate(C) if w in t]
        if len(L)!=2 or len(T)!=2 or set(L)&set(T):continue
        p,b=L
        for q,f in (T,T[::-1]):
            if pq(p,q) not in G or pq(b,f) not in G:continue
            if pq(p,b) in G+M or pq(q,f) in G+M:continue
            if pq(b,q) in G or pq(p,f) in G:continue
            i,j=pq(p,q)
            assert (i<b<j)!=(i<f<j)
            count=int(pq(p,f) in M)+int(pq(b,q) in M)
            found[count]=(p,b,q,f,z,w)
    return found

for n in (16,17):
    Z=Counter()
    for line in data(n):
        C,E,G,M=literal_eval(line.replace(')) ((', ')), ((').replace(')] ((', ')], (('))
        L=marks(C,E,G,M)
        assert 2 in L
        pair=opposed(C,E,G,M)
        assert 0 not in L
        tag='one' if 1 in L else 'opposed' if pair else 'left'
        Z[tag]+=1
        if '--ledger' in sys.argv:print(n,tag,line,'|',L,'|',pair)
        if '--residual' in sys.argv and tag=='left':print(line)
    print(n,'spokes: input, one-mark, opposed, left:',sum(Z.values()),Z['one'],Z['opposed'],Z['left'])
    assert Z==({'one':8,'opposed':6} if n==16 else {'one':192,'left':105})

