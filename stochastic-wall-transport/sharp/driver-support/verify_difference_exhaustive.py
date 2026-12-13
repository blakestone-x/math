"""Exhaustively compare difference-set and direct sum collisions for shell 32."""

from certificate import SHELLS, TWO, brute_sum_collision, collision


def main():
    checked = 0
    for other in SHELLS[1:]:
        for support_a in TWO[32]:
            for support_b in TWO[other]:
                assert collision(support_a, support_b) == brute_sum_collision(
                    support_a, support_b)
                checked += 1
    assert checked == 1_161_405
    print("exhaustive shell-32 support-pair comparisons", checked)


if __name__ == "__main__":
    main()
