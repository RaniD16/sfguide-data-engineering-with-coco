# coco-de-guide

Project plugin for the data engineering with CoCo guide (dbt on `DEMO_DB.TPCH_TRANSFORMED`).

It includes:
- **Skills** (`./skills`): task instructions for building and running the dbt project.
- **Agents** (`./agents`): subagents the main agent can delegate work to.
- **Hooks** (`./hooks/hooks.json`): commands that run on events such as tool calls.
