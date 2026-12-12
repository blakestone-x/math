"""Exact checks: literal cuts, weighted partitions, and central frequencies."""
from collections import Counter
from math import comb
from pathlib import Path
from hashlib import sha256
import sys

A = [1,1,1,4,25,36,226,540,4977,15214,65326,251868,1055134,3160782,
     11411142,51819654,242161953,867502096,3418532524,13471844760,53750758230,
     203470719960,860702198038,3393685679510,13261576983342,49983773761386,
     190475021461804,771054765061630,2941622334318070,11845414030502580]

def cut(N):
    if not N: return [1]
    row = [0]*(N+1)
    for mask in range(1<<(N-1)):
        C=Counter()
        last=0
        for j in range(1,N+1):
            if j==N or mask>>(j-1)&1:
                C[j-last]+=1
                last=j
        row[sum(set(C.values()))]+=1
    return row

def weighted(N):
    row=[0]*(N+1)
    def visit(n,top,L,w,used,s):
        if n==0:
            row[s]+=w
            return
        for j in range(1,min(top,n)+1):
            if j==1:
                row[s+(0 if used>>n&1 else n)]+=w*comb(L+n,n)
                continue
            for m in range(1,n//j+1):
                visit(n-j*m,j-1,L+m,w*comb(L+m,m),used|1<<m,
                      s+(0 if used>>m&1 else m))
    visit(N,N,0,1,0,0)
    return row

table={}
if len(sys.argv)>1:
    path=Path(sys.argv[1])
    for line in path.read_text().splitlines():
        if not line.strip() or line.startswith('#'): continue
        i,v=map(int,line.split())
        table[i]=v
    print('A400483 optional source SHA256',sha256(path.read_bytes()).hexdigest())
count=0
for N in range(59):
    row=weighted(N)
    assert sum(row)==1<<max(0,N-1)
    if N<=16: assert row==cut(N)
    if N%2==0: assert row[N//2]==A[N//2]
    if table:
        for j,v in enumerate(row):
            assert table[N*(N+1)//2+j]==v
            count+=1
print('PASS: weighted row totals N=0..58, literal cuts N=0..16, A403228 n=0..29')
if table: print('PASS: all',count,'A400483 cells through N=58')
