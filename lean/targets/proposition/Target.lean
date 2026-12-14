import Mathlib

def terracePositions {G : Type*} (advance : G → G → G) (identity : G)
    (steps : List G) : List G :=
  steps.scanl advance identity

def terracePlay {G : Type*} (advance : G → G → G) (identity : G)
    (steps : List G) : Prop :=
  steps.Nodup ∧ identity ∉ steps ∧ (terracePositions advance identity steps).Nodup

def wishpool_target_prop : Prop :=
  let advance : Fin 18 → Fin 18 → Fin 18 := fun a b =>
    ⟨((a.val / 9 + b.val / 9) % 2) * 9 +
       ((a.val / 3 % 3 + b.val / 3 % 3) % 3) * 3 + (a.val + b.val) % 3, by omega⟩
  let steps : List (Fin 18) := [1,3,2,4,9,6,5,8,12,14,13,15,16,11,7,17,10]
  terracePlay advance 0 steps ∧ steps.length = 17
