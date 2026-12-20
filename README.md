# OpiCalc Homebrew tap

Install the local stdio MCP server on macOS or Linux with Homebrew.

```bash
brew install jjingofarouk/opicalc/opicalc-mcp
```

If Homebrew asks you to trust the formula, review
[the formula](Formula/opicalc-mcp.rb) before running
`brew trust --formula jjingofarouk/opicalc/opicalc-mcp`.

Set `OPICALC_API_KEY` in the environment of your MCP client. Run
`opicalc-mcp` as the stdio command. Never commit your key.

[Create a sandbox key](https://www.opicalc.com/developers/sandbox?utm_source=homebrew&utm_medium=developer_referral&utm_campaign=opicalc_mcp&utm_content=tap_readme)
· [MCP setup](https://mcp.opicalc.com/)
