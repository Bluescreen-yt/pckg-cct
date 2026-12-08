# Hello! THIS PAGE IS UNDER CONSTRUCTION
this document is used to describe how the pckg works under the hood. <br>
why make this document? well... it's easier to understand than code + neat for quick designs

---


<!-- 
## How does pckg find packages?

1. From sources.txt ( a list of repos to find packages from)
2. versions.json ( list of versions )
3. pckg.json ( metadata about package )

```mermaid
---
title: Process of finding packages
---
flowchart LR

    subgraph local
        internaldb[(registry of packages)]
        pckg[PCKG]
        sources[Sources.txt]
    end

    subgraph cloud
        repo[(Repository)]
        versions[(versions.json)]
        package(pckg.json)
    end

    pckg -. 1 Read file line by line.-> sources
    sources -. 2 List of repos.-> pckg

    pckg -. 3 get request .-> repo
    repo -. 4 list of versions .-> pckg

    pckg -. 5 get request .-> versions
    versions -. 6 json list of versions .-> pckg

    pckg -. 7 get request .-> package
    package -. 8 json with data about package .-> pckg

    pckg -. 9 json with data about package .-> internaldb


```
 -->