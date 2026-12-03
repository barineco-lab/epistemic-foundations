namespace EpistemicFoundations

namespace Misunderstanding

inductive RepairWorld where
  | bicycle
  | wristwatch
  deriving DecidableEq, Repr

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
  | orderedInTime
  | rideHomeOnTuesday
  | justStrapOnWrist
  deriving DecidableEq, Repr

def Surface : RepairWorld → Turn → Utterance → Prop
  | _, .t1, .droppedAtShop => True
  | _, .t2, .whenReady => True
  | _, .t3, .readyNextTuesday => True
  | _, .t4, .foundParts => True
  | _, .t5, .orderedInTime => True
  | .bicycle, .t6, .rideHomeOnTuesday => True
  | .wristwatch, .t6, .justStrapOnWrist => True
  | _, _, _ => False

def MutuallyCompatible (W1 W2 : RepairWorld) (u : Turn) (s : Utterance) : Prop :=
  Surface W1 u s ∧ Surface W2 u s

def SurfaceOverlap (W1 W2 : RepairWorld) (u : Turn) : Prop :=
  ∃ s, MutuallyCompatible W1 W2 u s

def BreakdownAt (W1 W2 : RepairWorld) (uBreak : Turn) : Prop :=
  (∀ u, u.index < uBreak.index → SurfaceOverlap W1 W2 u) ∧
  ¬ SurfaceOverlap W1 W2 uBreak

theorem unjash_turns_1_to_5_compatible :
    ∀ u, u.index < Turn.t6.index →
      SurfaceOverlap RepairWorld.bicycle RepairWorld.wristwatch u := by
  intro u hu
  cases u with
  | t1 => exact ⟨.droppedAtShop, trivial, trivial⟩
  | t2 => exact ⟨.whenReady, trivial, trivial⟩
  | t3 => exact ⟨.readyNextTuesday, trivial, trivial⟩
  | t4 => exact ⟨.foundParts, trivial, trivial⟩
  | t5 => exact ⟨.orderedInTime, trivial, trivial⟩
  | t6 => exact False.elim (Nat.lt_irrefl 6 hu)

theorem unjash_turn_6_disjoint :
    ¬ SurfaceOverlap RepairWorld.bicycle RepairWorld.wristwatch Turn.t6 := by
  rintro ⟨s, hBike, hWatch⟩
  cases s <;> cases hBike <;> cases hWatch

theorem unjash_breakdown_at_turn_6 :
    BreakdownAt RepairWorld.bicycle RepairWorld.wristwatch Turn.t6 :=
  ⟨unjash_turns_1_to_5_compatible, unjash_turn_6_disjoint⟩

theorem unjash_surface_agreement_does_not_imply_premise_agreement :
    ∃ W1 W2 : RepairWorld,
      W1 ≠ W2 ∧
      (∀ u, u.index < Turn.t6.index → SurfaceOverlap W1 W2 u) ∧
      ¬ SurfaceOverlap W1 W2 Turn.t6 := by
  refine ⟨.bicycle, .wristwatch, ?_, unjash_turns_1_to_5_compatible, unjash_turn_6_disjoint⟩
  intro h
  exact nomatch h

end Misunderstanding

end EpistemicFoundations
