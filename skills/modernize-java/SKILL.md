---
name: modernize-java
description: Update Java code to modern language features — records, switch expressions, pattern matching, virtual threads, sealed classes, text blocks, and current collection idioms. Triggers on Java source files.
paths:
  - "**/*.java"
effort: medium
user-invocable: true
---

# 現代化 Java 程式碼

把目標程式碼更新成使用現代化的 Java 特性:

- 當一個型別只是單純承載資料時,用 **Record** 取代可變的 POJO
- 用箭頭語法、具備窮盡性檢查(exhaustiveness checking)的 **Switch expression**
- 針對 `instanceof` 與 `switch` 使用 **Pattern matching**
- 在有助於可讀性的地方使用**區域變數型別推斷**(`var`)
- 針對 I/O 密集的操作使用 **Virtual thread**(Java 21+)—— `Executors.newVirtualThreadPerTaskExecutor()`
- 當型別階層是封閉的時候,使用 **Sealed class**
- 多行字串使用 **Text block**
- 需要有序存取時,使用 **Sequenced collection**(Java 21+)
- 使用 **Collection factory method**(`List.of`、`Map.of`、`Map.entry`)

## 限制條件

- 不要改變行為——保留公開 API 與可觀察到的語意。
- 如果推斷出來的型別會傷害可讀性(例如工廠方法可能回傳好幾種型別之一),就不要套用 `var`。
- 如果專案目標 Java 版本低於 21,就跳過 21+ 的特性,並在摘要中註明。
- 完成非小幅度的變更後,執行測試套件;如果沒有測試,就把這件事標記為後續待辦,而不是當作阻礙。
