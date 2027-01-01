from fractions import Fraction as F
from collections import defaultdict
from itertools import combinations,permutations
import json
def mat(a): return tuple(tuple(F(x) for x in row) for row in a)
def eye(d): return mat([[int(i==j) for j in range(d)] for i in range(d)])
def zero(d): return mat([[0]*d for i in range(d)])
def add(A,B): return tuple(tuple(a+b for a,b in zip(x,y)) for x,y in zip(A,B))
def sc(A,c): return tuple(tuple(c*a for a in row) for row in A)
def trace(A): return sum(A[i][i] for i in range(len(A)))
def pair(A,B): return sum(A[i][j]*B[j][i] for i in range(len(A)) for j in range(len(A)))
def block(A,c): return mat([list(x)+[0] for x in A]+[[0]*len(A)+[c]])
def det(A):
    n=len(A)
    return sum((-1)**sum(p[i]>p[j] for i in range(n) for j in range(i+1,n))*__import__('math').prod(A[i][p[i]] for i in range(n)) for p in permutations(range(n)))
def psd(A):
    assert A==tuple(zip(*A))
    for k in range(1,len(A)+1):
        for I in combinations(range(len(A)),k): assert det([[A[i][j] for j in I] for i in I])>=0
P=[mat([[2,1],[1,1]]),mat([[1,-1],[-1,2]])]
Q=[mat([[1,1],[1,2]]),mat([[3,-1],[-1,1]])]
assert add(*P)==sc(eye(2),3)
A=[[pair(a,b) for b in Q] for a in P];R=2**(8*max(sum(col) for col in zip(*A))).numerator.bit_length()
assert R>8*max(sum(col) for col in zip(*A))
E=[block(sc(a,F(1,9)),0) for a in P];E.append(block(sc(eye(2),F(2,3)),1))
rho=[block(sc(b,F(9,R)),1-F(9,R)*trace(b)) for b in Q]+[block(zero(2),1)]*2
M=[[F(a[j],R) if j<2 else F(0) for j in range(4)] for a in A]
M.append([1-sum(M[i][j] for i in range(2)) for j in range(4)])
for a in E+rho: psd(a)
assert add(add(E[0],E[1]),E[2])==eye(3)
assert all(trace(a)==1 for a in rho)
assert [[pair(a,b) for b in rho] for a in E]==M
v=4; J=[[a[j]/v for a in M] for j in range(v)];B=(R*v).bit_length()-1
checks=0;marker_checks=0
for stationary in [False,True]:
    def encode(s): return ''.join('0'+a for a in s) if stationary else s
    x=[encode(format(j,'02b')) for j in range(v)]
    y=[encode(format(i,'02b')) for i in range(3)]
    pre=('11' if stationary else '1')+'0'*B
    h=len(x[0]);g=len(y[0]);H=B+2+v*h+3*g+2;L=H+1
    N=len(pre)+h+L+g+1
    # Each local instrument block is represented by either an identity shift
    # or an effect and a trace-one prepared state in the destination block.
    trans=defaultdict(list); dims={}
    def prep(src,a,dest,eff,state):
        dims[src]=len(eff);dims[dest]=len(state);trans[src].append((a,dest,eff,state))
    def edge(src,a,dest,w=F(1)): prep(src,a,dest,mat([[w]]),mat([[1]]))
    root=('pre',0);rowroot=('row','')
    for d,a in enumerate(pre): edge(('pre',d),a,('pre',d+1) if d+1<len(pre) else rowroot)
    for z in {s[:d] for s in x for d in range(h)}:
        rows=[j for j,s in enumerate(x) if s.startswith(z)]
        for a in '01':
            zz=z+a;jj=[j for j in rows if x[j].startswith(zz)]
            if not jj: continue
            if len(zz)==h:
                j=jj[0];prep(('row',z),a,('delay',0),mat([[F(1,len(rows))]]),rho[j])
            else: edge(('row',z),a,('row',zz),F(len(jj),len(rows)))
    for d in range(L): 
        dims['delay',d]=dims['delay',d+1]=3
        trans['delay',d].append(('0',('delay',d+1),None,None))
    for i,z in enumerate(y): prep(('delay',L),z[0],('suffix',z[1:]),E[i],mat([[1]]))
    for z in {s[d:] for s in y for d in range(1,g+1)}:
        if z: edge(('suffix',z),z[0],('suffix',z[1:]))
        else: edge(('suffix',''),'0',root if stationary else ('tail',))
    if not stationary: edge(('tail',),'1',('tail',))
    for src,row in trans.items():
        ef=zero(dims[src])
        for a,dest,e,state in row:
            if e is None: assert dims[src]==dims[dest]; ef=add(ef,eye(dims[src]))
            else:
                psd(e);psd(state);assert trace(state)==1;ef=add(ef,e)
        assert ef==eye(dims[src])
    assert sum(dims.values())<=(L+1)*3+H
    def put(out,s,A):
        if trace(A): out[s]=add(out.get(s,zero(len(A))),A)
    def step(z,a=None):
        out={}
        for src,A in z.items():
            for bit,dest,e,state in trans[src]:
                if a is None or bit==a: put(out,dest,A if e is None else sc(state,pair(e,A)))
        return out
    initial={root:mat([[1]])}
    states=[];st=initial
    for t in range(N): states.append(st);st=step(st)
    if stationary:
        assert st==initial
        mix={}
        for stt in states:
            for key,a in stt.items():put(mix,key,sc(a,F(1,N)))
        assert step(mix)==mix
        mark=step(step(mix,'1'),'1')
        assert sum(trace(a) for a in mark.values())==F(1,N)
        assert {key:sc(a,N) for key,a in mark.items()}==states[2]
    for j,i in [(j,i) for j in range(v) for i in range(3)]:
        word=pre+x[j]+'0'*L+y[i]+'0'
        st=mix if stationary else initial
        for a in word:st=step(st,a)
        assert sum(trace(a) for a in st.values())==J[j][i]*(F(1,N) if stationary else 1)
        checks+=1
    for d in range(L+1):
        t=len(pre)+h+d
        assert set(states[t])=={('delay',d)}
        if stationary:
            # Conditioned from known phase t, the next marker starts at N+1-t.
            st=states[t]
            for _ in range(N-t):st=step(st)
            assert sum(trace(a) for a in step(step(st,'1'),'1').values())==1
            for t2 in range(len(pre)+h,len(pre)+h+L+1):
                if t2==t:continue
                st2=states[(t2+N-t)%N]
                assert sum(trace(a) for a in step(step(st2,'1'),'1').values())==0
                marker_checks+=1
        else:
            st=states[t]
            for _ in range(N-t-1):st=step(st)
            assert sum(trace(a) for a in step(st,'0').values())==1
print(json.dumps({'status':'PASS','exact_cell_cylinders':checks,'stationary_marker_cross_checks':marker_checks,'fixtures':2},sort_keys=True))
