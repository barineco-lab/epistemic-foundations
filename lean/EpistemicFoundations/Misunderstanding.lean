namespace EpistemicFoundations

namespace Misunderstanding

inductive DomainObject where
  | bicycle
  | wristwatch
  | pet
  deriving DecidableEq, Repr

abbrev RepairWorld := DomainObject

structure ObjectSchema where
  handledBySpecialist : Bool
  specialistIncludesReturn : Bool
  hasReplaceableParts : Bool
  livingCareTarget : Bool
  rideableVehicle : Bool
  wearableOnWrist : Bool
  deriving DecidableEq, Repr

def schemaOf : DomainObject → ObjectSchema
  | .bicycle =>
      { handledBySpecialist := true
        specialistIncludesReturn := true
        hasReplaceableParts := true
        livingCareTarget := false
        rideableVehicle := true
        wearableOnWrist := false }
  | .wristwatch =>
      { handledBySpecialist := true
        specialistIncludesReturn := true
        hasReplaceableParts := true
        livingCareTarget := false
        rideableVehicle := false
        wearableOnWrist := true }
  | .pet =>
      { handledBySpecialist := true
        specialistIncludesReturn := true
        hasReplaceableParts := false
        livingCareTarget := true
        rideableVehicle := false
        wearableOnWrist := false }

def HandledBySpecialist (s : ObjectSchema) : Prop :=
  s.handledBySpecialist = true

def SpecialistIncludesReturn (s : ObjectSchema) : Prop :=
  s.specialistIncludesReturn = true

def HasParts (s : ObjectSchema) : Prop :=
  s.hasReplaceableParts = true

def LivingCare (s : ObjectSchema) : Prop :=
  s.livingCareTarget = true

def Rideable (s : ObjectSchema) : Prop :=
  s.rideableVehicle = true

def WearableOnWrist (s : ObjectSchema) : Prop :=
  s.wearableOnWrist = true

def SharedDepositLayer (s : ObjectSchema) : Prop :=
  HandledBySpecialist s ∧ SpecialistIncludesReturn s

def SharedRepairLayer (s : ObjectSchema) : Prop :=
  SharedDepositLayer s ∧ HasParts s

inductive TimeWeek where
  | thisWeek
  | nextWeek
  deriving DecidableEq, Repr

inductive Weekday where
  | monday
  | tuesday
  | wednesday
  | thursday
  | friday
  | saturday
  | sunday
  deriving DecidableEq, Repr

structure ScheduledTime where
  week : TimeWeek
  day : Weekday
  deriving DecidableEq, Repr

def nextTuesday : ScheduledTime :=
  { week := .nextWeek, day := .tuesday }

inductive PartsHypothesis where
  | none
  | presumedFoundQuickly
  | orderedButInTime
  deriving DecidableEq, Repr

structure DialogueState where
  depositedYesterday : Bool
  mentionedReturned : Bool
  releaseSchedule : Option ScheduledTime
  partsHypothesis : PartsHypothesis
  deriving DecidableEq, Repr

def StillDeposited (st : DialogueState) : Prop :=
  st.depositedYesterday = true ∧ st.mentionedReturned = false

def WillBeReturned (obj : ObjectSchema) (st : DialogueState) : Prop :=
  StillDeposited st ∧ SpecialistIncludesReturn obj

def ReturnTimeResidual (obj : ObjectSchema) (st : DialogueState) : Prop :=
  WillBeReturned obj st ∧ st.releaseSchedule = none

def PartsAnalogyApplicable (obj : ObjectSchema) (st : DialogueState) : Prop :=
  st.releaseSchedule.isSome = true ∧ HasParts obj

def stateAfterTurn1 : DialogueState :=
  { depositedYesterday := true
    mentionedReturned := false
    releaseSchedule := none
    partsHypothesis := .none }

def applyTurn3 (st : DialogueState) (t : ScheduledTime) : DialogueState :=
  { st with releaseSchedule := some t }

def stateAfterTurn3 : DialogueState :=
  applyTurn3 stateAfterTurn1 nextTuesday

def applyTurn4Analogy (obj : ObjectSchema) (st : DialogueState) : DialogueState :=
  if st.releaseSchedule.isSome && obj.hasReplaceableParts then
    { st with partsHypothesis := .presumedFoundQuickly }
  else
    st

def stateAfterTurn4 (obj : ObjectSchema) : DialogueState :=
  applyTurn4Analogy obj stateAfterTurn3

def applyTurn5PartialRetraction (st : DialogueState) : DialogueState :=
  { st with partsHypothesis := .orderedButInTime }

theorem turn1_to_turn2_exposes_return_time_residual
    (obj : ObjectSchema) (hRet : SpecialistIncludesReturn obj) :
    ReturnTimeResidual obj stateAfterTurn1 :=
  ⟨⟨⟨rfl, rfl⟩, hRet⟩, rfl⟩

theorem turn3_resolves_return_time_residual (obj : ObjectSchema) :
    stateAfterTurn3.releaseSchedule = some nextTuesday ∧
    ¬ ReturnTimeResidual obj stateAfterTurn3 := by
  refine ⟨rfl, ?_⟩
  intro hRes
  exact nomatch hRes.2

theorem turn4_analogy_fires_for_parts_objects
    (obj : ObjectSchema) (hParts : HasParts obj) :
    (stateAfterTurn4 obj).partsHypothesis = .presumedFoundQuickly := by
  unfold stateAfterTurn4 applyTurn4Analogy stateAfterTurn3 applyTurn3 stateAfterTurn1
  simp [HasParts] at hParts
  simp [hParts]

theorem turn4_analogy_does_not_fire_for_pet :
    (stateAfterTurn4 (schemaOf .pet)).partsHypothesis = .none := by
  rfl

theorem turn5_partial_retraction_preserves_deadline
    (obj : ObjectSchema) (hParts : HasParts obj) :
    let st4 := stateAfterTurn4 obj
    let st5 := applyTurn5PartialRetraction st4
    st4.partsHypothesis = .presumedFoundQuickly ∧
    st5.partsHypothesis = .orderedButInTime ∧
    st5.partsHypothesis ≠ .presumedFoundQuickly ∧
    st5.releaseSchedule = some nextTuesday := by
  dsimp only
  have h4 := turn4_analogy_fires_for_parts_objects obj hParts
  refine ⟨h4, rfl, ?_, ?_⟩
  · intro hEq
    exact nomatch hEq
  · unfold applyTurn5PartialRetraction stateAfterTurn4 applyTurn4Analogy stateAfterTurn3 applyTurn3 stateAfterTurn1
    simp [HasParts] at hParts
    simp [hParts]

inductive Turn where
  | t1
  | t2
  | t3
  | t4
  | t5
  | t6
  deriving DecidableEq, Repr

def Turn.index : Turn → Nat
  | .t1 => 1
  | .t2 => 2
  | .t3 => 3
  | .t4 => 4
  | .t5 => 5
  | .t6 => 6

inductive Utterance where
  | droppedAtShop
  | whenReady
  | readyNextTuesday
  | foundParts
  | careGoingWell
  | orderedInTime
  | rideHomeOnTuesday
  | justStrapOnWrist
  deriving DecidableEq, Repr

def Utterance.turn : Utterance → Turn
  | .droppedAtShop => .t1
  | .whenReady => .t2
  | .readyNextTuesday => .t3
  | .foundParts => .t4
  | .careGoingWell => .t4
  | .orderedInTime => .t5
  | .rideHomeOnTuesday => .t6
  | .justStrapOnWrist => .t6

def Utterance.requires : Utterance → ObjectSchema → Prop
  | .droppedAtShop, s => HandledBySpecialist s
  | .whenReady, s => SharedDepositLayer s ∧ ReturnTimeResidual s stateAfterTurn1
  | .readyNextTuesday, s => SharedDepositLayer s
  | .foundParts, s => SharedRepairLayer s ∧ PartsAnalogyApplicable s stateAfterTurn3
  | .careGoingWell, s => SharedDepositLayer s ∧ LivingCare s
  | .orderedInTime, s => SharedRepairLayer s
  | .rideHomeOnTuesday, s => SharedDepositLayer s ∧ Rideable s
  | .justStrapOnWrist, s => SharedDepositLayer s ∧ WearableOnWrist s

def SurfaceSchema (S : ObjectSchema) (u : Turn) (s : Utterance) : Prop :=
  s.turn = u ∧ s.requires S

def Surface (W : DomainObject) (u : Turn) (s : Utterance) : Prop :=
  SurfaceSchema (schemaOf W) u s

def MutuallyCompatibleSchema (S1 S2 : ObjectSchema) (u : Turn) (s : Utterance) : Prop :=
  SurfaceSchema S1 u s ∧ SurfaceSchema S2 u s

def SurfaceOverlapSchema (S1 S2 : ObjectSchema) (u : Turn) : Prop :=
  ∃ s, MutuallyCompatibleSchema S1 S2 u s

def BreakdownAtSchema (S1 S2 : ObjectSchema) (uBreak : Turn) : Prop :=
  (∀ u, u.index < uBreak.index → SurfaceOverlapSchema S1 S2 u) ∧
  ¬ SurfaceOverlapSchema S1 S2 uBreak

def MutuallyCompatible (W1 W2 : DomainObject) (u : Turn) (s : Utterance) : Prop :=
  Surface W1 u s ∧ Surface W2 u s

def SurfaceOverlap (W1 W2 : DomainObject) (u : Turn) : Prop :=
  ∃ s, MutuallyCompatible W1 W2 u s

def BreakdownAt (W1 W2 : DomainObject) (uBreak : Turn) : Prop :=
  (∀ u, u.index < uBreak.index → SurfaceOverlap W1 W2 u) ∧
  ¬ SurfaceOverlap W1 W2 uBreak

theorem shared_deposit_layer_turns_1_to_3_compatible
    (S1 S2 : ObjectSchema)
    (h1 : SharedDepositLayer S1) (h2 : SharedDepositLayer S2) :
    ∀ u, u.index < Turn.t4.index → SurfaceOverlapSchema S1 S2 u := by
  intro u hu
  cases u with
  | t1 => exact ⟨.droppedAtShop, ⟨rfl, h1.1⟩, ⟨rfl, h2.1⟩⟩
  | t2 =>
      exact ⟨.whenReady,
        ⟨rfl, h1, turn1_to_turn2_exposes_return_time_residual S1 h1.2⟩,
        ⟨rfl, h2, turn1_to_turn2_exposes_return_time_residual S2 h2.2⟩⟩
  | t3 => exact ⟨.readyNextTuesday, ⟨rfl, h1⟩, ⟨rfl, h2⟩⟩
  | t4 => exact False.elim (by simp [Turn.index] at hu)
  | t5 => exact False.elim (by simp [Turn.index] at hu)
  | t6 => exact False.elim (by simp [Turn.index] at hu)

theorem shared_repair_layer_turns_1_to_5_compatible
    (S1 S2 : ObjectSchema)
    (h1 : SharedRepairLayer S1) (h2 : SharedRepairLayer S2) :
    ∀ u, u.index < Turn.t6.index → SurfaceOverlapSchema S1 S2 u := by
  intro u hu
  cases u with
  | t1 => exact ⟨.droppedAtShop, ⟨rfl, h1.1.1⟩, ⟨rfl, h2.1.1⟩⟩
  | t2 =>
      exact ⟨.whenReady,
        ⟨rfl, h1.1, turn1_to_turn2_exposes_return_time_residual S1 h1.1.2⟩,
        ⟨rfl, h2.1, turn1_to_turn2_exposes_return_time_residual S2 h2.1.2⟩⟩
  | t3 => exact ⟨.readyNextTuesday, ⟨rfl, h1.1⟩, ⟨rfl, h2.1⟩⟩
  | t4 =>
      exact ⟨.foundParts,
        ⟨rfl, h1, ⟨rfl, h1.2⟩⟩,
        ⟨rfl, h2, ⟨rfl, h2.2⟩⟩⟩
  | t5 => exact ⟨.orderedInTime, ⟨rfl, h1⟩, ⟨rfl, h2⟩⟩
  | t6 => exact False.elim (Nat.lt_irrefl 6 hu)

theorem parts_split_breakdown_at_turn_4
    (S1 S2 : ObjectSchema)
    (h1Dep : SharedDepositLayer S1) (h2Dep : SharedDepositLayer S2)
    (h1Parts : HasParts S1) (h2NoParts : ¬ HasParts S2)
    (h1NoCare : ¬ LivingCare S1) :
    BreakdownAtSchema S1 S2 Turn.t4 ∧
    SurfaceSchema S1 Turn.t4 Utterance.foundParts ∧
    ¬ SurfaceSchema S2 Turn.t4 Utterance.foundParts := by
  refine ⟨⟨shared_deposit_layer_turns_1_to_3_compatible S1 S2 h1Dep h2Dep, ?_⟩, ?_, ?_⟩
  · rintro ⟨s, ⟨hTurn1, hReq1⟩, ⟨_, hReq2⟩⟩
    cases s with
    | foundParts => exact h2NoParts hReq2.1.2
    | careGoingWell => exact h1NoCare hReq1.2
    | droppedAtShop => exact nomatch hTurn1
    | whenReady => exact nomatch hTurn1
    | readyNextTuesday => exact nomatch hTurn1
    | orderedInTime => exact nomatch hTurn1
    | rideHomeOnTuesday => exact nomatch hTurn1
    | justStrapOnWrist => exact nomatch hTurn1
  · exact ⟨rfl, ⟨h1Dep, h1Parts⟩, ⟨rfl, h1Parts⟩⟩
  · intro hS2
    exact h2NoParts hS2.2.1.2

theorem exclusive_usage_breakdown_at_turn_6
    (S1 S2 : ObjectSchema)
    (h1 : SharedRepairLayer S1) (h2 : SharedRepairLayer S2)
    (hNoBothRide : ¬ (Rideable S1 ∧ Rideable S2))
    (hNoBothWear : ¬ (WearableOnWrist S1 ∧ WearableOnWrist S2)) :
    BreakdownAtSchema S1 S2 Turn.t6 := by
  refine ⟨shared_repair_layer_turns_1_to_5_compatible S1 S2 h1 h2, ?_⟩
  rintro ⟨s, ⟨hTurn1, hReq1⟩, ⟨_, hReq2⟩⟩
  cases s with
  | rideHomeOnTuesday => exact hNoBothRide ⟨hReq1.2, hReq2.2⟩
  | justStrapOnWrist => exact hNoBothWear ⟨hReq1.2, hReq2.2⟩
  | droppedAtShop => exact nomatch hTurn1
  | whenReady => exact nomatch hTurn1
  | readyNextTuesday => exact nomatch hTurn1
  | foundParts => exact nomatch hTurn1
  | careGoingWell => exact nomatch hTurn1
  | orderedInTime => exact nomatch hTurn1

private theorem bicycle_shared_repair_layer : SharedRepairLayer (schemaOf .bicycle) :=
  ⟨⟨rfl, rfl⟩, rfl⟩

private theorem wristwatch_shared_repair_layer : SharedRepairLayer (schemaOf .wristwatch) :=
  ⟨⟨rfl, rfl⟩, rfl⟩

private theorem pet_shared_deposit_layer : SharedDepositLayer (schemaOf .pet) :=
  ⟨rfl, rfl⟩

theorem unjash_turns_1_to_5_compatible :
    ∀ u, u.index < Turn.t6.index →
      SurfaceOverlap DomainObject.bicycle DomainObject.wristwatch u :=
  shared_repair_layer_turns_1_to_5_compatible
    (schemaOf .bicycle) (schemaOf .wristwatch)
    bicycle_shared_repair_layer wristwatch_shared_repair_layer

theorem unjash_turn_6_disjoint :
    ¬ SurfaceOverlap DomainObject.bicycle DomainObject.wristwatch Turn.t6 :=
  (exclusive_usage_breakdown_at_turn_6
    (schemaOf .bicycle) (schemaOf .wristwatch)
    bicycle_shared_repair_layer wristwatch_shared_repair_layer
    (fun h => nomatch h.2)
    (fun h => nomatch h.1)).2

theorem unjash_breakdown_at_turn_6 :
    BreakdownAt DomainObject.bicycle DomainObject.wristwatch Turn.t6 :=
  ⟨unjash_turns_1_to_5_compatible, unjash_turn_6_disjoint⟩

theorem bicycle_pet_breakdown_at_turn_4 :
    BreakdownAt DomainObject.bicycle DomainObject.pet Turn.t4 :=
  (parts_split_breakdown_at_turn_4
    (schemaOf .bicycle) (schemaOf .pet)
    bicycle_shared_repair_layer.1 pet_shared_deposit_layer
    bicycle_shared_repair_layer.2
    (fun h => nomatch h)
    (fun h => nomatch h)).1

theorem wristwatch_pet_breakdown_at_turn_4 :
    BreakdownAt DomainObject.wristwatch DomainObject.pet Turn.t4 :=
  (parts_split_breakdown_at_turn_4
    (schemaOf .wristwatch) (schemaOf .pet)
    wristwatch_shared_repair_layer.1 pet_shared_deposit_layer
    wristwatch_shared_repair_layer.2
    (fun h => nomatch h)
    (fun h => nomatch h)).1

theorem breakdown_turn_depends_on_premise_pair :
    BreakdownAt DomainObject.bicycle DomainObject.wristwatch Turn.t6 ∧
    BreakdownAt DomainObject.bicycle DomainObject.pet Turn.t4 ∧
    BreakdownAt DomainObject.wristwatch DomainObject.pet Turn.t4 :=
  ⟨unjash_breakdown_at_turn_6, bicycle_pet_breakdown_at_turn_4, wristwatch_pet_breakdown_at_turn_4⟩

def scriptUtterance : Turn → Option Utterance
  | .t1 => some .droppedAtShop
  | .t2 => some .whenReady
  | .t3 => some .readyNextTuesday
  | .t4 => some .foundParts
  | .t5 => some .orderedInTime
  | .t6 => none

def SurvivesScriptUpTo (k : Turn) (W : DomainObject) : Prop :=
  ∀ u s, u.index ≤ k.index → scriptUtterance u = some s → Surface W u s

theorem all_three_survive_through_turn_3 :
    SurvivesScriptUpTo .t3 .bicycle ∧
    SurvivesScriptUpTo .t3 .wristwatch ∧
    SurvivesScriptUpTo .t3 .pet := by
  refine ⟨?_, ?_, ?_⟩
  · intro u s hu hs
    cases u with
    | t1 => cases hs; exact ⟨rfl, rfl⟩
    | t2 => cases hs; exact ⟨rfl, ⟨⟨rfl, rfl⟩, ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩⟩⟩
    | t3 => cases hs; exact ⟨rfl, ⟨rfl, rfl⟩⟩
    | t4 => exact False.elim (by simp [Turn.index] at hu)
    | t5 => exact False.elim (by simp [Turn.index] at hu)
    | t6 => exact False.elim (by simp [Turn.index] at hu)
  · intro u s hu hs
    cases u with
    | t1 => cases hs; exact ⟨rfl, rfl⟩
    | t2 => cases hs; exact ⟨rfl, ⟨⟨rfl, rfl⟩, ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩⟩⟩
    | t3 => cases hs; exact ⟨rfl, ⟨rfl, rfl⟩⟩
    | t4 => exact False.elim (by simp [Turn.index] at hu)
    | t5 => exact False.elim (by simp [Turn.index] at hu)
    | t6 => exact False.elim (by simp [Turn.index] at hu)
  · intro u s hu hs
    cases u with
    | t1 => cases hs; exact ⟨rfl, rfl⟩
    | t2 => cases hs; exact ⟨rfl, ⟨⟨rfl, rfl⟩, ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩⟩⟩
    | t3 => cases hs; exact ⟨rfl, ⟨rfl, rfl⟩⟩
    | t4 => exact False.elim (by simp [Turn.index] at hu)
    | t5 => exact False.elim (by simp [Turn.index] at hu)
    | t6 => exact False.elim (by simp [Turn.index] at hu)

theorem pet_eliminated_at_turn_4 :
    ¬ SurvivesScriptUpTo .t4 .pet := by
  intro hSurv
  have h4 := hSurv .t4 .foundParts (Nat.le_refl 4) rfl
  exact nomatch h4.2.1.2

theorem bicycle_and_wristwatch_survive_through_turn_5 :
    SurvivesScriptUpTo .t5 .bicycle ∧ SurvivesScriptUpTo .t5 .wristwatch := by
  refine ⟨?_, ?_⟩
  · intro u s hu hs
    cases u with
    | t1 => cases hs; exact ⟨rfl, rfl⟩
    | t2 => cases hs; exact ⟨rfl, ⟨⟨rfl, rfl⟩, ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩⟩⟩
    | t3 => cases hs; exact ⟨rfl, ⟨rfl, rfl⟩⟩
    | t4 => cases hs; exact ⟨rfl, bicycle_shared_repair_layer, ⟨rfl, rfl⟩⟩
    | t5 => cases hs; exact ⟨rfl, bicycle_shared_repair_layer⟩
    | t6 => exact False.elim (by simp [Turn.index] at hu)
  · intro u s hu hs
    cases u with
    | t1 => cases hs; exact ⟨rfl, rfl⟩
    | t2 => cases hs; exact ⟨rfl, ⟨⟨rfl, rfl⟩, ⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩⟩⟩
    | t3 => cases hs; exact ⟨rfl, ⟨rfl, rfl⟩⟩
    | t4 => cases hs; exact ⟨rfl, wristwatch_shared_repair_layer, ⟨rfl, rfl⟩⟩
    | t5 => cases hs; exact ⟨rfl, wristwatch_shared_repair_layer⟩
    | t6 => exact False.elim (by simp [Turn.index] at hu)

theorem turn_6_joint_constraint_empty :
    ∀ W : DomainObject,
      ¬ (Surface W .t6 .rideHomeOnTuesday ∧ Surface W .t6 .justStrapOnWrist) := by
  intro W ⟨hRide, hWear⟩
  cases W with
  | bicycle => exact nomatch hWear.2.2
  | wristwatch => exact nomatch hRide.2.2
  | pet => exact nomatch hRide.2.2

theorem unjash_surface_agreement_does_not_imply_premise_agreement :
    ∃ W1 W2 : DomainObject,
      W1 ≠ W2 ∧
      (∀ u, u.index < Turn.t6.index → SurfaceOverlap W1 W2 u) ∧
      ¬ SurfaceOverlap W1 W2 Turn.t6 := by
  refine ⟨.bicycle, .wristwatch, ?_, unjash_turns_1_to_5_compatible, unjash_turn_6_disjoint⟩
  intro h
  exact nomatch h

end Misunderstanding

end EpistemicFoundations
