"""Run both independent enumerations and compare every residual D."""
from runpy import run_path

if not __debug__:
    raise RuntimeError('enable assertions')
a = run_path('norms.py')['census']()
b = run_path('factors.py')['census']()
assert a == b
print('exact list comparison passed')
