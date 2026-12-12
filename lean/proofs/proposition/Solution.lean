-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Arith.NumericalSemigroups.Buchweitz.Realization
import Mathlib.Data.Int.Cast.Lemmas

open scoped Pointwise
open D5.S3.Arith.NumericalSemigroups.Buchweitz


private theorem buchweitz_beta_int_image (G : Finset ℕ) (n : ℕ) :
    BuchweitzUnimodality.beta (G.image Int.ofNat) n = GapsetTransfer.beta G n := by
  have hsum : (n • G).image Int.ofNat = n • G.image Int.ofNat :=
    Finset.image_nsmul Int.ofNatHom G n
  have hcard (A : Finset ℕ) : (A.image Int.ofNat).card = A.card :=
    Finset.card_image_of_injective A Int.ofNat_injective
  unfold BuchweitzUnimodality.beta GapsetTransfer.beta
  rw [← hsum, hcard (n • G), hcard G]

private theorem buchweitz_nonunimodal_gapset :
    ∃ (S : AddSubmonoid ℕ) (G : Finset ℕ),
      (G : Set ℕ) = (S : Set ℕ)ᶜ ∧
      ¬ BuchweitzUnimodality.WeaklyUnimodal
        (BuchweitzUnimodality.beta (G.image Int.ofNat)) := by
  let T : Finset ℕ := {2, 4}
  have hT : (T : Set ℕ) ⊆ Set.Ici 2 := by
    intro n hn
    change n ∈ T at hn
    change 2 ≤ n
    have hcases : n = 2 ∨ n = 4 := by simpa [T] using hn
    rcases hcases with rfl | rfl <;> decide
  obtain ⟨S, G, _, _, hGapset, _, _, _, _, hSupport⟩ :=
    Realization.exists_gapset_with_buchweitz_set (T : Set ℕ) T.finite_toSet hT 0
  have hSupportAt (n : ℕ) : (2 ≤ n ∧ 0 < GapsetTransfer.beta G n) ↔ n ∈ T := by
    change n ∈ GapsetTransfer.buchweitzSet G ↔ n ∈ (T : Set ℕ)
    rw [hSupport]
  have h2pos : 0 < GapsetTransfer.beta G 2 := ((hSupportAt 2).2 (by simp [T])).2
  have h3nonpos : GapsetTransfer.beta G 3 ≤ 0 := by
    apply le_of_not_gt
    intro hpos
    have hmem := (hSupportAt 3).1 ⟨by decide, hpos⟩
    simpa [T] using hmem
  have h4pos : 0 < GapsetTransfer.beta G 4 := ((hSupportAt 4).2 (by simp [T])).2
  refine ⟨S, G, hGapset, ?_⟩
  rintro ⟨p, _, hUp, hDown⟩
  by_cases hp : 3 ≤ p
  · have h23 := hUp 2 3 (by decide) (by decide) hp
    rw [buchweitz_beta_int_image G 2, buchweitz_beta_int_image G 3] at h23
    exact not_lt_of_ge h23 (lt_of_le_of_lt h3nonpos h2pos)
  · have h34 := hDown 3 4 (le_of_lt (lt_of_not_ge hp)) (by decide)
    rw [buchweitz_beta_int_image G 3, buchweitz_beta_int_image G 4] at h34
    exact not_lt_of_ge h34 (lt_of_le_of_lt h3nonpos h4pos)

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  obtain ⟨_, G, _, hNot⟩ := buchweitz_nonunimodal_gapset
  exact hNot (h (G.image Int.ofNat))
