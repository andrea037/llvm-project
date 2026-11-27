#ifndef LLVM_TRANSFORMS_COUNTDEBUGRECORDS_H
#define LLVM_TRANSFORMS_COUNTDEBUGRECORDS_H

#include "llvm/IR/PassManager.h"

namespace llvm {

class CountDebugRecordsPass : public OptionalPassInfoMixin<CountDebugRecordsPass> {
public:
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &AM);
};

} // namespace llvm

#endif // LLVM_TRANSFORMS_COUNTDEBUGRECORDS_H
