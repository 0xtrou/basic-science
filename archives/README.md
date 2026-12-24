# Archives

The record of which scientific sources were checked for each lesson.

- `<course>/<lesson>.json`: one record per lesson. `points` holds the key ideas as they read on the day of the check (`checkedOn`). `sources` holds every source with its DOI or link, how much of it could be read (`read`), its licence, the SHA-256 of the text that was read, and the passages (`evidence`) matched to each key idea.
- `library/`: full copies, only of texts whose licence lets anyone republish them (CC BY, CC BY-SA, CC0, public domain). Each copy keeps its own licence, given in the lesson record; the MIT licence of this repository does not cover it. Web pages are kept as text.

A source without a copy here is not free to republish; use its DOI or link.

`read` is `full text`, `abstract`, or `record only` (the publisher's record confirms the paper exists, its text was not available). A source with an empty `evidence` list is background on the same topic and does not count as support.

## How a check works

`node scripts/sources.mjs --only <lesson>` proposes sources, confirms each paper against Crossref, drops retracted ones, downloads the text, and asks a language model for passages that support or contradict each key idea. A passage is kept only if it occurs word for word in the downloaded text and a second reading agrees that it supports the idea. This is not expert peer review.

The site reads these records to build the sources page of each lesson, so run the check again after changing a key idea. Working files stay in `build/sources/`; delete a lesson's files there to check it from scratch.
