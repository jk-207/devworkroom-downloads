<?php
declare(strict_types=1);

// An offline exercise for PHP 8. No settings, web servers or network required.
// The fixture represents an individual getenv() result, including a missing key.
function readFlag(string|false $raw): bool
{
    return match ($raw) {
        'true',  '1' => true,
        'false', '0' => false,
        default => throw new InvalidArgumentException('Check the NOINDEX value'),
    };
}

function markup(bool $exclude): string
{
    return $exclude ? '<meta name="robots" content="noindex">' : '(no tag)';
}

$cases = [
    // Label, raw input, old cast, expected decision under our strict policy.
    ['A', '0',     false, false],
    ['B', 'false', true,  false],
    ['C', 'true',  true,  true ],
    ['D', '1',     true,  true ],
    ['E', false,   false, null ],
    ['F', '',      false, null ],
    ['G', 'flase', true,  null ],
    ['H', 'FALSE', true,  null ],
];

foreach ($cases as [$label, $raw, $oldExpected, $expected]) {
    $old = (bool) $raw;
    try {
        $new = readFlag($raw);
    } catch (InvalidArgumentException $e) {
        $new = null; // Stop and review. Never infer a production setting.
    }
    if ($old !== $oldExpected || $new !== $expected) {
        throw new RuntimeException("Unexpected decision for case $label");
    }
    $input = $raw === false ? '(missing)' : var_export($raw, true);
    printf("%s  %s\n   cast   %s\n   strict %s\n", $label, $input,
        markup($old), $new === null ? 'STOP' : markup($new));
}
echo "8 cases passed. Check the final page and HTTP headers separately.\n";
