"""Exact regression for the directed-Wiener cactus cycle and block DP.
All distances to unreachable vertices are zero. No floating arithmetic."""
from itertools import product
from collections import deque
import random

ZERO=(0,0,0,0)
def keep(tab,key,w):
    tab[key]=min(tab.get(key,10**99),w)
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def profile(i,o,a,b): return i+1,o+1,a,b
def start(s,pos):
    a,b,aa,bb=profile(*s)
    return (a,aa,pos*a,b,bb,pos*b)
def step(ag,s,j,sgn):
    a,aa,ia,b,bb,ib=ag
    x,y,xx,yy=profile(*s)
    cost=y*aa+yy*a+y*(j*a-ia) if sgn==1 else x*bb+xx*b+x*(j*b-ib)
    return (a+x,aa+xx,ia+j*x,b+y,bb+yy,ib+j*y),cost
def parent_step(out,ag,s,j,sgn,rootpos,runstart):
    a,aa,ia,b,bb,ib=ag
    x,y,xx,yy=profile(*s)
    if j==rootpos:
        return add(out,(a,0,aa+j*a-ia,0) if sgn==1 else (0,b,0,bb+j*b-ib))
    if runstart<=rootpos<j:
        d=j-rootpos
        return add(out,(0,y,0,yy+d*y) if sgn==1 else (x,0,xx+d*x,0))
    return out

def multi_cycle(tabs,root):
    L=len(tabs)
    ans={}
    for s in range(L):
      if s==root: continue
      seq=[(s+j)%L for j in range(L+1)]
      rr=seq.index(root)
      for ss,ws in tabs[s].items():
        # key: current state, sign, truncated internal switches, run start, aggregates, parent state
        D={(ss,1,0,0,start(ss,0),ZERO):ws}
        for j in range(1,L+1):
          E={}
          opts={ss:0} if j==L else tabs[seq[j]]
          for (prev,old,nchanges,rs,ag,out),val in D.items():
            signs=(1,) if j==1 else (-1,1)
            if j==L: signs=(-1,)
            for sign in signs:
              changed=int(sign!=old)
              nrs=j-1 if changed else rs
              nag=start(prev,j-1) if changed else ag
              nc=min(3,nchanges+changed)
              for state,cost in opts.items():
                newout=parent_step(out,nag,state,j,sign,rr,nrs)
                newag,inc=step(nag,state,j,sign)
                keep(E,(state,sign,nc,nrs,newag,newout),val+cost+inc)
          D=E
        for (st,sign,num,rs,ag,out),v in D.items():
          if num>=3 and sign==-1: keep(ans,out,v)
    return ans
def path_dp(seq,tabs,root,ss,tt):
    L=len(seq)
    rr=seq.index(root) if root in seq else -1
    D={(start(ss,0),ZERO):0}
    for j in range(1,L):
      E={}
      opts={tt:0} if j==L-1 else tabs[seq[j]]
      for (ag,out),val in D.items():
        for s,cost in opts.items():
          newout=parent_step(out,ag,s,j,1,rr,0)
          newag,inc=step(ag,s,j,1)
          keep(E,(newag,newout),val+cost+inc)
      D=E
    ans={}
    for (ag,out),v in D.items():keep(ans,out,v)
    return ans
def two_cycle(tabs,root):
    L=len(tabs);ans={}
    for s in range(L):
      for t in range(L):
        if s==t:continue
        p=[(s+j)%L for j in range((t-s)%L+1)]
        q=[(s-j)%L for j in range((s-t)%L+1)]
        d=max(len(p),len(q))-1
        for ss,vs in tabs[s].items():
          for tt,vt in tabs[t].items():
            a,b,aa,bb=profile(*ss)
            x,y,xx,yy=profile(*tt)
            subtract=y*aa+a*yy+a*y*d
            corr=(0,y,0,yy+d*y) if root==s else (a,0,aa+d*a,0) if root==t else ZERO
            R=path_dp(p,tabs,root,ss,tt);Q=path_dp(q,tabs,root,ss,tt)
            for r,u in R.items():
              for qv,v in Q.items():
                key=tuple(x+y-z for x,y,z in zip(r,qv,corr))
                keep(ans,key,u+v+vs+vt-subtract)
    return ans
def cycle(tabs,root):
    ans=multi_cycle(tabs,root)
    for key,v in two_cycle(tabs,root).items():keep(ans,key,v)
    return ans
def distances(n,E,sgns):
    adj=[[] for _ in range(n)]
    for (u,v),s in zip(E,sgns):
        if s==-1:u,v=v,u
        adj[u].append(v)
    D=[]
    for x in range(n):
        d=[-1]*n;d[x]=0;q=deque([x])
        while q:
            u=q.popleft()
            for v in adj[u]:
                if d[v]<0:d[v]=d[u]+1;q.append(v)
        D.append(d)
    return D
def brute_cycle(tabs,root):
    n=len(tabs);E=[(i,(i+1)%n) for i in range(n)];ans={}
    for sgns in product((-1,1),repeat=n):
      if all(s==sgns[0] for s in sgns):continue
      D=distances(n,E,sgns)
      for states in product(*[list(t.items()) for t in tabs]):
        P=[profile(*s) for s,w in states];W=sum(w for s,w in states)
        I=O=A=B=0
        for i,(a,b,aa,bb) in enumerate(P):
          if i!=root:
            d=D[i][root]
            if d>0:I+=a;A+=aa+a*d
            d=D[root][i]
            if d>0:O+=b;B+=bb+b*d
          for j,(x,y,xx,yy) in enumerate(P):
            if i==j:continue
            d=D[i][j]
            if d>0:W+=aa*y+a*yy+a*y*d
        keep(ans,(I,O,A,B),W)
    return ans

def merge(t1,t2):
    out={}
    for (i,o,a,b),w in t1.items():
      for (j,p,c,d),v in t2.items():
        keep(out,(i+j,o+p,a+c,b+d),w+v+a*p+i*d+c*o+j*b)
    return out
def bridge(tab):
    ans={}
    for s,w in tab.items():
      a,b,aa,bb=profile(*s)
      keep(ans,(a,0,aa+a,0),w+aa+a)
      keep(ans,(0,b,0,bb+b),w+bb+b)
    return ans
def graphdp(n,blocks):
    attached=[[] for _ in range(n)]
    for block in blocks:attached[block[0]].append(block)
    def visit(v):
      T={ZERO:0}
      for block in attached[v]:
        if len(block)==2:B=bridge(visit(block[1]))
        else:B=cycle([{ZERO:0}]+[visit(x) for x in block[1:]],0)
        T=merge(T,B)
      return T
    return min(visit(0).values())
def graphbrute(n,blocks):
    E=[]
    for b in blocks:
      E.extend([(b[0],b[1])] if len(b)==2 else [(b[i],b[(i+1)%len(b)]) for i in range(len(b))])
    best=10**99
    for sgns in product((-1,1),repeat=len(E)):
        D=distances(n,E,sgns)
        best=min(best,sum(max(d,0) for row in D for d in row))
    return best

def main():
    R=random.Random(1356);profiles=0;states=0
    for n in range(3,8):
      for _ in range(15):
        root=R.randrange(n);tabs=[]
        for i in range(n):
          if i==root:tabs.append({ZERO:0});continue
          tab={ZERO:R.randrange(9)}
          for _ in range(R.randrange(1,3)):
            a,b=R.randrange(3),R.randrange(3)
            tab[(a,b,a*R.randrange(1,4),b*R.randrange(1,4))]=R.randrange(30)
          tabs.append(tab)
        b=brute_cycle(tabs,root);a=cycle(tabs,root)
        assert a==b,(n,root,tabs,set(a.items())^set(b.items()))
        profiles+=1;states+=len(a)
    graphs=0
    for _ in range(100):
      blocks=[];n=1
      while n<8:
        k=R.randrange(1,min(3,9-n)+1);r=R.randrange(n)
        blocks.append([r]+list(range(n,n+k)));n+=k
      a=graphdp(n,blocks);b=graphbrute(n,blocks);assert a==b,(blocks,a,b)
      graphs+=1
    print('PASS',profiles,'independent arbitrary cycle profiles,',states,'exact state minima,',graphs,'whole cactus graphs vs brute-force all orientations')
if __name__=='__main__':main()
