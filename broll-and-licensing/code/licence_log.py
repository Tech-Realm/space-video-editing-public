#!/usr/bin/env python3
"""Append an asset licence line to NOTES.md: licence_log.py NOTES.md <url> <licence> <snapshot_path>"""
import sys, datetime
n, url, lic, snap = sys.argv[1:5]
open(n, 'a').write('- %s | %s | %s | snapshot %s\n' % (datetime.date.today(), url, lic, snap))
print('logged')
