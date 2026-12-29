set -eu
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp main.tex introduction.tex inversion.tex testing.tex stopping.tex disclosure.tex reader-annotations.tex refs.bib "$work/"
(
  cd "$work"
  pdflatex -interaction=nonstopmode -halt-on-error main
  bibtex main
  pdflatex -interaction=nonstopmode -halt-on-error main
  pdflatex -interaction=nonstopmode -halt-on-error main
  if grep -E 'Overfull|undefined references|Citation .* undefined|multiply defined' main.log |head -10 |grep -q .; then
    grep -E 'Overfull|undefined references|Citation .* undefined|multiply defined' main.log |head -10
    exit 1
  fi
)
case "$1" in
  update) cp "$work/main.pdf" main.pdf ;;
  check) cmp "$work/main.pdf" main.pdf ;;
  *) exit 2 ;;
esac
