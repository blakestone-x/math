import CDResidual

#check CDResidual.psi_constant
#print axioms CDResidual.psi_constant
#check CDResidual.psi_d
#print axioms CDResidual.psi_d
#check CDResidual.psi_c
#print axioms CDResidual.psi_c
#check CDResidual.psi_step
#print axioms CDResidual.psi_step
#check CDResidual.iterRes_eval
#print axioms CDResidual.iterRes_eval
#check CDResidual.iterDec_psi
#print axioms CDResidual.iterDec_psi
#check CDResidual.decode_psi
#print axioms CDResidual.decode_psi
#check CDResidual.psi_injective
#print axioms CDResidual.psi_injective
#check CDResidual.run_add
#print axioms CDResidual.run_add
#check CDResidual.run_neg
#print axioms CDResidual.run_neg
#check CDResidual.run_zero
#print axioms CDResidual.run_zero
#check CDResidual.state_add
#print axioms CDResidual.state_add
#check CDResidual.state_neg
#print axioms CDResidual.state_neg
#check CDResidual.state_zero
#print axioms CDResidual.state_zero
#check CDResidual.state_res
#print axioms CDResidual.state_res
#check CDResidual.prependY_add
#print axioms CDResidual.prependY_add
#check CDResidual.prependY_neg
#print axioms CDResidual.prependY_neg
#check CDResidual.prependY_zero
#print axioms CDResidual.prependY_zero
#check CDResidual.pair_res_x
#print axioms CDResidual.pair_res_x
#check CDResidual.pair_res_y
#print axioms CDResidual.pair_res_y
#check CDResidual.pair_decD
#print axioms CDResidual.pair_decD
#check CDResidual.pair_decC
#print axioms CDResidual.pair_decC
#check CDResidual.pair_step
#print axioms CDResidual.pair_step
#check CDResidual.pair_constant
#print axioms CDResidual.pair_constant
#check CDResidual.pair_initial
#print axioms CDResidual.pair_initial
#check CDResidual.decoder_run
#print axioms CDResidual.decoder_run
#check CDResidual.decoder_recognizes
#print axioms CDResidual.decoder_recognizes
#check CDResidual.decoder_correct
#print axioms CDResidual.decoder_correct
#check CDResidual.decoder_dimension
#print axioms CDResidual.decoder_dimension
#check CDResidual.res_psi_x
#print axioms CDResidual.res_psi_x
#check CDResidual.res_psi_y
#print axioms CDResidual.res_psi_y
#check CDResidual.encode_add
#print axioms CDResidual.encode_add
#check CDResidual.encode_smul
#print axioms CDResidual.encode_smul
#check CDResidual.psi_add
#print axioms CDResidual.psi_add
#check CDResidual.psi_smul
#print axioms CDResidual.psi_smul
#check CDResidual.psi_neg
#print axioms CDResidual.psi_neg
#check CDResidual.psi_zero
#print axioms CDResidual.psi_zero
#check CDResidual.run_smul
#print axioms CDResidual.run_smul
#check CDResidual.state_smul
#print axioms CDResidual.state_smul
#check CDResidual.triple_step
#print axioms CDResidual.triple_step
#check CDResidual.triple_constant
#print axioms CDResidual.triple_constant
#check CDResidual.triple_initial
#print axioms CDResidual.triple_initial
#check CDResidual.encoder_run
#print axioms CDResidual.encoder_run
#check CDResidual.encoder_correct
#print axioms CDResidual.encoder_correct
#check CDResidual.encoder_dimension
#print axioms CDResidual.encoder_dimension
#check CDResidual.membership_iff
#print axioms CDResidual.membership_iff
#check CDResidual.run_append
#print axioms CDResidual.run_append
#check CDResidual.run_mem_reach
#print axioms CDResidual.run_mem_reach
#check CDResidual.reachable_init
#print axioms CDResidual.reachable_init
#check CDResidual.reach_mono
#print axioms CDResidual.reach_mono
#check CDResidual.reach_step
#print axioms CDResidual.reach_step
#check CDResidual.stabilized
#print axioms CDResidual.stabilized
#check CDResidual.stabilizes_before
#print axioms CDResidual.stabilizes_before
#check CDResidual.zero_test
#print axioms CDResidual.zero_test
#check CDResidual.finite_distinguishing_word
#print axioms CDResidual.finite_distinguishing_word
#check CDResidual.difference_run
#print axioms CDResidual.difference_run
#check CDResidual.difference_recognizes
#print axioms CDResidual.difference_recognizes
#check CDResidual.difference_dimension
#print axioms CDResidual.difference_dimension
#check CDResidual.finite_equality
#print axioms CDResidual.finite_equality
#check CDResidual.membership_finite
#print axioms CDResidual.membership_finite
#check CDResidual.abRes_add
#print axioms CDResidual.abRes_add
#check CDResidual.abRes_sub
#print axioms CDResidual.abRes_sub
#check CDResidual.xyRes_add
#print axioms CDResidual.xyRes_add
#check CDResidual.xyRes_sub
#print axioms CDResidual.xyRes_sub
#check CDResidual.abToXY_add
#print axioms CDResidual.abToXY_add
#check CDResidual.abToXY_sub
#print axioms CDResidual.abToXY_sub
#check CDResidual.xyToAB_add
#print axioms CDResidual.xyToAB_add
#check CDResidual.xyToAB_sub
#print axioms CDResidual.xyToAB_sub
#check CDResidual.ab_res_transform
#print axioms CDResidual.ab_res_transform
#check CDResidual.xy_res_transform
#print axioms CDResidual.xy_res_transform
#check CDResidual.ab_xy_inverse
#print axioms CDResidual.ab_xy_inverse
#check CDResidual.xy_ab_inverse
#print axioms CDResidual.xy_ab_inverse
#check CDResidual.ab_state
#print axioms CDResidual.ab_state
#check CDResidual.xy_state
#print axioms CDResidual.xy_state
#check CDResidual.ab_recognizes
#print axioms CDResidual.ab_recognizes
#check CDResidual.xy_recognizes
#print axioms CDResidual.xy_recognizes
#check CDResidual.source_decode
#print axioms CDResidual.source_decode
#check CDResidual.source_encode
#print axioms CDResidual.source_encode
#check CDResidual.source_psi_injective
#print axioms CDResidual.source_psi_injective
#check CDResidual.source_membership_finite
#print axioms CDResidual.source_membership_finite
#check CDResidual.xyRes_smul
#print axioms CDResidual.xyRes_smul
#check CDResidual.xyToAB_smul
#print axioms CDResidual.xyToAB_smul
#check CDResidual.xyToAB_zero
#print axioms CDResidual.xyToAB_zero
#check CDResidual.xy_prependX
#print axioms CDResidual.xy_prependX
#check CDResidual.xy_prependY
#print axioms CDResidual.xy_prependY
#check CDResidual.source_res_a
#print axioms CDResidual.source_res_a
#check CDResidual.source_res_b
#print axioms CDResidual.source_res_b
#check CDResidual.source_parser
#print axioms CDResidual.source_parser
#check CDResidual.source_recognizable_equivalence
#print axioms CDResidual.source_recognizable_equivalence
