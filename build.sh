#!/bin/bash
set -e
cd "$(dirname "$0")"
mkdir -p build
latexmk -xelatex -cd -outdir=../build -interaction=nonstopmode \
  "src/中国式现代化和平发展故事的对外传播困境与优化路径.tex"
