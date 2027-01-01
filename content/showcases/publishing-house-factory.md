---
title: Publishing House Factory
seo_title: "Publishing House Factory 0.2.0 | Trace a correction across editions"
description: Follow one library attendance figure from a source to a post, email, script and book. Correct the figure and verify both editions locally.
template: docs
section: Showcases
nav_title: Publishing House Factory
order: 51
audience: developer
difficulty: intermediate
status: local scope verified
version: "0.2.0"
last_updated: "2027-01-01"
scope: local editorial drafts and human review
source_repo: publishing-house-factory
tags: [showcase, publishing, evidence, review]
---

The fictional Linden Library recorded 24 people at one pilot. The first transcription says 42. Use [Publishing House Factory v0.2.0](https://github.com/kujolang/publishing-house-factory/releases/tag/v0.2.0) to find the places that reused the number and compare a corrected edition with the original.

## Create the first edition

Use macOS or Linux with Git, Python 3.10 or newer and Node 26.12.1 or later in the 26.x series. Install online to get Kujo 1.12.0 and the pinned tools. The supplied manuscript then runs offline without a model login.

```sh
git clone --branch v0.2.0 https://github.com/kujolang/publishing-house-factory.git
cd publishing-house-factory
npm ci
npm run setup
npm run doctor
python3 src/factory.py plan examples/library/brief.json
python3 src/factory.py run examples/library/brief.json
```

Save the run ID from the final JSON object. Start the Factory Floor with `npm start` and open `http://127.0.0.1:4382`. Select the article and follow the attendance claim back to the register. Check where it appears in the email subject, social post, radio script and book chapter.

## Compare the correction

In a second terminal in the same folder, replace OLD with the first run ID. Use the ID returned by revise for NEW in the remaining commands.

```sh
python3 src/factory.py revise OLD examples/library/corrected.json
python3 src/factory.py diff OLD NEW
python3 src/factory.py explain-claim NEW count
python3 src/factory.py inspect NEW
python3 src/factory.py verify OLD
python3 src/factory.py verify NEW
```

Expect nine changed passages and eight stable ones. The [corrected post](https://github.com/kujolang/publishing-house-factory/blob/v0.2.0/docs/qualification/report.md) keeps the pilot and branch with the number. A statement that 24 people attend every event would still be wrong. A reviewer must check what the sentence claims even when the number matches.

## Hand off the draft

The operator stops at `approval_required`. The article and chapters need primary review. Adaptations such as scripts need their own review. A translation also needs language review. Verifying a package checks its recorded files and leaves those judgments open.

Follow the [edition guide](https://github.com/kujolang/publishing-house-factory/blob/v0.2.0/docs/EDITIONS.md) to bring your own manuscript, inspect a reflowable EPUB or export a full or redacted review bundle. The original hosted campaign requires separate provider authorization and can incur costs. The factory cannot publish an edition.
