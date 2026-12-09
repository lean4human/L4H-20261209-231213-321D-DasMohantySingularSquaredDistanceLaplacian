import Mathlib

open scoped BigOperators

abbrev DasMohantyLaplacian.Vertex {t : ℕ} (n : Fin t → ℕ) :=
  Σ i : Fin t, Fin (n i)

open DasMohantyLaplacian

noncomputable def DasMohantyLaplacian.d {t : ℕ} (n : Fin t → ℕ) (i : Fin t) : ℝ :=
  3 * (n i : ℝ) - 4

/-- Equations (3.1)–(3.3) applied to the list of parts indexed by S. -/
noncomputable def DasMohantyLaplacian.phi {t : ℕ} (n : Fin t → ℕ)
    (S : Finset (Fin t)) : ℝ :=
  ∏ i ∈ S, d n i

noncomputable def DasMohantyLaplacian.psi {t : ℕ} (n : Fin t → ℕ)
    (S : Finset (Fin t)) : ℝ :=
  ∑ i ∈ S, (n i : ℝ) * phi n (S.erase i)

noncomputable def DasMohantyLaplacian.theta {t : ℕ} (n : Fin t → ℕ)
    (S : Finset (Fin t)) : ℝ :=
  phi n S + psi n S

/-- The squared shortest-path distances of the complete multipartite graph. -/
noncomputable def DasMohantyLaplacian.delta {t : ℕ} (n : Fin t → ℕ) : Matrix (Vertex n) (Vertex n) ℝ :=
  fun u v => if u = v then 0 else if u.1 = v.1 then 4 else 1

/-- The sum of all cofactors, expressed as the sum of all adjugate entries. -/
noncomputable def DasMohantyLaplacian.cofactorSum {t : ℕ} (n : Fin t → ℕ) : ℝ :=
  ∑ u, ∑ v, (delta n).adjugate u v

/-- The three entries of equation (3.6), in the order of its displayed cases. -/
noncomputable def DasMohantyLaplacian.sourceL {t : ℕ} (n : Fin t → ℕ) :
    Matrix (Vertex n) (Vertex n) ℝ := fun u v =>
  if u = v then
    (((n u.1 : ℝ) - 1) / 2 * theta n (Finset.univ.erase u.1) +
      ((n u.1 : ℝ) - 3) * psi n (Finset.univ.erase u.1)) / (2 * psi n Finset.univ)
  else if u.1 = v.1 then
    -(theta n (Finset.univ.erase u.1) / 2 + psi n (Finset.univ.erase u.1)) /
      (2 * psi n Finset.univ)
  else phi n ((Finset.univ.erase u.1).erase v.1) / psi n Finset.univ

/-- The two concluding clauses of the conjecture in arXiv:2311.01069v2. -/
def wishpool_target_prop : Prop :=
  ∀ (t : ℕ) (n : Fin t → ℕ), 2 ≤ t → (∀ i, 0 < n i) →
    cofactorSum n ≠ 0 → (delta n).det = 0 →
    let N := ∑ i, n i
    let s := (Finset.univ.filter fun i => 2 ≤ n i).card
    let h := (Finset.univ.filter fun i => n i = 1).card
    ∃ hL : (sourceL n).IsHermitian,
      ((sourceL n).charpoly.roots.filter (fun x => 0 < x) =
        Multiset.replicate (N - t) (1 / 4 : ℝ) + Multiset.replicate (h - 1) 1) ∧
      (Finset.univ.filter fun v => 0 < hL.eigenvalues v).card = N - s - 1 ∧
      (Finset.univ.filter fun v => hL.eigenvalues v = 0).card = 1 ∧
      (Finset.univ.filter fun v => hL.eigenvalues v < 0).card = s
