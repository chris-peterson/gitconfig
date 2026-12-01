#! /bin/sh

mv -f ~/.gitconfig ~/.gitconfig.old 2>/dev/null
mv -f ~/.gitconfig-public ~/.gitconfig-public.old 2>/dev/null
cp ./.gitconfig ~/.gitconfig
cp ./.gitconfig-public ~/.gitconfig-public

mkdir -p ~/.config/git
mv -f ~/.config/git/ignore ~/.config/git/ignore.old 2>/dev/null
cp ./.gitignore-global ~/.config/git/ignore
cp ./git-web ~/.config/git/git-web

echo 'global settings'
echo ''

echo 'config:'
git config --global --list | sort

echo ''
echo 'ignore:'
cat ~/.config/git/ignore
