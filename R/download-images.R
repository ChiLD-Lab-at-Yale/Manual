# Downloads the images used in the manual from the original GitBook into images/.
# Only files that are missing are downloaded, so this is quick after the first build.
# Once the images are in images/ (and committed), this script does nothing.

gitbook_files <- "https://3563414512-files.gitbook.io/~/files/v0/b/gitbook-x-prod.appspot.com/o/spaces%2Fwzd1PqdtkFAViMx3wHcA%2Fuploads%2F"

manual_images <- c(
  "lab-photo.png"              = "fOe9Tyu82Oh3bEIDRegO%2FAA%20lab%202.png?alt=media&token=d9d839c4-12e8-4d2e-a362-b4ef87049e31",
  "coded-data-templates.png"   = "ONhsuXZseRs8vjXGXncH%2FScreenshot%202026-08-28%20at%2011.45.22%E2%80%AFAM.png?alt=media&token=d8e01aec-6dd6-4a1e-83ba-e1941cadfa55",
  "coded-data-example.png"     = "75dUAAfIQr1xktwYtJSg%2Fimage.png?alt=media&token=17e621c7-2857-4c20-a739-9e0bb6db07fd",
  "calendar-overview.png"      = "9SHCzEzpPKIYkcleqthB%2FScreenshot%202026-08-18%20at%203.30.26%E2%80%AFPM.png?alt=media&token=11209c96-edd8-40aa-a6b0-2d1b5571c09a",
  "calendar-more-options.png"  = "sWj4aMfn3a4wgeTcvSTf%2FScreenshot%202026-08-18%20at%203.36.44%E2%80%AFPM.png?alt=media&token=244acedf-9076-4c0d-8436-e3914990ad47",
  "calendar-event-name.png"    = "yi7pfYGOV3mBaCjqrQ3N%2FScreenshot%202026-08-18%20at%203.37.41%E2%80%AFPM.png?alt=media&token=fc297da6-40a7-47c4-8864-58b5c3897626",
  "calendar-busy-to-free.png"  = "4kG6QGfdjsJNhH4keChU%2FScreenshot%202026-08-18%20at%203.41.39%E2%80%AFPM.png?alt=media&token=62b222bf-0fd0-4a97-afac-cb7f5af09a81",
  "calendar-save.png"          = "AJSN45NYMe3STgtSACne%2FScreenshot%202026-08-18%20at%203.43.38%E2%80%AFPM.png?alt=media&token=6b3cc8d0-cc4a-4628-9e4a-08361438ff72"
)

dir.create("images", showWarnings = FALSE)

for (name in names(manual_images)) {
  dest <- file.path("images", name)
  if (file.exists(dest)) next
  tryCatch(
    utils::download.file(paste0(gitbook_files, manual_images[[name]]), dest,
                         mode = "wb", quiet = TRUE),
    error = function(e) {
      if (file.exists(dest)) unlink(dest)
      warning("Could not download ", name, ": ", conditionMessage(e), call. = FALSE)
    }
  )
}
