#!/usr/bin/env bash
# Fetches the latest Liatrio brand data from the official API.
# Use this when you need always-current brand information.
curl -s https://www.liatrio.com/brand-data.json | jq .
