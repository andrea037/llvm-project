#ifndef LLVM_TRANSFORMS_UTILS_REMOVEALLDEBUGRECORDS_H
#define LLVM_TRANSFORMS_UTILS_REMOVEALLDEBUGRECORDS_H

#include "llvm/IR/PassManager.h"

namespace llvm {

class Function;
class PassBuilder;

class RemoveAllDebugRecordsPass
    : public PassInfoMixin<RemoveAllDebugRecordsPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &AM);

  static bool isRequired() { return true; }
};

} // end namespace llvm

#endif // LLVM_TRANSFORMS_UTILS_REMOVEALLDEBUGRECORDS_H