from proton.vpn.cli import main
import asyncio

print(asyncio.run(Controller.get_current_connection()))
