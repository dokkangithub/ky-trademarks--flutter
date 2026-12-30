{{flutter_js}}
{{flutter_build_config}}

// No service worker: the old Flutter service worker caused stale versions
// and double downloads. Caching is handled by HTTP headers on the server.
_flutter.loader.load({
  onEntrypointLoaded: async function (engineInitializer) {
    const appRunner = await engineInitializer.initializeEngine();
    await appRunner.runApp();
  },
});
