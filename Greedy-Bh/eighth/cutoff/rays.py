"""Check the formula's earlier admissibility cutoff, separately from minimality."""
from orders import basis, slope, candidate, dot, require, weights, ROWS, poly
from admissible import norm, check_sizes, exclude, carry_bound
from audit import collision

if __name__ == '__main__':
    bounds = []
    for H in range(146,746):
        check_sizes(H)
        carry_bound(H)
        A,B = slope(H),basis(H)
        E = max(sum(abs(600*b[i]-H*a[i]) for a,b in zip(A,B)) for i in range(6))
        R = norm(A)
        require(R*E<H)
        cap = 1800*R/(1-R*E/H)
        require(cap < 30)
        bounds.append((cap,H))
    print('600 rays starting at 146..745, maximum carry bound and base:',*max(bounds))
    for m in (1,2):
        tried = sum(exclude(H,m,candidate) for H in range(146,746))
        print('m',m,'carry choices (padding 100)',tried,'survivors 0')
    y = poly(145,ROWS[145][1:],4050000)
    v = collision(145,weights(145),y,1)
    require(v and dot(v,weights(145))==y)
    print('145 target',y,'one-copy coefficients',*v)
