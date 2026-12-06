const map = document.querySelector('[data-contact-map]');
if (map) {
  const button = map.querySelector('button');
  button.hidden = false;
  button.addEventListener('click', () => {
    const content = map.querySelector('template').content.cloneNode(true);
    map.replaceChildren(content);
    map.classList.add('contact-map--loaded');
    map.querySelector('iframe').focus();
  }, { once: true });
}
