; 11_check_recompression. Expect SAT premises, UNSAT counterexample.
(set-option :timeout 15000)

(define-sort Bits () (Seq Bool))
(define-fun len ((x Bits)) Int (seq.len x))
(define-fun slice ((x Bits)(i Int)(k Int)) Bits (seq.extract x i k))
(define-fun nil () Bits (as seq.empty Bits))
(declare-const z Bits)
(declare-const seed Bits)

(declare-fun encode (Bits) Bits)
(declare-fun decode (Bits) Bits)
(declare-fun failure (Bits) Bool)
(declare-fun parses (Bits) Bool)
(define-fun accepted () Bool
 (and (parses z) (failure (decode z)) (= (encode (decode z)) z)))
(assert (=> (failure seed) (and (parses (encode seed)) (= (decode (encode seed)) seed))))

(check-sat)
(assert (not (and (=> (and (failure seed) (= z (encode seed))) accepted)
              (=> accepted (and (failure (decode z)) (= (encode (decode z)) z))))))
(check-sat)
