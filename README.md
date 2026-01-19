# TEMPLATE
This git-versioned project provides the skeleton for developing with Agentic AI. I will be using Claude Code, but will try to keep the directory and associated files model-agnostic (except for the Dockerfile which will need to install the appropriate model libraries). It contains the following modules:

- ```agents``` -- All things agent-related, including context state, tool registry, prompts, and configs.
- ```container``` -- Container specifications. I use Docker, but other containerization/sandboxing software can be used instead.
- ```data``` -- A home for localized data.
- ```docs``` -- Project documentation files should be stored here.
- ```src``` -- The main codebase, accessible by Agents. Projets involving multiple languages should create subdirectories in which each logical group can manage its own dependencies ("python/", "rust/", "c/", etc.).
- ```tests``` -- Automated tests and instructions for manual tests live here.
