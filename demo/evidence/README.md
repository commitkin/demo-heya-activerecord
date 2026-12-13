# Reading the replay

[Commitkin check](https://github.com/commitkin/demo-activerecord-heya/pull/1/checks?check_run_id=151230093922) · [Workflow](https://github.com/commitkin/demo-heya-activerecord/actions/runs/49161151763) · [Original report](https://github.com/honeybadger-io/heya/pull/328)

- [Hosted run](commitkin.log) preserves the base, proposed merge and retry from the production App. The proposed merge has the same Git tree as the PR head.
- [Local run](local.log) tests the original branch parent cfba652988f1e4ac17f2d643656a8d7418ad5073 and introducing commit b1650993b02497ae7d0d8b984d40bc036e62c681 first, then the first parent of the merge, the merge and the retry. The last three runs use the demo snapshots. All use the same locked consumer.
- [Local control](candidate-with-fix.log) reuses the same candidate gem with the [two-file downstream fix](heya-328.patch). Compare the artifact and installed SHA-256 values across the hosted and local runs. The prepared bundles were installed independently. The dependency fingerprint matches within each environment, including the local control. It differs across environments.
- [Original trace](original-trace.log) shows the first local candidate error before normalizing temporary paths. The dummy app filter strips the temporary installation prefix. Rails then shows relative Active Record frames and silences absolute Heya paths instead of falling back to Minitest's longer trace. The exception, source line, failing tests and outcomes are unchanged.
