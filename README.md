# warikan コマンド

金額を人数で割り、1人あたりの金額と余りを表示する割り勘コマンドです。

### 使い方

```bash
$ chmod +x warikan
$ echo 金額 | ./warikan 人数
```
金額には割る金額、人数は分ける人数です。
### 実行例

```bash
$ echo 3980 | ./warikan 3
1326
2
```

出力の1行目は1人あたりの金額、2行目は余りです。

### テスト

```bash
$ bash test.bash
```
### ライセンス
© 2026 Akito Hanawa
