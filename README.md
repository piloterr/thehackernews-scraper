<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=thehackernews-scraper"><img src="images/banner.png" alt="The Hacker News Scraper API by Piloterr – scrape The Hacker News data as JSON" width="100%"></a>
</p>

# The Hacker News Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=thehackernews-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr The Hacker News Scraper API** lets you extract public data from The Hacker News as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **The Hacker News Article API** — Get the headline, summary, byline, image and full text of a The Hacker News cybersecurity story from its URL, for threat monitoring and analysis.
- **The Hacker News Search API** — List cybersecurity stories from The Hacker News front page or a section page, or filter the front page by keyword, with titles and URLs.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [The Hacker News Article API](#the-hacker-news-article-api) | `/v2/thehackernews/article` | 100 | Get the headline, summary, byline, image and full text of a The Hacker News cybersecurity story from its URL, for threat monitoring and analysis. |
| [The Hacker News Search API](#the-hacker-news-search-api) | `/v2/thehackernews/search` | 100 | List cybersecurity stories from The Hacker News front page or a section page, or filter the front page by keyword, with titles and URLs. |

## Table of contents

- [How it works](#how-it-works)
- [The Hacker News Article API](#the-hacker-news-article-api)
- [The Hacker News Search API](#the-hacker-news-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=thehackernews-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## The Hacker News Article API

Get the headline, summary, byline, image and full text of a The Hacker News cybersecurity story from its URL, for threat monitoring and analysis.

`GET | POST https://api.piloterr.com/v2/thehackernews/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a story on thehackernews.com, such as a url value returned by The Hacker News Search. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/thehackernews/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://thehackernews.com/2026/12/critical-cacti-flaw-lets-attackers.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TheHackerNewsArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  description?: string;
};

const params = new URLSearchParams({
  "query": "https://thehackernews.com/2026/12/critical-cacti-flaw-lets-attackers.html",
});

const response = await fetch(`https://api.piloterr.com/v2/thehackernews/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TheHackerNewsArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/thehackernews/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://thehackernews.com/2026/12/critical-cacti-flaw-lets-attackers.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://thehackernews.com/2026/12/critical-cacti-flaw-lets-attackers.html",
  "title": "Critical Cacti Flaw Lets Attackers Create Admin Accounts Without Logging In on Some Nginx Setups",
  "authors": [
    "example"
  ],
  "section": "Article",
  "image_url": "https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEgRu1zZP86zhlG2dHeXK22_wWPaHSYJodepm9rMUsV3hpvjcg7yHKThV1zPjuAF2Z6oIavxrQLJpAgG…",
  "paragraphs": [
    "A critical flaw in the Cacti network monitoring tool lets someone with no login create a permanent administrator account, a researcher ha…",
    "The advisory, published yesterday on the Cacti project's GitHub page, lists versions 1.2.0 through 1.2.31 as affected, scores the flaw 9.…"
  ],
  "description": "On some nginx setups, an unpatched Cacti flaw lets attackers bypass login and create a permanent admin account"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the story. |
| `title` | string | Headline of the story. |
| `authors` | string[] | Byline of the story, a person or the newsroom name. |
| `section` | string | Section label declared by the page. |
| `image_url` | string | URL of the main image. |
| `paragraphs` | string[] | Body text in reading order, one string per paragraph. |
| `description` | string | Short summary published with the story. |

## The Hacker News Search API

List cybersecurity stories from The Hacker News front page or a section page, or filter the front page by keyword, with titles and URLs.

`GET | POST https://api.piloterr.com/v2/thehackernews/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Keyword that filters the front page titles, or the URL of a listing page on thehackernews.com. Empty for the front page. |
| `page` | number | — | Page of the list, 20 stories each. Starts at 1. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/thehackernews/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://thehackernews.com/search/label/Vulnerability",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TheHackerNewsSearch = {
  results?: {
    url?: string;
    title?: string;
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
  "query": "https://thehackernews.com/search/label/Vulnerability",
});

const response = await fetch(`https://api.piloterr.com/v2/thehackernews/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TheHackerNewsSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/thehackernews/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://thehackernews.com/search/label/Vulnerability"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://thehackernews.com/2026/12/critical-cacti-flaw-lets-attackers.html",
      "title": "Critical Cacti Flaw Lets Attackers Create Admin Accounts Without Logging In on Some Nginx Setups"
    },
    {
      "url": "https://thehackernews.com/2026/12/intruder-breached-mistral-ais-vibe.html",
      "title": "Intruder Breached Mistral AI's Vibe Sandboxes, Exposure of Customer Code and Secrets Unresolved"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 40
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Stories of the requested page, each with title and url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `pagination` | object | page, per_page (stories returned), total_results and total_pages of the listing page read, and next (null). |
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

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — The Hacker News plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=thehackernews-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape The Hacker News?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/thehackernews/article` **100**, `/v2/thehackernews/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=thehackernews-scraper) for plans.

### What data does the The Hacker News API return?

Each endpoint returns structured JSON: **The Hacker News Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **The Hacker News Search** — `results[]`, `results[].url`, `results[].title`, `pagination`, `pagination.next`, `pagination.page`.

### How do I paginate The Hacker News results?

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

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=thehackernews-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=thehackernews-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=thehackernews-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=thehackernews-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>The Hacker News is a trademark of its respective owner. This repository is not affiliated with or endorsed by The Hacker News. Examples are released under the MIT license.</sub>
