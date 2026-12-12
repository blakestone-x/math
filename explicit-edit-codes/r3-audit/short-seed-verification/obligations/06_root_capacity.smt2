; 06_root_capacity. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const degree Int)
(declare-const p Int)
(declare-const roots Int)
(declare-const index Int)
(declare-const codeSpace Int)
(declare-const s Int)
(declare-const D Int)
(declare-const B Int)
(declare-const sSpace Int)

(assert (and (>= degree 0) (< degree p) (<= roots degree)
          (>= index 0) (< index roots) (<= p codeSpace)
          (>= s 0) (< s D) (<= D B) (<= B sSpace)))

(check-sat)
(assert (not (and (< index codeSpace) (< s sSpace))))
(check-sat)
