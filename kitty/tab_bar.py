from pathlib import Path

from kitty.fast_data_types import get_boss

# Theme colors, see current-theme.conf
NVIM_TERM_COLOR = "color5"  # magenta
PROGRAM_COLOR = "color3"  # yellow
DIR_COLOR = "tab"  # default


def dir_name(path):
    return "~" if path == Path.home() else path.name or str(path)


def project_name(path):
    root = next((d for d in (path, *path.parents) if (d / ".git").exists()), path)
    return root.name


def title_parts(data):
    """Return (color, text) pairs that make up the title."""
    program = data["tab"].active_oldest_exe
    cwd = data["tab"].active_oldest_wd
    parts = []
    if program == "nvim" and data["title"].startswith("nt "):  # set in nvim/lua/autocmd.lua
        _, program, cwd = data["title"].split(" ", 2)
        parts.append((NVIM_TERM_COLOR, "nt"))
    if program == "bash":
        return [*parts, (DIR_COLOR, dir_name(Path(cwd)))]
    return [*parts, (PROGRAM_COLOR, program), (DIR_COLOR, project_name(Path(cwd)))]


# Used as {custom} in tab_title_template
def draw_title(data):
    tab = get_boss().tab_for_id(data["tab_id"])
    if tab and tab.name:  # manually renamed
        return tab.name
    fg = data["fmt"].fg
    title = " ".join(getattr(fg, color) + text for color, text in title_parts(data))
    return title + fg.tab
