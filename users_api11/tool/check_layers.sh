#!/usr/bin/env bash
# Layer rules. Prints nothing when everything is fine.
cd "$(dirname "$0")/.." || exit 1
status=0

# 1. package:http only in core/api and *_repository.dart
bad=$(grep -rl "package:http" lib/ | grep -v -e core/api -e _repository.dart)
if [ -n "$bad" ]; then
  echo "$bad"
  status=1
fi

# 2. package:flutter/material.dart never in a model, a repository or core/api
bad=$(grep -rl "package:flutter/material.dart" lib/ | grep -e _model.dart -e _repository.dart -e core/api)
if [ -n "$bad" ]; then
  echo "$bad"
  status=1
fi

exit $status