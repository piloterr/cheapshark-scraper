<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cheapshark-scraper"><img src="images/banner.png" alt="CheapShark Scraper API by Piloterr – scrape CheapShark data as JSON" width="100%"></a>
</p>

# CheapShark Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cheapshark-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr CheapShark Scraper API** lets you extract public data from CheapShark as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **CheapShark Deal API** — Look up a CheapShark deal by deal ID or redirect link: game name, store, current and retail price in USD, ratings and lowest recorded price.
- **CheapShark Search API** — Search CheapShark for PC game deals by name: sale and retail price in USD, discount, store, Steam and Metacritic ratings and deal link.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [CheapShark Deal API](#cheapshark-deal-api) | `/v2/cheapshark/deal` | 100 | Look up a CheapShark deal by deal ID or redirect link |
| [CheapShark Search API](#cheapshark-search-api) | `/v2/cheapshark/search` | 100 | Search CheapShark for PC game deals by name |

## Table of contents

- [How it works](#how-it-works)
- [CheapShark Deal API](#cheapshark-deal-api)
- [CheapShark Search API](#cheapshark-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cheapshark-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## CheapShark Deal API

Look up a CheapShark deal by deal ID or redirect link: game name, store, current and retail price in USD, ratings and lowest recorded price.

`GET | POST https://api.piloterr.com/v2/cheapshark/deal` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A CheapShark deal ID, such as the id of a CheapShark Search result, or a cheapshark.com link that carries a dealID value. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cheapshark/deal",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "dPa6mWDMGSef4%2FAdNuQBsxOHDUbNZ3ttlethrFug6DQ%3D",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CheapsharkDeal = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  store?: string;
  deal_id?: string;
  currency?: string;
  store_id?: string;
  publisher?: unknown;
  release_date?: string;
  retail_price?: number;
  steam_app_id?: string;
  cheapest_date?: string;
  price_display?: string;
  cheapest_price?: number;
  metacritic_score?: number;
  steam_rating_text?: string;
  steam_rating_count?: number;
  retail_price_display?: string;
  steam_rating_percent?: number;
  cheapest_price_display?: string;
};

const params = new URLSearchParams({
  "query": "dPa6mWDMGSef4%2FAdNuQBsxOHDUbNZ3ttlethrFug6DQ%3D",
});

const response = await fetch(`https://api.piloterr.com/v2/cheapshark/deal?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CheapsharkDeal;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/cheapshark/deal
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "dPa6mWDMGSef4%2FAdNuQBsxOHDUbNZ3ttlethrFug6DQ%3D"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "177485",
  "url": "https://www.cheapshark.com/redirect?dealID=dPa6mWDMGSef4%2FAdNuQBsxOHDUbNZ3ttlethrFug6DQ%3D",
  "name": "Celeste",
  "image": "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/504230/capsule_231x87.jpg?t=1714089525",
  "price": 4.99,
  "store": "Steam",
  "deal_id": "dPa6mWDMGSef4/AdNuQBsxOHDUbNZ3ttlethrFug6DQ=",
  "currency": "USD",
  "store_id": "1",
  "publisher": null,
  "release_date": "2018-01-25",
  "retail_price": 19.99,
  "steam_app_id": "504230",
  "cheapest_date": "2024-06-27",
  "price_display": "$4.99",
  "cheapest_price": 1.99,
  "metacritic_score": 88,
  "steam_rating_text": "Overwhelmingly Positive",
  "steam_rating_count": 63925,
  "retail_price_display": "$19.99",
  "steam_rating_percent": 97,
  "cheapest_price_display": "$1.99"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | CheapShark ID of the game. |
| `url` | string | CheapShark redirect link to the deal in the store. |
| `name` | string | Title of the game. |
| `image` | string | URL of the cover thumbnail. |
| `price` | number | Current sale price in USD. |
| `store` | string | Name of the store, or null when not mapped. |
| `deal_id` | string | Deal ID in decoded form. |
| `currency` | string | Currency of the prices, USD. |
| `store_id` | string | CheapShark ID of the store. |
| `publisher` | null | Publisher of the game, or null when CheapShark gives none. |
| `release_date` | string | Release date, year-month-day. |
| `retail_price` | number | Regular price in USD. |
| `steam_app_id` | string | Steam application ID of the game, when known. |
| `cheapest_date` | string | Date of the lowest recorded price, year-month-day, or null. |
| `price_display` | string | Current sale price with the dollar sign. |
| `cheapest_price` | number | Lowest price CheapShark has recorded for the game, in USD, or null. |
| `metacritic_score` | integer | Metacritic score out of 100. |
| `steam_rating_text` | string | Steam review summary. |
| `steam_rating_count` | integer | Number of Steam reviews. |
| `retail_price_display` | string | Regular price with the dollar sign. |
| `steam_rating_percent` | integer | Share of positive Steam reviews, in percent. |
| `cheapest_price_display` | string | Lowest recorded price with the dollar sign, or null. |

## CheapShark Search API

Search CheapShark for PC game deals by name: sale and retail price in USD, discount, store, Steam and Metacritic ratings and deal link.

`GET | POST https://api.piloterr.com/v2/cheapshark/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Game name, or a cheapshark.com deals URL with a title, such as the pagination.next value of a previous call. Up to 200 characters. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/cheapshark/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "hades",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CheapsharkSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    store?: string;
    game_id?: string;
    savings?: number;
    currency?: string;
    store_id?: string;
    release_date?: string;
    retail_price?: number;
    steam_app_id?: string;
    price_display?: string;
    metacritic_score?: number;
    steam_rating_text?: string;
    retail_price_display?: string;
    steam_rating_percent?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "hades",
});

const response = await fetch(`https://api.piloterr.com/v2/cheapshark/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CheapsharkSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/cheapshark/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "hades"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "%2FRRvRbW4trH2Me4HcfUIFk5pCGamwlMuyid9ZTDJ4do%3D",
      "url": "https://www.cheapshark.com/redirect?dealID=%2FRRvRbW4trH2Me4HcfUIFk5pCGamwlMuyid9ZTDJ4do%3D",
      "name": "Hades",
      "image": "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1145360/capsule_231x87.jpg?t=1758127023",
      "price": 6.24,
      "store": "Steam",
      "game_id": "196149",
      "savings": 75.03,
      "currency": "USD",
      "store_id": "1",
      "release_date": "2020-09-17",
      "retail_price": 24.99,
      "steam_app_id": "1145360",
      "price_display": "$6.24",
      "metacritic_score": 93,
      "steam_rating_text": "Overwhelmingly Positive",
      "retail_price_display": "$24.99",
      "steam_rating_percent": 98
    },
    {
      "id": "bvpO%2FWkluJf8hKbYUbwauDKGpNUvoJOSBDiJNUP2Jf0%3D",
      "url": "https://www.cheapshark.com/redirect?dealID=bvpO%2FWkluJf8hKbYUbwauDKGpNUvoJOSBDiJNUP2Jf0%3D",
      "name": "Hades II",
      "image": "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/1145350/10c9138570a8d7ac9144f601ab0f2ccbc820337e/capsule_231x87.jpg?t=…",
      "price": 17.99,
      "store": "Steam",
      "game_id": "285827",
      "savings": 40.01,
      "currency": "USD",
      "store_id": "1",
      "release_date": "2025-09-25",
      "retail_price": 29.99,
      "steam_app_id": "1145350",
      "price_display": "$17.99",
      "metacritic_score": 94,
      "steam_rating_text": "Overwhelmingly Positive",
      "retail_price_display": "$29.99",
      "steam_rating_percent": 96
    }
  ],
  "pagination": {
    "next": "https://www.cheapshark.com/api/1.0/deals?title=hades&pageSize=20&pageNumber=1",
    "page": 1,
    "per_page": 20,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Deals, up to 20 per page: id, game_id, name, url, price, price_display, retail_price, retail_price_display, currency, savings, store_id, store, steam_app_id, st |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].store` | string |  |
| `results[].game_id` | string |  |
| `results[].savings` | number |  |
| `results[].currency` | string |  |
| `results[].store_id` | string |  |
| `results[].release_date` | string |  |
| `results[].retail_price` | number |  |
| `results[].steam_app_id` | string |  |
| `results[].price_display` | string |  |
| `results[].metacritic_score` | integer |  |
| `results[].steam_rating_text` | string |  |
| `results[].retail_price_display` | string |  |
| `results[].steam_rating_percent` | integer |  |
| `pagination` | object | page, per_page, total_results (null), total_pages (null) and next (URL of the following page or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Deal | Search |
|---|---|---|
| cURL (Bash) | [`deal`](examples/curl/deal.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`deal`](examples/php/deal.php) | [`search`](examples/php/search.php) |
| C# | [`deal`](examples/csharp/Deal.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`deal`](examples/go/deal.go) | [`search`](examples/go/search.go) |
| Java | [`deal`](examples/java/DealExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`deal`](examples/ruby/deal.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`deal`](examples/nodejs/deal.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — CheapShark plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=cheapshark-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape CheapShark?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/cheapshark/deal` **100**, `/v2/cheapshark/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=cheapshark-scraper) for plans.

### What data does the CheapShark API return?

Each endpoint returns structured JSON: **CheapShark Deal** — `id`, `url`, `name`, `image`, `price`, `store`; **CheapShark Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=cheapshark-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=cheapshark-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cheapshark-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=cheapshark-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>CheapShark is a trademark of its respective owner. This repository is not affiliated with or endorsed by CheapShark. Examples are released under the MIT license.</sub>
