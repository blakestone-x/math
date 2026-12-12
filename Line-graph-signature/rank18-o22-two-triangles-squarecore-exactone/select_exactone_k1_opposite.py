from hashlib import sha256
from pathlib import Path
import sys

assert __debug__ and len(sys.argv)==3, "usage: selector cores.txt exactone-count-final.txt"
cores_file, count_file=map(Path,sys.argv[1:])
cores_raw=cores_file.read_bytes()
counts=count_file.read_bytes()
assert sha256(cores_raw).hexdigest()=="75a40de735394ec669ea31e7745a42e6ae37d2418072747e85c92b5de3115084"
assert sha256(counts).hexdigest()=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
CORE_MAX=5646
SQUARE_MAX=13925
PAIR_MAX=27850
ROW_MAX=270896
SCOPE_MAX=120877

def mask(q):
    return sum(1<<x for x in q)


def parse_core(line,gid):
    q=line.split()
    assert q[:2]==["g4","core"] and int(q[2])==gid and q[3]==":"
    es=[tuple(map(int,val.split("-"))) for val in q[4:]]
    assert es==sorted(set(es)) and len(es)==27
    A=[set() for _ in range(18)]
    for a,b in es:
        assert 0<=a<b<18
        A[a].add(b);A[b].add(a)
    assert all(len(N)==3 for N in A) and all(not(A[a]&A[b]) for a,b in es)
    return A


def by_cycles(A):
    R={}
    for i in range(18):
        for j in A[i]:
            if j<=i:continue
            for k in A[j]:
                if k<=i:continue
                for l in A[k]&A[i]:
                    if l<=j:continue
                    q=(i,j,k,l)
                    assert len(set(q))==4 and mask(q) not in R
                    R[mask(q)]=q
    return R


def by_common_neighbors(A):
    R=set()
    for a in range(18):
        for b in range(a+1,18):
            q=sorted(A[a]&A[b])
            for k,c in enumerate(q):
                for d in q[k+1:]:
                    if a>=c:continue
                    S=mask((a,b,c,d))
                    assert S not in R
                    R.add(S)
    return R


def select_cores():
    layouts=[];candidates=[]
    raw_square=raw_pairs=adjacent=extra=keep=shared_scope=0
    for ln in cores_raw.decode().splitlines():
        if not ln.startswith("g4 core "):continue
        assert len(layouts)<CORE_MAX
        A=parse_core(ln,len(layouts))
        R=by_cycles(A)
        assert R and set(R)==by_common_neighbors(A)
        raw_square+=len(R);assert raw_square<=SQUARE_MAX
        choose={}
        for Q,vs in R.items():
            neighbor=[]
            for u in vs:
                q=A[u]-set(vs)
                assert len(q)==1
                neighbor.append(next(iter(q)))
            assert len(set(neighbor))==4
            for i in (0,1):
                raw_pairs+=1;assert raw_pairs<=PAIR_MAX
                a,b=neighbor[i],neighbor[i+2]
                assert a!=b
                T=mask((a,b));assert not(T&Q)
                if b in A[a]:
                    adjacent+=1
                    continue
                if any(S!=Q and not(S&T) for S in R):
                    extra+=1
                    continue
                assert T not in choose
                choose[T]=Q;keep+=1
        shared_scope+=bool(choose)
        candidates.append(choose);layouts.append((A,R))
    assert len(layouts)==CORE_MAX and raw_square==SQUARE_MAX and raw_pairs==PAIR_MAX
    assert adjacent+extra+keep==raw_pairs
    assert (adjacent,extra,keep,shared_scope)==(2231,20447,5172,2645)
    print("core geometry",len(layouts),"core squares",raw_square,"opposite candidate pairs",raw_pairs,
          "adjacent rejected",adjacent,"extra surviving square rejected",extra,"labeled retained",keep,
          "cores with retained pair",shared_scope)
    return layouts,candidates

layouts,candidates=select_cores()
allRows=0;k1=0;k1Active=0;k1Post=0;k1Square=0
selected=[];active=0;post=0;square=0;selectedCores=set();digest=sha256()
for raw in counts.splitlines(keepends=True):
    if not raw.startswith(b"row "):continue
    a=tuple(map(int,raw.split()[1:]))
    idx,ord,gid,T,q,k,sq,pe=a
    assert idx==allRows and allRows<ROW_MAX and 0<=gid<CORE_MAX
    assert q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
    allRows+=1
    if k!=1:continue
    assert k1<SCOPE_MAX
    k1+=1;k1Active+=pe>0;k1Post+=pe;k1Square+=sq
    Q=candidates[gid].get(T)
    if Q is None:continue
    A,R=layouts[gid]
    assert Q in R and sum(not(S&T) for S in R)==1
    inside=set(R[Q])
    affected={x for x in inside if mask(A[x]-inside)&T}
    assert len(affected)==2
    u,v=affected
    assert v not in A[u] and not(T&Q)
    active+=pe>0;post+=pe;square+=sq
    selectedCores.add(gid)
    selected.append((raw,a));digest.update(raw)
assert allRows==ROW_MAX and (k1,k1Active,k1Post,k1Square)==(120877,114358,193317798,1330976647)
assert (len(selected),len(selectedCores),square,post,active)==(4661,2645,51322271,2909141,3878)
assert selectedCores=={i for i,keys in enumerate(candidates) if keys}
assert max(a[-1] for _,a in selected)==11011
assert digest.hexdigest()=="c1612f4da20d0cdd9e869ae33e7f935fb539b5a72efef59bd96558e336322277"
for line,_ in selected:sys.stdout.write(line.decode())
print("opposite scope types",len(selected),"cores",len(selectedCores),"raw cardinality not scanned",len(selected)*54264,
      "post-square",square,"post-pentagon",post,"active",active,"max-type",max(a[-1] for _,a in selected),
      "selected rows sha256",digest.hexdigest())
print("other k1 outside scope types",k1-len(selected),"post-pentagon",k1Post-post,"active",k1Active-active)
print("scope block first stop rows active post-square post-pentagon max-per-type row-sha256")
mx=[0]*5
for j in range(32):
    s,e=j*len(selected)//32,(j+1)*len(selected)//32
    sub=selected[s:e]
    vals=(len(sub),sum(a[-1]!=0 for _,a in sub),sum(a[-2] for _,a in sub),sum(a[-1] for _,a in sub),
          max(a[-1] for _,a in sub))
    mx=list(map(max,zip(mx,vals)))
    print("opposite32",j,s,e,*vals,sha256(b"".join(raw for raw,_ in sub)).hexdigest())
assert mx==[146,137,1607606,151612,11011]
print("max",*mx)
print("no hex, witnesses or literal expansions")
