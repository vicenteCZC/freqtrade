import httpx
import asyncio

BOTS = {
    "Spot": "http://127.0.0.1:8080",
    "Futures": "http://127.0.0.1:8081",
    "Cluc": "http://127.0.0.1:8082"
}
CREDS = ("admin", "Nfi2026!gparc")

async def check():
    async with httpx.AsyncClient() as client:
        for name, url in BOTS.items():
            try:
                r = await client.get(f"{url}/api/v1/status", auth=CREDS)
                trades = r.json()
                print(f"{name}: {len(trades)} trades activos")
                for t in trades:
                    print(f"  - {t['pair']}: {t['profit_ratio']:.2%}")
            except Exception as e:
                print(f"{name}: Offline/Error ({e})")

asyncio.run(check())
