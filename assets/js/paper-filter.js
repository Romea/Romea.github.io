const filter = document.querySelector('[data-paper-filter]');
if (filter) {
  const inputs = [...filter.querySelectorAll('input')];
  const clear = filter.querySelector('button');
  const count = filter.querySelector('[role="status"]');
  const papers = [...document.querySelectorAll('#research-papers .publication')];
  function update() {
    const selected = inputs.filter(input => input.checked).map(input => input.value);
    let visible = 0;
    for (const paper of papers) {
      const tags = JSON.parse(paper.dataset.topics);
      paper.hidden = selected.length > 0 && !tags.some(tag => selected.includes(tag));
      if (!paper.hidden) visible++;
    }
    count.textContent = `${visible} ${visible === 1 ? 'paper' : 'papers'}${selected.length ? ' · matching any selected topic' : ''}`;
    clear.disabled = selected.length === 0;
  }
  filter.addEventListener('change', update);
  clear.addEventListener('click', () => {
    inputs.forEach(input => { input.checked = false; });
    update();
  });
  update();
  filter.hidden = false;
}
