# Qwen Java OJ USB

在 Windows 10／11 x64 上，用 CPU 離線執行 Qwen3-1.7B，協助解 Java OJ 入門題。預設以 Core i5-8400 的 6 執行緒配置啟動，模型與執行檔留在專案資料夾內，可一起放到 USB。

## 使用方式

1. 下載或複製此專案到 USB，在有網路的 Windows 電腦執行 `Prepare-Online.cmd`。腳本下載約 1.28 GB 的 GGUF 模型和 llama.cpp Windows x64 CPU 版，並驗證 SHA-256。
2. 顯示 `Ready` 後執行 `Start-Chat.cmd`，保持命令視窗開啟。
3. 在瀏覽器開啟 <http://127.0.0.1:8080/>，也可以點 `Open-Chat.pdf` 裡的按鈕。
4. 把 `system-prompt.txt` 貼到聊天設定的 System Prompt 欄位。每道題開一個新對話，貼上完整題目和範例。

完成首次下載後，其他相容的 Windows 電腦可以直接從 USB 執行第 2 步開始。提示詞設定依瀏覽器而定，換電腦時可能要重新貼入。用完按 Ctrl+C 停止伺服器，再退出 USB。

## 驗證答案

提交前先用 javac 編譯，再用題目的範例和邊界資料核對輸出。1.7B 模型可能漏掉匯入、把範例寫成固定輸入，或產生通過範例但答錯其他測資的程式。提示詞只能約束生成，專案目前沒有自動編譯或測試功能。

## 上游

- [llama.cpp Windows 執行環境](https://github.com/ggml-org/llama.cpp)
- [Qwen3-1.7B GGUF 權重](https://huggingface.co/ggml-org/Qwen3-1.7B-GGUF)
