from flask import Flask, request, jsonify
from random import Random

from sklearn.ensemble import RandomForestClassifier

app = Flask(__name__)

# The model is trained on candidate actions rather than on fixed room coordinates.
# Each row describes one possible source-house -> target-house action.
#
# Features:
# [source_people, source_capacity, target_people, target_capacity,
#  target_owner, distance, ai_total, enemy_total]
#
# target_owner: 0 = neutral, 1 = enemy
def make_training_data():
    rng = Random(42)
    features = []
    labels = []

    for _ in range(5000):
        source_people = rng.randint(1, 250)
        source_capacity = rng.choice([30, 100, 250])
        target_people = rng.randint(0, 250)
        target_capacity = rng.choice([30, 100, 250])
        target_owner = rng.randint(0, 1)
        distance = rng.randint(32, 1400)
        ai_total = rng.randint(1, 1200)
        enemy_total = rng.randint(0, 1200)

        # These labels provide sensible initial training data.
        # Later, they can be replaced with recorded human-game decisions.
        score = 0

        if target_owner == 1:
            score += 3
        else:
            score += 2

        if source_people > target_people + 5:
            score += 3
        else:
            score -= 3

        if target_people <= 10:
            score += 2

        if distance < 300:
            score += 2
        elif distance > 800:
            score -= 2

        if ai_total < enemy_total:
            score += 1

        features.append([
            source_people,
            source_capacity,
            target_people,
            target_capacity,
            target_owner,
            distance,
            ai_total,
            enemy_total,
        ])

        labels.append(1 if score >= 5 else 0)

    return features, labels


training_features, training_labels = make_training_data()

model = RandomForestClassifier(
    n_estimators=80,
    random_state=42,
    class_weight="balanced"
)
model.fit(training_features, training_labels)


@app.route("/choose_action", methods=["POST"])
def choose_action():
    game_state = request.get_json(silent=True) or {}
    candidates = game_state.get("candidates", [])

    if not candidates:
        return jsonify({
            "action": "wait",
            "candidate_index": -1
        })

    candidate_features = []

    for candidate in candidates:
        candidate_features.append([
            candidate["source_people"],
            candidate["source_capacity"],
            candidate["target_people"],
            candidate["target_capacity"],
            candidate["target_owner"],
            candidate["distance"],
            game_state.get("ai_total", 0),
            game_state.get("enemy_total", 0),
        ])

    # Select the candidate with the highest learned probability of being a
    # sensible action. The candidate index refers to the live GameMaker array.
    probabilities = model.predict_proba(candidate_features)[:, 1]
    best_index = int(probabilities.argmax())

    print(
        "AI selected candidate",
        best_index,
        "with confidence",
        round(float(probabilities[best_index]), 3)
    )

    return jsonify({
        "action": "attack",
        "candidate_index": best_index
    })


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
