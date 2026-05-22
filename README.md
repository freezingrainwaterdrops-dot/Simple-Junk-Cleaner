Simple Junk Cleaner v0.6 Beta

A lightweight and fast open-source batch script to clean up unnecessary junk files, cache, and logs from your Windows system to free up disk space.

---

 What Will Be Deleted?

The script safely targets temporary files and system caches that accumulate over time:

* **Temporary Files (`[1/8]`)** — User and system temporary data that programs leave behind.
* **Prefetch Folder (`[2/8]`)** — Windows boot and application launch logs.
* **Thumbnail Cache (`[3/8]`)** — Cached file previews (Windows automatically rebuilds them when needed).
* **DNS Cache (`[4/8]`)** — Outdated network routing logs (helps fix some internet connection issues).
* **Windows Update Cache (`[5/8]`)** — Leftover files from previously installed Windows updates.
* **DirectX Shader Cache (`[6/8]`)** — Old graphics shaders that might cause stutters in games.
* **Recycle Bin (`[7/8]`)** — Empties deleted files from all your drives.
* **System Logs (`[8/8]`)** — Old Windows error logs and diagnostic reports.

---

 How Much Space Can It Free?

The exact amount depends entirely on how long your system has been running without a cleanup:

* **Regular use (Cleaned recently):** ~200 MB – 1.5 GB
* **A few months without cleaning:** ~2 GB – 5 GB
* **Systems that have never been cleaned:** Up to 10+ GB of free space!

>*The script calculates the exact amount of space saved and displays it right at the end of the process!*

---

 Requirements & Usage:

1.  **Windows OS** (7, 10, or 11).
2.  Download the `Simple Junk Cleaner 0.6 Beta.bat` file from this repository.
3.  **Crucial:** Right-click the file and select **"Run as administrator"**. Without admin rights, Windows will block the script from cleaning system folders.
4.  Wait for the progress bar `[1/8]` to `[8/8]` to finish, check your saved megabytes, and press any key to close.
