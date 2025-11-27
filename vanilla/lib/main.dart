import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:vanilla/src/app.dart';
import 'package:vanilla/src/repo/repo_local.dart';

void main() async {
  var repo = CachingTodoRepo(
    localRepo: SharedPrefsTodoRepo(key: 'flutter-arch-todo'),
    remoteRepo:
        InMemoryTodoRepo.withTestData(latency: const Duration(seconds: 3)),
  );
  await SentryFlutter.init((options) {
    options.dsn =
        'https://ecef16757ff28f8e336db9179e9e1114@o4508584308178944.ingest.us.sentry.io/4508584314470400';
    // Set tracesSampleRate to 1.0 to capture 100% of transactions for tracing.
    // We recommend adjusting this value in production.
    options.tracesSampleRate = 1.0;
    // The sampling rate for profiling is relative to tracesSampleRate
    // Setting to 1.0 will profile 100% of sampled transactions:
    options.profilesSampleRate = 1.0;
  }, appRunner: () => runApp(App(todoRepo: repo)));
}
