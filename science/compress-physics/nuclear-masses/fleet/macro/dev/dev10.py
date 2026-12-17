from dev9 import *
for qs in ('2.5', '3.0', '4.0'):
    go('k4_qs' + qs, S4, QS=qs)
go('k4_q1.75_qs2.5', S4, Q='1.75', QS='2.5')
go('k4_q2_qs2.5', S4, Q='2.0', QS='2.5')
go('k1_qs2.5', S1, QS='2.5')
