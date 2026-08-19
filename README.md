# ECON 4230 / PSCI 3400: Political Economy of Elections

Course materials from Spring 2026.

- `00-admin`: syllabus
- `01-lectures`: lecture sources and handouts
- `02-practice`: practice material
- `03-assessments`: midterms and solutions
- `04-presentations`: presentation advice and rubric

PDFs are included with their LaTeX sources.

To compile one document, run `latexmk` from its source directory. For example:

```sh
cd 00-admin/syllabus
latexmk -pdf syllabus.tex
```

To check every LaTeX source at once:

```sh
./build-all.sh
```
