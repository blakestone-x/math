"""Use the transition witness functions at heat 1.065980."""
import transition as tr
from transition import D, whole, band, direct

if not __debug__:
    raise RuntimeError("Enable assertions.")

q = D("1.065980")
v = tr.v = D("3.109922")
p = D(".372726873912")
p0 = D(".372726871912")
t,s = D(".19727311931637673"),D("-.28238240878859605")
R = q/2-p0-(t*q/2-2*whole(t)[3])-(s*(p0-q)-whole(s)[3])
print("reference residual upper test", R, flush=True)
assert R < D("-7e-10")
lo = D(".3360210161232717")
hi = D("3.6158972193818157")
i0,q0,c0 = band(lo,hi,direct)
reserve = q/2-p-c0
for T,t,d,lower,upper,i,u in [
    (2,".1586534108062926",".11158771579811089",v+lo,v+hi,p/v-i0,q-q0),
    (1,"-.2597759481324215","-.17779311882804327",v+2*lo,v+2*hi,-p/v+i0,p-q+q0-v*i0)]:
    t,d = D(t),D(d)
    all_moments = whole(t,d)
    cut = band(lower,upper,lambda x:tr.sample(x,t,d))
    n,h,c,_ = [x-y for x,y in zip(all_moments,cut)]
    reserve -= T*c
    errors = n-i/T,h-u/T**2
    print("Contact",T,"dimensionless errors",*errors,flush=True)
    assert max(map(abs,errors)) < D("1e-12")
print("Uncorrected entropy reserve",reserve)
assert reserve > D("4.6e-9")
