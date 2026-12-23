import py_compile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_app_py_compiles():
    py_compile.compile(str(ROOT / "app.py"), doraise=True)


def test_core_files_exist():
    for rel_path in [
        "app.py",
        "requirements.txt",
        "README.md",
        "templates/caster.html",
    ]:
        assert (ROOT / rel_path).is_file(), f"Missing {rel_path}"
