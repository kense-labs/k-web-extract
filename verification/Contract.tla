---- MODULE Contract ----
\* sync: b166e1975e9ab8b9f21fb8e12c16c488c1637794
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@b166e19
\* anchor accepted: verification/model.k:5@b166e19
\* anchor post: verification/model.k:5@b166e19
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3,4,5,6,13}
Observed == {1,2,3,4,5,6,13}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@b166e19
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
