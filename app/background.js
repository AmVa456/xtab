const feedContainer = document.getElementById('feed-container');
const rssInput = document.getElementById('rss-input');
const fetchButton = document.getElementById('fetch-button');

fetchButton.addEventListener('click', () => {
    const rssUrl = rssInput.value;

    if (!rssUrl) {
        alert('Please enter an RSS feed URL.');
        return;
    }

    fetch(rssUrl)
        .then(response => response.text())
        .then(data => {
            const parser = new DOMParser();
            const xmlDoc = parser.parseFromString(data, 'text/xml');

            // Clear previous feed items
            feedContainer.innerHTML = '';

            const items = xmlDoc.querySelectorAll('item');

            if (items.length === 0) {
                feedContainer.innerHTML = '<p>No feed items found.</p>';
                return;
            }

            items.forEach(item => {
                const title = item.querySelector('title').textContent;
                const link = item.querySelector('link').textContent;
                const description = item.querySelector('description').textContent;

                let imgSrc = '';
                const imgElement = item.querySelector('img');
                if (imgElement) {
                    imgSrc = imgElement.getAttribute('src');
                } else {
                    const mediaContentElement = item.querySelector('media\\:content');
                    if (mediaContentElement && mediaContentElement.getAttribute('medium') === 'image') {
                        imgSrc = mediaContentElement.getAttribute('url');
                    } else {
                        const enclosureElement = item.querySelector('enclosure');
                        if (enclosureElement && enclosureElement.getAttribute('type').startsWith('image/')) {
                            imgSrc = enclosureElement.getAttribute('url');
                        }
                    }
                }

                const feedItem = document.createElement('div');
                feedItem.classList.add('feed-item');
                feedItem.innerHTML = `
                    <h2><a href="${link}" target="_blank">${title}</a></h2>
                    <p>${description}</p>
                    ${imgSrc ? `<img src="${imgSrc}" alt="Feed image">` : ''}
                `;

                feedContainer.appendChild(feedItem);
            });
        })
        .catch(error => {
            console.error('Error fetching RSS feed:', error);
            feedContainer.innerHTML = '<p>An error occurred while fetching the feed. Please check the URL and try again.</p>';
        });
});
