# preflight-rx

Reusable source-header auditing and maintenance tool written in
ooRexx.

`preflight-rx` is intended to inspect and maintain source-file headers
across projects. Its configuration is declarative and
project-independent: project-specific policies, file selection,
comment conventions, and copyright information belong in project
profiles rather than in the engine.

The tool is designed around conservative source modification and
transactional updates. Original files must remain untouched until all
replacement files have been staged and validated successfully.

## Requirements

- Open Object Rexx (ooRexx) 5.2 or later.
  
## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

## Running tests

The test suite uses ooRexxUnit, which is distributed separately from
the ooRexx interpreter.

Set `OOREXXUNIT_DIR` to the directory containing `OOREXXUNIT.CLS`,
then run:

```sh
OOREXXUNIT_DIR=/path/to/oorexxunit tests/run-tests.sh
```
