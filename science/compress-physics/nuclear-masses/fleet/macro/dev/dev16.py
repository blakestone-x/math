from dev15 import *
from dev4 import prof
B = C % dict(KN=KN, AN=' - a * b / 2')
run('e_2comp', B.replace(', (0.01, 3e4)', ''))
run('e_q1.5', B.replace('-1.75', '-1.5'))
run('e_q2', B.replace('-1.75', '-2.0'))
run('e_qs2', B.replace('-2.5', '-2.0'))
run('e_qs3', B.replace('-2.5', '-3.0'))
run('e_tail', B.replace('(0.1, 4 * s)', '(0.1, 3 * s)'))
prof('c_an_kn')
