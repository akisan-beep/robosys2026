#!/bin/bash
# SPDX-FileCopyrightText: 2026 Akito Hanawa
# SPDX-License-Identifier: BSD-3-Clause
ng () {                               # 関数ngの定義（P18と同じ）
        echo ${1}行目のテスト失敗
        res=1                          # 失敗したことを記録
}

res=0                                  # 0: 失敗なし（ngが呼ばれると1になる）

out=$(seq 5 | ./plus)                  # 表の1行目: plusの出力を変数outに記録
[ "${out}" = 15 ] || ng "$LINENO"      # 期待する出力（15）でなければngを呼び出す

[ "${res}" = 0 ] && echo OK            # 通ったのが（人間に）分かるように表示




# WARIKAN TEST #
out=$(echo 3980 | ./warikan 3)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "$(printf '1326\n2')" ] || ng "$LINENO"

out=$(echo 1000 | ./warikan 0 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"
exit $res
