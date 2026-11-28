import Spec
/-! 検証される値。parse_claims.py が生成する。手で編集しない。 -/
namespace Values
open Spec
def artifact : Artifact := { digest := "sha256:b74be20ec2fcecf8db5e71208ed95746e4ec95ef9d50071ee51986dd7b3dc29b" }
def verifiedCommit : String := "04a7b55d5dff2402cfbe0881b3e19faf3f3b7d3c"
def declarationChecksumAtExperimentRunCommit : String := "48bd33180cb9e6d5975ee35dfbeba4215d67630a4684e7c6a60ed4c1791d25f7"
def declarationChecksumAtVerification : String := "48bd33180cb9e6d5975ee35dfbeba4215d67630a4684e7c6a60ed4c1791d25f7"
def downloaded : Dataset := { name := "mnist", location := "https://storage.googleapis.com/tensorflow/tf-keras-datasets/mnist.npz", checksum := "731c5ac602752760c8e48fbffcf8c3b850d9dc2a2aedcf2cc48468fc17b673d1", fields := [{ name := "x_test", type := "uint8", count := 10000, shape := [28, 28] }, { name := "x_train", type := "uint8", count := 60000, shape := [28, 28] }, { name := "y_test", type := "uint8", count := 10000, shape := [] }, { name := "y_train", type := "uint8", count := 60000, shape := [] }] }
def downloadedFileArrayChecksums : List String := ["741c988805d008ac6e4c904b69001ba184c24b2c540a4ef403f4c71b676cf757", "1feba77c54802fa5339a11837ea4b2866434b83314ec45192930f1df69120c13", "6d87418db22cc8025d05968bec9bd5c3932904b23485740db143a061a2c9d161", "ddeff807876a9661a1110d45c266c86239a3a1b7d37da0c3716a7a683c852ff5"]
def loadCall : Call := { functionName := "mnist_mlp.load_dataset", arguments := [] }
def loadedFileChecksum : String := "731c5ac602752760c8e48fbffcf8c3b850d9dc2a2aedcf2cc48468fc17b673d1"
def loadedFields : List Field := [{ name := "x_train", type := "uint8", count := 60000, shape := [28, 28] }, { name := "y_train", type := "uint8", count := 60000, shape := [] }, { name := "x_test", type := "uint8", count := 10000, shape := [28, 28] }, { name := "y_test", type := "uint8", count := 10000, shape := [] }]
def loadedTrainImagesChecksum : String := "741c988805d008ac6e4c904b69001ba184c24b2c540a4ef403f4c71b676cf757"
def loadedTrainLabelsChecksum : String := "1feba77c54802fa5339a11837ea4b2866434b83314ec45192930f1df69120c13"
def loadedTestImagesChecksum : String := "6d87418db22cc8025d05968bec9bd5c3932904b23485740db143a061a2c9d161"
def loadedTestLabelsChecksum : String := "ddeff807876a9661a1110d45c266c86239a3a1b7d37da0c3716a7a683c852ff5"
def observedTrainImagesKey : String := "x_train"
def observedTrainLabelsKey : String := "y_train"
def observedTestImagesKey : String := "x_test"
def observedTestLabelsKey : String := "y_test"
def preprocessTrainCall : Call := { functionName := "mnist_mlp.preprocess_images", arguments := [] }
def preprocessTrainInputChecksum : String := "741c988805d008ac6e4c904b69001ba184c24b2c540a4ef403f4c71b676cf757"
def preprocessedTrainChecksum : String := "257f039238a0be158bad088c051a53908383fd47df03a7b1c229bb7bc968f160"
def trainDataChecksums : List String := ["257f039238a0be158bad088c051a53908383fd47df03a7b1c229bb7bc968f160", "1feba77c54802fa5339a11837ea4b2866434b83314ec45192930f1df69120c13"]
def preprocessTestCall : Call := { functionName := "mnist_mlp.preprocess_images", arguments := [] }
def preprocessTestInputChecksum : String := "6d87418db22cc8025d05968bec9bd5c3932904b23485740db143a061a2c9d161"
def preprocessedTestChecksum : String := "bc9f8f501f39b3ca61f899a2f402edf2024bde012b73223431b6bd735e47a165"
def initializeCall : Call := { functionName := "mnist_mlp.initialize_model", arguments := [("seed", "0")] }
def initializedModel : Model := { name := "torch.nn.modules.container.Sequential", layers := [("0", "Linear(in_features=784, out_features=128, bias=True)"), ("1", "ReLU()"), ("2", "Linear(in_features=128, out_features=10, bias=True)")] }
def initializedModelChecksum : String := "510c7edb272bfa3b6425e36ec075726643ebb39725e0dfbb89eb19a6cdaff500"
def initializeSeedCalls : List (String × String) := [("torch.manual_seed", "0")]
def initializeRandomGenerators : List String := ["torch.default_generator"]
def fitCall : Call := { functionName := "mnist_mlp.train_model", arguments := [("epochs", "3"), ("batch_size", "64"), ("learning_rate", "0.1"), ("seed", "0")] }
def fitModelChecksum : String := "510c7edb272bfa3b6425e36ec075726643ebb39725e0dfbb89eb19a6cdaff500"
def fitInputChecksums : List String := ["257f039238a0be158bad088c051a53908383fd47df03a7b1c229bb7bc968f160", "1feba77c54802fa5339a11837ea4b2866434b83314ec45192930f1df69120c13"]
def fitInputSampleCount : ℕ := 60000
def fitForwardRowCount : ℕ := 180000
def fitEpochsUsingAllRows : ℕ := 3
def fitOptimizers : List Optimizer := [{ name := "torch.optim.sgd.SGD", settings := [("dampening", "0"), ("differentiable", "False"), ("foreach", "None"), ("fused", "None"), ("lr", "0.1"), ("maximize", "False"), ("momentum", "0"), ("nesterov", "False"), ("weight_decay", "0")] }]
def fitLossFunctions : List String := ["torch.nn.modules.loss.CrossEntropyLoss"]
def fitRowsAlsoInTestCount : ℕ := 0
def fitSeedCalls : List (String × String) := [("torch.manual_seed", "0")]
def fitRandomGenerators : List String := ["torch.default_generator"]
def fittedModelChecksum : String := "40a7bb6957b5521c089725ca43a3f9582438f837e8ac1bcc4147239d36c00e21"
def predictCall : Call := { functionName := "mnist_mlp.predict_labels", arguments := [] }
def predictModelChecksum : String := "40a7bb6957b5521c089725ca43a3f9582438f837e8ac1bcc4147239d36c00e21"
def predictInputChecksum : String := "bc9f8f501f39b3ca61f899a2f402edf2024bde012b73223431b6bd735e47a165"
def predictInputChecksums : List String := ["bc9f8f501f39b3ca61f899a2f402edf2024bde012b73223431b6bd735e47a165"]
def predictOutputChecksum : String := "97d5f53798bcf75ef2756c16ea4ba206916841c837f3e34e4f5423620a8f1d3f"
def predictModelChecksumAfter : String := "40a7bb6957b5521c089725ca43a3f9582438f837e8ac1bcc4147239d36c00e21"
def predictTrainingModes : List Bool := [false]
def metricCall : Call := { functionName := "mnist_mlp.compute_accuracy", arguments := [] }
def metricPredictionChecksum : String := "97d5f53798bcf75ef2756c16ea4ba206916841c837f3e34e4f5423620a8f1d3f"
def metricTargetChecksum : String := "ddeff807876a9661a1110d45c266c86239a3a1b7d37da0c3716a7a683c852ff5"
def metricTargetSampleCount : ℕ := 10000
def metricPredictionSampleCount : ℕ := 10000
def verifiedTestAccuracy : ℚ := ((9577 : ℚ) / 10000)
def outputTestAccuracy : ℚ := ((9577 : ℚ) / 10000)
def observedEnvironment : Environment := { osName := "Ubuntu", osVersion := "24.04", kernelRelease := "7.0.0-1018-aws", cpuModel := "Intel(R) Xeon(R) 6975P-C", cpuArchitecture := "x86_64", physicalCoreCount := 2, logicalCpuCount := 4, memoryGibibytes := 16, gpuNames := [], nodeCount := 1 }
def configuredParallelism : Parallelism := { threadCount := 1, processCount := 1, gpuCount := 0 }
def sampledUsage : SampledUsage := { peakMemoryMebibytes := 914, peakThreadCount := 1, peakProcessCount := 1, peakGpuProcessCount := 0 }
def finalMaxMemoryMebibytes : ℕ := 916
def observedLanguage : String := "CPython 3.13.3"
def observedDependencies : List (String × String) := [("filelock", "4.3.1"), ("fsspec", "2026.9.0"), ("jinja2", "3.1.6"), ("markupsafe", "3.0.4"), ("mpmath", "1.3.0"), ("networkx", "3.7"), ("numpy", "2.5.5"), ("setuptools", "84.2.1"), ("sympy", "1.14.0"), ("torch", "2.15.0+cpu"), ("typing_extensions", "4.16.0")]
def observedSetupCommand : List String := ["uv", "sync", "--frozen", "--python", "3.13.3"]
def observedCommand : List String := [".venv/bin/python", "src/run_experiment.py"]
def observedEnvironmentVariables : List (String × String) := [("CUDA_VISIBLE_DEVICES", ""), ("MKL_NUM_THREADS", "1"), ("OMP_NUM_THREADS", "1"), ("OPENBLAS_NUM_THREADS", "1")]
end Values
