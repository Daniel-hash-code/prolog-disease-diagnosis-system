# Prolog Disease-Diagnosis System

## 1. Overview

This project is a knowledge-based disease-diagnosis system developed using SWI-Prolog. It identifies possible diseases based on symptoms provided by a user.

The system models two diseases: **Common Cold** and **Influenza (Flu)**, which share symptoms such as coughing, headache, fatigue and sore throat.

## 2. Objectives

- Represent diseases and symptoms using Prolog facts.
- Apply recursive rules to check patient symptoms.
- Implement all-symptoms and certainty-factor diagnosis approaches.
- Accept symptoms through interactive user input.
- Calculate diagnostic confidence.
- Explain which symptoms contributed to a diagnosis.

## 3. System Implementation

The system uses two diagnostic approaches:

**All-Symptoms Approach:** Diagnoses a disease only when all its associated symptoms are present. Recursion is used to check the patient's symptom list.

**Certainty-Factor Approach:** Assigns weights to symptom-disease relationships and calculates a confidence percentage. A diagnosis requires at least 70% confidence and three matching symptoms.

The system also uses `read/1` to collect symptoms interactively and provides an explanation predicate to display the symptoms supporting a diagnosis.

## 4. Running the System

1. Install SWI-Prolog.
2. Open the project directory.
3. Load the program:

```prolog
?- [diseasediagnosissystem].
```

4. Start the interactive system:

```prolog
?- diagnose_interactive.
```

5. Enter symptoms as a Prolog list, for example:

```prolog
[fever, chills, headache].
```

## 5. Testing

The following tests demonstrate the all-symptoms approach:

**Successful Common Cold diagnosis:**

```prolog
?- diagnosis_all(common_cold,
   [runny_nose, sneezing, sore_throat, cough,
    mild_fever, fatigue, nasal_congestion, headache],
   Confidence).

Confidence = 100.
```

**Successful Influenza diagnosis:**

```prolog
?- diagnosis_all(influenza,
   [fever, body_ache, chills, fatigue, headache,
    cough, sore_throat, muscle_ache, runny_nose],
   Confidence).

Confidence = 100.
```

**Failed diagnosis:**

```prolog
?- diagnosis_all(common_cold,
   [runny_nose, headache], Confidence).

false.
```

Certainty-factor, interactive and explanation tests are demonstrated in the project screenshots.

## 6. Limitation and Improvement

Common Cold and Influenza share symptoms, making symptom-based diagnosis unreliable in some cases. The system also uses simplified certainty values rather than clinically validated probabilities.

It could be improved by incorporating laboratory test results, additional medical knowledge and clinically validated certainty values.

## 7. Conclusion

The project demonstrates how Prolog facts, rules, recursion and certainty factors can be used to represent knowledge and perform disease-diagnosis reasoning. It also demonstrates interactive input and explanation facilities.

