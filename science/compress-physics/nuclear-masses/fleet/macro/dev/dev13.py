from dev9 import *
b = dict(Q='1.75', QS='2.5')
KN = ['abs(N - 50)', 'abs(N - 82)', 'abs(N - 126)', 'abs(Z - 50)', 'abs(Z - 82)']
go('f_kinks', S4 + KN, **b)
go('f_kinks2', S4 + KN + ['abs(N - 28)', 'abs(Z - 28)', 'abs(N - 20)', 'abs(Z - 20)'], **b)
TA = TS.replace('d = (X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2', 'd = (X[:, 0] - Z) ** 2 + (X[:, 1] - N) ** 2 + %(AN)s * (X[:, 0] - Z) * (X[:, 1] - N)')
for an in ('1', '-1', '0.5', '-0.5'):
    run('an' + an, TA % dict(base, F=', '.join(S4), AN=an, **b))
