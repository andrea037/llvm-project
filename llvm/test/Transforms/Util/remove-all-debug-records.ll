; RUN: opt < %s -passes=remove-all-debug-records -S | FileCheck %s

; CHECK-NOT: #dbg_declare
; CHECK-NOT: #dbg_value
; CHECK-NOT: #dbg_assign

define noundef i32 @_Z3addii(i32 noundef %a, i32 noundef %b) !dbg !10 {
entry:
  %a.addr = alloca i32, align 4
  %b.addr = alloca i32, align 4
  %result = alloca i32, align 4
  store i32 %a, ptr %a.addr, align 4
    #dbg_declare(ptr %a.addr, !15, !DIExpression(), !16)
  store i32 %b, ptr %b.addr, align 4
    #dbg_declare(ptr %b.addr, !17, !DIExpression(), !18)
    #dbg_declare(ptr %result, !19, !DIExpression(), !20)
  %0 = load i32, ptr %a.addr, align 4, !dbg !21
  %1 = load i32, ptr %b.addr, align 4, !dbg !22
  %add = add nsw i32 %0, %1, !dbg !23
  store i32 %add, ptr %result, align 4, !dbg !20
  %2 = load i32, ptr %result, align 4, !dbg !24
  ret i32 %2, !dbg !25
}

define noundef i32 @main() !dbg !26 {
entry:
  %x = alloca i32, align 4
  %y = alloca i32, align 4
  %sum = alloca i32, align 4
    #dbg_declare(ptr %x, !27, !DIExpression(), !28)
  store i32 5, ptr %x, align 4, !dbg !28
    #dbg_declare(ptr %y, !29, !DIExpression(), !30)
  store i32 10, ptr %y, align 4, !dbg !30
    #dbg_declare(ptr %sum, !31, !DIExpression(), !32)
  %0 = load i32, ptr %x, align 4, !dbg !33
  %1 = load i32, ptr %y, align 4, !dbg !34
  %call = call noundef i32 @_Z3addii(i32 noundef %0, i32 noundef %1), !dbg !35
  store i32 %call, ptr %sum, align 4, !dbg !32
  %2 = load i32, ptr %sum, align 4, !dbg !36
  ret i32 %2, !dbg !37
}

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !1, producer: "clang version 20.0.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "test.cpp", directory: "/home/andrea/Desktop")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!9 = !{!"clang version 20.0.0"}
!10 = distinct !DISubprogram(name: "_Z3addii", scope: !1, file: !1, line: 1, type: !11, scopeLine: 1, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!11 = !DISubroutineType(types: !12)
!12 = !{!13, !13, !13}
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !{}
!15 = !DILocalVariable(name: "a", arg: 1, scope: !10, file: !1, line: 1, type: !13)
!16 = !DILocation(line: 1, column: 13, scope: !10)
!17 = !DILocalVariable(name: "b", arg: 2, scope: !10, file: !1, line: 1, type: !13)
!18 = !DILocation(line: 1, column: 20, scope: !10)
!19 = !DILocalVariable(name: "result", scope: !10, file: !1, line: 2, type: !13)
!20 = !DILocation(line: 2, column: 5, scope: !10)
!21 = !DILocation(line: 3, column: 14, scope: !10)
!22 = !DILocation(line: 3, column: 18, scope: !10)
!23 = !DILocation(line: 3, column: 16, scope: !10)
!24 = !DILocation(line: 4, column: 12, scope: !10)
!25 = !DILocation(line: 4, column: 5, scope: !10)
!26 = distinct !DISubprogram(name: "main", scope: !1, file: !1, line: 7, type: !27, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !14)
!27 = !DILocalVariable(name: "x", scope: !26, file: !1, line: 8, type: !13)
!28 = !DILocation(line: 8, column: 9, scope: !26)
!29 = !DILocalVariable(name: "y", scope: !26, file: !1, line: 9, type: !13)
!30 = !DILocation(line: 9, column: 9, scope: !26)
!31 = !DILocalVariable(name: "sum", scope: !26, file: !1, line: 10, type: !13)
!32 = !DILocation(line: 10, column: 9, scope: !26)
!33 = !DILocation(line: 10, column: 17, scope: !26)
!34 = !DILocation(line: 10, column: 20, scope: !26)
!35 = !DILocation(line: 10, column: 15, scope: !26)
!36 = !DILocation(line: 11, column: 12, scope: !26)
!37 = !DILocation(line: 11, column: 5, scope: !26)
