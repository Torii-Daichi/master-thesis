# 最初に1回だけ実行する：このフォルダ専用の環境に CairoMakie を入れる
#   julia julia/setup.jl
using Pkg
Pkg.activate(@__DIR__)
Pkg.add("CairoMakie")
Pkg.precompile()
println("準備ができました")
