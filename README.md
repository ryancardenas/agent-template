# TEMPLATE
This git-versioned project provides the skeleton for developing with Agentic AI. I will be using Claude Code, but will try to keep the directory and associated files model-agnostic (except for the Dockerfile which will need to install the appropriate model libraries). It contains the following modules:

- ```agents``` -- All things agent-related, including context state, tool registry, prompts, and configs.
    - ```container``` -- Container specifications for the agentic workflow only (not for app containers). I use Docker, but other containerization/sandboxing software can be used instead.
- ```src``` -- The main codebase, accessible by Agents. Projets involving multiple languages should create subdirectories in which each logical group can manage its own dependencies ("python/", "rust/", "c/", etc.).
