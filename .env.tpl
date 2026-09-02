# Committed. Canonical list of what CI consumes; values live in 1Password.
# (Never put a literal op reference in a comment — op inject parses them.)
#
# EXTENSION_ID: the store ID, known after the FIRST manual upload — per
#   project, lives in the project's ENV item.
# CLIENT_ID / CLIENT_SECRET / REFRESH_TOKEN: the Chrome Web Store API OAuth
#   creds — ACCOUNT-level, shared by every webstore-extension project, live
#   in the shared "Chrome Web Store" item (see AGENTS.md one-time setup).
EXTENSION_ID=op://CHANGEME-vault/CHANGEME ENV/EXTENSION_ID
CLIENT_ID=op://CHANGEME-vault/CHANGEME CI Chrome Web Store OAuth Client/CLIENT_ID
CLIENT_SECRET=op://CHANGEME-vault/CHANGEME CI Chrome Web Store OAuth Client/CLIENT_SECRET
REFRESH_TOKEN=op://CHANGEME-vault/CHANGEME CI Chrome Web Store OAuth Client/REFRESH_TOKEN
