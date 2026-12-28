from __future__ import annotations

import ctypes
import platform
from pathlib import Path


def _default_library_name() -> str:
    system = platform.system()
    if system == "Windows":
        return "go4_architecture.dll"
    if system == "Darwin":
        return "libgo4_architecture.dylib"
    return "libgo4_architecture.so"


class Go4Architecture:
    def __init__(self, library_path: str | Path | None = None) -> None:
        lib_path = str(library_path) if library_path else _default_library_name()
        self._lib = ctypes.CDLL(lib_path)
        self._lib.go4_helloworld.argtypes = [ctypes.c_char_p]
        self._lib.go4_helloworld.restype = ctypes.c_char_p

    def helloworld(self, print_text: str) -> str:
        out = self._lib.go4_helloworld(print_text.encode("utf-8"))
        return (out or b"").decode("utf-8")
