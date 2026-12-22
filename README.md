# AdminTools website

The website for AdminTools, a Windows app with 86 tools for networks, Active Directory, Windows computers, Azure and Entra.

**https://ursader.github.io/admintools-site/**

AdminTools is in development and not available to download yet. Its source code is not public.

## Editing the page

The page is plain HTML, CSS and JavaScript, and loads nothing from other sites.

- `head.part` and `foot.part` hold the text above and below the tool list.
- The tool list comes from the app's own catalog. `sh build.sh path/to/catalog.rs` writes `index.html`.

Copyright 2026 Ursader. All rights reserved.
