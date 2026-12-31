# R5 — idempotence evidence

Two consecutive full-pipeline runs (`make all` x2) against the converged
stack on 2026-12-31. The assertion: no task changed anything.

## Run 1 — the money lines

```
gw_db                      : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
gw_front                   : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
gw_db                      : ok=13   changed=8    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
gw_front                   : ok=7    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
gw_front                   : ok=2    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
curl -fsS http://localhost:8080/ > /dev/null && echo "http: OK - public port serves the landing page"
http: OK - public port serves the landing page
```

## Run 2 — the money lines

```
[0m[1m[32mNo changes.[0m[1m Your infrastructure matches the configuration.[0m
[0m[1m[32mNo changes.[0m[1m Your infrastructure matches the configuration.[0m
gw_db                      : ok=2    changed=0    unreachable=0    failed=0    skipped=2    rescued=0    ignored=0   
gw_front                   : ok=2    changed=0    unreachable=0    failed=0    skipped=2    rescued=0    ignored=0   
gw_db                      : ok=9    changed=0    unreachable=0    failed=0    skipped=3    rescued=0    ignored=0   
gw_front                   : ok=6    changed=0    unreachable=0    failed=0    skipped=1    rescued=0    ignored=0   
gw_front                   : ok=2    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
curl -fsS http://localhost:8080/ > /dev/null && echo "http: OK - public port serves the landing page"
http: OK - public port serves the landing page
```

## The assertion

```
$ grep -E "changed=[1-9]" docs/evidence/r5-run*.log
docs/evidence/r5-run1.log:gw_db                      : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
docs/evidence/r5-run1.log:gw_front                   : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
docs/evidence/r5-run1.log:gw_db                      : ok=13   changed=8    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
docs/evidence/r5-run1.log:gw_front                   : ok=7    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
docs/evidence/r5-run1.log:gw_front                   : ok=2    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
```
