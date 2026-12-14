# Comparing versions

`compare_versions(a: str, b: str) -> int` returns `-1` when `a` is older than `b`, `0` when they are equal and `1` when `a` is newer.

```tigr
from updater import compare_versions

def main() -> None:
    print(compare_versions("v1.0.0", "v1.0.1"))          # -1
    print(compare_versions("V2.0.0", "2.0.0"))           # 0
    print(compare_versions("v1.0.0-beta", "v1.0.0"))     # -1
    print(compare_versions("v1.2", "v1.2.0"))            # -1
    print(compare_versions("dev", "v0.0.1"))             # -1

main()
```

## Rules

- A leading `v` or `V` is ignored.
- Numeric parts are compared left to right. When one version runs out of parts first, it is the older one, so `1.2` is older than `1.2.0`.
- A version with a `-` suffix is older than the same numbers without one. The suffix text itself is ignored, so `1.0.0-alpha` and `1.0.0-beta` compare equal.
- Text after `+` is ignored. A `-` anywhere in the string, including inside that build text, still marks a pre-release: `1.0.0+build-1` is older than `1.0.0`.
- A string that cannot be parsed is older than any string that can. Two such strings are equal.

This is not a full Semantic Versioning comparison.
