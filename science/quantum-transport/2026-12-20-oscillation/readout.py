"""Check the two lead harmonics by integer intervals. Run with assertions."""
from two import C, S, Q, external, f, lam, fc, fh, hot, source, q, check
cold=C()
for i,x,J,W in external:
    m=f(i,x)+J/(lam*W)
    rho=(m-fh)/(fc-fh)
    cold-=lam*W*rho*source(q,i,x,1)

def imag(x):
    return C.raw(x.p,x.q,0,0)
check('imag hot response',imag(hot),'-.046','-.045')
check('real cold response',cold.re(),'.124','.125')
check('imag cold response',imag(cold),'.064','.065')
check('signed area',imag(hot.conj()*cold),'-.00218','-.00215')
print('both lead harmonics independent')
