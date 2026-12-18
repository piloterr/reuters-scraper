<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Reuters Scraper API by Piloterr – scrape Reuters data as JSON" width="100%"></a>
</p>

# Reuters Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Reuters Scraper API** lets you extract public data from Reuters as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Reuters Article API** — Fetch one Reuters story, with the headline, dates, author, and paragraphs.
- **Reuters Search API** — List Reuters stories for a keyword or a site-search URL, with the section and the time on the card.

Use it for technology watch, research monitoring, competitive analysis or feeding AI and analytics pipelines.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Reuters Article API](#reuters-article-api) | `/v2/reuters/article` | 200 | Fetch one Reuters story, with the headline, dates, author, and paragraphs. |
| [Reuters Search API](#reuters-search-api) | `/v2/reuters/search` | 200 | List Reuters stories for a keyword or a site-search URL, with the section and the time on the card. |

## Table of contents

- [How it works](#how-it-works)
- [Reuters Article API](#reuters-article-api)
- [Reuters Search API](#reuters-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Reuters Article API

Fetch one Reuters story, with the headline, dates, author, and paragraphs.

`GET | POST https://api.piloterr.com/v2/reuters/article` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Reuters story URL. The path ends with the filing day. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/reuters/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.reuters.com/technology/metas-instagram-facebook-whatsapp-down-thousands-us-users-downdetector-shows-2026-12-14/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ReutersArticle = {
  url?: string;
  name?: string;
  image?: string;
  author?: string;
  section?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.reuters.com/technology/metas-instagram-facebook-whatsapp-down-thousands-us-users-downdetector-shows-2026-12-14/",
});

const response = await fetch(`https://api.piloterr.com/v2/reuters/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReutersArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/reuters/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.reuters.com/technology/metas-instagram-facebook-whatsapp-down-thousands-us-users-downdetector-shows-2026-12-14/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.reuters.com/technology/metas-instagram-facebook-whatsapp-down-thousands-us-users-downdetector-shows-2026-12-14/",
  "name": "Instagram, Whatsapp, other Meta products down for thousands of US users, Downdetector shows",
  "image": "https://www.reuters.com/resizer/v2/EMGCKCH5VRNHVKOTTYDHYX7BFI.jpg?auth=ad59864f2da834bd20d8d77e2a94c01d4b987c30fc106292b87df061fdfe62b6&h…",
  "author": "example",
  "section": "Technology",
  "paragraphs": [
    "Dec 13 (Reuters) - Meta Platforms' (META.O) , opens new tab Instagram, Facebook, WhatsApp and AI agent Muse were down for thousands of us…",
    "More than 25,800 users reported problems with Instagram as of 12:32 a.m. ET (0532 GMT) on Monday, down from more than 32,900 at 11:36 p.m…"
  ],
  "updated_at": "2026-12-14T06:22:15.1Z",
  "description": "Meta Platforms' Instagram, Facebook, WhatsApp and AI agent Muse were down for thousands of users in the US, according to outage-tracking …",
  "published_at": "2026-12-14T04:59:45.948Z"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `name` | string |  |
| `image` | string |  |
| `author` | string |  |
| `section` | string |  |
| `paragraphs` | string[] |  |
| `updated_at` | string |  |
| `description` | string |  |
| `published_at` | string |  |

## Reuters Search API

List Reuters stories for a keyword or a site-search URL, with the section and the time on the card.

`GET | POST https://api.piloterr.com/v2/reuters/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Reuters site-search URL. |
| `page` | number | — | Page number. Only page 1 is readable. The site turns results with a button, not a URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/reuters/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "instagram",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ReutersSearch = {
  results?: {
    url?: string;
    name?: string;
    image?: string;
    section?: string;
    published_at?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "instagram",
});

const response = await fetch(`https://api.piloterr.com/v2/reuters/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReutersSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/reuters/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "instagram"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.reuters.com/technology/metas-instagram-facebook-whatsapp-down-thousands-us-users-downdetector-shows-2026-12-14/",
      "name": "Instagram, Whatsapp, and other Meta products down for thousands of US users",
      "image": "https://www.reuters.com/resizer/v2/EMGCKCH5VRNHVKOTTYDHYX7BFI.jpg?auth=ad59864f2da834bd20d8d77e2a94c01d4b987c30fc106292b87df061fdfe62b6&w…",
      "section": "Technology",
      "published_at": "2026-12-14T06:22:15.100Z"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 328,
    "total_results": 6558
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].section` | string |  |
| `results[].published_at` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Technology watch** — Follow new projects, models, papers or sites in your field.
- **Research monitoring** — Track publications and updates on the topics you care about.
- **Competitive analysis** — Benchmark products, repositories or websites against competitors.
- **AI & RAG pipelines** — Feed models and agents with fresh, structured technical content.
- **Analytics & dashboards** — Turn listings and metrics into datasets you can chart and alert on.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Reuters plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Reuters?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/reuters/article` **200**, `/v2/reuters/search` **200**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Reuters API return?

Each endpoint returns structured JSON: **Reuters Article** — `url`, `name`, `image`, `author`, `section`, `paragraphs`; **Reuters Search** — `results[]`, `results[].url`, `results[].name`, `results[].image`, `results[].section`, `results[].published_at`.

### How do I paginate Reuters results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [arXiv Scraper API](https://github.com/piloterr/arxiv-scraper)
- [DOAJ Scraper API](https://github.com/piloterr/doaj-scraper)
- [GitHub Scraper API](https://github.com/piloterr/github-scraper)
- [Hugging Face Scraper API](https://github.com/piloterr/huggingface-scraper)
- [Similarweb Scraper API](https://github.com/piloterr/similarweb-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Reuters is a trademark of its respective owner. This repository is not affiliated with or endorsed by Reuters. Examples are released under the MIT license.</sub>
