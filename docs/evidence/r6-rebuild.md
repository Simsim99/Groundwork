# R6 — unattended rebuild evidence

Deliberate cycle on 2026-12-31: `make destroy`, proof of the
zero state, then a single `make all` from nothing. Assertions: the
rebuild contains a full 6-resource create, zero failed or unreachable
hosts, and the public http check passing at the end. An earlier
accidental capture of the same cycle is kept as r6-rehearsal.log.

## Zero state

```
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
```

## Rebuild — the money lines

```
Apply complete! Resources: 6 added, 0 changed, 0 destroyed.[0m
PLAY RECAP *********************************************************************
gw_db                      : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
gw_front                   : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
PLAY RECAP *********************************************************************
gw_db                      : ok=13   changed=8    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
gw_front                   : ok=7    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
PLAY RECAP *********************************************************************
gw_front                   : ok=2    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
curl -fsS http://localhost:8080/ > /dev/null && echo "http: OK - public port serves the landing page"
http: OK - public port serves the landing page
rebuild from zero took 179 seconds
```

## The assertions

```
$ grep -E "failed=[1-9]|unreachable=[1-9]" docs/evidence/r6-rebuild.log
(no matches — no failed or unreachable host)
$ grep -E "Apply complete!|http: OK" docs/evidence/r6-rebuild.log
Apply complete! Resources: 6 added, 0 changed, 0 destroyed.[0m
curl -fsS http://localhost:8080/ > /dev/null && echo "http: OK - public port serves the landing page"
http: OK - public port serves the landing page
```
