#!/bin/bash
# SPDX-FileCopyrightText: 2026 Akito Hanawa
# SPDX-License-Identifier: BSD-3-Clause

ng () {                               # 関数ngの定義（P18と同じ）
        echo ${1}行目のテスト失敗
        res=1                          # 失敗したことを記録
}

res=0                                  # 0: 失敗なし（ngが呼ばれると1になる）

exit $res
# WARIKAN TEST #
out=$(echo 3980 | ./warikan 3)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "$(printf '1326\n2')" ] || ng "$LINENO"

out=$(echo 1000 | ./warikan 0 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"
exit $res
