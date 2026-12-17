// Datadog RUM init — pairs with the SYNCHRONOUS CDN bundle <script>
// included earlier in <head> on every page. By the time this file runs,
// window.DD_RUM is already the full SDK, so window.fetch and
// XMLHttpRequest are patched *before* any page-level fetch runs.
if (window.DD_RUM) {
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
    allowedTracingUrls: [
      (url) => url.startsWith(window.location.origin),
    ],
    traceSampleRate: 100,
    remoteConfigurationId: 'fa90f0fc-2fb9-4bb9-9eb7-d438248f28a5',
  });
  window.DD_RUM.startSessionReplayRecording();
}
