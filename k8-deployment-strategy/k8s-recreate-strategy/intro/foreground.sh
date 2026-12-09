#!/bin/bash
echo "Preparing the cluster..."
while [ ! -f /tmp/finished ]; do sleep 1; done
echo "Ready! Click START."