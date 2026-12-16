/*
 Assignment 2: A Prolog Disease-Diagnosis System
Diseases: Common Cold and Influenza (Flu)
*/

% Disease Facts
disease(common_cold).
disease(influenza).

/* Symptoms
 Format: disease_symptom(Disease, Symptom, CertainityFactor(CF)). */

% Common Cold symptoms
disease_symptom(common_cold, runny_nose, 0.95).
disease_symptom(common_cold, sneezing, 0.90).
disease_symptom(common_cold, sore_throat, 0.80).
disease_symptom(common_cold, cough, 0.75).
disease_symptom(common_cold, mild_fever, 0.45).
disease_symptom(common_cold, fatigue, 0.50).
disease_symptom(common_cold, nasal_congestion, 0.45).
disease_symptom(common_cold, headache, 0.10).

% Influenza symptoms
disease_symptom(influenza, fever, 0.95).
disease_symptom(influenza, body_ache, 0.90).
disease_symptom(influenza, chills, 0.85).
disease_symptom(influenza, fatigue, 0.85).
disease_symptom(influenza, headache, 0.80).
disease_symptom(influenza, cough, 0.75).
disease_symptom(influenza, sore_throat, 0.55).
disease_symptom(influenza, runny_nose, 0.30).

% Wording used when the program questions the user
symptom_question(sneezing,  'Are you sneezing a lot').
symptom_question(runny_nose,  'Do you have a runny nose').
symptom_question(nasal_congestion, 'Do you have a blocked or stuffy nose').
symptom_question(sore_throat,  'Do you have a sore throat').
symptom_question(cough,   'Do you have a cough').
symptom_question(headache,   'Do you have a headache').
symptom_question(fatigue,   'Do you feel very tired or weak').
symptom_question(fever,   'Do you have a fever (high temperature)').
symptom_question(chills,  'Do you have chills or shivering').
symptom_question(body_ache,  'Do you have muscle or body aches').

% Recursive rules
% Check whether all disease symptoms are present in the patient's symptom list.

all_present([], _).
all_present([Symptom|Rest], PatientSymptoms):-
    member(Symptom, PatientSymptoms), all_present(Rest, PatientSymptoms).

% All symptoms diagnosis 
% Approach one
diagnosis_all(Disease, PatientSymptoms, 100):-
    disease(Disease), 
    findall(Symptom, disease_symptom(Disease, Symptom, _), DiseaseSymptoms),

    all_present(DiseaseSymptoms, PatientSymptoms).

% Threshhold of certainity
% Approach two
min_confidence(0.70).       %Combined CF must reach 70%
min_matches(3).             % and at least these three symptoms must match

% Calculate the total certainty factor for a disease.
total_weight(Disease, Total) :-
    findall(
        CF,
        disease_symptom(Disease, _, CF),
        Weights
    ),
    sum_list(Weights, Total).

% Find the symptoms matching the patient's symptoms.
matched_symptoms(Disease, PatientSymptoms, MatchedSymptoms) :-
    findall(
        Symptom,
        (
            disease_symptom(Disease, Symptom, _),
            member(Symptom, PatientSymptoms)
        ),
        MatchedSymptoms
    ).

% Calculate the combined certainty factor of matching symptoms.

matched_weight(Disease, PatientSymptoms, MatchedTotal) :-
    findall(
        CF,
        (disease_symptom(Disease, Symptom, CF),
        member(Symptom, PatientSymptoms)),
        MatchedWeights
    ),
    sum_list(MatchedWeights, MatchedTotal).


% Count the number of matching symptoms.
matched_count(Disease, PatientSymptoms, Count) :-
    matched_symptoms(Disease, PatientSymptoms, Symptoms),
    length(Symptoms, Count).

% Apply the certainty-factor diagnosis rule.
diagnosis_cf(Disease, PatientSymptoms, ConfidencePercent) :-
    disease(Disease),

    total_weight(Disease, Total),
    Total > 0,

    matched_weight(Disease, PatientSymptoms, Matched),

    matched_count(Disease, PatientSymptoms, Count),

    min_matches(MinMatches),
    Count >= MinMatches,

    Confidence is Matched / Total,

    min_confidence(MinConfidence),
    Confidence >= MinConfidence,

    ConfidencePercent is Confidence * 100.

% % Calculate the percentage CF
% diagnosis_cf(Disease, PatientSymptoms, Confidence):-
%     disease(Disease), 
%     total_weight(Disease, Total),
%     Total > 0,
%     matched_weight(Disease, PatientSymptoms, Matched),
%     Confidence is (Matched/Total) * 100,
%     confidence >=50.


% Explanation Facility
explanation(Disease, PatientSymptoms, MatchedSymptoms) :-
    disease(Disease),

    matched_symptoms(
        Disease,
        PatientSymptoms,
        MatchedSymptoms
    ).

explain(Disease, PatientSymptoms) :-
    explanation(Disease, PatientSymptoms, MatchedSymptoms),

    format(
        'Symptoms supporting ~w: ~w~n',
        [Disease, MatchedSymptoms]
    ).


% Display the explanation to the user
display_results([], _, _) :-
    write('No disease was diagnosed using this approach.'),
    nl.

display_results(
    [Disease-Confidence|Rest], PatientSymptoms,  _ ) :-
    format('Possible disease: ~w~n', [Disease]),
    format('Confidence: ~2f%~n', [Confidence]),

    explain(Disease, PatientSymptoms),
    nl,
    display_results(Rest, PatientSymptoms, _).

% Interactive Input
% Ask one symptom question and validate the answer.
ask_yes_no(Question, Answer) :-
    format('~w (yes/no): ', [Question]),

    read(Response),
    (
        Response == yes -> Answer = yes ;
        Response == no -> Answer = no ;
            write('Please enter yes. or no.'), nl,
            ask_yes_no(Question, Answer)
    ).


% Recursively ask all symptom questions.
ask_symptoms([], []).

ask_symptoms([Symptom|Rest], PatientSymptoms) :-
    symptom_question(Symptom, Question),
    ask_yes_no(Question, Answer),
    ask_symptoms(Rest, RemainingSymptoms),
    (
        Answer == yes ->
            PatientSymptoms = [Symptom|RemainingSymptoms] ;
            PatientSymptoms = RemainingSymptoms
    ).

% Main interactive diagnosis
run_diagnosis :-
    nl,
    write('     DISEASE DIAGNOSIS SYSTEM'), nl,nl,

    findall(
        Symptom,
        disease_symptom(_, Symptom, _),
        AllSymptoms
    ),

    sort(AllSymptoms, UniqueSymptoms),

    write('Please answer each question using yes. or no.'), nl,
    nl,

    ask_symptoms(UniqueSymptoms, PatientSymptoms),

    nl,
    format('Your reported symptoms: ~w~n', [PatientSymptoms]),

    % Approach One
    nl,
    write('========== APPROACH ONE =========='), nl,
    write('ALL-SYMPTOMS DIAGNOSIS'), nl,

    findall(
        Disease-Confidence,
        diagnosis_all(Disease, PatientSymptoms, Confidence),
        AllResults
    ),

    display_results(AllResults, PatientSymptoms, all),

    % Approach Two
    nl,
    write('========== APPROACH TWO =========='), nl,
    write('CERTAINTY-FACTOR DIAGNOSIS'), nl,

    findall(
        Disease-Confidence,
        diagnosis_cf(Disease, PatientSymptoms, Confidence),
        CFResults
    ),

    display_results(CFResults, PatientSymptoms, certainty),

    nl,
    write('======= END OF DIAGNOSIS ======='), nl.