from flask import Flask, request, jsonify
from sklearn.tree import DecisionTreeClassifier

app = Flask(__name__)

# Example training data:
# [AI people, enemy people, distance, can_upgrade]
training_data = [
    [30, 10, 100, 0],
    [25, 5, 200, 0],
    [20, 18, 100, 0],
    [10, 25, 100, 0],
    [8, 20, 300, 0],
    [40, 15, 100, 1],
    [35, 10, 200, 1],
    [10, 8, 100, 1],
    [12, 10, 300, 1],
]

# The action we want for each training example
training_actions = [
    "attack",
    "attack",
    "attack",
    "defend",
    "defend",
    "upgrade",
    "upgrade",
    "defend",
    "upgrade",
]

# Create and train the machine-learning model
model = DecisionTreeClassifier()
model.fit(training_data, training_actions)


@app.route("/choose_action", methods=["POST"])
def choose_action():
    game_state = request.get_json()

    features = [[
        game_state["ai_people"],
        game_state["enemy_people"],
        game_state["distance"],
        int(game_state["can_upgrade"])
    ]]

    action = model.predict(features)[0]

    print("Game state:", game_state)
    print("AI decision:", action)

    return jsonify({
        "action": action
    })


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)