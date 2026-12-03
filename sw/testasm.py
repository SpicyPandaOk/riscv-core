import re
import os
import glob
import sys
errors = 0
written = 0

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
PLAN_PATH  = os.path.join(SCRIPT_DIR, "..", "testplan.md")
TESTS_DIR  = os.path.join(SCRIPT_DIR, "tests")

os.makedirs(TESTS_DIR, exist_ok=True)

def write_test(test_id, title, block):
    global written
    if test_id in seen_ids:
        error(f"duplicte test id {test_id}")
        return
    with open(os.path.join(TESTS_DIR, f"{test_id}.asm"), 'w') as file:
        if "ebreak" not in "".join(block):
            warn(f"test {test_id} has no ebreak, it will run until timeout")
        

        file.write(f"# ID:{test_id}   title:{title}\n")
        file.write(f"# Generated from testplan edit there not here\n")
        for line in block:
            file.write(line)
        written += 1

def warn(msg):
    print(f"warning: {msg}", file=sys.stderr)

def error(msg):
    global errors
    errors += 1
    print(f"error: {msg}", file=sys.stderr)

for old in glob.glob(os.path.join(TESTS_DIR, "*.asm")):
    os.remove(old)


with open(PLAN_PATH, 'r') as file:
    content = file.readlines()

in_block = False
test_id = None
block = []
seen_ids = set()

for lineno, line in enumerate(content, 1):
    s = line.strip()
    if in_block:
        if s.startswith("```"):
            write_test(test_id, title, block)
            seen_ids.add(test_id)
            in_block = False
            test_id = None
        else:
            block.append(line)
        continue

    m = re.match(r'^###\s+(\d+)\.(\d+)\s*(.*)', line)
    if m:
        test_id = f"{m.group(1)}_{int(m.group(2)):02d}"
        title = m.group(3)
    elif s.startswith("```") and test_id is not None:
        in_block = True
        block = []

print(f"{written} tests written to {TESTS_DIR}")
if errors:
    print(f"{errors} error(s)", file=sys.stderr)
    sys.exit(1)
    
