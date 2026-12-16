export default {
  fetch(request, env) {
    const url = new URL(request.url);
    if (url.hostname === 'knowledge.solo.engineer') {
      url.hostname = 'learn.solo.engineer';
      url.protocol = 'https:';
      return Response.redirect(url.href, 301);
    }
    return env.ASSETS.fetch(request);
  },
};
