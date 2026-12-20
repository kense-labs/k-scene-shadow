---- MODULE Contract ----
\* sync: c9b08efe9c0d19229e1fd9aba74c916febfe7880
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@c9b08ef
\* anchor accepted: verification/model.k:5@c9b08ef
\* anchor post: verification/model.k:5@c9b08ef
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {8,10,12}
Observed == {8,10,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@c9b08ef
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
