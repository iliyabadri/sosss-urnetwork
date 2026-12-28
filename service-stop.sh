#!/bin/bash

sudo systemctl disable server-stack-urnetwork.service

sudo systemctl stop server-stack-urnetwork.service

sudo systemctl status server-stack-urnetwork.service --no-pager