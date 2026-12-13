# Architecture



## Design (Variant A — Docker-as-servers)

Two Docker networks stand in for a cloud's public/private subnets.
The front container is attached to both; the database container only to
the private one. The database publishes no host port, so it is unreachable
from outside the Docker host — only the front can reach it.

```mermaid
flowchart TB
    Internet((Internet))
    subgraph Host["Docker host"]
        PubNet["public network<br/>bridge, port-mapped"]
        PrivNet["private network<br/>internal only"]
        Front["front host<br/>nginx + app"]
        DB[("database host<br/>PostgreSQL")]
        Internet -->|host:8080| PubNet
        PubNet --> Front
        Front -. private .- PrivNet
        PrivNet --> DB
    end