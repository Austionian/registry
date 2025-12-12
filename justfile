default:
    just -l

# Updates the cluster's image and deployment file, then applies it.
[group('Deploy')]
deploy:
    #!/bin/bash
    export HOST="austin@192.168.1.121"
    export PORT="222"

    # Send registry config to node0, then apply it.
    # User must be in the deploygrp on node0 to be able to create files in 
    # `/opt/deploys/`!
    scp -P "$PORT" ./registry.yaml $HOST:/opt/deploys/registry.yaml \
        && ssh -p "$PORT" $HOST "kubectl apply -f /opt/deploys/registry.yaml"
