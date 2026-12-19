"""Check the last saddle signs using the error allowances in both proofs."""
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError('Keep assertions enabled')


def bracket(name, beta_lo, beta_hi, p0, p1, p2, reserve, error, gradient):
    lo, hi, base, left, right, r, e, g = map(
        F, (beta_lo, beta_hi, p0, p1, p2, reserve, error, gradient))
    assert 0 < lo < hi and base < left < right
    assert right-left == F('1e-11')
    charge = e + g*g/(2*F('.01'))
    margins = r-hi*(left-base)-charge, lo*(right-base)-r-charge
    assert min(margins) > 0
    print(name, "strict sign margins", *map(float, margins))


bracket("free", ".92016", ".92017", ".438541827", ".43854182825",
        ".43854182826", "1.15444678e-9", "2.1e-12", "1e-7")
bracket("matched", ".8754", ".87541", ".431622963", ".43162296413",
        ".43162296414", "9.94105515e-10", "2.6e-12", "2e-9")
