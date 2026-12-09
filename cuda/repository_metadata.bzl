"""Helpers for metadata shared by generated repositories."""

def reproducible_repo_metadata(repository_ctx):
    """Marks a repository reproducible when Bazel supports it."""

    # Bazel 8.0–8.2 lack the repository contents cache metadata API.
    if hasattr(repository_ctx, "repo_metadata"):
        return repository_ctx.repo_metadata(reproducible = True)
    return None

def write_repo_bazel(repository_ctx):
    """Writes repository-wide package metadata when it is configured."""
    if not repository_ctx.attr.default_package_metadata:
        return

    lines = [
        "repo(",
        "    default_package_metadata = [",
    ]
    for metadata in repository_ctx.attr.default_package_metadata:
        lines.append("        {},".format(repr(metadata)))
    lines.extend([
        "    ],",
        ")",
        "",
    ])
    repository_ctx.file("REPO.bazel", "\n".join(lines))
