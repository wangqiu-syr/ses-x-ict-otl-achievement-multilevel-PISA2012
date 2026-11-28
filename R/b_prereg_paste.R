# Regenerate docs/prereg_osf_paste.txt (plain text for OSF's form, whose text boxes do not render
# Markdown) from docs/prereg_osf.md. Run from the project root after any edit of the preregistration:
#   Rscript R/b_prereg_paste.R
b_prereg_paste <- function(src = "docs/prereg_osf.md", out = "docs/prereg_osf_paste.txt") {
  L <- readLines(src, encoding = "UTF-8", warn = FALSE)
  L <- L[grep("^## Part 1", L)[1]:length(L)]
  res <- character(0); i <- 1
  while (i <= length(L)) {
    l <- L[i]
    if (startsWith(l, "|")) {                                   # a table: one plain line per row
      rows <- character(0)
      while (i <= length(L) && startsWith(L[i], "|")) { rows <- c(rows, L[i]); i <- i + 1 }
      for (r in rows[-(1:2)]) {
        cells <- trimws(strsplit(sub("^\\|", "", sub("\\|$", "", r)), "|", fixed = TRUE)[[1]])
        res <- c(res, if (length(cells) >= 3) sprintf("- %s: %s. %s", cells[1], cells[2], cells[3]) else paste("-", paste(cells, collapse = "; ")))
      }
      next
    }
    if (trimws(l) == "---") { i <- i + 1; next }
    if (grepl("^## ", l)) res <- c(res, strrep("=", 70), toupper(sub("^## ", "", l)), strrep("=", 70))
    else if (grepl("^### ", l)) res <- c(res, "", paste0("--- ", sub("^### ", "", l), " ---"))
    else res <- c(res, l)
    i <- i + 1
  }
  res <- gsub("`", "", gsub("**", "", res, fixed = TRUE), fixed = TRUE)
  res <- gsub("(^|[^*])\\*([^*]+)\\*", "\\1\\2", res)
  head <- c("PASTE-READY TEXT FOR THE OSF SECONDARY-DATA PREREGISTRATION",
            sprintf("Generated from docs/prereg_osf.md by R/b_prereg_paste.R on %s (plain text: OSF text boxes do not render Markdown).", Sys.Date()),
            "Each \"---\" heading matches a question topic in the OSF form; paste the text under it into that question.",
            "[[...]] marks a placeholder to fill before submitting.", "")
  txt <- c(head, res); txt <- txt[!(txt == "" & c(FALSE, head(txt, -1) == ""))]   # no double blank lines
  writeLines(txt, out, useBytes = TRUE)
  invisible(out)
}
if (sys.nframe() == 0L) b_prereg_paste()
