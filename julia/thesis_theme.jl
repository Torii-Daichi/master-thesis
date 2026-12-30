# 修士論文の図に共通する設定（CairoMakie）
#
# 使い方（各スクリプトの先頭で）：
#   include(joinpath(@__DIR__, "..", "thesis_theme.jl"))
#
# ・文字は本文と同じ IPAex明朝（TeX Live に入っているもの）を使う
# ・大きさの単位は pt。本文の幅は 438pt（全角40文字），図は 0.8 倍の 350pt を標準とする
# ・保存は save_thesis_fig で行い，PDF を ../fig/chXX/ に出す

using CairoMakie

# 本文と同じフォント（TeX Live に入っている IPAex 明朝・ゴシック）
const FONT_MINCHO = "C:/texlive/2024/texmf-dist/fonts/truetype/public/ipaex/ipaexm.ttf"
const FONT_GOTHIC = "C:/texlive/2024/texmf-dist/fonts/truetype/public/ipaex/ipaexg.ttf"
# 変数記号（S_h など）の斜体：本文の数式と同じ Latin Modern
const FONT_ITALIC = "C:/texlive/2024/texmf-dist/fonts/opentype/public/lm/lmroman10-italic.otf"

# 図の標準サイズ（pt）
const FIG_WIDTH  = 350   # 本文幅 438pt の 0.8 倍
const FIG_HEIGHT = 250

set_theme!(Theme(
    fontsize = 10,
    fonts = (; regular = FONT_MINCHO, bold = FONT_GOTHIC, italic = FONT_ITALIC),
    size = (FIG_WIDTH, FIG_HEIGHT),
    Axis = (
        xgridvisible = false,
        ygridvisible = false,
        xtickalign = 1,          # 目盛りを内向きにする
        ytickalign = 1,
    ),
    Legend = (framevisible = false,),
))

"""
    save_thesis_fig(fig, chapter, name)

図を `fig/chXX/name.pdf` に保存する。`chapter` は章番号（例：3 → fig/ch03）。
"""
function save_thesis_fig(fig, chapter::Integer, name::AbstractString)
    dir = joinpath(@__DIR__, "..", "fig", "ch" * lpad(chapter, 2, '0'))
    mkpath(dir)
    path = joinpath(dir, name * ".pdf")
    save(path, fig; pt_per_unit = 1)   # 1 単位 = 1pt で保存する
    println("保存しました：", normpath(path))
    return path
end
