# Why did PHP print `noindex` when the flag said `false`?

An agency moves a client’s public site to a new host. The home page looks right. The launch checklist says to remove the preview site’s `noindex` instruction, but the live HTML still contains it.

Here’s a fictional handover you can run in five minutes. Pick the change that would explain the output.

![Two public builds both use the string false. Build B prints noindex. Build C leaves the tag out. Did the setting change or did the code change?](php-noindex.png)

## Predict the output

The old template received a string. What happens when the hosting panel changes the spelling of the flag from `'0'` to `'false'`?

```php
$raw = 'false';
if ((bool) $raw) {
    echo '<meta name="robots" content="noindex">';
}
```

<details>
<summary><strong>Reveal the result and the two changes</strong></summary>

PHP prints the tag. [PHP’s boolean conversion rules](https://www.php.net/manual/en/language.types.boolean.php) treat the strings `'0'` and `''` as false. The non-empty string `'false'` is true when cast to a boolean.

| Public build | Raw text | Code | Prints the tag? |
| --- | --- | --- | --- |
| A | `'0'` | Boolean cast | No |
| B | `'false'` | Boolean cast | **Yes** |
| C | `'false'` | Explicit parser | No |

**A → B** changed one setting. **B → C** kept that setting and changed the parser. Both changes affect the page. A comparison of settings alone can only catch the first one.

</details>

## Run the regression test

Open [the eight-case PHP exercise](php-noindex.php), choose **Download raw file**, then run this command from the download folder with PHP 8.2 or later.

```sh
php php-noindex.php
```

The file uses fictional inputs. It reads no environment values, makes no network requests and changes no settings. The script prints both outputs and checks them against expected results. Look at **Input 2**. Both builds in the picture use this one input.

```text
Input 2  'false'
   cast   <meta name="robots" content="noindex">
   strict (no tag)
```

Build B uses the `cast` line. Build C uses the `strict` line. The change from B to C is in the code.

For this exercise, the team accepts exactly four spellings. Missing, blank, uppercase and mistyped inputs stop the check for human review.

```php
function readFlag(string|false $raw): bool
{
    return match ($raw) {
        'true',  '1' => true,
        'false', '0' => false,
        default => throw new InvalidArgumentException('Check the NOINDEX value'),
    };
}
```

A missing key from [getenv](https://www.php.net/manual/en/function.getenv.php) returns boolean `false`. That is different from the text `'false'`. If your framework already parses settings, first check which type reaches your template. This example is for raw strings.

## Hand the site back

1. Agree which public pages should be eligible for search. Keep private previews behind access controls.
2. Check the final page’s robots meta tags and its HTTP response headers, including `X-Robots-Tag`. A server or proxy can add a directive even when PHP emits none.
3. Save the expected and observed directives with the build number. Repeat after a configuration change and again after a code-only change.

Removing one tag does not guarantee indexing. [Google’s guide](https://developers.google.com/search/docs/crawling-indexing/block-indexing) explains why a crawler needs to access a page to see the rule.

## When the check comes back next release

This exercise is free. For repeat handovers, a DevWorkroom subscription includes ConfigGuard. It compares two sets of configuration fingerprints made locally with the same key for the same environment. In this example, it flagged `NOINDEX` for A → B and found matching settings for B → C. Run the output check in both cases. ConfigGuard cannot see the rendered page or change its indexing settings.

[See DevWorkroom plans](https://devworkroom.com)
