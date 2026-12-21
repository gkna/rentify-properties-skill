# rentify-properties

The Claude plugin for [Rentify Services](https://properties.rentifyservices.com) property
management. It contains:

- **`.mcp.json`**: the Rentify connector (`rentify`), a remote MCP server. You sign in with your
  phone number and a one-time code; there's no API key.
- **`skills/rentify-properties/`**: the skill that guides Claude through connecting, setup and
  everyday questions, and makes it confirm every change before it happens.

See the [repository README](../../README.md) for installation and troubleshooting.
