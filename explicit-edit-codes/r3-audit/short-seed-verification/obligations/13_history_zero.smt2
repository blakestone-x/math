; 13_history_zero. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)

(define-sort Bits () (Seq Bool))
(define-fun len ((x Bits)) Int (seq.len x))
(define-fun slice ((x Bits)(i Int)(k Int)) Bits (seq.extract x i k))
(define-fun nil () Bits (as seq.empty Bits))
(declare-const initial Bits)
(declare-const prev Bits)
(declare-const last Bits)
(declare-const m Int)
(declare-const S Int)
(declare-const k Int)

(declare-fun undo (Bits) Bits)
(declare-fun replay (Int Bits) Bits)
(define-fun Inv ((j Int)(z Bits)) Bool
    (and (= (len z) (- m j)) (>= (len z) S)
         (<= j (- m S)) (= (replay (- m (len z)) z) initial)))

(assert (and (= (len initial) m) (>= m S) (>= S 1) (= (replay 0 initial) initial)))

(check-sat)
(assert (not (Inv 0 initial)))
(check-sat)
