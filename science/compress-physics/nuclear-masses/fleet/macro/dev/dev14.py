from dev9 import *
b = dict(Q='1.75', QS='2.5')
O1 = '''

def order(n):
    return sorted(range(len(n)), key=lambda i: n[i][0] % 2 + n[i][1] % 2)
'''
O2 = '''

def order(n):
    return sorted(range(len(n)), key=lambda i: (n[i][0] + n[i][1]) % 2)
'''
O3 = '''

def order(n):
    return sorted(range(len(n)), key=lambda i: n[i][0] % 2 * 2 + n[i][1] % 2)
'''
for t, o in (('o1', O1), ('o2', O2), ('o3', O3)):
    run(t, TS % dict(base, F=', '.join(S4), **b) + o)
