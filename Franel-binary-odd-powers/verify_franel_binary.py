"""Finite checks only; the all-q theorem is in franel_binary_valuation.tex."""
from math import comb


def case(q: int, r: int) -> tuple[int, int]:
    m = ((r - 1) & -(r - 1)).bit_length() - 1
    target = 3*q + m - 3
    modulus = 1 << (target + 1)
    n = (1 << q) - 1
    # Direct exact binomial rows, with powers and sum reduced modulo 2^(v+1).
    row_sum = sum(pow(comb(n, k), r, modulus) for k in range(n + 1)) % modulus
    assert row_sum == 1 << target, (q, r, target, row_sum)
    return q, target


def main() -> None:
    total = 0
    for q in range(4, 11):
        max_m = (1 << (q - 1)) - q - 1
        for m in sorted({1, 2, max_m//2, max_m}):
            for u in (1, 3, 7):
                case(q, (u << m) + 1)
                total += 1
    fifth = [case(q, 5)[1] for q in range(4, 13)]
    assert fifth == [11, 14, 17, 20, 23, 26, 29, 32, 35]
    print(f"{total} exact cutoff checks passed; fifth-power valuations q=4..12: {fifth}")


if __name__ == "__main__":
    main()
