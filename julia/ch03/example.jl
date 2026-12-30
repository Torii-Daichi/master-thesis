# 動作確認用のサンプル：fig/ch03/example.pdf を作る
#   julia --project=julia julia/ch03/example.jl
include(joinpath(@__DIR__, "..", "thesis_theme.jl"))

x = range(0, 10; length = 200)

fig = Figure()
ax = Axis(fig[1, 1];
    xlabel = rich("時間 ", rich("t"; font = :italic), " [day]"),
    # 日本語と記号を混ぜるときは rich を使う（L"..." の中では日本語が表示されない）
    ylabel = rich("ハイドレート飽和率 ", rich("S"; font = :italic), subscript("h"; font = :italic), " [-]"),
)
lines!(ax, x, 1 .- exp.(-x ./ 3); label = "ケース1")
lines!(ax, x, 1 .- exp.(-x ./ 5); label = "ケース2", linestyle = :dash)
axislegend(ax; position = :rb)

save_thesis_fig(fig, 3, "example")
