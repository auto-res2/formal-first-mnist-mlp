"""MNIST の画像を、全結合のニューラルネットワークで分類する実験の、工程ごとの関数。

使った関数や渡したデータの記録は、このコードでは取らない。
"""
import numpy as np
import torch


def load_dataset(path):
    """npz のファイルから、訓練の画像、訓練のラベル、テストの画像、テストのラベルを読む。"""
    with np.load(path) as archive:
        return archive["x_train"], archive["y_train"], archive["x_test"], archive["y_test"]


def preprocess_images(images):
    """画素の値を 255 で割り、画像ごとに 1 行に並べる。"""
    return (images.reshape(len(images), -1) / 255.0).astype(np.float32)


def initialize_model(seed):
    """シードを設定してから、全結合 2 層のモデルを作る。"""
    torch.manual_seed(seed)
    return torch.nn.Sequential(torch.nn.Linear(784, 128), torch.nn.ReLU(), torch.nn.Linear(128, 10))


def train_model(model, features, labels, epochs, batch_size, learning_rate, seed):
    """ミニバッチの確率的勾配降下法で、交差エントロピーを小さくする。エポックごとに、行の順を並べ替える。"""
    torch.manual_seed(seed)
    inputs, targets = torch.from_numpy(features), torch.from_numpy(labels.astype(np.int64))
    optimizer = torch.optim.SGD(model.parameters(), lr=learning_rate)
    loss_function = torch.nn.CrossEntropyLoss()
    model.train()
    for _ in range(epochs):
        order = torch.randperm(len(inputs))
        for start in range(0, len(inputs), batch_size):
            batch = order[start:start + batch_size]
            optimizer.zero_grad()
            loss_function(model(inputs[batch]), targets[batch]).backward()
            optimizer.step()


def predict_labels(model, features):
    """モデルの出力が最も大きいクラスを、予測とする。"""
    model.eval()
    with torch.no_grad():
        return model(torch.from_numpy(features)).argmax(dim=1).numpy()


def compute_accuracy(predicted_labels, true_labels):
    """予測と正解が一致した割合。"""
    return float((predicted_labels == true_labels).mean())
