#!/bin/bash
assert() {
  expected="$1"
  input="$2"

#cのプログラムファイルをアセンブリに変換
  ./9cc "$input" > tmp.s
  cc -o tmp tmp.s
  ./tmp
  actual="$?"

  if [ "$actual" = "$expected" ]; then
    echo "$input => $actual"
  else
    echo "$input => $expected expected, but got $actual"
    exit 1
  fi
}

#第一引数はテストしたい数値、第二引数はコマンドライン引数に渡す
assert 0 0
assert 42 42
assert 102 102
assert 255 255


echo OK