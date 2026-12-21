#!/usr/bin/env bash
ext="${1#.}"
ext="${ext,,}"
shift

for f in "$@"; do
  dir="$(dirname "$f")"
  base="${f%.*}"
  out="${base}.${ext}"

  case "$ext" in
  jpg | jpeg | png | webp | avif | bmp | tiff)
    magick "$f" "$out"
    ;;
  docx)
    if [[ "${f,,}" == *.pdf ]]; then
      libreoffice --headless --infilter="writer_pdf_import" --convert-to odt --outdir "$dir" "$f"
      if [[ -f "${base}.odt" ]]; then
        libreoffice --headless --convert-to docx:"MS Word 2007 XML" --outdir "$dir" "${base}.odt"
        rm -f "${base}.odt"
      fi
    else
      libreoffice --headless --convert-to docx:"MS Word 2007 XML" --outdir "$dir" "$f"
    fi
    ;;
  odt)
    if [[ "${f,,}" == *.pdf ]]; then
      libreoffice --headless --infilter="writer_pdf_import" --convert-to odt --outdir "$dir" "$f"
    else
      libreoffice --headless --convert-to odt --outdir "$dir" "$f"
    fi
    ;;
  pdf)
    case "${f,,}" in
    *.doc | *.docx | *.odt | *.xls | *.xlsx | *.ppt | *.pptx)
      libreoffice --headless --convert-to pdf --outdir "$dir" "$f"
      ;;
    *)
      magick "$f" "$out"
      ;;
    esac
    ;;
  *)
    echo "Unsupported target extension: $ext"
    read -n 1 -s -r -p "Press any key to continue..."
    ;;
  esac
done
