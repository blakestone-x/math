from itertools import permutations, combinations, product
import random
def rank(rows):
    basis={}
    for x in rows:
        while x:
            k=x.bit_length()-1
            if k in basis:x^=basis[k]
            else:basis[k]=x;break
    return len(basis)
def group_A(q):
    G=list(permutations(range(q+1)))
    def step(w,i):
      v=list(w);v[i],v[i+1]=v[i+1],v[i];return tuple(v)
    return G,step,lambda w:sum(w[i]>w[j] for i in range(len(w)) for j in range(i+1,len(w)))%2
def group_B(q):
    G=[tuple(a*b for a,b in zip(w,signs)) for w in permutations(range(1,q+1)) for signs in product([-1,1],repeat=q)]
    def step(w,i):
       v=list(w)
       if i==0:v[0]=-v[0]
       else:v[i-1],v[i]=v[i],v[i-1]
       return tuple(v)
    return G,step,lambda w:(sum(x<0 for x in w)+sum(abs(w[i])>abs(w[j]) for i in range(q) for j in range(i+1,q)))%2
# Exact expected exponent e=-log2 Z from bipartition purities.
# Derive descents independently by BFS Coxeter word length.
def make_group(q,typ):
    G,step,par=(group_A(q) if typ=='A' else group_B(q))
    root=tuple(range(q+1)) if typ=='A' else tuple(range(1,q+1))
    d={root:0};todo=[root]
    for w in todo:
      for i in range(q):
        v=step(w,i)
        if v not in d:d[v]=d[w]+1;todo.append(v)
    assert len(d)==len(G)
    assert all(d[w]%2==par(w) for w in G)
    D={w:sum((d[step(w,i)]<d[w])<<i for i in range(q)) for w in G}
    ev=[w for w in G if not par(w)]
    assert len(ev)==len(G)//2
    return G,step,par,D,ev
def expected(G,D,q,p,es):
    N=len(p);ar=[0]*N
    for i,j in es:ar[i]|=1<<j;ar[j]|=1<<i
    cuts=[]
    for mask in range(1<<q):
      S=sum(1<<i for i in range(N) if (mask>>p[i])&1)
      cuts.append(rank(ar[i]&~S for i in range(N) if S>>i&1))
    total=sum(cuts[D[w]] for w in G)
    assert total%2==0
    return total//2
# Direct unsquared network quadratic Gaussian elimination, sign and exponent.
def contraction(G,step,par,ev,p,es):
    N=len(p); nv=len(ev)*N
    ix={w:k for k,w in enumerate(ev)}
    rows=[0]*nv
    for w in G:
       def ind(j):return ix[step(w,p[j]) if par(w) else w]*N+j
       for i,j in es:
          a,b=ind(i),ind(j)
          assert a!=b
          rows[a]^=1<<b;rows[b]^=1<<a
    active=(1<<nv)-1;linear=0;const=0;half_rank=0
    while active:
      i=next((j for j in range(nv) if (active>>j)&1 and rows[j]&active),None)
      if i is None:break
      js=rows[i]&active
      j=(js&-js).bit_length()-1
      active^=(1<<i)|(1<<j);half_rank+=1
      # Q=x_i x_j + x_i L_i + x_j L_j + Q_rest, add L_i L_j.
      a=rows[i]&active;b=rows[j]&active
      ai=(linear>>i)&1;bj=(linear>>j)&1
      const^=ai&bj
      linear^=(b if ai else 0)^(a if bj else 0)^(a&b)
      # symmetric polar update outer products, excluding diagonal
      rem=a|b
      while rem:
        bit=rem&-rem;k=bit.bit_length()-1;rem^=bit
        upd=(b if a&bit else 0)^(a if b&bit else 0)
        rows[k]^=upd&~bit
    if linear&active:return (0,None)
    return ((-1)**const,half_rank)
def run(q,typ):
    G,step,par,D,ev=make_group(q,typ)
    checks=0
    if q<=4:
      edges=list(combinations(range(q),2))
      for mask in range(1<<len(edges)):
        es=[e for k,e in enumerate(edges) if mask>>k&1]
        p=list(range(q))
        got=contraction(G,step,par,ev,p,es);want=expected(G,D,q,p,es)
        assert got==(1,want),(q,typ,p,es,got,want)
        checks+=1
    rng=random.Random(674+q+ord(typ))
    for k in range(24):
      N=q+2;p=list(range(q))+[rng.randrange(q) for _ in range(2)]
      es=[(i,j) for i,j in combinations(range(N),2) if rng.randrange(2)]
      got=contraction(G,step,par,ev,p,es);want=expected(G,D,q,p,es)
      assert got==(1,want),(q,typ,p,es,got,want)
      checks+=1
    print(typ+str(q),len(G),checks,'PASS',flush=True)
if __name__=='__main__':
 for typ,q in [('A',2),('A',3),('A',4),('B',2),('B',3),('B',4)]:
    run(q,typ)
