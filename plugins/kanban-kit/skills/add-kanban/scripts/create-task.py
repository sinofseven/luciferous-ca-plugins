import argparse
import fcntl
import os
from pathlib import Path
import re
import sys
from tempfile import TemporaryDirectory


TASK_DIRECTORY = Path("kanban")
TASK_NAME = re.compile(r"([0-9]{4,})_.+")
SLUG = re.compile(r"[a-z0-9]+(?:_[a-z0-9]+)*")


def create_task(slug, markdown):
    TASK_DIRECTORY.mkdir(exist_ok=True)

    # Lock the directory itself so every writer uses the same lock without a lock file.
    directory_fd = os.open(TASK_DIRECTORY, os.O_RDONLY)
    try:
        fcntl.flock(directory_fd, fcntl.LOCK_EX)
        numbers = (
            int(match[1])
            for entry in TASK_DIRECTORY.iterdir()
            if not entry.is_symlink() and entry.is_dir()
            if (match := TASK_NAME.fullmatch(entry.name))
        )
        number = max(numbers, default=0) + 1
        while True:
            task_name = f"{number:04d}_{slug}"
            destination = TASK_DIRECTORY / task_name
            if not os.path.lexists(destination):
                break
            number += 1

        # Publish the directory only after its Markdown file has been written.
        with TemporaryDirectory(prefix=".create-task-", dir=TASK_DIRECTORY) as temporary:
            staging = Path(temporary) / task_name
            staging.mkdir()
            filename = f"{task_name}.md"
            (staging / filename).write_bytes(markdown)
            staging.rename(destination)
        return destination / filename
    finally:
        os.close(directory_fd)


def main():
    parser = argparse.ArgumentParser(description="Create the next kanban task from Markdown on stdin.")
    parser.add_argument("slug")
    args = parser.parse_args()
    if not SLUG.fullmatch(args.slug):
        parser.error("Provide a lowercase task slug separated by underscores.")
    print(create_task(args.slug, sys.stdin.buffer.read()))


if __name__ == "__main__":
    main()
