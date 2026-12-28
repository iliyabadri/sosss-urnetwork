#!/bin/bash

sudo systemctl enable --now server-stack-urnetwork.service

sudo systemctl status server-stack-urnetwork.service --no-pager