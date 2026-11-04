# TDT4165 — Programming Languages

Coursework for **TDT4165 Programming Languages** at NTNU (autumn 2026). The repository collects practical assignments and a larger Scala project exploring language paradigms, functional programming, logic programming, and concurrency.

## Repository overview

| Directory | Contents | Main language(s) |
| --- | --- | --- |
| `Assignment 1/` | Introductory Oz exercises: variables and threads, procedures and functions, recursion, and list operations | Oz |
| `Assignment 2/` | A small reverse Polish notation interpreter, expression-tree construction, and formal grammar exercises | Oz |
| `Assignment 3/` | Procedural abstraction, genericity, folds, function instantiation, lazy generation, and tail recursion | Oz |
| `Assignment 4/` | Assignment brief and course material | — |
| `Assignment 5/` | Constraint programming for coin payments and relational programming for route planning | Prolog (CLPFD) |
| `Scala Project/part1/` | Scala introduction, higher-order functions, recursion, and basic thread/concurrency exercises | Scala |
| `Scala Project/bank_system/` | Concurrent bank transfers using immutable accounts, synchronized transaction processing, retries, and tests | Scala |

Most assignments include both the original task sheet (`assignment*.pdf`) and the submitted implementation. Assignments 3 and 5, and both Scala parts, also contain LaTeX reports or report sources.

## Concepts demonstrated

- **Oz:** dataflow variables, synchronization through threads, recursion, higher-order functions, folds, closures, lazy computation, and list processing.
- **Language processing:** lexing, tokenization, stack-based interpretation, expression trees, and context-free grammars.
- **Prolog:** CLPFD constraints, relational predicates, graph traversal, and shortest-path search.
- **Scala:** immutable data models, `Either`/`Option`-based error handling, higher-order functions, thread creation, locks, synchronized sections, and concurrent transaction processing.

## Scala project

The Scala project is split into two parts:

1. `part1` contains introductory exercises and a demonstration of race conditions together with synchronized and explicit-lock alternatives in `ConcurrencyTroubles.scala`.
2. `bank_system` implements an immutable `Account` model, a thread-safe transaction pool, and a `Bank` that processes transfers concurrently. Tests are located in `bank_system/src/test/scala/`.

Both projects use sbt. Run commands from the relevant project directory, for example:

```bash
cd "Scala Project/bank_system"
sbt test
```

The Oz and Prolog files are standalone submissions intended to be run with the corresponding course tooling (Mozart/Oz and SWI-Prolog with CLPFD support).

## Note

This is a course-work archive rather than a reusable production library. Some explanations are kept in the accompanying PDF reports, while the source files show the implementations submitted for each assignment.
