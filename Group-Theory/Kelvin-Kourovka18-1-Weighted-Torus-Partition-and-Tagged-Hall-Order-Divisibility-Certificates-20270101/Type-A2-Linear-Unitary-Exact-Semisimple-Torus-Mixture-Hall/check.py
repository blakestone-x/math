"""Exact small A2 enumeration and all-parameter arithmetic checks."""
import itertools, json, math, collections
def primes(n):
    out=[]
    p=2
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:out.append(n)
    return out
def divisors(n):return sorted(d for d in range(1,math.isqrt(n)+1) if n%d==0 for d in ({d,n//d}))
def phi(n):
    a=n
    for p in primes(n):a=a//p*(p-1)
    return a
class Field:
    def __init__(self,p,poly):
        self.p=p; self.f=len(poly); self.q=p**self.f; q=self.q
        ds=lambda x:[(x//p**i)%p for i in range(self.f)]
        enc=lambda a:sum((x%p)*p**i for i,x in enumerate(a))
        self.a=[[enc([u+v for u,v in zip(ds(x),ds(y))]) for y in range(q)]for x in range(q)]
        self.neg=[enc([-v for v in ds(x)]) for x in range(q)]
        def mul(x,y):
            a=ds(x);b=ds(y);c=[0]*(2*self.f-1)
            for i,u in enumerate(a):
                for j,v in enumerate(b):c[i+j]=(c[i+j]+u*v)%p
            for i in range(len(c)-1,self.f-1,-1):
                for j,v in enumerate(poly):c[i-self.f+j]=(c[i-self.f+j]-c[i]*v)%p
            return enc(c[:self.f])
        self.m=[[mul(x,y) for y in range(q)] for x in range(q)]
        self.inv=[0]+[next(y for y in range(1,q) if self.m[x][y]==1) for x in range(1,q)]
    def pow(self,x,n):
        y=1
        while n:
            if n&1:y=self.m[y][x]
            x=self.m[x][x];n>>=1
        return y
    def dot(self,v,w):
        a=self.a;m=self.m
        return a[a[m[v[0]][w[0]]][m[v[1]][w[1]]]][m[v[2]][w[2]]]
    def cross(self,v,w):
        a=self.a;m=self.m;n=self.neg
        return tuple(a[m[v[i]][w[j]]][n[m[v[j]][w[i]]]] for i,j in [(1,2),(2,0),(0,1)])
    def mm(self,x,y):
        a=self.a;m=self.m
        return tuple(a[a[m[x[i]][y[j]]][m[x[i+1]][y[j+3]]]][m[x[i+2]][y[j+6]]] for i in (0,3,6) for j in range(3))
    def mpow(self,x,n):
        v=(1,0,0,0,1,0,0,0,1)
        while n:
            if n&1:v=self.mm(v,x)
            n>>=1
            if n:x=self.mm(x,x)
        return v
def colmat(v,w,z):return tuple(x for i in range(3) for x in (v[i],w[i],z[i]))
def matrices(q,unitary):
    p=2 if q%2==0 else 3
    poly=({2:[1],3:[1],4:[1,1]} if not unitary else {2:[1,1],3:[1,0],4:[1,1,0,0]})[q]
    F=Field(p,poly); vals=list(itertools.product(range(F.q),repeat=3))
    if not unitary:
        for v in vals[1:]:
            for w in vals:
                c=F.cross(v,w)
                if not any(c):continue
                j=next(i for i,x in enumerate(c) if x)
                other=[i for i in range(3) if i!=j]
                for x,y in itertools.product(range(q),repeat=2):
                    z=[0]*3;z[other[0]]=x;z[other[1]]=y
                    base=F.dot(c,z)
                    z[j]=F.m[F.inv[c[j]]][F.a[1][F.neg[base]]]
                    yield F,colmat(v,w,z)
    else:
        conj=[F.pow(x,q) for x in range(F.q)]
        vecs=[v for v in vals if F.dot(v,tuple(conj[x] for x in v))==1]
        for v in vecs:
            vc=tuple(conj[x] for x in v)
            for w in vecs:
                if F.dot(vc,w)!=0:continue
                z=tuple(conj[x] for x in F.cross(v,w))
                assert F.dot(v,tuple(conj[x] for x in z))==0 and F.dot(w,tuple(conj[x] for x in z))==0
                assert F.dot(z,tuple(conj[x] for x in z))==1 and F.dot(F.cross(v,w),z)==1
                yield F,colmat(v,w,z)
def scalar(M):return M[0]==M[4]==M[8] and not any(M[i] for i in (1,2,3,5,6,7))
def counts(q,unitary):
    e=-1 if unitary else 1
    n=q**3*(q-e)**2*(q+e)*(q*q+e*q+1);d=math.gcd(3,q-e)
    c=collections.Counter();tot=0
    # Only projective orders needed; use order divides N/d.
    h=n//d; ps=primes(h)
    for F,g in matrices(q,unitary):
        o=h
        for p in ps:
            while o%p==0 and scalar(F.mpow(g,o//p)):o//=p
        c[o]+=1;tot+=1
    assert tot==n,(q,unitary,tot,n)
    assert all(x%d==0 for x in c.values())
    cc={o:x//d for o,x in c.items()}
    assert sum(cc.values())==h and cc[1]==1
    return h,cc
def hall(n,c):
    ds=divisors(n); src=0;left={o:i+1 for i,o in enumerate(c)};right={v:i+1+len(c) for i,v in enumerate(ds)};sink=1+len(c)+len(ds);g=[[]for _ in range(sink+1)]
    def add(u,v,k):
        g[u].append([v,k,len(g[v])]);g[v].append([u,0,len(g[u])-1])
    for o,k in c.items():
        add(src,left[o],k)
        for v in ds:
            if v%o==0:add(left[o],right[v],n)
    for v in ds:add(right[v],sink,phi(v))
    flow=0
    while True:
        level=[-1]*len(g);level[0]=0;qu=collections.deque([0])
        while qu:
            u=qu.popleft()
            for v,k,_ in g[u]:
                if k and level[v]<0:level[v]=level[u]+1;qu.append(v)
        if level[sink]<0:break
        it=[0]*len(g)
        def dfs(u,f):
            if u==sink:return f
            while it[u]<len(g[u]):
                ed=g[u][it[u]]; v,k,b=ed
                if k and level[v]==level[u]+1:
                    d=dfs(v,min(f,k))
                    if d:ed[1]-=d;g[v][b][1]+=d;return d
                it[u]+=1
            return 0
        while True:
            d=dfs(0,n)
            if not d:break
            flow+=d
    assert flow==n,(n,flow)
    return flow
def parameter_checks():
    checks=0
    for q in range(2,4097):
        ps=primes(q)
        if len(ps)!=1:continue
        p=ps[0];s0=2 if p==2 else 1
        for e in [1,-1]:
            if q==2 and e==-1:continue
            d=math.gcd(3,q-e);m=q-e;P=q**3;K=m*m*(q+e)*(q*q+e*q+1)//d
            h2=(q*q-1)//d;h3=(q*q+e*q+1)//d
            assert math.gcd(h2,h3)==1 and K==d*m*h2*h3
            L=d*m; missing=[x for x in primes(L) if h2*h3%x]
            if missing:
                assert missing==[3] and L%9==0 and L%27!=0
                assert q*(q+e)*(q*q+e*q+1)>=24*s0
            if q==2 and e==1:assert P>=2*s0 and P>=3*s0 and L==1
            elif q==4 and e==1:assert P*min(h2,h3)>=3*s0*(min(h2,h3)+1)
            elif q==4 and e==-1:assert q==2*s0 and L==5 and K==975 and q*K*4>=6*s0*(L-1)*25
            else:
                hm=min(h2,h3)
                assert q*hm>=2*s0*(hm+1)
                assert P*hm>=3*s0*(hm+1)
            checks+=1
    return checks
if __name__=='__main__':
    out={'parameter_checks_prime_powers_through_4096':parameter_checks(),'small_projective_groups':[]}
    for q in (2,3,4):
        for unitary in (False,True):
            n,c=counts(q,unitary)
            out['small_projective_groups'].append({'q':q,'unitary':unitary,'order':n,'orders':dict(sorted(c.items())),'max_flow':hall(n,c)})
    print(json.dumps(out,indent=2,sort_keys=True))
