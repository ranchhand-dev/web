=============
Ranchhand web
=============

.. image:: https://github.com/ranchhand-dev/web/actions/workflows/main.yml/badge.svg?branch=main
   :target: https://github.com/ranchhand-dev/web/actions/workflows/main.yml
   :alt: CI

The frontend for Ranchhand, a simple tool for ranchers to keep track of their
animals. It is plain HTML and ES modules with no build step, and talks to the
Ranchhand API.

Running locally
===============

Its one runtime dependency, Choices.js (the sire and dam pickers), is installed
with npm and loaded straight from ``node_modules`` through an import map in
``index.html``, so run ``npm install`` once first. Modules do not load from
``file://``, so serve the directory on port 8080 (this must match the API's
``CORS_ALLOW_ORIGIN``)::

    npm install
    python3 -m http.server 8080

Open http://localhost:8080 and enter the API token when prompted. The API base
URL is set in ``js/config.js`` and points at ``http://127.0.0.1:3000``, where
the API listens when run locally with ``sam local start-api``.

Deploying
=========

After deploying the code set the API in ``config.js`` with::

    export const API_BASE_URL = "https://api.example.com";

Tests
=====

The tests use ``node:test`` with jsdom and a stubbed ``fetch``, so no API needs
to be running::

    npm install
    npm test
    npm run lint
