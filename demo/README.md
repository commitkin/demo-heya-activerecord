# Heya scheduler replay

[Heya #328](https://github.com/honeybadger-io/heya/pull/328) reported a positional call to the internal Arel table constructor. [Rails #57829](https://github.com/rails/rails/pull/57829) made the name a keyword on the development branch. The introducing commit b1650993b02497ae7d0d8b984d40bc036e62c681 and the June 24 merge have the same stable patch ID.

The [producer](https://github.com/commitkin/demo-activerecord-heya) keeps RAILS_VERSION, the license and the Active Record gemspec and packaged sources. The two lib trees match upstream exactly.

| Demo revision | rails/rails | Active Record |
| --- | --- | --- |
| a29b03039a6c | 07fe026ad712338e1ea5d8014a110dbca5587e2a | First parent |
| e8eeee85472c | 191069ea89a53c9b4d9c498c940bf146efbd967d | Merge |

## Scope

This is [Heya 4a630eb](https://github.com/honeybadger-io/heya/tree/4a630ebaf49832dd653fe2f8bfa8519d572b3697) without upstream GitHub automation. The original scheduler file runs unchanged with a fixed seed.

    bin/rails test test/lib/heya/campaigns/scheduler_test.rb --seed 57829

The reconstructed Gemfile and lock use the first parent's Rails 8.2.0.alpha sources under vendor/rails for bundle preparation. All Rails siblings stay fixed. Only activerecord is replaced with a fresh packaged gem in each test container. The setup prints the selected paths, the loaded constructor and its file digest. A dummy-app backtrace filter removes only the random temporary install prefix so Rails can display stable Active Record frames across attempts.

Ruby 3.4.8 on Linux x86-64, Bundler 2.6.9, Minitest 5.26.0 and PostgreSQL 18. Each run loads the original dummy schema into a fresh database on an internal Docker network. Action Mailer uses test delivery. This covers 14 scheduler tests on a development snapshot. It makes no claim about released Rails versions, other tests or the separate GlobalID errors.

The separate control applies the entire [Heya fix](https://github.com/honeybadger-io/heya/commit/aa45ad6f674b0c16aebd5f116f8a2f526ff6e129) to this consumer and reuses the candidate gem. It builds the heya_steps common table expression with Arel::Nodes::Cte.
