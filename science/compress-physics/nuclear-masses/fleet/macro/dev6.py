from dev import *
from dev5 import TW, D2, MIX0
FL = ['Z', 'N', 'A ** (2 / 3)', 'Z * Z / A ** (1 / 3)', '(N - Z) ** 2 / A', '(N - Z) ** 2 / A ** (4 / 3)',
      'Z ** (4 / 3) / A ** (1 / 3)', 'A ** (1 / 3)', 'abs(N - Z) / A', 'Z % 2 / A ** 0.5', 'N % 2 / A ** 0.5',
      'Z % 2 * (N % 2) / A']
NM = ['Z', 'N', 'surf', 'coul', 'asym', 'sasym', 'cexch', 'curv', 'wigner', 'pairZ', 'pairN', 'oo']
base = dict(K=D2 + ' ** -1.5', RC='None', M=30, EPS='1', MIX=MIX0)
def go(tag, fl):
    return run(tag, TW % dict(base, F=', '.join(fl)))
if __name__ == '__main__':
    go('a_full', FL)
    for i in range(2, len(FL)):
        go('a_no_' + NM[i], FL[:i] + FL[i + 1:])
    go('a_plus1', FL + ['1'])
    go('a_poly', ['Z', 'N', 'Z * Z', 'N * N', 'Z * N', 'Z % 2', 'N % 2', 'Z % 2 * (N % 2)', '1'])
    go('a_pair_noA', FL[:9] + ['Z % 2', 'N % 2', 'Z % 2 * (N % 2)'])
