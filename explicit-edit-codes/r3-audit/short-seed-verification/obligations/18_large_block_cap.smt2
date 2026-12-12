; 18_large_block_cap. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)
(declare-const t Real)
(declare-const K Real)
(declare-const R Real)

(assert (and (>= t 2) (>= K 1) (> R K)
            (or (<= R (+ 1 (* 6 t K))) (<= R (* 2 K)))))

(check-sat)
(assert (not (<= R (+ 1 (* 6 t K)))))
(check-sat)
