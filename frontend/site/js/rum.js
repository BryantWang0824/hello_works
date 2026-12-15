// Datadog RUM + Session Replay — Sandbox Org
// Loaded as the first <script> on every page.
(function (h, o, u, n, d) {
  h = h[d] = h[d] || {
    q: [],
    onReady: function (c) { h.q.push(c); }
  };
  d = o.createElement(u); d.async = 1; d.src = n;
  n = o.getElementsByTagName(u)[0]; n.parentNode.insertBefore(d, n);
})(window, document, 'script', 'https://www.datadoghq-browser-agent.com/us1/v6/datadog-rum.js', 'DD_RUM');

window.DD_RUM.onReady(function () {
  window.DD_RUM.init({
    clientToken: 'pubf8bf8049d2ccfd3ddcddc9036b8113d7',
    applicationId: '9f2055ba-bf0f-4f22-9c11-e225eda8c618',
    site: 'datadoghq.com',
    service: 'frontend',
    env: 'hellowork',
    version: '0.1.0',
    sessionSampleRate: 100,
    sessionReplaySampleRate: 100,
    defaultPrivacyLevel: 'mask-user-input',
    trackUserInteractions: true,
    trackResources: true,
    trackLongTasks: true,
    // Distributed tracing: connect RUM to backend APM traces
    allowedTracingUrls: [
      { match: window.location.origin, propagatorTypes: ['datadog', 'tracecontext'] }
    ],
    traceSampleRate: 100,
    remoteConfigurationId: 'fa90f0fc-2fb9-4bb9-9eb7-d438248f28a5'
  });
  window.DD_RUM.startSessionReplayRecording();
});
