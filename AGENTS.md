# AGENTS.md

## What this repo is
Course assignment folder for "现代化的理论与实践" (ECNU). The deliverable is a Chinese academic essay (**小论文**), not software. There is no application build/test/lint — do not search for them.

## Source of truth
The requirements live in `《现代化的理论与实践》课程相关要求.docx` (keep it at repo root; restore it if missing after a directory reorg). It is a **binary Office file**, so `Read`/`cat`/grep will not work on it. Extract text with:

```bash
python3 -c "import zipfile,re,html; z=zipfile.ZipFile('《现代化的理论与实践》课程相关要求.docx'); x=re.sub(r'</w:p>','\n',z.read('word/document.xml').decode()); print(html.unescape(re.sub(r'<[^>]+>','',x)))"
```

## Deliverable & status
- Title: **中国式现代化和平发展故事的对外传播困境与优化路径——以淮安市为例** (附件4 专题七·题目5).
- ≥ 5000 Chinese characters; submitted through the 维普 (VIP) plagiarism/AIGC check.
- Grading needs 评语 + 分数 + 签名; no more than 30% of a class may score 90+.
- Progress, decisions, outline and next steps are tracked in `会话记录.md` — read it before resuming work.

## Workflow & tools
- Written in Overleaf using the 南京大学社研法课程报告 template (article + ctex, compile with **XeLaTeX**). Give plain-text output first, then paste.
- Template is unpacked in **`src/`**: main file `src/main.tex`, body `src/Outline.tex`, abstract `src/Abstract.tex`, cover `src/Titlepage.tex`, bib `src/Literature.bib`. Write the essay body into `Outline.tex`.
- LaTeX is **not installed** on this machine yet; to compile run `latexmk -xelatex main.tex` inside `src/`.
- Research support is desk-only (public new-media content analysis + policy texts + literature); do **not** invent surveys/interviews.

## Conventions
- Refer to the course by the short name **"现代化的理论与实践"**, not the full "中国式现代化……".
- All output content is in Chinese.
- Do not fabricate references or research data.
