# Certified effective approximation of random palindromic length

The limiting expected number of palindrome blocks per letter for uniformly random binary words is computable, with rational finite-state capped approximants and explicit exponentially small errors. An exact 12,895,687-state computation proves 0.135634 < κ < 0.156675, improving Ravsky’s earlier interval 0.08781 to 0.2030. Not an exact closed-form value.

- [Manuscript (PDF)](Ravsky-Random-Palindromic-Length-Certified-Constant-Review-2146.pdf)
- [LaTeX source](Ravsky-Random-Palindromic-Length-Certified-Constant-Review-2146.tex)
- Exact checker: install NumPy, then run `python ravsky-palindromic-random-length-finite-state-exact-checker-thin-2143.py 15`. The run requires substantial memory.

Independent internal mathematical and code review passed. The computation was run by its author; the separate reviewer inspected the code without replaying the entire 13-million-state calculation. Final transcript matches the audited proof and exact terminal assertions. External peer review and priority remain provisional.
