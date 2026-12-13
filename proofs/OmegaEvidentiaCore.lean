/-
  SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
  Mechanically emitted from canonical .espec by evidentia_frontend.
  0 sorry, 0 native_decide, zero Mathlib.
-/

namespace OmegaEvidentiaCore

def logicGatedAction (drugPresent : Bool) (tumorMarker : Bool) : Bool := (drugPresent && tumorMarker)
def netHillFlux (growth : Int) (leak : Int) (kill : Int) : Int := ((growth + leak) - kill)

theorem core_imp_id (P : Prop) (h : P) : P := h
theorem core_const_k (A : Prop) (B : Prop) (ha : A) (hb : B) : A := by let _ := hb; exact ha
theorem core_imp_comp (A : Prop) (B : Prop) (C : Prop) (f : (B -> C)) (g : (A -> B)) (a : A) : C := f (g a)
theorem bool_not_not (b : Bool) : ((!(!b)) = b) := by cases b <;> rfl
theorem bool_and_false (b : Bool) : ((b && false) = false) := by cases b <;> rfl
theorem nat_su3_q4_det : (((6 ^ 4) * (8 ^ 2)) = 82944) := rfl
theorem nat_su3_q3_kirchhoff : ((8 * 384) = 3072) := rfl
theorem nat_su3_omgw_mtu_bound : (816 <= 1440) := by omega
theorem interval_width_nonneg (lo : Int) (hi : Int) (T : Int) (h1 : (lo <= T)) (h2 : (T <= hi)) : (lo <= hi) := by let _ := h1; let _ := h2; omega
theorem interval_crossing_law (lo : Int) (hi : Int) (T : Int) (h1 : (lo <= T)) (h2 : (T <= hi)) : ((lo <= T) /\ (T <= hi)) := ⟨h1, h2⟩
theorem interval_strict_contraction (lo : Int) (hi : Int) (h1 : (lo <= hi)) (h2 : (hi <= (-1))) : (lo < 0) := by let _ := h1; let _ := h2; omega
theorem cure_v2_and_gate_sparing (drugPresent : Bool) : ((logicGatedAction drugPresent false) = false) := by cases drugPresent <;> rfl
theorem cure_v2_selectivity_margin (tumorEff : Int) (normalEff : Int) (margin : Int) (h1 : ((normalEff - tumorEff) >= margin)) (h2 : (margin >= 2)) : (normalEff >= tumorEff) := by let _ := h1; let _ := h2; omega
theorem cure_v2_open_world_delta_bypass (covered : Int) (bypass : Int) (total : Int) (h1 : (covered >= 0)) (h2 : (bypass >= 0)) (h3 : ((covered + bypass) <= total)) : (covered <= total) := by let _ := h1; let _ := h2; let _ := h3; omega
theorem cure_v2_hill_flux_contraction (growth : Int) (leak : Int) (kill : Int) (h1 : ((growth + leak) < kill)) : ((netHillFlux growth leak kill) < 0) := by let _ := h1; dsimp [netHillFlux]; omega
theorem cure_v2_adaptive_mutation_bound (burden : Int) (mutRate : Int) (cap : Int) (h1 : (burden >= 0)) (h2 : (mutRate >= 0)) (h3 : ((burden + mutRate) <= cap)) : (burden <= cap) := by let _ := h1; let _ := h2; let _ := h3; omega
theorem neg_ctrl_inverted_interval (lo : Int) (hi : Int) (T : Int) (h1 : (lo <= T)) (h2 : (T <= hi)) (h3 : (hi < lo)) : False := by let _ := h1; let _ := h2; let _ := h3; omega

end OmegaEvidentiaCore

#print axioms OmegaEvidentiaCore.core_imp_id
#print axioms OmegaEvidentiaCore.core_const_k
#print axioms OmegaEvidentiaCore.core_imp_comp
#print axioms OmegaEvidentiaCore.bool_not_not
#print axioms OmegaEvidentiaCore.bool_and_false
#print axioms OmegaEvidentiaCore.nat_su3_q4_det
#print axioms OmegaEvidentiaCore.nat_su3_q3_kirchhoff
#print axioms OmegaEvidentiaCore.nat_su3_omgw_mtu_bound
#print axioms OmegaEvidentiaCore.interval_width_nonneg
#print axioms OmegaEvidentiaCore.interval_crossing_law
#print axioms OmegaEvidentiaCore.interval_strict_contraction
#print axioms OmegaEvidentiaCore.cure_v2_and_gate_sparing
#print axioms OmegaEvidentiaCore.cure_v2_selectivity_margin
#print axioms OmegaEvidentiaCore.cure_v2_open_world_delta_bypass
#print axioms OmegaEvidentiaCore.cure_v2_hill_flux_contraction
#print axioms OmegaEvidentiaCore.cure_v2_adaptive_mutation_bound
#print axioms OmegaEvidentiaCore.neg_ctrl_inverted_interval
