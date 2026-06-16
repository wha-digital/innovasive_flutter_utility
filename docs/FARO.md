### What to collect

The SDK should send all of the following automatically:

| Type                                     | Faro field     | Description                                    | Status |
| ---------------------------------------- | -------------- | ---------------------------------------------- | ------ |
| Flutter errors / unhandled exceptions    | `exceptions`   | Stack traces, error type, message              | ✅ `pushError()` in `FaroInterceptor.onError` |
| HTTP logs                                | `logs`         | Log level + message                            | ✅ `pushLog(LogLevel.info)` in `FaroInterceptor` |
| Page navigation events                   | `events`       | Page views, route changes                      | ✅ `FaroNavigationObserver` — add to GoRouter/MaterialApp `observers` |
| HTTP response timing                     | `measurements` | Duration + status code per request             | ✅ `pushMeasurement('http_response')` in `FaroInterceptor` |
| Distributed traces                       | `traces`       | Frontend → Backend correlation (OpenTelemetry) | ✅ `startSpanManual` + `traceparent` header in `FaroInterceptor.onRequest` |

### Navigation setup (required)

Add `FaroNavigationObserver` to your router to enable automatic page view tracking:

```dart
// GoRouter
GoRouter(
  observers: [FaroNavigationObserver()],
  routes: [...],
)

// MaterialApp
MaterialApp(
  navigatorObservers: [FaroNavigationObserver()],
)
```
