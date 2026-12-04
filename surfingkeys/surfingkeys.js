// SoundCloud search
api.addSearchAlias(
    's',
    'SoundCloud',
    'https://soundcloud.com/search?q='
);

// Vim-style go one tab left/right
api.map('h', 'E');
api.map('l', 'R');

// Vim-style half-page scrolling
api.map('<Ctrl-d>', 'd');
api.map('<Ctrl-u>', 'u');
