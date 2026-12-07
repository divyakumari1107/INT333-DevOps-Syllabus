#!/usr/bin/env python3
"""Custom Nagios HTTP Health Check Plugin (Practical 08)."""

import argparse
import sys
import time
import urllib.error
import urllib.request


STATE_OK = 0
STATE_WARNING = 1
STATE_CRITICAL = 2
STATE_UNKNOWN = 3


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Nagios HTTP endpoint health check plugin")
    parser.add_argument("--url", required=True, help="Target HTTP/HTTPS URL to check")
    parser.add_argument("--expect", default="", help="Optional substring expected in response body")
    parser.add_argument("--warn-ms", type=float, default=500.0, help="Warning response time in ms")
    parser.add_argument("--crit-ms", type=float, default=2000.0, help="Critical response time in ms")
    parser.add_argument("--timeout", type=float, default=5.0, help="HTTP timeout in seconds")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    if args.warn_ms >= args.crit_ms:
        print("UNKNOWN: --warn-ms must be less than --crit-ms")
        return STATE_UNKNOWN

    start = time.perf_counter()
    try:
        req = urllib.request.Request(args.url, headers={"User-Agent": "Nagios-Custom-Plugin/1.0"})
        with urllib.request.urlopen(req, timeout=args.timeout) as resp:
            status_code = resp.status
            body = resp.read().decode("utf-8", errors="replace")
    except urllib.error.HTTPError as exc:
        print(f"CRITICAL: HTTP {exc.code} from {args.url} ({exc.reason})")
        return STATE_CRITICAL
    except Exception as exc:  # noqa: BLE001
        print(f"CRITICAL: Failed to reach {args.url} ({exc})")
        return STATE_CRITICAL

    elapsed_ms = (time.perf_counter() - start) * 1000.0
    perfdata = f"response_time={elapsed_ms:.2f}ms;{args.warn_ms};{args.crit_ms};0"

    if status_code >= 400:
        print(f"CRITICAL: HTTP {status_code} from {args.url} | {perfdata}")
        return STATE_CRITICAL

    if args.expect and args.expect not in body:
        print(f"CRITICAL: Expected string '{args.expect}' not found in response | {perfdata}")
        return STATE_CRITICAL

    if elapsed_ms >= args.crit_ms:
        print(f"CRITICAL: Slow HTTP {status_code} ({elapsed_ms:.2f}ms) | {perfdata}")
        return STATE_CRITICAL
    if elapsed_ms >= args.warn_ms:
        print(f"WARNING: Slow HTTP {status_code} ({elapsed_ms:.2f}ms) | {perfdata}")
        return STATE_WARNING

    print(f"OK: HTTP {status_code} from {args.url} in {elapsed_ms:.2f}ms | {perfdata}")
    return STATE_OK


if __name__ == "__main__":
    sys.exit(main())
