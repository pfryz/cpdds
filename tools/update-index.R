# Build the reader index and chapter tables from the manifest.
# Packages: here, readr. Input: manifest.csv.
# Outputs: README.md and chapter README files. Run time: a second.

library(here)
library(readr)

set.seed(1)
text_csv <- function(file) {
  read_csv(here(file), col_types = cols(.default = col_character()),
           show_col_types = FALSE)
}
m <- text_csv("manifest.csv")
folders <- list.dirs(here("chapters"), recursive = FALSE, full.names = FALSE)
folders <- sort(folders)
stopifnot(length(folders) == 8L)

update <- function(path, lines) {
  old <- readLines(here(path), warn = FALSE)
  begin <- "<!-- begin generated inventory -->"
  end <- "<!-- end generated inventory -->"
  i <- which(old == begin)
  j <- which(old == end)
  stopifnot(length(i) == 1, length(j) == 1, i < j)
  after <- if (j < length(old)) old[(j + 1L):length(old)] else character()
  writeLines(c(old[seq_len(i)], lines, end, after), here(path), useBytes = TRUE)
}
item <- function(r) {
  if (is.na(r$book_number)) return(r$id)
  prefix <- if (r$type == "result") "Table" else "Figure"
  paste(prefix, r$book_number)
}
link <- function(path, prefix, fallback) {
  if (is.na(path)) return(fallback)
  if (path == "data/calcium.csv") {
    return(paste0("[Create calcium.csv locally](", prefix,
                  "data/README.md#calcium-imaging)"))
  }
  sprintf("[%s](%s%s)", basename(path), prefix, path)
}
table <- function(d, prefix = "") {
  rows <- vapply(seq_len(nrow(d)), function(i) {
    r <- d[i, ]
    script <- link(r$script, prefix, "Literature")
    fallback <- if (r$type == "listing") "Console" else "Published source"
    output <- link(r$output, prefix, fallback)
    paste("|", item(r), "|", r$description, "|", script, "|", output, "|")
  }, character(1))
  c("| Book item | Description | Script | Output |", "|---|---|---|---|", rows)
}
index <- character()
for (ch in seq_along(folders)) {
  d <- m[m$chapter == as.character(ch), ]
  page <- file.path("chapters", folders[ch], "README.md")
  update(page, table(d, "../../"))
  title <- sub("^# ", "", readLines(here(page), n = 1))
  index <- c(index, paste0("<details><summary>", title, "</summary>"), "",
             table(d), "", "</details>", "")
}
update("README.md", index)
