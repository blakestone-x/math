"""Adversarial endpoint tests for the symmetric fixed-witness interval."""

from fractions import Fraction as F
from independent_interval_review import dual_integrals_and_lambda, primal_endpoint_lower


def gap_at(delta):
    I, J, lam = dual_integrals_and_lambda()
    upper = (J + F(1, 2) * (F(1000) + delta)**2 * lam) / I**2
    lower = primal_endpoint_lower(F(1000) - delta)[0]
    return lower - upper


def main():
    tests = [F(35, 10000), F(36, 10000), F(362, 100000)]
    signs = []
    for delta in tests:
        gap = gap_at(delta)
        signs.append(gap > 0)
        print("delta", delta, "sign", "+" if gap > 0 else "-",
              "decimal", float(gap))
    assert signs == [True, True, False]
    assert gap_at(F(35, 10000)) > F(47, 500000)
    print("PASS: claimed delta 0.0035 survives; fixed endpoint method changes")
    print("sign strictly between delta 0.00360 and 0.00362")


if __name__ == "__main__":
    main()
