"""B = 16 using each of the two existing independent form tests."""
import gaps
import gap_crosscheck

if not __debug__:
    raise RuntimeError("Run with assertions enabled")
gaps.run(4, 16, 6, 1000030, (759, 256, 2002379, 2002346))
gap_crosscheck.run(4, 16, 6, 1000030, 2002346, 2002379)
