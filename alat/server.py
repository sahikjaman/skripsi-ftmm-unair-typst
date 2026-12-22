"""Server opsional untuk klien MCP yang mendukung stdio."""
from mcp.server.mcpserver import MCPServer
from pustaka import cari

server = MCPServer("Pustaka FTMM")


@server.tool()
def cari_pustaka(kueri: str, batas: int = 3) -> dict:
    """Cari metadata di Crossref dan OpenAlex. Gunakan kata kunci publik saja."""
    return cari(kueri, batas)


if __name__ == "__main__":
    server.run(transport="stdio")
