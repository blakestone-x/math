"""Independent path-lift and support checks, including intermediate leaves."""
from itertools import combinations,product
from collections import Counter
def E(a,b): return tuple(sorted((a,b)))
def crosses(a,b):
    if set(a)&set(b):return True
    l,h=a
    return (l<b[0]<h)!=(l<b[1]<h)
def runs(t):
    for w in product((0,1),repeat=t-1):
        if len(set(w))<2: continue
        u=sum(a==b for a,b in zip(w,w[1:]))
        if u<=1:yield w,u
def main():
    counts=Counter()
    for a in range(8,17):
      for t in range(3,a-4):
        r=a-t-2
        for (w,p),(y,q) in product(runs(t),runs(r)):
            u=p+q
            if u>1:continue
            split=2+w.count(0)+y.count(0)
            A=[(0,split)]
            for k in w+(2,)+y:
                b,c=A[-1]
                A.append((b+(k!=1),c+(k!=0)))
            assert A[-1]==(split-1,a-1)
            D=set(A)
            assert len(D)==a-2 and all(crosses(e,f) for e,f in combinations(D,2))
            V=range(a)
            nb=[{v for v in V if E(v,i) in D} for i in V]
            gone=set()
            for i in V:
                seq=sorted(nb[i],key=lambda j:(j-i)%a)
                gone.update(seq[1:-1])
            assert len(gone)==u
            M=set()
            for e in combinations(V,2):
                if e in D:continue
                ok=True
                for d in D:
                    if crosses(e,d):continue
                    v,w1,x,z=sorted(d+e)
                    if (v,x) not in D or (w1,z) not in D:
                        ok=False;break
                if ok:M.add(e)
            assert len(M)==a-u-2
            jumps=[]
            for k in (t-1,a-3):
                edge=A[k]
                R,=set(A[k-1])&set(edge)
                W,=set(edge)-{R}
                Z,=set(A[k-1])-{R}
                N,S=(W+1)%a,(R+1)%a
                assert E(N,S) in D and len(nb[W])==1
                assert len({W,N,R,S,Z})==5
                assert sorted([W,N,R,S,Z],key=lambda h:(h-W)%a)==[W,N,R,S,Z]
                assert (Z+1)%a==W and E(Z,W) not in D|M
                assert not {E(N,Z),E(S,Z)}&D
                sides={E(W,N),E(R,S)};legs={E(W,S),E(R,N)}
                assert legs<=M and not sides&(D|M)
                assert not {W,N,R,S}&gone
                jumps.append((sides,legs,int(Z in gone)))
            s0,s1=(j[0] for j in jumps)
            assert len(s0|s1)==4 and not jumps[0][1]&jumps[1][1]
            keep=[v for v in V if v not in gone]
            for j,k in enumerate(keep):
                n=keep[j-1]
                assert (not nb[n]&nb[k])==(E(n,k) in s0|s1)
            counts['runs']+=1
            for j in (3,4):
              for i in range(20-a-j):
               for b in range(j-2-u-i):
                for absent in combinations(M,b):
                 for chosen in combinations(s0|s1,j):
                    assert len(M)-b+19-a-i+j>=20
                    full=[j for j in jumps if j[0]<=set(chosen) and not j[1]&set(absent)]
                    assert full and a-5+(19-a-2)==12
                    counts['assignments']+=1
                    counts['jump_witnesses']+=len(full)
                    counts['restored_Z']+=sum(k for s,l,k in full)
    print(sorted(counts.items()))
if __name__=='__main__':main()
