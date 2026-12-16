import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card

abbrev WordAM := List Bool
abbrev LanguageAM := Set WordAM
abbrev MessageAM (n : ℕ) := Fin n → Bool
abbrev InputAM := WordAM × WordAM × WordAM

def serialAM : InputAM → List (Option Bool)
  | (x, a, b) => (x.map some) ++ (none :: a.map some) ++ (none :: b.map some)

def polynomialTest (p : InputAM → Bool) : Prop :=
  Nonempty (Turing.TM2ComputableInPolyTime serialAM (fun bit => [bit]) p)

def budgetAM (d : ℕ) (x : WordAM) := (x.length + 2) ^ d

noncomputable def acceptingCoins (p : InputAM → Bool) (x : WordAM) (m : ℕ) : ℕ := by
  classical
  let accepts := fun r : MessageAM m =>
    ∃ a : MessageAM m, p (x, List.ofFn r, List.ofFn a) = true
  exact (Finset.filter accepts Finset.univ).card

def publicCoin (L : LanguageAM) : Prop :=
  ∃ p : InputAM → Bool, polynomialTest p ∧ ∃ d : ℕ, ∀ x : WordAM,
    let m := budgetAM d x
    let c := acceptingCoins p x m
    (x ∈ L → 3 * c ≥ 2 * 2 ^ m) ∧ (x ∉ L → 3 * c ≤ 2 ^ m)

def universalLevel (L : LanguageAM) : Prop :=
  ∃ p : InputAM → Bool, polynomialTest p ∧ ∃ d : ℕ, ∀ x : WordAM,
    let m := budgetAM d x
    x ∈ L ↔ ∀ a : MessageAM m, ∃ b : MessageAM m,
      p (x, List.ofFn a, List.ofFn b) = true

def wishpool_target_prop : Prop :=
  ∀ L : LanguageAM, publicCoin L → universalLevel L