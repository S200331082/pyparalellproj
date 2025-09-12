from importlib.metadata import version, PackageNotFoundError

try:
    __version__ = version("pyparallelproj")
except PackageNotFoundError:
    __version__ = "unknown"