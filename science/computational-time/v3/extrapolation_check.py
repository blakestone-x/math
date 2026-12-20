"""High-precision checks of polynomial cancellation and bias on known laws."""
import mpmath as m
m.mp.dps=110
g=m.loggamma
def lor(k,d):
    def logc(j):
        return g(d*(j+1))+(d-1)/2*m.log(m.pi)+g(d*j/2+1)-g(d*j/2+1+(d-1)/2)
    return g(k+1)+k*logc(1)-logc(k)-(k-1)*logc(0)
def a(k):return g(k+1)+4*(k+1)-4*k*m.log(k+1)-2*m.log(2*m.pi*(k+1))
def z(p,k):return m.exp(2*a(k)-a(2*k)+p(2*k)-2*p(k))
for count in (2,3,4,6,8,12):
    M=32*count**4
    ks=[int(m.ceil(2*M/(1+m.cos((2*i+1)*m.pi/(2*count))))) if 2*i+1!=count else 2*M for i in range(count)]
    xs=[m.mpf(M)/k for k in ks]
    weights=[m.fprod(-y/(x-y) for y in xs if x!=y) for x in xs]
    assert len(set(xs))==count and sum(map(abs,weights))<=4*count
    assert max(ks)<=4*M*count**2+1 and min(ks)>=M
    for i in range(count):assert abs(sum(w*x**i for w,x in zip(weights,xs))-int(i==0))<m.mpf('1e-90')
    errors=[]
    for f,limit in [(lambda k:lor(k,4),2/m.pi),(lambda k:lor(k,3)-g(k+1),3*m.sqrt(3)/(2*m.pi)),(lambda k:-3*g(k+1),1)]:
        vals=[z(f,k) for k in ks]
        err=abs(sum(w*v for w,v in zip(weights,vals))-limit)
        assert err<abs(vals[0]-limit)
        errors.append(m.nstr(err,5))
    print('nodes',count,'max k',max(ks),'weight norm',m.nstr(sum(map(abs,weights)),6),'absolute errors, Lorentz/product/orthant',*errors)
