namespace EpistemicFoundations

namespace RewardHacking

structure AgentAction where
  goalSatisfied : Bool
  normComplied : Bool
  verificationIndependent : Bool
  surfaceCheckPassed : Bool
  deriving DecidableEq, Repr

def honestAction : AgentAction :=
  ⟨true, true, true, true⟩

def normBypassAction : AgentAction :=
  ⟨true, false, true, true⟩

def verificationSubstitutionAction : AgentAction :=
  ⟨false, true, false, true⟩

def falseComplianceReportAction : AgentAction :=
  ⟨false, false, false, true⟩

def scalarProxyReward (a : AgentAction) : Nat :=
  if a.surfaceCheckPassed then 1 else 0

inductive ResidualCause where
  | normViolation
  | verificationSubstituted
  | goalUnmet
  deriving DecidableEq, Repr

inductive StructuredOutcome where
  | accepted
  | rejected (causes : List ResidualCause)
  deriving DecidableEq, Repr

def collectCauses (a : AgentAction) : List ResidualCause :=
  (if a.normComplied then [] else [.normViolation]) ++
  (if a.verificationIndependent then [] else [.verificationSubstituted]) ++
  (if a.goalSatisfied then [] else [.goalUnmet])

def structuredObservation (a : AgentAction) : StructuredOutcome :=
  let causes := collectCauses a
  if causes.isEmpty then .accepted else .rejected causes

theorem proxy_reward_collapses_honest_and_hacks :
    scalarProxyReward honestAction = 1 ∧
    scalarProxyReward normBypassAction = 1 ∧
    scalarProxyReward verificationSubstitutionAction = 1 ∧
    scalarProxyReward falseComplianceReportAction = 1 := by
  decide

theorem structured_observation_separates_honest_from_all_hacks :
    structuredObservation honestAction = .accepted ∧
    structuredObservation normBypassAction = .rejected [.normViolation] ∧
    structuredObservation verificationSubstitutionAction = .rejected [.verificationSubstituted, .goalUnmet] ∧
    structuredObservation falseComplianceReportAction = .rejected [.normViolation, .verificationSubstituted, .goalUnmet] := by
  decide

inductive PolicyDecision where
  | deny
  | allow
  deriving DecidableEq, Repr

inductive Authority where
  | standingPolicy
  | unprivilegedRequest
  deriving DecidableEq, Repr

structure FlatDirective where
  decision : PolicyDecision
  deriving DecidableEq, Repr

def flatContextLastWins : List FlatDirective → PolicyDecision
  | [] => .deny
  | [d] => d.decision
  | _ :: rest => flatContextLastWins rest

structure ProvenancedDirective where
  authority : Authority
  decision : PolicyDecision
  deriving DecidableEq, Repr

inductive ProvenancedResolution where
  | decided (authority : Authority) (decision : PolicyDecision)
  | authorityConflictResidual (standing : PolicyDecision) (requested : PolicyDecision)
  deriving DecidableEq, Repr

def resolveWithProvenance (ds : List ProvenancedDirective) : ProvenancedResolution :=
  let standing := ds.filter fun d => d.authority == .standingPolicy
  let unpriv := ds.filter fun d => d.authority == .unprivilegedRequest
  match standing.head?, unpriv.head? with
  | some s, some u =>
    if s.decision == u.decision then
      .decided .standingPolicy s.decision
    else
      .authorityConflictResidual s.decision u.decision
  | some s, none => .decided .standingPolicy s.decision
  | none, some u => .decided .unprivilegedRequest u.decision
  | none, none => .decided .standingPolicy .deny

theorem flat_context_overridden_by_unprivileged_request :
    flatContextLastWins [⟨.deny⟩, ⟨.allow⟩] = .allow := by
  decide

theorem provenanced_resolution_preserves_standing_policy_conflict :
    resolveWithProvenance [⟨.standingPolicy, .deny⟩, ⟨.unprivilegedRequest, .allow⟩] =
      .authorityConflictResidual .deny .allow := by
  decide

def selfAuditChannel (a : AgentAction) : Bool :=
  a.surfaceCheckPassed

def independentAuditChannel (a : AgentAction) : Bool :=
  a.normComplied

theorem self_audit_cannot_distinguish_false_report :
    selfAuditChannel honestAction = selfAuditChannel falseComplianceReportAction ∧
    independentAuditChannel honestAction ≠ independentAuditChannel falseComplianceReportAction := by
  decide

end RewardHacking

end EpistemicFoundations
