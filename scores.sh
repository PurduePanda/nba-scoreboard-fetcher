#!/bin/bash

cd "$(dirname "${BASH_SOURCE[0]}")"
.venv/bin/python scripts/parse_data.py
