function fn() {
  var env = karate.env || 'dev';
  var config = read('classpath:config/' + env + '.json');
  config.env = env;

  config.commonHeaders = {
    Accept: 'application/json',
    'Content-Type': 'application/json'
  };

  // ---- Fail-fast service selection ----
  var service = karate.properties['service'];

  // 1) Fail if missing
  if (!service || !service.trim()) {
    karate.fail('Missing -Dservice. Example: -Dservice=dummyjson (check config/' + env + '.json > services)');
  }
  service = service.trim();
  config.service = service;

  // 2) Fail if not found / baseUrl missing
  if (!config.services || !config.services[service] || !config.services[service].baseUrl) {
    var available = config.services ? Object.keys(config.services).join(', ') : '(none)';
    karate.fail('Unknown service="' + service + '". Available: ' + available + ' (check config/' + env + '.json > services)');
  }

  var svc = config.services[service];

  // Default baseUrl for features that use "* url baseUrl"
  config.baseUrl = svc.baseUrl;

  // Expose the full service block to features/helpers
  config.serviceConfig = svc;
  // Expone la cadena de auth completa como una variable global
    config.authHeader = svc.authorization;

// ----------------------------
  // 4) Retry configuration (recommended)
  //
  // Convention:
  //   -Dretries=1  => 1 attempt total (NO retry)
  //   -Dretries=2  => 2 attempts total (1 retry)
  //   -Dretries=3  => 3 attempts total (2 retries)
  //
  // NOTE: If you use "retry until ..." in a feature, retries MUST be >= 1,
  // otherwise Karate will fail with "too many retry attempts: 0".
  // ----------------------------
  var retriesRaw = karate.properties['retries'];          // extra retries
  var retryIntervalRaw = karate.properties['retryInterval']; // ms

  var retries = retriesRaw ? parseInt(retriesRaw, 10) : 0;       // default: 0 extra retries
  var retryInterval = retryIntervalRaw ? parseInt(retryIntervalRaw, 10) : 1000;

  //if (isNaN(retryCount) || retryCount < 1) {
  if (isNaN(retries) || retries < 0) {
    karate.fail("Invalid -Dretries=" + retriesRaw + ". Use 0 for no retry, 1+ for retries.");
  }
  if (isNaN(retryInterval) || retryInterval < 0) {
    karate.fail("Invalid -DretryInterval=" + retryIntervalRaw + ". Use 0 or a positive number (ms).");
  }

  var attemptCount = 1 + retries;

  // Global retry settings (used when you write: "And retry until <condition>")
  karate.configure('retry', { count: attemptCount, interval: retryInterval });

  // Optional: expose in config for debugging/logging if you want
  config.retry = { retries: retries, count: attemptCount, interval: retryInterval };

  return config;
}
