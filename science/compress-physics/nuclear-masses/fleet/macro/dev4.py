from dev import *
import numpy as np, math, csv
def prof(tag):
    p = L + '/fleet/macro/model_%s.py' % tag
    d = L + '/fleet/macro/detail_tmp.csv'
    check.score(p, d)
    rows = [tuple(map(float, r)) for r in list(csv.reader(open(d)))[1:]]
    a = np.array(rows)
    Z, N, x, sg, mu, b = a.T
    A = Z + N
    err = np.abs(x - mu)
    orc = np.log2(np.hypot(err, sg) / sg) + 2.05
    print(tag)
    print('  Arange     n   bits  oracle  excess  medErr  rmsErr  medSig')
    for lo, hi in ((1, 8), (8, 16), (16, 30), (30, 50), (50, 80), (80, 120), (120, 160), (160, 200), (200, 300)):
        k = (A >= lo) & (A < hi)
        print('  %3d-%3d %5d %7.0f %7.0f %7.0f %7.0f %7.0f %7.2f' % (lo, hi, k.sum(), b[k].sum(), orc[k].sum(),
              (b - orc)[k].sum(), np.median(err[k]), (err[k] ** 2).mean() ** 0.5, np.median(sg[k])))
    print('  total bits %.0f oracle %.0f' % (b.sum(), orc.sum()))
    i = np.argsort(-(b - orc))[:12]
    for j in i:
        print('   worst excess Z%3d N%3d err %9.1f sig %8.3f bits %5.1f oracle %5.1f' % (Z[j], N[j], err[j], sg[j], b[j], orc[j]))
if __name__ == '__main__':
    prof(sys.argv[1])
