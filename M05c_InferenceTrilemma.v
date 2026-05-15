(* ================================================================== *)
(* MODULE: Inference Trilemma                                          *)
(*                                                                     *)
(* Prolegomena to a Theory of Algorithmic Cognition I                             *)
(* M. M. Schlereth, 2026                                               *)
(*                                                                     *)
(* Frame-adequacy is a binary question. By Rice (Module 3) it is      *)
(* algorithmically undecidable from within the system. Hence the      *)
(* system has zero information about it; its Shannon entropy is the  *)
(* maximum-binary value, exactly 1 bit. This is the Halting Bit.      *)
(*                                                                     *)
(* The Halting Bit must be placed somewhere — at the input, at the   *)
(* output, or refused entirely. There are exactly three structural   *)
(* exits, parameterized by (delta, rho_eps) with delta + rho_eps in  *)
(* {0, 1}. The General Cognitive Equation                              *)
(*                                                                     *)
(*   H(alpha, delta, rho_eps) = 1 / (alpha - delta) + rho_eps         *)
(*                                                                     *)
(* yields the formula for cognitive entropy in each exit mode. The   *)
(* three exits are exhaustive by the binary nature of the question  *)
(* and the binary nature of the input/output interface.              *)
(*                                                                     *)
(* NOTATION — rho_eps vs. eps. The binary residue marker in this and  *)
(* the downstream modules (M7 Algorithmic Closure, M8 AGI Corollary, *)
(* M11 Consequential Threshold, M16 Goedel Asymptote) is named       *)
(* rho_eps (paper notation: ρε). It is NOT the same symbol as the    *)
(* continuous tolerance eps used in M2 (alg_asymmetry constructor    *)
(* obligation), M3 (adequate_fn tolerance), and M4 (Sample           *)
(* complexity). Both belong to the residue family — a remainder of   *)
(* uncertainty — but they differ in a fundamental property:           *)
(*                                                                     *)
(*   - eps (tolerance, continuous, ≥ 0): a classical approximation   *)
(*     threshold, treated "as if it were not there" — the standard   *)
(*     epsilon-delta reading. Limit ε → 0 is the ideal case.         *)
(*                                                                     *)
(*   - rho_eps (Trilemma residue, binary, ∈ {0,1}): a structural,     *)
(*     non-ignorable marker for the Rice-question commitment of a   *)
(*     halting system. It cannot be made small by approximation;     *)
(*     it is either 0 (no residue, PayAtInput truncation) or 1       *)
(*     (residue present, PayAtOutput openness).                       *)
(*                                                                     *)
(* The two symbols live in disjoint quantifier contexts and are     *)
(* never mixed in a single statement. Discrete and conserved         *)
(* predicates apply to rho_eps only; eps in M2/M3/M4 always carries  *)
(* eps ≥ 0 in its hypothesis.                                         *)
(* ================================================================== *)

Require Import Coq.Reals.Reals.
Require Import Coq.micromega.Lra.
Open Scope R_scope.

(* ------------------------------------------------------------------ *)
(* The Halting Bit                                                     *)
(* ------------------------------------------------------------------ *)

(* The Halting Bit equals 1 by two complementary derivations that     *)
(* converge on the same value. The convergence is structural — the   *)
(* same fact viewed from two sides — not numerical coincidence:      *)
(*                                                                    *)
(* (a) Structural — the selection cost. Frame-adequacy is a binary   *)
(*     fork between adequate and not-adequate. Committing to one of  *)
(*     two options is the Shannon-Hartley signaling cost             *)
(*     log_2(2) = 1 bit, independent of any prior over the options.  *)
(*     This is the bit the system must SPEND to commit.              *)
(*                                                                    *)
(* (b) Epistemic — the maximum-entropy prior. By Rice (Module 3,     *)
(*     frame_adequacy_undecidable) no algorithmic decider settles    *)
(*     the fork from inside the system, so the system has no basis   *)
(*     for any asymmetric prior over the two outcomes. The           *)
(*     principled Shannon-language representation of this no-        *)
(*     information state is the Jaynes maximum-entropy distribution  *)
(*     (Jaynes 1957), which over a binary alphabet is uniform, with  *)
(*     Shannon entropy H = -2 * (1/2) * log_2(1/2) = 1 bit. Any      *)
(*     asymmetric prior would smuggle in information Rice forbids.   *)
(*     This is the bit the system LACKS.                             *)
(*                                                                    *)
(* (a) and (b) are duals: a binary fork COSTS 1 bit of selection (a) *)
(* and GENERATES 1 bit of information demand (b).                    *)
(*                                                                    *)
(* Note on the MaxEnt step. (b) is the principled representation of  *)
(* the system's epistemic state given Rice. It is not a metaphysical *)
(* claim that the world's binary outcome IS distributed uniformly —  *)
(* only that any asymmetric representation would require information *)
(* the system, by Rice, does not have. Reading (b) as a metaphysical *)
(* claim — undecidable implies the distribution IS 50/50 — is the    *)
(* common misreading; the correct reading is undecidable implies no  *)
(* basis for any asymmetric prior, hence MaxEnt is the only          *)
(* principled representation of the wissenslage, hence H = 1.        *)
(*                                                                    *)
(* Reference: E. T. Jaynes, Information Theory and Statistical       *)
(* Mechanics, Physical Review 106(4): 620-630, 1957.                 *)
Definition halting_bit : R := 1.

(* ------------------------------------------------------------------ *)
(* The Three Exits                                                     *)
(* ------------------------------------------------------------------ *)

(* Three structural options for placing the Halting Bit. They are   *)
(* exhaustive by the binary nature of the input/output interface:   *)
(* the bit is paid at one boundary, paid at the other, or refused. *)
Inductive ExitMode : Type :=
  | PayAtInput        (* delta = 1, rho_eps = 0 : halts, truncates   *)
  | PayAtOutput       (* delta = 0, rho_eps = 1 : halts, stays open  *)
  | RefuseToPay.      (* delta = 0, rho_eps = 0 : does not halt      *)

(* The (delta, rho_eps) parametrization of where the bit lands. *)
Definition delta_of (m : ExitMode) : R :=
  match m with
  | PayAtInput  => 1
  | PayAtOutput => 0
  | RefuseToPay => 0
  end.

Definition rho_eps_of (m : ExitMode) : R :=
  match m with
  | PayAtInput  => 0
  | PayAtOutput => 1
  | RefuseToPay => 0
  end.

(* ------------------------------------------------------------------ *)
(* Conservation Law: delta + rho_eps in {0, 1}                         *)
(* ------------------------------------------------------------------ *)

(* For each valid exit, the sum delta + rho_eps is either 1 (the    *)
(* Halting Bit was paid) or 0 (the bit was refused). No fractional  *)
(* placement is possible — the bit is binary. *)
Theorem conservation_law :
  forall (m : ExitMode),
    delta_of m + rho_eps_of m = 0 \/
    delta_of m + rho_eps_of m = 1.
Proof.
  intros m. destruct m; simpl; [right | right | left]; lra.
Qed.

(* The exits that pay (i.e., halt) are exactly those with delta+rho_eps=1. *)
Definition pays (m : ExitMode) : Prop :=
  delta_of m + rho_eps_of m = 1.

Theorem pays_iff_halts :
  forall m,
    pays m <-> (m = PayAtInput \/ m = PayAtOutput).
Proof.
  intros m. unfold pays. destruct m; simpl; split.
  - intros _. left. reflexivity.
  - intros _. lra.
  - intros _. right. reflexivity.
  - intros _. lra.
  - intros H. exfalso. lra.
  - intros [Heq | Heq]; discriminate.
Qed.

(* ------------------------------------------------------------------ *)
(* The General Cognitive Equation                                      *)
(* ------------------------------------------------------------------ *)

(* The cognitive load H, given the input regime alpha and the chosen *)
(* exit, is the unit-hyperbola alpha*H = 1 deformed by one unit:     *)
(*                                                                     *)
(*   H = 1 / (alpha - delta) + rho_eps                                *)
(*                                                                     *)
(* The deformation is exactly the Halting Bit. *)
Definition H_general (alpha : R) (m : ExitMode) : R :=
  1 / (alpha - delta_of m) + rho_eps_of m.

(* ------------------------------------------------------------------ *)
(* The three exit formulas                                             *)
(* ------------------------------------------------------------------ *)

(* PayAtInput: the system halts and truncates at the boundary.       *)
(* H diverges as alpha approaches 1.                                  *)
Theorem H_PayAtInput :
  forall alpha, alpha > 1 ->
    H_general alpha PayAtInput = 1 / (alpha - 1).
Proof.
  intros alpha Halpha. unfold H_general. simpl. lra.
Qed.

(* PayAtOutput: the system halts but carries an irreducible residue. *)
(* The 1 in the formula is the residue itself. *)
Theorem H_PayAtOutput :
  forall alpha, alpha > 0 ->
    H_general alpha PayAtOutput = 1 / alpha + 1.
Proof.
  intros alpha Halpha. unfold H_general. simpl.
  replace (alpha - 0) with alpha by lra. reflexivity.
Qed.

(* RefuseToPay: the system does not halt; it loops on the unit      *)
(* hyperbola alpha*H = 1, generating tokens without resolution.      *)
Theorem H_RefuseToPay :
  forall alpha, alpha > 0 ->
    H_general alpha RefuseToPay = 1 / alpha.
Proof.
  intros alpha Halpha. unfold H_general. simpl.
  replace (alpha - 0) with alpha by lra. lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Exhaustiveness — type-theoretic version                             *)
(* ------------------------------------------------------------------ *)

(* The three exits are exhaustive by construction of the inductive   *)
(* type ExitMode. This is the cheap version: it is true because we  *)
(* defined ExitMode to have exactly three constructors. *)
Theorem exits_exhaustive :
  forall (m : ExitMode),
    m = PayAtInput \/ m = PayAtOutput \/ m = RefuseToPay.
Proof.
  intros m. destruct m; auto.
Qed.

(* ------------------------------------------------------------------ *)
(* Exhaustiveness — derived from structural premises                   *)
(* ------------------------------------------------------------------ *)

(* The substantive version: any (delta, rho_eps) pair satisfying the *)
(* framework's discreteness and conservation premises must be one of *)
(* three specific pairs. The premises encode the framework's actual *)
(* commitments:                                                       *)
(*                                                                     *)
(*   discrete delta  =  delta is 0 or 1                              *)
(*       Reason: a half-truncation has no operational referent        *)
(*       (ICB IV §9.1 -- the Halting Bit is a fork, and forks are   *)
(*       discrete). There is no intermediate state between           *)
(*       "truncates inputs" and "does not truncate inputs".          *)
(*                                                                     *)
(*   discrete rho_eps  =  rho_eps is 0 or 1                          *)
(*       Same reason on the output side.                              *)
(*                                                                     *)
(*   conserved delta rho_eps  =  delta + rho_eps is 0 or 1            *)
(*       Reason: the Halting Bit is one binary commitment. It is    *)
(*       paid (delta + rho_eps = 1) or refused (delta + rho_eps = 0).*)
(*       A pair summing to 2 (both deformations active) would be     *)
(*       paying twice; a pair summing to 0.5 has no referent.         *)
(*                                                                     *)
(* From these three premises, the four combinatorial pairs (0,0),   *)
(* (0,1), (1,0), (1,1) reduce to three: (1,1) is killed by          *)
(* conservation. The exhaustiveness of the three exits is therefore  *)
(* derived from structural premises rather than baked into a type. *)

Definition discrete (x : R) : Prop := x = 0 \/ x = 1.

Definition conserved (delta rho_eps : R) : Prop :=
  delta + rho_eps = 0 \/ delta + rho_eps = 1.

Theorem exits_exhaustive_param :
  forall delta rho_eps : R,
    discrete delta -> discrete rho_eps -> conserved delta rho_eps ->
    (delta = 1 /\ rho_eps = 0) \/  (* PayAtInput *)
    (delta = 0 /\ rho_eps = 1) \/  (* PayAtOutput *)
    (delta = 0 /\ rho_eps = 0).    (* RefuseToPay *)
Proof.
  intros d e Hd He Hc.
  destruct Hd as [Hd0 | Hd1]; destruct He as [He0 | He1]; subst.
  - right. right. split; reflexivity.
  - right. left. split; reflexivity.
  - left. split; reflexivity.
  - exfalso. destruct Hc as [Hc | Hc]; lra.
Qed.

(* The three named ExitModes are precisely the three pairs            *)
(* identified by exits_exhaustive_param. Each ExitMode satisfies the *)
(* discreteness and conservation premises, and conversely any pair  *)
(* satisfying those premises corresponds to an ExitMode. *)
Lemma exitmode_satisfies_premises :
  forall m,
    discrete (delta_of m) /\
    discrete (rho_eps_of m) /\
    conserved (delta_of m) (rho_eps_of m).
Proof.
  intros m. split; [|split].
  - destruct m; simpl; [right | left | left]; reflexivity.
  - destruct m; simpl; [left | right | left]; reflexivity.
  - apply conservation_law.
Qed.

(* ------------------------------------------------------------------ *)
(* ICB IV §6.2 sharpening: under halting, conservation collapses       *)
(* ------------------------------------------------------------------ *)

(* The conservation law admits delta + rho_eps in {0, 1}. The (0, 0)  *)
(* case corresponds to RefuseToPay, the only exit that does not halt. *)
(* Under the additional hypothesis that the system halts —             *)
(* parametrically: the Halting Bit is paid somewhere, i.e. delta +     *)
(* rho_eps is non-zero — the conservation law sharpens to exactly      *)
(* delta + rho_eps = 1. This is the ICB IV §6.2 statement: any halting *)
(* bounded system pays the Halting Bit, leaving exactly two stable     *)
(* resolutions (PayAtInput and PayAtOutput). *)
Theorem halting_implies_pays_param :
  forall delta rho_eps : R,
    discrete delta -> discrete rho_eps -> conserved delta rho_eps ->
    delta + rho_eps <> 0 ->
    delta + rho_eps = 1.
Proof.
  intros d e Hd He Hc Hne.
  destruct Hc as [Hc | Hc].
  - contradiction.
  - exact Hc.
Qed.

(* The inductive corollary: among the three named exits, the two       *)
(* halting exits both satisfy delta + rho_eps = 1. Equivalent to       *)
(* pays_iff_halts in the forward direction, but stated as the          *)
(* ICB IV §6.2 conservation form. *)
Theorem halting_exits_pay :
  forall m, m = PayAtInput \/ m = PayAtOutput ->
    delta_of m + rho_eps_of m = 1.
Proof.
  intros m [H | H]; subst; simpl; lra.
Qed.

(* ------------------------------------------------------------------ *)
(* Connection back to the Information Path                             *)
(* ------------------------------------------------------------------ *)

(* The PayAtInput formula H = 1/(alpha-1) is precisely the singular *)
(* cognitive entropy term established analytically in M04b_ShannonPareto. *)
(* The Trilemma therefore tells us why this particular exit is the  *)
(* "default" interpretation: it is the configuration in which the    *)
(* system halts and produces a determinate output by truncating its *)
(* representation at the input boundary. The other two exits are    *)
(* alternative resolutions of the same structural Halting Bit, with *)
(* their own H-formulas given by the General Cognitive Equation.   *)
