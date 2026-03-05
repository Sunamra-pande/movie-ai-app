from movie_ai_recommender import evaluate_ml_recommender, load_db


def main() -> None:
    db = load_db()
    metrics = evaluate_ml_recommender(db, k=5)
    print("=== ML Evaluation ===")
    print(f"Evaluated users: {int(metrics['evaluated_users'])}")
    print(f"Hit Rate@5: {metrics['hit_rate_at_k']:.2f}")


if __name__ == "__main__":
    main()
