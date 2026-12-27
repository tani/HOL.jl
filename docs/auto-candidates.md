# HOL Light の48問で測る自動証明

Julia 1.13.5、Linux、[固定版の HOL Light](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml) で測定した。
分野別に選んだ各12問は開発中にも試した問題で、未知問題への汎化や他の証明器への優位性を示すものではない。
定理名から HOL Light の原証明に移動できる。

## 再現手順

```sh
julia --startup-file=no --project=. tools/bench_candidates.jl direct
julia --startup-file=no --project=. tools/bench_candidates.jl no-discovery
julia --startup-file=no --project=. tools/bench_candidates.jl
```

[入力](../tools/auto_candidates.tsv) はヘッダーなしの TSV。分野、定理名、出典、背景知識、補題列の順。
最後の二列はカンマ区切りで、空欄を `-` とした。補題は手選びであり、原証明の依存関係をすべて抽出したものではない。
[測定プログラム](../tools/bench_candidates.jl) は各問の型付きの結論だけを目標に渡す。
明示入力とのα同値と問題の重複を排除し、返された定理の結論と未解消仮定、最後に公理を検査する。
標準理論全体をロードする。将来、大域的な定理検索を導入する場合は登録順と依存関係による漏洩対策が必要になる。

## 結果

1回の呼び出しの上限は20万ステップ、帰納深さ1。ステップは探索用の作業単位で、経過時間や機械命令数とは異なる。
原始証明の列挙には1候補あたり1単位を割り当てる。無制限探索は測定に含めない。
初版の [48fe0fb](https://github.com/tani/HOL.jl/commit/48fe0fbd4c61fe0a77cac4637ea6baba27f2fe78) を別ディレクトリで実行した結果と、
現行の `direct` は失敗区分も含め全行で一致した。

| 条件 | 初版 | 前版 | 新版で発見を無効化 | 新版 | 新版のうち補題列あり |
|---|---:|---:|---:|---:|---:|
| raw（追加の入力なし） | 16 | 24 | 30 | 37 | 9/12 |
| base（定義、単射性などを追加） | 19 | 43 | 38 | 45 | 9/12 |
| facts（base に証明済み補題を追加） | 29 | 48 | 48 | 48 | 12/12 |
| claims（base に補題の命題を追加） | 23 | 46 | 43 | 48 | 12/12 |

[前版の結果](https://github.com/tani/HOL.jl/blob/48aa3e0ad3e291a94ece387e62a83a2d9babc86c/docs/auto-candidates.md)
と同じ入力を使用した。全条件で前版の成功例を維持した。補題列が空の36問は facts と claims に base の結果を再利用している。
**補題列ありの12問**で、claims は前版の10問から全12問に増えた。全命題と目標を同じ予算内で証明する。
この条件では基礎知識が使えるため、追加入力なしでの成績は raw を参照。

- `EXP_ADD` では、二進数表記と後者関数の対応を証明し、再帰等式と結合律を優先して使用する。
  中間命題 `MULT_ASSOC`、`MULT_CLAUSES`、`ADD_SUC` はすべて自力で証明する。
- `DISJOINT_SYM` では、定義を展開し、抽象の本体を比較することで `INTER_COMM` を証明する。
  集合の12問は追加の定理を一切渡さない raw でも全問成功した。
- 発見を無効化すると、数の表記変換と代数的補題の生成をともに停止する。定義展開は残る。
  claims で差が出たのは `MULT_SYM`、`LEFT_ADD_DISTRIB`、`MULT_ASSOC`、`EXP_ADD`、`REVERSE_EQ_EMPTY` の5問。
- `APPEND_RCANCEL` では列挙した補題を証明し、逆写像を使って右簡約律を左簡約律に帰着できる。
  補題の取捨選択は別の評価課題になる。

## 問題別の結果

各列に **前版 → 新版** を示す。Y は証明成功、B は探索予算の上限、L は中間命題での停滞、– はその他の探索失敗。
複数の方法が失敗した場合は最後の直接探索の失敗区分を示す。

| 原証明 | 背景知識 | 補題列 | raw | base | facts | claims |
|---|---|---|:---:|:---:|:---:|:---:|
| [CONJ_ASSOC](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L59) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [IMP_CONJ](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L91) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [SWAP_EXISTS_THM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L237) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [SWAP_FORALL_THM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L233) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [FORALL_AND_THM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L245) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [EXISTS_OR_THM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L265) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [LEFT_EXISTS_AND_THM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L285) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [EXISTS_REFL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L189) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [UNWIND_THM1](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L204) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [MONO_EXISTS](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/theorems.ml#L366) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [SELECT_UNIQUE](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/class.ml#L107) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [COND_SWAP](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/class.ml#L363) | COND_CLAUSES | – | – → – | Y → Y | Y → Y | Y → Y |
| [ADD_SUC](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L56) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [ADD_EQ_0](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L81) | NOT_SUC | – | – → – | Y → Y | Y → Y | Y → Y |
| [EQ_ADD_LCANCEL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L85) | SUC_INJ | – | – → – | Y → Y | Y → Y | Y → Y |
| [EQ_ADD_RCANCEL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L89) | SUC_INJ | ADD_0, ADD_SUC, ADD_SYM, EQ_ADD_LCANCEL | – → – | – → – | Y → Y | Y → Y |
| [MULT_0](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L149) | – | ADD_0 | Y → Y | Y → Y | Y → Y | Y → Y |
| [MULT_SUC](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L153) | – | ADD_0, ADD_SUC, ADD_ASSOC, ADD_SYM | Y → Y | Y → Y | Y → Y | Y → Y |
| [MULT_SYM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L166) | – | ADD_0, ADD_SUC, MULT_0, MULT_SUC, ADD_SYM | Y → Y | Y → Y | Y → Y | Y → Y |
| [LEFT_ADD_DISTRIB](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L170) | – | ADD_ASSOC, MULT_SUC, MULT_0 | Y → Y | Y → Y | Y → Y | Y → Y |
| [MULT_ASSOC](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L178) | – | RIGHT_ADD_DISTRIB | Y → Y | Y → Y | Y → Y | Y → Y |
| [EXP_ADD](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L236) | – | MULT_ASSOC, MULT_CLAUSES, ADD_SUC | – → Y | – → Y | Y → Y | L → Y |
| [SUB_REFL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L857) | SUB, PRE | SUB_SUC, SUB_0 | – → – | – → – | Y → Y | Y → Y |
| [EVEN_ADD](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L741) | EVEN | – | – → – | Y → Y | Y → Y | Y → Y |
| [MAP_APPEND](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L202) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [LENGTH_MAP](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L206) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [ITLIST_APPEND](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L289) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [MAP_REVERSE](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L607) | – | MAP_APPEND | Y → Y | Y → Y | Y → Y | Y → Y |
| [REVERSE_EQ_EMPTY](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L174) | – | APPEND_NIL, APPEND_ASSOC, REVERSE_APPEND, REVERSE_REVERSE | Y → Y | Y → Y | Y → Y | Y → Y |
| [APPEND_LCANCEL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L473) | CONS_11 | – | – → – | Y → Y | Y → Y | Y → Y |
| [APPEND_RCANCEL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L477) | CONS_11 | APPEND_NIL, APPEND_ASSOC, REVERSE_APPEND, REVERSE_REVERSE, APPEND_LCANCEL | – → – | – → – | Y → Y | Y → Y |
| [LENGTH_REPLICATE](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L319) | REPLICATE | – | – → – | Y → Y | Y → Y | Y → Y |
| [ALL_MAP](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L250) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [MEM_MAP](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L347) | – | – | Y → Y | Y → Y | Y → Y | Y → Y |
| [FILTER_APPEND](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L352) | COND_CLAUSES | – | – → – | Y → Y | Y → Y | Y → Y |
| [MEM_FILTER](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L364) | COND_CLAUSES | – | – → – | Y → Y | Y → Y | Y → Y |
| [SUBSET_REFL](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L402) | SUBSET | – | – → Y | Y → Y | Y → Y | Y → Y |
| [SUBSET_TRANS](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L398) | SUBSET | – | – → Y | Y → Y | Y → Y | Y → Y |
| [SUBSET_ANTISYM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L406) | SUBSET, EXTENSION | – | – → Y | Y → Y | Y → Y | Y → Y |
| [EMPTY_SUBSET](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L414) | SUBSET, NOT_IN_EMPTY | – | – → Y | Y → Y | Y → Y | Y → Y |
| [UNION_COMM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L486) | IN_UNION, EXTENSION | – | – → Y | Y → Y | Y → Y | Y → Y |
| [UNION_ASSOC](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L478) | IN_UNION, EXTENSION | – | – → Y | Y → Y | Y → Y | Y → Y |
| [UNION_OVER_INTER](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L605) | IN_UNION, IN_INTER, EXTENSION | – | – → Y | Y → Y | Y → Y | Y → Y |
| [INTER_SUBSET](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L572) | SUBSET, IN_INTER | – | – → Y | Y → Y | Y → Y | Y → Y |
| [DIFF_EQ_EMPTY](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L662) | IN_DIFF, EXTENSION, NOT_IN_EMPTY, SUBSET | – | – → Y | Y → Y | Y → Y | Y → Y |
| [SUBSET_UNION](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L490) | SUBSET, IN_UNION | – | – → Y | Y → Y | Y → Y | Y → Y |
| [INSERT_COMM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L706) | IN_INSERT, EXTENSION | – | – → Y | Y → Y | Y → Y | Y → Y |
| [DISJOINT_SYM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L621) | DISJOINT | INTER_COMM | – → Y | – → Y | Y → Y | L → Y |

## 拡張時の注意

Boyer–Moore の [算術119式](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/Boyer_Moore/testset/arith.ml) と [リスト48式](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/Boyer_Moore/testset/list.ml) は候補抽出に使える。
[リスト30行目](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/Boyer_Moore/testset/list.ml#L30) は [ALL_MEM](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L314) の左辺の全称量化子が欠落している。
例えばリストが [0]、x が 1、P が常に偽なら左辺は真で右辺は偽になる。原定理の型付き結論を使うこと。

次の評価用に [PAIRWISE_APPEND](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L634)、[MEM_APPEND_DECOMPOSE](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/lists.ml#L630)、
[EXP_MULT](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L257)、[LE_ADD2](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/arith.ml#L542)、[DISJOINT_UNION](https://github.com/jrh13/hol-light/blob/2363e2280b480f751c65f1f1975070b42eec37a2/sets.ml#L633) を残した。
この48問の実行には含めていない。定義を明示し、類似の補題を使う問題は同じグループにまとめて分割する。
