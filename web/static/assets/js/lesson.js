const canvas = document.querySelector('canvas[data-scene]');
if (canvas) {
  const observer = new IntersectionObserver(
    async ([entry]) => {
      if (!entry.isIntersecting) return;
      observer.disconnect();
      const [{ runScene }, { labs }] = await Promise.all([
        import('./scene-runner.js'),
        import('./experiments.js'),
      ]);
      const page = JSON.parse(document.getElementById('lesson-data').textContent);
      runScene(
        canvas,
        new URL(page.math ? './math-models.js' : '../scenes/' + canvas.dataset.scene + '.js', import.meta.url).href,
        page,
        Object.hasOwn(labs, canvas.dataset.scene),
      );
    },
    { rootMargin: '200px' },
  );
  observer.observe(canvas);
}
