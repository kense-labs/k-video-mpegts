---- MODULE Contract ----
\* sync: 699f836efb2e9153f3bd4dce3246135fe2c9b7d1
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@699f836
\* anchor accepted: verification/model.k:5@699f836
\* anchor post: verification/model.k:5@699f836
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,5}
Observed == {1,5}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@699f836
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
