"""Decide if a proposed rational is the limiting denominator of the digit iteration."""

from fractions import Fraction


def has_denominator_limit(a, b, candidate, base=10):
    """Test both expansions of candidate, using exact arithmetic only."""
    if min(a, b) < 1 or base < 2:
        raise ValueError("a and b must be positive and base must be at least two")
    target = Fraction(candidate)
    if not b <= target <= b + 1:
        return False
    p, q = target.as_integer_ratio()

    def matches(upper_expansion):
        remainder = p - b * q
        phase = a * q % p
        place = 1
        seen = set()
        while True:
            if upper_expansion:
                digit = max(0, (base * remainder - 1) // q)
            else:
                digit = min(base - 1, base * remainder // q)
            if place * b <= base * a * q * q:
                generated = base * a * q * place * place // (p * place - remainder)
                place *= base
            else:
                state = remainder, phase
                if state in seen:
                    return True
                seen.add(state)
                generated = base * (phase * p + a * remainder * q) // (p * p)
            if generated % base != digit:
                return False
            remainder = base * remainder - digit * q
            phase = base * phase % p

    return matches(False) or matches(True)


def direct_prefix(a, b, base, length):
    prefix = b
    place = 1
    for _ in range(length):
        digit = (base * place * place * a // prefix) % base
        place *= base
        prefix = base * prefix + digit
    return prefix, place


if __name__ == "__main__":
    for base in (2, 3, 5, 10, 16):
        comparisons = 0
        for b in range(1, 14):
            for a in range(1, b + 1):
                prefix, place = direct_prefix(a, b, base, 200)
                possibilities = {
                    Fraction(p, q) for q in range(1, 8)
                    for p in range(b * q, (b + 1) * q + 1)
                }
                for target in possibilities:
                    exact = has_denominator_limit(a, b, target, base)
                    consistent = prefix <= target * place <= prefix + 1
                    assert exact == consistent, (base, a, b, target)
                    comparisons += 1
        print(f"Base {base}: {comparisons} candidate tests agree with 200 direct digits.")
    for s in range(1, 10):
        v = 10**s - 1
        assert has_denominator_limit(2 * v - 2, 2 * v - 1, 2 * v)
    assert has_denominator_limit(1, 1, 1)
    assert not has_denominator_limit(16, 17, Fraction(35, 2))
    print("Verified nine members of the all-nines family and endpoint examples.")
