# The app's own .env.example, with its picture from the app itself, no analytics (both are on other
# servers), and 30 links of its owner's own. The app has one page and no database.
export META_TITLE='pairrun test' META_DESCRIPTION='A link page' LANG=en THEME=Dark
export AVATAR_URL=/icons/github.svg AVATAR_2X_URL=/icons/github.svg AVATAR_ALT='A picture'
export NAME='Test Person' BIO='Hey! Just a place where you can connect with me!' FOOTER='Thanks for stopping by!'
export GITHUB=https://example.com/1 TWITTER=https://example.com/2 INSTAGRAM=https://example.com/3
export YOUTUBE=https://example.com/4 TWITCH=https://example.com/5 DISCORD=https://example.com/6
export TIKTOK=https://example.com/7 KIT=https://example.com/8
export BUTTON_ORDER=YOUTUBE,TWITCH,TWITTER,GITHUB,INSTAGRAM,DISCORD,FACEBOOK,TIKTOK,KIT,PATREON BUTTON_TARGET=_blank
list() { seq -f "$1" -s, 1 30; }
CUSTOM_BUTTON_TEXT=$(list 'Link %02.0f') CUSTOM_BUTTON_NAME=$(list 'LINK%02.0f')
CUSTOM_BUTTON_URL=$(list 'https://example.com/link/%02.0f') CUSTOM_BUTTON_ALT_TEXT=$(list 'Open link %02.0f')
CUSTOM_BUTTON_COLOR=$(list '#1D%02.0fFF') CUSTOM_BUTTON_TEXT_COLOR=$(printf '#ffffff,%.0s' $(seq 30))
CUSTOM_BUTTON_ICON=$(printf 'fas link,%.0s' $(seq 30))
export CUSTOM_BUTTON_TEXT CUSTOM_BUTTON_NAME CUSTOM_BUTTON_URL CUSTOM_BUTTON_ALT_TEXT CUSTOM_BUTTON_COLOR CUSTOM_BUTTON_TEXT_COLOR CUSTOM_BUTTON_ICON
