from dev import *
D2 = '((X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2)'
for p in ('1', '1.5', '2', '3'):
    run('l6_p%s' % p, TL % dict(F=F6 % (), K=D2 + ' ** -%s' % p, RC='None', S1=1, S2=4))
for p in ('1', '1.5', '2'):
    run('lB_p%s' % p, TL % dict(F=FB % (), K=D2 + ' ** -%s' % p, RC='None', S1=1, S2=4))
for h in ('8', '20', '50'):
    run('l6_g%s' % h, TL % dict(F=F6 % (), K='np.exp(-' + D2 + ' / %s)' % h, RC='None', S1=1, S2=4))
