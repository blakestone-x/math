"""Compare chain-ratio estimates to exact finite probabilities in three 4D models."""
from collections import defaultdict
from pathlib import Path
import csv, math,statistics
from math import lgamma,log,exp,pi,comb
def loglor(k,d):
    def logc(j):
        return lgamma(d*(j+1))+(d-1)/2*log(pi)+lgamma(d*j/2+1)-lgamma(d*j/2+1+(d-1)/2)
    return lgamma(k+1)+k*logc(1)-logc(k)-(k-1)*logc(0)
def exact(k,d):
    if d=='Lorentz':return loglor(k,4)
    if d=='product':return loglor(k,3)-lgamma(k+1)
    if d=='orthant':return -3*lgamma(k+1)
    raise ValueError(d)
def loga(k):
    return lgamma(k+1)+4*(k+1)-4*k*log(k+1)-2*log(2*pi*(k+1))
def scaled(f,k):
    return exp(2*loga(k)-loga(2*k)+f(2*k)-2*f(k))
def check():
    stores=defaultdict(dict)
    for row in csv.DictReader((Path(__file__).parent/'chains.csv').open()):
        d=row['family'];n,r,k=map(int,[row['n'],row['rep'],row['k']])
        count=float(row['chains'])
        assert 0<=count<=comb(n,k)
        if k==1:assert count==n
        stores[d,n,r][k]=count/comb(n,k)
    assert len(stores)==60 and all(len(x)==12 for x in stores.values())
    for k in range(1,50):assert abs(exact(k,'Lorentz')-(lgamma(k+1)+k*log(12)-lgamma(2*k+2)-lgamma(2*k+1)))<1e-10
    print('model, N, k, exact finite Z, sample median Z, mean Z, SD, available')
    for d,n in sorted({(d,n) for d,n,r in stores}):
        x=[data for (j,m,r),data in stores.items() if j==d and m==n]
        assert len(x)==(16 if n==16384 else 4)
        for k in (1,2,3,4,5,6):
            y=[scaled(lambda t:log(a[t]),k) if a[2*k] else 0 for a in x if a[k]]
            print('%s %5d %d  %.6f  %.6f  %.6f  %.6f %d'%(d,n,k,scaled(lambda t:exact(t,d),k),statistics.median(y),statistics.mean(y),statistics.stdev(y),len(y)))
        assert abs(statistics.mean([a[2] for a in x])-exp(exact(2,d)))<.01
    for k in (2,4,8,12,16):print('4D Lorentz P',k,exp(exact(k,'Lorentz')))
if __name__=='__main__':check()
