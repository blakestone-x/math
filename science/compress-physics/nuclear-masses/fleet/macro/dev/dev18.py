from dev import *
B = open(L + '/fleet/macro/model_g_base.py').read()
run('h_soft.5', B.replace('- a * b / 2', '- a * b / 2 + 0.5'))
run('h_q1.25', B.replace('-1.5', '-1.25'))
run('h_floor', B.replace('(0.01, 3e4)', '(0.003, 3e4)'))
run('h_an1', B.replace('- a * b / 2', '- a * b'))
