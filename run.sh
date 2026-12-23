pip install -q uv; uv sync --all-extras -q
uv run ruff format --check; uv run ruff check; uv run ty check
uv run pytest tests/unit -q -n 4 2>&1 | tail -15
git fetch -q --depth 2 origin url-regex-one-char-label; git checkout -q FETCH_HEAD~1 -- src
echo OLD; uv run pytest tests/unit/actor/test_request_list.py -q 2>&1 | grep "^FAILED\|passed" || true
