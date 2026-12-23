#!/bin/bash
set -e
cd "$(dirname "$0")"
swiftc extract.swift -o extract
open -a Ollama || echo 'Start ollama serve separately'
(sleep 2; open http://127.0.0.1:8787) &
node server.mjs
