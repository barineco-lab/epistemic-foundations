namespace EpistemicFoundations

universe u

abbrev FactSet (α : Type u) := α → Prop

def Subset {α : Type u} (A B : FactSet α) : Prop :=
  ∀ x, A x → B x

def Inter {α : Type u} (A B : FactSet α) : FactSet α :=
  fun x => A x ∧ B x

def Union {α : Type u} (A B : FactSet α) : FactSet α :=
  fun x => A x ∨ B x

def Diff {α : Type u} (A B : FactSet α) : FactSet α :=
  fun x => A x ∧ ¬ B x

def EmptySet {α : Type u} : FactSet α :=
  fun _ => False

def Disjoint {α : Type u} (A B : FactSet α) : Prop :=
  ∀ x, A x → B x → False

structure ClosureOp (α : Type u) where
  cl : FactSet α → FactSet α
  extensive : ∀ A, Subset A (cl A)
  monotone : ∀ A B, Subset A B → Subset (cl A) (cl B)
  idempotent : ∀ A, Subset (cl (cl A)) (cl A)

def L0 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) : FactSet α :=
  C.cl (Inter F1 F2)

def L1 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) : FactSet α :=
  Inter (C.cl F1) (C.cl F2)

def U1 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) : FactSet α :=
  Union (C.cl F1) (C.cl F2)

def U0 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) : FactSet α :=
  C.cl (Union F1 F2)

def LatentGap {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) : FactSet α :=
  Diff (L1 C F1 F2) (L0 C F1 F2)

def CoincidentalAgreement {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) (p : α) : Prop :=
  Disjoint F1 F2 ∧ L1 C F1 F2 p

theorem L0_subset_L1 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) :
    Subset (L0 C F1 F2) (L1 C F1 F2) := by
  intro x hx
  exact ⟨C.monotone (Inter F1 F2) F1 (fun _ h => h.1) x hx,
         C.monotone (Inter F1 F2) F2 (fun _ h => h.2) x hx⟩

theorem L1_subset_U1 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) :
    Subset (L1 C F1 F2) (U1 C F1 F2) := by
  intro x hx
  exact Or.inl hx.1

theorem U1_subset_U0 {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) :
    Subset (U1 C F1 F2) (U0 C F1 F2) := by
  intro x hx
  cases hx with
  | inl h1 => exact C.monotone F1 (Union F1 F2) (fun _ h => Or.inl h) x h1
  | inr h2 => exact C.monotone F2 (Union F1 F2) (fun _ h => Or.inr h) x h2

theorem four_band_inclusion {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) :
    Subset (L0 C F1 F2) (L1 C F1 F2) ∧
    Subset (L1 C F1 F2) (U1 C F1 F2) ∧
    Subset (U1 C F1 F2) (U0 C F1 F2) :=
  ⟨L0_subset_L1 C F1 F2, L1_subset_U1 C F1 F2, U1_subset_U0 C F1 F2⟩

theorem coincidental_agreement_in_latent_gap
    {α : Type u} (C : ClosureOp α) (F1 F2 : FactSet α) (p : α)
    (hEmpty : ∀ x, ¬ C.cl EmptySet x)
    (hAgree : CoincidentalAgreement C F1 F2 p) :
    LatentGap C F1 F2 p := by
  refine ⟨hAgree.2, ?_⟩
  intro hL0
  have hSub : Subset (Inter F1 F2) EmptySet := fun x hx => hAgree.1 x hx.1 hx.2
  exact hEmpty p (C.monotone (Inter F1 F2) EmptySet hSub p hL0)

inductive DemoFact where
  | bicycleRepair
  | wristwatchRepair
  | depositedAtShop
  deriving DecidableEq, Repr

def demoClosure : ClosureOp DemoFact where
  cl := fun F x =>
    F x ∨ (x = .depositedAtShop ∧ (F .bicycleRepair ∨ F .wristwatchRepair))
  extensive := fun _ _ hx => Or.inl hx
  monotone := fun _ _ hSub _ hx => by
    cases hx with
    | inl h => exact Or.inl (hSub _ h)
    | inr h =>
      refine Or.inr ⟨h.1, ?_⟩
      cases h.2 with
      | inl hb => exact Or.inl (hSub _ hb)
      | inr hw => exact Or.inr (hSub _ hw)
  idempotent := fun _ _ hx => by
    cases hx with
    | inl h => exact h
    | inr h =>
      refine Or.inr ⟨h.1, ?_⟩
      cases h.2 with
      | inl hb =>
        cases hb with
        | inl hb0 => exact Or.inl hb0
        | inr hb1 => exact nomatch hb1.1
      | inr hw =>
        cases hw with
        | inl hw0 => exact Or.inr hw0
        | inr hw1 => exact nomatch hw1.1

def demoF1 : FactSet DemoFact := fun x => x = .bicycleRepair
def demoF2 : FactSet DemoFact := fun x => x = .wristwatchRepair

theorem coincidental_agreement_witness :
    CoincidentalAgreement demoClosure demoF1 demoF2 .depositedAtShop ∧
    LatentGap demoClosure demoF1 demoF2 .depositedAtShop := by
  have hDisj : Disjoint demoF1 demoF2 := by
    intro x h1 h2
    rw [h1] at h2
    exact nomatch h2
  have hL1 : L1 demoClosure demoF1 demoF2 .depositedAtShop :=
    ⟨Or.inr ⟨rfl, Or.inl rfl⟩, Or.inr ⟨rfl, Or.inr rfl⟩⟩
  have hAgree : CoincidentalAgreement demoClosure demoF1 demoF2 .depositedAtShop :=
    ⟨hDisj, hL1⟩
  have hEmpty : ∀ x, ¬ demoClosure.cl EmptySet x := by
    intro x hx
    cases hx with
    | inl h => exact h
    | inr h =>
      cases h.2 with
      | inl h1 => exact h1
      | inr h2 => exact h2
  exact ⟨hAgree, coincidental_agreement_in_latent_gap demoClosure demoF1 demoF2 .depositedAtShop hEmpty hAgree⟩

end EpistemicFoundations
