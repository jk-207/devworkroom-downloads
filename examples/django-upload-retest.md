# Why did Django receive an empty file on the second POST?

A test sends the same tiny attachment twice. The first upload passes. The second gets a file validation error. Before changing the upload limit, check where the test started reading the file.

Here’s what our local Django test client sent. We kept the view, form, filename and eight bytes of fictional data the same.

| Request | Starting position | Bytes received | Form result |
| --- | ---: | ---: | --- |
| First upload | 0 | 8 | Valid |
| Same stream, immediately reused | 8 | 0 | `empty` |
| Same stream after `seek(0)` | 0 | 8 | Valid |
| New stream with the same bytes | 0 | 8 | Valid |

The first request read to the end of the stream. The next request started there. The field was present, so a check for the key in `request.FILES` would have missed the problem. A missing attachment gives the form a different error, `required`.

## Reproduce it in one file

Use a fresh virtual environment with Python 3.13 and Django 5.2. Save the following as `upload_check.py` and run `python upload_check.py` in a new process. It configures its own settings. No Django project, running server, database or real customer files are needed.

```python
from io import BytesIO

import django
from django.conf import settings

settings.configure(
    SECRET_KEY="throwaway-local-test",
    ROOT_URLCONF=__name__,
    ALLOWED_HOSTS=["testserver"],
    USE_I18N=False,
)
django.setup()

from django import forms
from django.http import JsonResponse
from django.test import Client
from django.urls import path


class Ticket(forms.Form):
    attachment = forms.FileField()


def inspect_upload(request):
    form = Ticket(request.POST, request.FILES)
    file = request.FILES.get("attachment")
    errors = form.errors.as_data().get("attachment", [])
    return JsonResponse({
        "size": file.size if file is not None else None,
        "result": errors[0].code if errors else "ok",
    })


urlpatterns = [path("ticket/", inspect_upload)]
client = Client()
payload = b"sample!\n"


def attachment():
    stream = BytesIO(payload)
    stream.name = "demo.txt"
    return stream


def send(label, stream):
    start = stream.tell()
    response = client.post("/ticket/", {"attachment": stream})
    assert response.status_code == 200
    data = response.json()
    print(label, start, data["size"], data["result"])
    return start, data["size"], data["result"]


one = attachment()
first = send("first", one)
reused = send("reused", one)
one.seek(0)
rewound = send("rewound", one)
fresh = send("fresh", attachment())

assert first == rewound == fresh == (0, len(payload), "ok")
assert reused == (len(payload), 0, "empty")
```

Each line prints the case, starting position, number of bytes at the view and form result. The diagnostic view returns HTTP 200 for every case so you can read the form outcome separately.

## Try a failure that still passes validation

Add these lines at the end.

```python
part = attachment()
part.seek(3)
assert send("partial", part) == (3, 5, "ok")
```

The form accepts five bytes. It has no way to know there should have been eight. If your code previews the opening bytes of a file before posting it, assert the received size or compare the content in your test as well.

For independent requests, create a fresh stream for each call. If you own a seekable stream and need to reuse it, rewind it before each upload. See [Django’s test client documentation](https://docs.djangoproject.com/en/5.2/topics/testing/tools/#django.test.Client.post).

## What to put in the ticket

> In our Django client test the first request received eight bytes. Reusing the stream sent zero. Both a new stream and a rewind restored all eight. Recheck the same two requests on the next build and compare the bytes received with the original fixture.

That evidence narrows this failure to the test setup. A browser upload issue would need a separate reproduction.

[Copy a blank bug report](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=django_upload) for your own retest. If you repeat this handoff across releases, DevWorkroom’s paid Bug Capsule lets you export a report with filtered logs and reopen the steps on the next build. Review the report for private details before sharing it. The Python example above runs independently.

*DevWorkroom created this example with AI assistance and tested the snippets locally on Python 3.13.5 and Django 5.2.20.*
