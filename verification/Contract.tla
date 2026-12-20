---- MODULE Contract ----
\* sync: 3f57d6b48f23a1ce1ca2722f3b625b4ddc0e448b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@3f57d6b
\* anchor accepted: verification/model.k:5@3f57d6b
\* anchor post: verification/model.k:5@3f57d6b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {9,12,13,16}
Observed == {9,12,13,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@3f57d6b
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
