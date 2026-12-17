# ChiLD Lab Manual (bookdown)

The ChiLD Lab manual, converted from the GitBook at
<https://child-language-development-lab-a.gitbook.io/manual/> into a
[bookdown](https://bookdown.org/yihui/bookdown/) project.

## Building the book

```r
install.packages("bookdown")
bookdown::render_book("index.Rmd")              # HTML (GitBook style) in docs/
bookdown::render_book("index.Rmd", "bookdown::pdf_book")  # PDF (needs LaTeX, e.g. tinytex)
bookdown::serve_book()                          # live preview while editing
```

In RStudio, open `childlab-manual.Rproj` and use **Build > Build Book**.

## Images

On the first build, `R/download-images.R` downloads the manual's screenshots and
photos from GitBook into `images/`. After that the script skips files that are
already there. Commit the `images/` folder once it's filled, so the book no longer
depends on GitBook.

## Publishing on GitHub Pages

The book builds into `docs/`, which GitHub Pages can serve directly.

1. Build the book, then commit and push everything, including `docs/` and `images/`.
2. On GitHub, go to the repository's **Settings > Pages**. Under **Build and deployment**,
   choose **Deploy from a branch**, then branch `main` and folder `/docs`, and **Save**.
3. After a minute or two, the site is live at `https://<account>.github.io/<repo>/`.

To update the site: edit the `.Rmd` files, rebuild, commit and push.

## Layout

| File | GitBook page |
|---|---|
| `index.Rmd` | Welcome! |
| `01`–`04` | For New Lab Members |
| `05`–`10` | How to Run a Study; the Documents and Organization sub-pages are sections of chapter `07` |
| `11`–`12` | Recruitment (both pages were empty in the GitBook) |

The chapter order is set in `_bookdown.yml`, and output options are in `_output.yml`.
Each chapter has an ID (for example `{#coding-data}`) so it can be linked as
`[text](#coding-data)`.
