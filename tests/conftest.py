from collections.abc import AsyncGenerator

import fastapi
import pytest_asyncio
from httpx import ASGITransport, AsyncClient

from app import app

BASE_URL = "http://test"


@pytest_asyncio.fixture
async def test_app() -> fastapi.FastAPI:
    return app.create_app()


@pytest_asyncio.fixture
async def client(test_app) -> AsyncGenerator[AsyncClient, None]:
    transport = ASGITransport(app=test_app)
    async with AsyncClient(transport=transport, base_url=BASE_URL) as async_client:
        yield async_client
