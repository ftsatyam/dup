#!/bin/bash

source .venv/bin/activate
python3 update.py
exec python3 -m bot
