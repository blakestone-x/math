from itertools import combinations as pairs
def orders(t,r,h):
    aa=tuple(range(t+1));bb=tuple(range(t+1,t+r+2))
    L=aa[h::2]+bb[::2]+aa[1-h::2]+bb[1::2]
    n=len(L); V=range(n); prev={x:L[i-1] for i,x in enumerate(L)};nx={x:L[(i+1)%n] for i,x in enumerate(L)}
    D={tuple(sorted(p)) for seq in (aa,bb) for p in zip(seq,seq[1:])};marks=set()
    def ok(p,q):
        j,k=sorted((L.index(p),L.index(q)))
        if k==j+1 or (j==0 and k==n-1):return False
        for x,y in D:
            if len({x,y,p,q})<4:continue
            if (j<L.index(x)<k)==(j<L.index(y)<k):
                a,b,c,d=[w for w in L if w in (p,q,x,y)]
                if tuple(sorted((a,c))) not in D or tuple(sorted((b,d))) not in D:return False
        return True
    marks={e for e in pairs(V,2) if e not in D and ok(*e)}
    assert len(marks)==n-2,(t,r,h,marks,len(marks))

    dia={x:{y for y in V if tuple(sorted((x,y))) in D} for x in V}
    O={x for x in V if (x<=t)!=(nx[x]<=t)}
    ctrl={x:dia[x]&dia[nx[x]] for x in V}
    for x in O:
        opp=[y for y in dia[x] if nx[y] in dia[nx[x]] and y in O]
        assert len(opp)==1
        y,=opp
        ctrl[x]={y,nx[y]}
        assert {tuple(sorted(p)) for p in [(x,nx[y]),(y,nx[x])]} <= marks
    assert len(O)==4 and all(len(ctrl[x])==1+(x in O) for x in V)
    A=Counter()
    for nm in range(len(marks)+1):
      for j in range(5):
       for i in range(20-n-j):
        if nm+19-n-i+j<20: continue
        for part in pairs(O,j):
         J=set(part)
         for M in pairs(marks,nm):
            M=set(M); A['masks']+=1
            hi={x:dia[x]|{b for b in V if tuple(sorted((x,b))) in M} for x in V}
            assert all(sum(prev[b] not in hi[x] for b in hi[x])==1 for x in V)
            flank={x:{a for y in hi[x] for a in (prev[y],nx[y]) if a not in hi[x]} for x in V}
            assert all(len(flank[x])==2 for x in V)
            left={x:list(hi[x]&dia[prev[x]]-dia[x]) for x in V}
            right={x:list(hi[x]&dia[nx[x]]-dia[x]) for x in V}
            assert all(max(len(left[x]),len(right[x]))<=1 and len(left[x])+len(right[x])==len(hi[x]-dia[x]) for x in V)
            ctrlS={x:set().union(*(ctrl[y] for y in {x,prev[x]}-J)) for x in V}
            m=19-i; b=19-n-i-j
            before=A['all']
            for word in combinations_with_replacement(V,b):
                A['all']+=1
                # Label selected junctions first, then singles in path-label order.
                ds=dict(zip(sorted(J),range(n,n+j))); ls={x:[] for x in V}
                controls={ds[x]:ctrl[x] for x in J}
                high={x:{y,nx[y]} for y,x in ds.items()}
                for k,x in enumerate(word,n+j):
                    ls[x].append(k);controls[k]=ctrlS[x];high[k]={x}
                rows={}
                for x in V:
                    row=left[x]+([ds[prev[x]]] if prev[x] in J else [])+ls[x]+([ds[x]] if x in J else [])+right[x]
                    high[x]=set(row)|dia[x]
                    if len(row)>1: rows[x]=row
                C=set()
                for x in V:
                    C.update((x,y) for y in flank[x] if x<y and x in flank[y])
                for v,x in ds.items():
                    C.add((prev[v],x));C.add((nx[nx[v]],x))
                for x,v in enumerate(word,n+j):
                    C.add((prev[v],x));C.add((nx[v],x))
                for x,y in pairs(range(n,m),2):
                    if high[y]&controls[x] and high[x]&controls[y]:C.add((x,y))
                if len(C)+2*i<20: continue
                # Scan independently by fixing the target, all available positions on each circle.
                out={x:set() for x in range(m)}
                for p,row in rows.items():
                    for target in range(m):
                        free=[x for x in row if x not in high[target]]
                        if target==prev[p]: out[target].update(free[1:])
                        elif target==nx[p]: out[target].update(free[:-1])
                        else: out[target].update(free[1:-1])
                C={(x,y) for x,y in C if x not in out[y] and y not in out[x]}
                cost=len(C)+2*i
                if cost<20:continue
                assert cost<=21
                A[cost]+=1
                conf=[]
                for u in J:
                    v=nx[u];other=next(k for k in O if {k,nx[k]}==ctrl[u])
                    if other not in J or any(not ctrl[u]<=high[z] for z in (u,v)):continue
                    for w,z in ((u,v),(v,u)):
                        for x in ls[w]:
                            if (z,x) not in C:continue
                            for p,q in C:
                                if p<n or x not in (p,q):continue
                                y=p+q-x
                                if not high[y]&(ctrl[u]|{w}):conf.append({(z,x),(p,q)})
                if conf and (cost==20 or not set.intersection(*conf)):
                    A['radial']+=1
                    A['radial'+str(cost)]+=1
                    continue
                assert not conf and cost==20 and (t,r)==(6,3)
                # Reconstruct the simultaneous-window certificate; natural path labels.
                found=[]
                for p in range(t-4):
                    if not {(z,z+3) for z in (p,p+1,p+2)}<=M:continue
                    for x in ls[p+2]:
                      for y in ls[p+3]:
                        if {(x,y),(p,x),(p+4,x),(p+1,y),(p+5,y)}<=C:
                            found.append((p,x,y))
                assert found
                A['double']+=1
                # Convert ONLY for independent replay comparison.
                labels=V
                eorder=[x for v in L for x in (ls[v]+([ds[v]] if v in J else []))]
                cv={x:k for k,x in enumerate(list(L)+eorder)}
                p,x,y=found[0]
                print('gate',h,'active candidates',sorted(tuple(sorted((cv[w],cv[z]))) for w,z in C if z<n),'singles',tuple(len(ls[v]) for v in L),'window',tuple(cv[v] for v in list(range(p,p+6))+[x,y]))
            assert A['all']-before==comb(n+b-1,b)
    return A

from itertools import combinations_with_replacement
from collections import Counter
from math import comb
if __name__=='__main__':
    result=Counter()
    for n in range(9,17):
      for r in range(3,(n-2)//2+1):
        t=n-r-2
        vals=orders(t,r,0)+orders(t,r,1)
        print(t,r,*(vals[k] for k in ('all',20,21,'radial','double')),flush=True)
        result+=vals
    print(result)
    assert result['all']==426604 and result['radial']==180 and result['double']==16
