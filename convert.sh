#!/usr/bin/env bash
# Compatible with macOS's Bash 3.2 and modern GNU Bash on Linux.

if (( $# < 2 )); then
    printf 'Usage: %s extension file [file ...]\n' "$0" >&2
    exit 2
fi

lower() { printf '%s' "$1" | LC_ALL=C tr '[:upper:]' '[:lower:]'; }
ext=$(lower "${1#.}")
shift

case "$ext" in
    jpg|jpeg|png|webp|avif|bmp|tiff|docx|odt|pdf) ;;
    *) printf 'Unsupported target extension: %s\n' "$ext" >&2; exit 2 ;;
esac

find_office() {
    if command -v libreoffice >/dev/null 2>&1; then
        command -v libreoffice
    elif command -v soffice >/dev/null 2>&1; then
        command -v soffice
    else
        local app
        for app in "/Applications/LibreOffice.app" "$HOME/Applications/LibreOffice.app"; do
            if [[ -x "$app/Contents/MacOS/soffice" ]]; then
                printf '%s\n' "$app/Contents/MacOS/soffice"
                return 0
            fi
        done
        return 1
    fi
}

convert_image() {
    if command -v magick >/dev/null 2>&1; then
        magick "$1" "$2"
    else
        printf 'ImageMagick (magick) is required for this conversion.\n' >&2
        return 1
    fi
}

convert_office() {
    local office
    if ! office=$(find_office); then
        printf 'LibreOffice is required for this conversion.\n' >&2
        return 1
    fi
    "$office" --headless "$@"
}

convert_one() {
    local f="$1" dir base out infile_lower tmp result
    # Absolute paths also prevent filenames beginning with '-' becoming options.
    case "$f" in /*) ;; *) f="$PWD/$f" ;; esac
    if [[ ! -f "$f" ]]; then
        printf 'Not a regular file: %s\n' "$f" >&2
        return 1
    fi

    dir=$(dirname "$f")
    base=$(basename "$f")
    # Strip only a filename extension, never dots in its parent directories.
    case "$base" in ?*.*) base="${base%.*}" ;; esac
    out="$dir/$base.$ext"
    infile_lower=$(lower "$f")

    # Do not silently overwrite an existing file or the original input.
    if [[ -e "$out" || -L "$out" || "$f" == "$out" ]]; then
        printf 'Skipping existing output: %s\n' "$out" >&2
        return 1
    fi

    case "$ext" in
        jpg|jpeg|png|webp|avif|bmp|tiff)
            convert_image "$f" "$out" || return 1
            ;;
        docx)
            case "$infile_lower" in
                *.pdf)
                    # Keep the intermediate ODT separate from the user's files.
                    tmp=$(mktemp -d "${TMPDIR:-/tmp}/xplr-convert.XXXXXX") || return 1
                    result=0
                    convert_office --infilter="writer_pdf_import" --convert-to odt --outdir "$tmp" "$f" &&
                        [[ -f "$tmp/$base.odt" ]] &&
                        convert_office --convert-to 'docx:MS Word 2007 XML' --outdir "$dir" "$tmp/$base.odt" || result=1
                    rm -f "$tmp/$base.odt"
                    rmdir "$tmp" 2>/dev/null || :
                    (( result == 0 )) || return 1
                    ;;
                *)
                    convert_office --convert-to 'docx:MS Word 2007 XML' --outdir "$dir" "$f" || return 1
                    ;;
            esac
            ;;
        odt)
            case "$infile_lower" in
                *.pdf) convert_office --infilter="writer_pdf_import" --convert-to odt --outdir "$dir" "$f" || return 1 ;;
                *) convert_office --convert-to odt --outdir "$dir" "$f" || return 1 ;;
            esac
            ;;
        pdf)
            case "$infile_lower" in
                *.doc|*.docx|*.odt|*.xls|*.xlsx|*.ppt|*.pptx)
                    convert_office --convert-to pdf --outdir "$dir" "$f" || return 1
                    ;;
                *) convert_image "$f" "$out" || return 1 ;;
            esac
            ;;
    esac
    if [[ ! -f "$out" ]]; then
        printf 'Conversion did not produce: %s\n' "$out" >&2
        return 1
    fi
    printf 'Converted: %s\n' "$out"
}

status=0
for f in "$@"; do
    convert_one "$f" || status=1
done
exit "$status"
