import Mathlib

open Finset Filter

-- The Racah formula uses natural numbers equal to twice each spin.
def zeitlinTriangle (a b c : ℕ) : Prop :=
  a ≤ b + c ∧ b ≤ a + c ∧ c ≤ a + b ∧ (a + b + c) % 2 = 0

instance zeitlinTriangleDecidable (a b c : ℕ) : Decidable (zeitlinTriangle a b c) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def zeitlinSixJAdmissible (a b c d e f : ℕ) : Prop :=
  zeitlinTriangle a b c ∧ zeitlinTriangle a e f ∧ zeitlinTriangle d b f ∧ zeitlinTriangle d e c

instance zeitlinSixJAdmissibleDecidable (a b c d e f : ℕ) : Decidable (zeitlinSixJAdmissible a b c d e f) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def zeitlinDeltaSq (a b c : ℕ) : ℚ :=
  ((Nat.factorial ((a + b - c) / 2) : ℚ) *
    Nat.factorial ((a + c - b) / 2) * Nat.factorial ((b + c - a) / 2)) /
    Nat.factorial ((a + b + c) / 2 + 1)

def zeitlinRacahLower (a b c d e f : ℕ) : ℕ :=
  max (max ((a+b+c)/2) ((a+e+f)/2)) (max ((d+b+f)/2) ((d+e+c)/2))

def zeitlinRacahUpper (a b c d e f : ℕ) : ℕ :=
  min ((a+b+d+e)/2) (min ((b+c+e+f)/2) ((c+a+f+d)/2))

def zeitlinRacahTerm (a b c d e f z : ℕ) : ℚ :=
  (-1 : ℚ)^z * Nat.factorial (z+1) /
   (Nat.factorial (z-(a+b+c)/2) * Nat.factorial (z-(a+e+f)/2) *
    Nat.factorial (z-(d+b+f)/2) * Nat.factorial (z-(d+e+c)/2) *
    Nat.factorial ((a+b+d+e)/2-z) * Nat.factorial ((b+c+e+f)/2-z) *
    Nat.factorial ((c+a+f+d)/2-z) : ℚ)

def zeitlinRacahSum (a b c d e f : ℕ) : ℚ :=
  ∑ z ∈ range (zeitlinRacahUpper a b c d e f + 1),
    if zeitlinRacahLower a b c d e f ≤ z then zeitlinRacahTerm a b c d e f z else 0

noncomputable def zeitlinSixJ (a b c d e f : ℕ) : ℝ :=
  if zeitlinSixJAdmissible a b c d e f then
    Real.sqrt ((zeitlinDeltaSq a b c * zeitlinDeltaSq a e f * zeitlinDeltaSq d b f * zeitlinDeltaSq d e c : ℚ) : ℝ) *
      (zeitlinRacahSum a b c d e f : ℝ)
  else 0

noncomputable def zeitlinWignerSixJ (N i j l : ℕ) : ℝ :=
  zeitlinSixJ (2*i) (2*j) (2*l) (N-1) (N-1) (N-1)

def zeitlinCasimir (i : ℕ) : ℝ := (i : ℝ)*(i+1)

-- Curvature contributions and dimension normalization in equations (2.4) and (2.15).
noncomputable def zeitlinHbar (N : ℕ) : ℝ := 2 / Real.sqrt ((N : ℝ)^2 - 1)

noncomputable def zeitlinRicciPlus (l N : ℕ) : ℝ :=
  (N : ℝ) / zeitlinHbar N ^ 2 *
    ∑ i ∈ range (N-1), ∑ j ∈ range (N-1),
      if Odd (i+1+(j+1)+l) then
        zeitlinCasimir l * (2*((i+1 : ℕ) : ℝ)+1) * (2*((j+1 : ℕ) : ℝ)+1) /
          (zeitlinCasimir (i+1) * zeitlinCasimir (j+1)) * zeitlinWignerSixJ N l (i+1) (j+1)^2
      else 0

noncomputable def zeitlinRicciMinus (l N : ℕ) : ℝ :=
  (N : ℝ) / zeitlinHbar N ^ 2 *
    ∑ i ∈ range (N-1), ∑ j ∈ range (N-1),
      if Odd (i+1+(j+1)+l) then
        (zeitlinCasimir (i+1) - zeitlinCasimir (j+1))^2 *
          (2*((i+1 : ℕ) : ℝ)+1) * (2*((j+1 : ℕ) : ℝ)+1) /
          (zeitlinCasimir (i+1) * zeitlinCasimir (j+1) * zeitlinCasimir l) * zeitlinWignerSixJ N l (i+1) (j+1)^2
      else 0

noncomputable def zeitlinAveragedRicci (l N : ℕ) : ℝ :=
  (zeitlinRicciPlus l N - zeitlinRicciMinus l N) / ((N : ℝ)^2 - 1)

def wishpool_target_prop : Prop := ∀ l : ℕ, 2 ≤ l →
  Tendsto (fun N : ℕ => zeitlinAveragedRicci l N) atTop (nhds (-((harmonic l : ℝ) - 1) / 2)) ∧
  ∃ N0 : ℕ, ∀ N ≥ N0, zeitlinAveragedRicci l N < 0
