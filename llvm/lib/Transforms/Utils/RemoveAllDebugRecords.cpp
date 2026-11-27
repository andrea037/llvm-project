#include "llvm/Transforms/Utils/RemoveAllDebugRecords.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/IR/DebugProgramInstruction.h"
#include "llvm/IR/Function.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Plugins/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

PreservedAnalyses RemoveAllDebugRecordsPass::run(Function &F,
                                                 FunctionAnalysisManager &AM) {

  bool Changed = false;
  unsigned TotalRemoved = 0;

  for (BasicBlock &BB : F) {
    for (Instruction &I : BB) {
      // prvo sve debug recorde
      auto DbgRange = I.getDbgRecordRange();
      unsigned DebugCount = 0;

      // treba nam da ih izbrojimo
      for (auto &DbgRecord : DbgRange) {
        (void)DbgRecord; // suppress unused variable warning
        DebugCount++;
      }

      // uklananje (sa ispisom instrukcije pre vs posle)
      if (DebugCount > 0) {
        errs() << "before deleting: ";
        I.print(errs());
        errs() << "'\n";

        // Erase any DbgRecords attached to this instruction.
        I.dropDbgRecords();
        Changed = true;
        TotalRemoved += DebugCount;

        errs() << "after deleting:  ";
        I.print(errs());
        errs() << "'\n";
      }
    }
  }

  // ako je nesto izbrisano, ispisi koliko
  if (TotalRemoved > 0) {
    errs() << "Removed " << TotalRemoved << " debug records from function '"
           << F.getName() << "'\n";
  }

  return Changed ? PreservedAnalyses::none() : PreservedAnalyses::all();
}
