#include "llvm/Transforms/Utils/CountDebugRecords.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/Support/raw_ostream.h"

using namespace llvm;

PreservedAnalyses CountDebugRecordsPass::run(Function &F,
                                             FunctionAnalysisManager &AM) {
  // inicijalizacija brojaca
  unsigned DbgValues = 0;
  unsigned DbgDeclares = 0;
  unsigned DbgAssigns = 0;

  // scope je cela funkcija
  for (auto &BB : F) {
    for (auto &I : BB) {

      // broji ako je debug record
      for (DbgRecord &DR : I.getDbgRecordRange()) {
        if (DbgVariableRecord *DVR = dyn_cast<DbgVariableRecord>(&DR)) {
          switch (DVR->getType()) {
          case DbgVariableRecord::LocationType::Value:
            ++DbgValues;
            break;
          case DbgVariableRecord::LocationType::Declare:
            ++DbgDeclares;
            break;
          case DbgVariableRecord::LocationType::Assign:
            ++DbgAssigns;
            break;
          }
        }
      }
      // broji ako je debug intrinsics
      if (DbgVariableIntrinsic *DVI = dyn_cast<DbgVariableIntrinsic>(&I)) {
        if (isa<DbgValueInst>(DVI)) {
          ++DbgValues;
        } else if (isa<DbgDeclareInst>(DVI)) {
          ++DbgDeclares;
        }
      } else if (auto *II = dyn_cast<IntrinsicInst>(&I)) {
        if (II->getIntrinsicID() == Intrinsic::dbg_assign)
          ++DbgAssigns;
      }
    }
  }

  // ispis prolaza
  if (!F.isDeclaration()) {
    errs() << "Function: " << F.getName() << "\n";
    errs() << "  #dbg_values : " << DbgValues << "\n";
    errs() << "  #dbg_declare: " << DbgDeclares << "\n";
    errs() << "  #dbg_assign : " << DbgAssigns << "\n\n";
  }

  // ne menjamo nista samo analiza
  return PreservedAnalyses::all();
}