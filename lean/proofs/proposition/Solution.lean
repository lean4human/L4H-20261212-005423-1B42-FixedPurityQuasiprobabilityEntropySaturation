import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h1 := h 1 (by norm_num) (fun _ => 1)
    (by simp)
    (by
      intro l k
      have hlk : l = k := Fin.ext (by omega)
      subst hlk
      simp [Matrix.trace])
    (by
      intro l
      simp [Matrix.trace])
    0
  have hR := h1.mp (fun hle => by norm_num at hle)
  rcases hR with ⟨E, hge, hle, htau, _, _⟩
  have hcard : E.card = 1 := le_antisymm (by omega) hge
  rw [hcard] at htau
  norm_num at htau
