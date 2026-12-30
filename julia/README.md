# グラフ作成（Julia + CairoMakie）

修士論文の図を Julia の CairoMakie で作るためのフォルダ。

## フォルダの構成

```
julia/
├── setup.jl          最初に1回だけ実行する（CairoMakie を入れる）
├── thesis_theme.jl   全部の図に共通する設定（フォント，大きさ，保存先）
├── ch03/             第3章の図のスクリプト（章ごとにフォルダを作る）
│   └── example.jl    動作確認用のサンプル
└── Project.toml      setup.jl を実行するとできる（使うパッケージの一覧）
```

図は `fig/chXX/` に PDF で保存される（例：`julia/ch03/example.jl` → `fig/ch03/example.pdf`）。

## 準備（最初の1回だけ）

1. Julia を入れる（Microsoft Store の「Julia」か，https://julialang.org/install/ の juliaup）。
2. master-thesis フォルダのターミナルで次を実行する。数分かかる。

```
julia julia/setup.jl
```

## 図の作り方

master-thesis フォルダのターミナルで実行する。

```
julia --project=julia julia/ch03/example.jl
```

新しい図を作るときは，`example.jl` をコピーして書き換える。保存は最後の行の
`save_thesis_fig(fig, 章番号, "ファイル名")` で行う。

本文では次のように読み込む。

```latex
\includegraphics[width=0.8\linewidth]{fig/ch03/example.pdf}
```

## 共通の設定（thesis_theme.jl）

- フォント：本文と同じ IPAex明朝（TeX Live に入っているもの）。変数記号の斜体は Latin Modern。
- 大きさ：幅 350pt × 高さ 250pt（本文の幅 438pt の 0.8 倍）。文字は 10pt。
  `\includegraphics[width=0.8\linewidth]` で読み込むと，図の文字が本文の図表題と同じ大きさになる。
- 日本語と記号（S_h など）を混ぜるラベルは `rich(...)` で書く。`L"..."` の中では日本語が表示されない。
