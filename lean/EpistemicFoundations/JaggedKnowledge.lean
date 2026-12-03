namespace EpistemicFoundations

namespace JaggedKnowledge

inductive OrderOutcome where
  | lt
  | eq
  | gt
  deriving DecidableEq, Repr

def compareNat (a b : Nat) : OrderOutcome :=
  if a < b then .lt else if b < a then .gt else .eq

def comparePairLex (a1 a2 b1 b2 : Nat) : OrderOutcome :=
  match compareNat a1 b1 with
  | .eq => compareNat a2 b2
  | o => o

structure DottedToken where
  left : Nat
  right : Nat
  rightDigits : Nat
  deriving DecidableEq, Repr

def token9_9 : DottedToken := ⟨9, 9, 1⟩
def token9_11 : DottedToken := ⟨9, 11, 2⟩
def token9_1 : DottedToken := ⟨9, 1, 1⟩
def token10_2 : DottedToken := ⟨10, 2, 1⟩

inductive InterpretationFrame where
  | decimal
  | sectionOrVersion
  | calendarDate
  deriving DecidableEq, Repr

def allFrames : List InterpretationFrame :=
  [.decimal, .sectionOrVersion, .calendarDate]

def validCalendarDate (t : DottedToken) : Bool :=
  (1 ≤ t.left) && (t.left ≤ 12) && (1 ≤ t.right) && (t.right ≤ 31)

def frameAdmissible (f : InterpretationFrame) (a b : DottedToken) : Bool :=
  match f with
  | .decimal => (a.rightDigits > 0) && (b.rightDigits > 0)
  | .sectionOrVersion => true
  | .calendarDate => validCalendarDate a && validCalendarDate b

def decimalScaled (t : DottedToken) (scaleDigits : Nat) : Nat :=
  let pow10 := fun n => 10 ^ n
  t.left * pow10 scaleDigits + t.right * pow10 (scaleDigits - t.rightDigits)

def compareUnder (f : InterpretationFrame) (a b : DottedToken) : OrderOutcome :=
  match f with
  | .decimal =>
    let scale := Nat.max a.rightDigits b.rightDigits
    compareNat (decimalScaled a scale) (decimalScaled b scale)
  | .sectionOrVersion =>
    comparePairLex a.left a.right b.left b.right
  | .calendarDate =>
    comparePairLex a.left a.right b.left b.right

def subtokenRightCompare (a b : DottedToken) : OrderOutcome :=
  comparePairLex a.left a.right b.left b.right

inductive ContextCue where
  | neutral
  | explicitDecimal
  | explicitVersion
  | explicitDate
  | salientDateEvent
  deriving DecidableEq, Repr

def contextBiasedFrame : ContextCue → InterpretationFrame
  | .neutral => .decimal
  | .explicitDecimal => .decimal
  | .explicitVersion => .sectionOrVersion
  | .explicitDate => .calendarDate
  | .salientDateEvent => .calendarDate

inductive CausalMechanism where
  | frameRule (f : InterpretationFrame)
  | contextBias (c : ContextCue)
  | integerSubtokenSplit
  deriving DecidableEq, Repr

def mechanismOutput (m : CausalMechanism) (a b : DottedToken) : OrderOutcome :=
  match m with
  | .frameRule f => compareUnder f a b
  | .contextBias c => compareUnder (contextBiasedFrame c) a b
  | .integerSubtokenSplit => subtokenRightCompare a b

inductive ComparisonJudgment where
  | determined (frame : InterpretationFrame) (outcome : OrderOutcome)
  | unanimous (frames : List InterpretationFrame) (outcome : OrderOutcome)
  | residual (candidates : List (InterpretationFrame × OrderOutcome))
  deriving DecidableEq, Repr

def admissibleEvaluations (a b : DottedToken) : List (InterpretationFrame × OrderOutcome) :=
  (allFrames.filter fun f => frameAdmissible f a b).map fun f => (f, compareUnder f a b)

def evalWithResidual (explicitFrame : Option InterpretationFrame) (a b : DottedToken) : ComparisonJudgment :=
  match explicitFrame with
  | some f => .determined f (compareUnder f a b)
  | none =>
    let evals := admissibleEvaluations a b
    match evals with
    | [] => .residual []
    | (_, firstOut) :: _ =>
      if evals.all (fun p => p.2 == firstOut) then
        .unanimous (evals.map Prod.fst) firstOut
      else
        .residual evals

theorem decimal_9_9_gt_9_11 :
    compareUnder .decimal token9_9 token9_11 = .gt := by
  decide

theorem version_9_9_lt_9_11 :
    compareUnder .sectionOrVersion token9_9 token9_11 = .lt := by
  decide

theorem date_9_9_lt_9_11 :
    compareUnder .calendarDate token9_9 token9_11 = .lt := by
  decide

theorem unframed_9_9_vs_9_11_is_residual :
    evalWithResidual none token9_9 token9_11 =
      .residual [(.decimal, .gt), (.sectionOrVersion, .lt), (.calendarDate, .lt)] := by
  decide

theorem unframed_9_1_vs_10_2_is_unanimous :
    evalWithResidual none token9_1 token10_2 =
      .unanimous [.decimal, .sectionOrVersion, .calendarDate] .lt := by
  decide

inductive QueryKind where
  | bareMagnitude
  | sectionLookup
  | dateOrdering
  deriving DecidableEq, Repr

def commonsenseProfile : QueryKind → InterpretationFrame
  | .bareMagnitude => .decimal
  | .sectionLookup => .sectionOrVersion
  | .dateOrdering => .calendarDate

theorem explicit_frame_resolves_conflict (f : InterpretationFrame) :
    evalWithResidual (some f) token9_9 token9_11 =
      .determined f (compareUnder f token9_9 token9_11) := by
  rfl

theorem commonsense_profile_resolves_bare_magnitude :
    evalWithResidual (some (commonsenseProfile .bareMagnitude)) token9_9 token9_11 =
      .determined .decimal .gt := by
  decide

theorem output_alone_cannot_separate_causes :
    mechanismOutput (.frameRule .sectionOrVersion) token9_9 token9_11 = .lt ∧
    mechanismOutput (.frameRule .calendarDate) token9_9 token9_11 = .lt ∧
    mechanismOutput (.contextBias .salientDateEvent) token9_9 token9_11 = .lt ∧
    mechanismOutput .integerSubtokenSplit token9_9 token9_11 = .lt := by
  decide

end JaggedKnowledge

end EpistemicFoundations
