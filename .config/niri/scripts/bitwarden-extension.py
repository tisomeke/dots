#!/usr/bin/python3
"""
Like open-float, but dynamically. Floats a window when it matches the rules.

Some windows don't have the right title and app-id when they open, and only set
them afterward. This script is like open-float for those windows.

Usage: fill in the RULES array below, then run the script.

Original script: #TODO add link
"""

import json
import os
import re
import sys
from dataclasses import dataclass, field
from socket import AF_UNIX, SHUT_WR, socket


@dataclass(kw_only=True)
class Match:
    title: str | None = None
    app_id: str | None = None

    def matches(self, window):
        if self.title is None and self.app_id is None:
            return False

        matched = True

        if self.title is not None:
            matched &= re.search(self.title, window["title"]) is not None
        if self.app_id is not None:
            matched &= re.search(self.app_id, window["app_id"]) is not None

        return matched


@dataclass
class Rule:
    match: list[Match] = field(default_factory=list)
    exclude: list[Match] = field(default_factory=list)

    def matches(self, window):
        if len(self.match) > 0 and not any(m.matches(window) for m in self.match):
            return False

        return not any(m.matches(window) for m in self.exclude)


# Write your rules here. One Rule() = one window-rule {}.
RULES = [
    # window-rule {} with one match.
    Rule([Match(title="Bitwarden", app_id="firefox")]),
    # window-rule {} with one match and one exclude.
    # Rule(
    #     [Match(title="rs")],
    #     exclude=[Match(app_id="Alacritty")],
    # ),
    # window-rule {} with two matches.
    # Rule(
    #     [
    #         Match(app_id="^foot$"),
    #         Match(app_id="^mpv$"),
    #     ]
    # ),
    Rule(
        [
            Match(
                title=r"Extension: \(Bitwarden Password Manager\)",
                app_id=r"app\.zen_browser\.zen",
            )
        ]
    ),
]


if len(RULES) == 0:
    print("fill in the RULES list, then run the script")
    sys.exit()


niri_socket = socket(AF_UNIX)
niri_socket.connect(os.environ["NIRI_SOCKET"])
file = niri_socket.makefile("rw")

_ = file.write('"EventStream"')
file.flush()
niri_socket.shutdown(SHUT_WR)

windows = {}


def send(request):
    with socket(AF_UNIX) as niri_socket:
        niri_socket.connect(os.environ["NIRI_SOCKET"])
        file = niri_socket.makefile("rw")
        _ = file.write(json.dumps(request))
        file.flush()


def float_window(window_id: int):
    send({"Action": {"MoveWindowToFloating": {"id": window_id}}})


def query(request):
    with socket(AF_UNIX) as s:
        s.connect(os.environ["NIRI_SOCKET"])
        f = s.makefile("rw")
        f.write(json.dumps(request))
        f.flush()
        s.shutdown(SHUT_WR)
        return json.loads(f.read())


def get_outputs():
    response = query("Outputs")

    if "Err" in response:
        raise RuntimeError(f"Niri IPC error: {response['Err']}")

    return response["Ok"]["Outputs"]


"""
Set your desired size in proportions here
"""
DESIRED_WINDOW_HEIGHT_PROPORTION = 0.6
DESIRED_COLUMN_WIDTH_PROPORTION = 0.25


def update_size(win):
    outputs = get_outputs()
    output_id = win.get("output_id")

    output = (
        outputs.get(str(output_id))
        if output_id is not None
        else next(iter(outputs.values()), None)
    )

    if not output:
        return

    logical = output["logical"]
    width = logical["width"]
    height = logical["height"]

    send(
        {
            "Action": {
                "SetWindowWidth": {
                    "id": win["id"],
                    "change": {
                        "SetFixed": round(width * DESIRED_COLUMN_WIDTH_PROPORTION)
                    },
                }
            }
        }
    )

    send(
        {
            "Action": {
                "SetWindowHeight": {
                    "id": win["id"],
                    "change": {
                        "SetFixed": round(height * DESIRED_WINDOW_HEIGHT_PROPORTION)
                    },
                }
            }
        }
    )

    X_OFFSET = 35
    Y_OFFSET = 100

    x = round(width - width * DESIRED_COLUMN_WIDTH_PROPORTION - X_OFFSET)
    y = Y_OFFSET

    send(
        {
            "Action": {
                "MoveFloatingWindow": {
                    "id": win["id"],
                    "x": {"SetFixed": x},
                    "y": {"SetFixed": y},
                }
            }
        }
    )


def update_matched(win):
    win["matched"] = False
    if existing := windows.get(win["id"]):
        win["matched"] = existing["matched"]

    matched_before = win["matched"]
    win["matched"] = any(r.matches(win) for r in RULES)
    if win["matched"] and not matched_before:
        print(f"floating title={win['title']}, app_id={win['app_id']}")
        float_window(win["id"])
        update_size(win)


for line in file:
    event = json.loads(line)

    if changed := event.get("WindowsChanged"):
        for win in changed["windows"]:
            update_matched(win)
        windows = {win["id"]: win for win in changed["windows"]}
    elif changed := event.get("WindowOpenedOrChanged"):
        win = changed["window"]
        update_matched(win)
        windows[win["id"]] = win
    elif changed := event.get("WindowClosed"):
        del windows[changed["id"]]
