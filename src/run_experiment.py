"""MNIST のデータセットでニューラルネットワークを学習し、テストデータに対する正解率を出力する。

データのファイルは、実行の前に用意されている。
"""
import json
from pathlib import Path

import mnist_mlp

DATA_PATH = Path("data/mnist.npz")
RESULTS_PATH = Path("results/metrics.json")


def main() -> None:
    train_images, train_labels, test_images, test_labels = mnist_mlp.load_dataset(DATA_PATH)
    train_features = mnist_mlp.preprocess_images(train_images)
    test_features = mnist_mlp.preprocess_images(test_images)
    model = mnist_mlp.initialize_model(seed=0)
    mnist_mlp.train_model(model, train_features, train_labels, epochs=3, batch_size=64, learning_rate=0.1, seed=0)
    predicted_labels = mnist_mlp.predict_labels(model, test_features)
    test_accuracy = mnist_mlp.compute_accuracy(predicted_labels, test_labels)
    RESULTS_PATH.parent.mkdir(parents=True, exist_ok=True)
    RESULTS_PATH.write_text(json.dumps({"testAccuracy": test_accuracy}) + "\n")


if __name__ == "__main__":
    main()
