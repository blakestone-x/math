"""Pivotal diagnostics for directed ordered graphs with a prescribed start."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import e, log
from pathlib import Path
import subprocess
import tempfile


def depth(incoming, omit=-1):
    best=[0]+[-1]*(len(incoming)-1)
    for v,neighbors in enumerate(incoming[1:],1):
        if v==omit:continue
        prev=max((best[u] for u in neighbors),default=-1)
        if prev>=0:best[v]=prev+1
    return best


def exact():
    N=5
    edges=list(combinations(range(N+1),2))
    pivotal=Counter()
    replacement=Counter()
    rank_mass=Counter()
    for mask in range(1<<len(edges)):
        inc=[[] for _ in range(N+1)]
        for k,(u,v) in enumerate(edges):
            if mask>>k&1:inc[v].append(u)
        d=depth(inc)
        H=max(d)
        tail=[0]*(N+1)
        for v in range(N,0,-1):
            for u in inc[v]:
                tail[u]=max(tail[u],1+tail[v])
        for i in range(1,N+1):
            # Every avoiding path lies entirely before i, or crosses over it.
            avoid=max(d[:i])
            for v in range(i+1,N+1):
                for u in inc[v]:
                    if u<i and d[u]>=0:avoid=max(avoid,d[u]+1+tail[v])
            assert avoid==max(depth(inc,i))
            if H<=avoid:continue
            ranking=sorted((u for u in range(i) if d[u]>=0),key=lambda u:-d[u])
            rank=min(k for k,u in enumerate(ranking,1) if u in inc[i])
            for h in range(avoid+1,H+1):
                pivotal[i,h]+=1
                # Likelihood ratio of column i at p=3/4 vs q=1/2.
                replacement[i,h]+=F(3**len(inc[i]), 2**i)
                rank_mass[i,h]+=F(1,2**(rank-1))
    for h in range(1,N+1):
        for i in range(1,N+1):
            assert pivotal[i,h]==pivotal[1,h]>0
            assert replacement[i,h]==F(3,2)*rank_mass[i,h]
            assert replacement[i,h]*pivotal[i,h]==replacement[1,h]*rank_mass[i,h]
    print('Every six-vertex graph: 163840 direct deletions match the cut rule.')
    print('Equal pivotal frequencies and the conditional rank identity: 25 exact tests.')


CPP=r"""
#include <algorithm>
#include <cmath>
#include <iostream>
#include <random>
#include <vector>
int main(){
  int n,den,j,trials;
  std::mt19937_64 rng(71704122026ULL);
  while(std::cin>>n>>den>>j>>trials){
    if(!(n<=100000&&n>=j&&j>0&&den>=2&&den<=10000&&trials>0))return 2;
    double c=1/std::log1p(-1./den);
    auto jump=[&](){return 1+int(std::log(((rng()>>12)+.5)*0x1.0p-52)*c);};
    std::vector<int> first(n+2),d(n+1),r(n+1),start(n+1),pred;
    pred.reserve(int(1.1*n*(n+1)/den/2));
    for(int trial=0;trial<trials;++trial){
      d[0]=0;pred.clear();
      int earliest=n+1;
      for(int v=1;v<=n;++v){
        first[v]=int(pred.size());d[v]=-1;
        for(int u=jump()-1;u<v;u+=jump()) {
          if(d[u]<0)continue;
          pred.push_back(u);
          d[v]=std::max(d[v],1+d[u]);
        }
        if(d[v]>=j)earliest=std::min(earliest,v);
      }
      if(earliest==n+1){std::cout<<-1<<' ';continue;}
      first[n+1]=int(pred.size());
      std::fill(r.begin(),r.end(),0);
      std::fill(start.begin(),start.end(),0);
      for(int v=n;v>=1;--v){
        int left=v;
        for(int k=first[v];k<first[v+1];++k){
          int u=pred[k];r[u]=std::max(r[u],1+r[v]);
          if(d[u]+1+r[v]>=j)left=std::min(left,u);
        }
        if(left<v)start[left]=std::max(start[left],v);
      }
      // A slot i < earliest+1 is avoidable iff a good edge jumps over i.
      int reach=0,piv=0;
      for(int i=1;i<=earliest;++i){
        reach=std::max(reach,start[i-1]);
        if(reach<=i)++piv;
      }
      if(piv<0||piv>j)return 3;
      std::cout<<piv<<' ';
    }
    std::cout<<'\n';
  }
}
"""


def simulate():
    cases=[]
    for den,trials in [(50,3000),(200,900),(1000,240)]:
        j=round((log(den)/.8)**2)
        n=round((j+1.5*log(j)+3.3)*den/e)
        cases.append((n,den,j,trials))
    data=''.join('%d %d %d %d\n'%v for v in cases)
    with tempfile.TemporaryDirectory() as d:
        exe=Path(d)/'pivotal'
        subprocess.run(['g++','-std=c++17','-O3','-x','c++','-','-o',str(exe)],input=CPP,text=True,check=True)
        out=subprocess.run([str(exe)],input=data,text=True,capture_output=True,check=True).stdout
    print('Independent-edge simulations with b≈0.8 and x≈3.3. Counts among successes.')
    print('arrivals 1/q target trials successes P/j<=.2 .2<P/j<.8 P/j>=.8')
    for trial,line in zip(cases,out.splitlines(),strict=True):
        n,den,j,trials=trial
        values=list(map(int,line.split()))
        assert len(values)==trials and all(-1<=t<=j for t in values)
        good=[p for p in values if p>=0]
        lo=sum(5*p<=j for p in good)
        hi=sum(5*p>=4*j for p in good)
        print(*trial,len(good),lo,len(good)-lo-hi,hi)
    print('Thresholds probe finite graphs. These counts cannot prove a limiting law.')


if __name__=='__main__':
    if not __debug__:raise SystemExit('Assertions must be enabled')
    exact()
    simulate()
