"""
DrumKit — Windows desktop wrapper.
Opens drumkit.html in a native window using pywebview.
"""
import sys
import os
import webview


def resource_path(filename):
    """Find bundled files in both dev and PyInstaller frozen mode."""
    if getattr(sys, "frozen", False):
        return os.path.join(sys._MEIPASS, filename)
    # In dev, the HTML sits one directory up
    return os.path.join(os.path.dirname(__file__), "..", filename)


def main():
    html_file = resource_path("drumkit.html")

    if not os.path.isfile(html_file):
        print(f"ERROR: Cannot find {html_file}")
        sys.exit(1)

    # Read HTML and serve inline so no local server is needed
    with open(html_file, encoding="utf-8") as f:
        html = f.read()

    window = webview.create_window(
        "DrumKit",
        html=html,
        width=480,
        height=840,
        resizable=True,
        background_color="#111111",
    )
    webview.start()


if __name__ == "__main__":
    main()
