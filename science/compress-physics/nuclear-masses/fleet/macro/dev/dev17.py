from dev15 import *
B = (C % dict(KN=KN, AN=' - a * b / 2')).replace('-1.75', '-1.5').replace('(0.1, 4 * s)', '(0.1, 3 * s)')
run('g_base', B)
for rc in ('1e-12', '1e-9', '1e-7'):
    run('g_rc' + rc, B.replace('y * u)', 'y * u, %s)' % rc))
run('g_w2', B.replace('(0.9, s), (0.1, 3 * s)', '(0.8, s), (0.2, 3 * s)'))
