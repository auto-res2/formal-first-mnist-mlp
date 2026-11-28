import Spec
import Values
open Spec Values
open Lean Elab Term in
elab "proved% " theoremName:ident : term => do
  let name ← realizeGlobalConstNoOverloadWithInfo theoremName
  if (← collectAxioms name).contains ``sorryAx then throwError "{name} は証明されていない"
  return mkConst name
/-! 各命題の判定。parse_claims.py が生成する。手で編集しない。 -/
axiom R01_axiom : R01 artifact
axiom R02_axiom : R02 artifact verifiedCommit
axiom R05_axiom : R05
axiom R06_axiom : R06 C03.value
axiom R07_axiom : R07 artifact
axiom R08_axiom : R08 artifact downloaded downloadedFileArrayChecksums
axiom R12_axiom : R12 artifact
axiom R13_axiom : R13 artifact loadCall loadedFileChecksum loadedFields loadedTrainImagesChecksum loadedTrainLabelsChecksum loadedTestImagesChecksum loadedTestLabelsChecksum observedTrainImagesKey observedTrainLabelsKey observedTestImagesKey observedTestLabelsKey
axiom R14_axiom : R14 C04.value
axiom R15_axiom : R15 C04.value
axiom R21_axiom : R21
axiom R22_axiom : R22 artifact
axiom R23_axiom : R23 artifact preprocessTrainCall preprocessTrainInputChecksum preprocessedTrainChecksum trainDataChecksums
axiom R24_axiom : R24 C05.value
axiom R25_axiom : R25 C05.value
axiom R28_axiom : R28 artifact
axiom R29_axiom : R29 artifact preprocessTestCall preprocessTestInputChecksum preprocessedTestChecksum
axiom R30_axiom : R30 C06.value
axiom R31_axiom : R31 C06.value
axiom R34_axiom : R34 artifact
axiom R35_axiom : R35 artifact initializeCall initializedModel initializedModelChecksum initializeSeedCalls initializeRandomGenerators
axiom R36_axiom : R36 C07.value
axiom R37_axiom : R37 C07.value
axiom R42_axiom : R42 artifact
axiom R43_axiom : R43 artifact fitCall fitModelChecksum fitInputChecksums fitInputSampleCount fitForwardRowCount fitEpochsUsingAllRows fitOptimizers fitLossFunctions fitRowsAlsoInTestCount fitSeedCalls fitRandomGenerators fittedModelChecksum
axiom R44_axiom : R44 C08.value
axiom R45_axiom : R45 C08.value
axiom R55_axiom : R55 artifact
axiom R56_axiom : R56 artifact predictCall predictModelChecksum predictInputChecksum predictInputChecksums predictOutputChecksum predictModelChecksumAfter predictTrainingModes
axiom R57_axiom : R57 C09.value
axiom R58_axiom : R58 C09.value
axiom R65_axiom : R65 artifact
axiom R66_axiom : R66 artifact metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestAccuracy outputTestAccuracy
axiom R67_axiom : R67 C10.value
axiom R68_axiom : R68 C10.value
axiom R74_axiom : R74 artifact
axiom R75_axiom : R75 artifact
axiom R76_axiom : R76 artifact
axiom R77_axiom : R77 artifact
axiom R78_axiom : R78 artifact observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes
axiom R84_axiom : R84 artifact
axiom R85_axiom : R85 artifact
axiom R86_axiom : R86 artifact observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables
theorem R03_holds : R03 L01.value verifiedCommit := by decide +kernel
theorem R04_holds : R04 declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification := by decide +kernel
theorem R09_holds : R09 C03.value downloaded := by decide +kernel
theorem R10_holds : R10 C03.value downloaded := by decide +kernel
theorem R11_holds : R11 C03.value downloaded := by decide +kernel
theorem R16_holds : R16 C04.value loadCall := by decide +kernel
theorem R17_holds : R17 downloaded loadedFileChecksum := by decide +kernel
theorem R18_holds : R18 downloaded loadedFields := by decide +kernel
theorem R19_holds : R19 downloadedFileArrayChecksums loadedTrainImagesChecksum loadedTrainLabelsChecksum loadedTestImagesChecksum loadedTestLabelsChecksum := by decide +kernel
theorem R20_holds : R20 C04.value observedTrainImagesKey observedTrainLabelsKey observedTestImagesKey observedTestLabelsKey := by decide +kernel
theorem R26_holds : R26 C05.value preprocessTrainCall := by decide +kernel
theorem R27_holds : R27 loadedTrainImagesChecksum preprocessTrainInputChecksum := by decide +kernel
theorem R32_holds : R32 C06.value preprocessTestCall := by decide +kernel
theorem R33_holds : R33 loadedTestImagesChecksum preprocessTestInputChecksum := by decide +kernel
theorem R38_holds : R38 C07.value initializeCall := by decide +kernel
theorem R39_holds : R39 C07.model initializedModel := by decide +kernel
theorem R40_holds : R40 C07.value initializeSeedCalls := by decide +kernel
theorem R41_holds : R41 C07.value initializeRandomGenerators := by decide +kernel
theorem R46_holds : R46 C08.value fitCall := by decide +kernel
theorem R47_holds : R47 C08.value fitOptimizers fitLossFunctions := by decide +kernel
theorem R48_holds : R48 initializedModelChecksum fitModelChecksum := by decide +kernel
theorem R49_holds : R49 trainDataChecksums fitInputChecksums := by decide +kernel
theorem R50_holds : R50 fitRowsAlsoInTestCount := by decide +kernel
theorem R51_holds : R51 C08.value fitInputSampleCount fitForwardRowCount := by decide +kernel
theorem R52_holds : R52 C08.value fitEpochsUsingAllRows := by decide +kernel
theorem R53_holds : R53 C08.value fitSeedCalls := by decide +kernel
theorem R54_holds : R54 C08.value fitRandomGenerators := by decide +kernel
theorem R59_holds : R59 C09.value predictCall := by decide +kernel
theorem R60_holds : R60 fittedModelChecksum predictModelChecksum := by decide +kernel
theorem R61_holds : R61 preprocessedTestChecksum predictInputChecksum := by decide +kernel
theorem R62_holds : R62 loadedTestLabelsChecksum predictInputChecksums := by decide +kernel
theorem R63_holds : R63 predictModelChecksum predictModelChecksumAfter := by decide +kernel
theorem R64_holds : R64 C09.value predictTrainingModes := by decide +kernel
theorem R69_holds : R69 C10.value metricCall := by decide +kernel
theorem R70_holds : R70 predictOutputChecksum metricPredictionChecksum := by decide +kernel
theorem R71_holds : R71 loadedTestLabelsChecksum metricTargetChecksum := by decide +kernel
theorem R72_holds : R72 metricTargetSampleCount metricPredictionSampleCount := by decide +kernel
theorem R73_holds : R73 verifiedTestAccuracy outputTestAccuracy := by decide +kernel
theorem R79_holds : R79 C11.value observedEnvironment := by decide +kernel
theorem R80_holds : R80 C11.value configuredParallelism := by decide +kernel
theorem R81_holds : R81 sampledUsage configuredParallelism := by decide +kernel
theorem R82_holds : R82 sampledUsage finalMaxMemoryMebibytes := by decide +kernel
theorem R83_holds : R83 C11.value finalMaxMemoryMebibytes := by decide +kernel
theorem R87_holds : R87 C12.value observedLanguage observedDependencies := by decide +kernel
theorem R88_holds : R88 C12.value observedSetupCommand observedCommand observedEnvironmentVariables := by decide +kernel
theorem L01_holds : L01 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification := ⟨R01_axiom, R02_axiom, R03_holds, R04_holds, R05_axiom⟩
theorem C03_holds : C03 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification downloaded downloadedFileArrayChecksums := ⟨L01_holds, R06_axiom, R07_axiom, R08_axiom, R09_holds, R10_holds, R11_holds⟩
theorem C04_holds : C04 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification loadCall loadedFileChecksum loadedFields loadedTrainImagesChecksum loadedTrainLabelsChecksum loadedTestImagesChecksum loadedTestLabelsChecksum observedTrainImagesKey observedTrainLabelsKey observedTestImagesKey observedTestLabelsKey downloadedFileArrayChecksums downloaded := ⟨L01_holds, R12_axiom, R13_axiom, R14_axiom, R15_axiom, R16_holds, R17_holds, R18_holds, R19_holds, R20_holds, R21_axiom⟩
theorem C05_holds : C05 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification preprocessTrainCall preprocessTrainInputChecksum preprocessedTrainChecksum trainDataChecksums loadedTrainImagesChecksum := ⟨L01_holds, R22_axiom, R23_axiom, R24_axiom, R25_axiom, R26_holds, R27_holds⟩
theorem C06_holds : C06 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification preprocessTestCall preprocessTestInputChecksum preprocessedTestChecksum loadedTestImagesChecksum := ⟨L01_holds, R28_axiom, R29_axiom, R30_axiom, R31_axiom, R32_holds, R33_holds⟩
theorem C07_holds : C07 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification initializeCall initializedModel initializedModelChecksum initializeSeedCalls initializeRandomGenerators := ⟨L01_holds, R34_axiom, R35_axiom, R36_axiom, R37_axiom, R38_holds, R39_holds, R40_holds, R41_holds⟩
theorem C08_holds : C08 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification fitCall fitModelChecksum fitInputChecksums fitInputSampleCount fitForwardRowCount fitEpochsUsingAllRows fitOptimizers fitLossFunctions fitRowsAlsoInTestCount fitSeedCalls fitRandomGenerators fittedModelChecksum initializedModelChecksum trainDataChecksums := ⟨L01_holds, R42_axiom, R43_axiom, R44_axiom, R45_axiom, R46_holds, R47_holds, R48_holds, R49_holds, R50_holds, R51_holds, R52_holds, R53_holds, R54_holds⟩
theorem C09_holds : C09 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification predictCall predictModelChecksum predictInputChecksum predictInputChecksums predictOutputChecksum predictModelChecksumAfter predictTrainingModes loadedTestLabelsChecksum fittedModelChecksum preprocessedTestChecksum := ⟨L01_holds, R55_axiom, R56_axiom, R57_axiom, R58_axiom, R59_holds, R60_holds, R61_holds, R62_holds, R63_holds, R64_holds⟩
theorem C10_holds : C10 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestAccuracy outputTestAccuracy predictOutputChecksum loadedTestLabelsChecksum := ⟨L01_holds, R65_axiom, R66_axiom, R67_axiom, R68_axiom, R69_holds, R70_holds, R71_holds, R72_holds, R73_holds⟩
theorem C11_holds : C11 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes := ⟨L01_holds, R74_axiom, R75_axiom, R76_axiom, R77_axiom, R78_axiom, R79_holds, R80_holds, R81_holds, R82_holds, R83_holds⟩
theorem C12_holds : C12 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables := ⟨L01_holds, R84_axiom, R85_axiom, R86_axiom, R87_holds, R88_holds⟩
theorem C01_fails : ¬ (C01 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification downloaded downloadedFileArrayChecksums loadCall loadedFileChecksum loadedFields loadedTrainImagesChecksum loadedTrainLabelsChecksum loadedTestImagesChecksum loadedTestLabelsChecksum observedTrainImagesKey observedTrainLabelsKey observedTestImagesKey observedTestLabelsKey preprocessTrainCall preprocessTrainInputChecksum preprocessedTrainChecksum trainDataChecksums preprocessTestCall preprocessTestInputChecksum preprocessedTestChecksum initializeCall initializedModel initializedModelChecksum initializeSeedCalls initializeRandomGenerators fitCall fitModelChecksum fitInputChecksums fitInputSampleCount fitForwardRowCount fitEpochsUsingAllRows fitOptimizers fitLossFunctions fitRowsAlsoInTestCount fitSeedCalls fitRandomGenerators fittedModelChecksum predictCall predictModelChecksum predictInputChecksum predictInputChecksums predictOutputChecksum predictModelChecksumAfter predictTrainingModes metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestAccuracy outputTestAccuracy observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables) := fun h => by first | exact (proved% C03_fails) h.1 | exact (proved% C04_fails) h.2.1 | exact (proved% C05_fails) h.2.2.1 | exact (proved% C06_fails) h.2.2.2.1 | exact (proved% C07_fails) h.2.2.2.2.1 | exact (proved% C08_fails) h.2.2.2.2.2.1 | exact (proved% C09_fails) h.2.2.2.2.2.2.1 | exact (proved% C10_fails) h.2.2.2.2.2.2.2.1 | exact (proved% C11_fails) h.2.2.2.2.2.2.2.2.1 | exact (proved% C12_fails) h.2.2.2.2.2.2.2.2.2.1 | exact absurd h.2.2.2.2.2.2.2.2.2.2 (by decide +kernel)
theorem main_claim : ¬ (C01 artifact verifiedCommit declarationChecksumAtExperimentRunCommit declarationChecksumAtVerification downloaded downloadedFileArrayChecksums loadCall loadedFileChecksum loadedFields loadedTrainImagesChecksum loadedTrainLabelsChecksum loadedTestImagesChecksum loadedTestLabelsChecksum observedTrainImagesKey observedTrainLabelsKey observedTestImagesKey observedTestLabelsKey preprocessTrainCall preprocessTrainInputChecksum preprocessedTrainChecksum trainDataChecksums preprocessTestCall preprocessTestInputChecksum preprocessedTestChecksum initializeCall initializedModel initializedModelChecksum initializeSeedCalls initializeRandomGenerators fitCall fitModelChecksum fitInputChecksums fitInputSampleCount fitForwardRowCount fitEpochsUsingAllRows fitOptimizers fitLossFunctions fitRowsAlsoInTestCount fitSeedCalls fitRandomGenerators fittedModelChecksum predictCall predictModelChecksum predictInputChecksum predictInputChecksums predictOutputChecksum predictModelChecksumAfter predictTrainingModes metricCall metricPredictionChecksum metricTargetChecksum metricTargetSampleCount metricPredictionSampleCount verifiedTestAccuracy outputTestAccuracy observedEnvironment configuredParallelism sampledUsage finalMaxMemoryMebibytes observedLanguage observedDependencies observedSetupCommand observedCommand observedEnvironmentVariables) := C01_fails
