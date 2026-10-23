#!/bin/sh
set -eu

SESSION="fantasy-hub-v24-$$"
cleanup() {
  agent-browser --session "$SESSION" close >/dev/null 2>&1 || true
}
trap cleanup EXIT

agent-browser --session "$SESSION" open 'http://127.0.0.1:8765/?local=1'
agent-browser --session "$SESSION" wait --load domcontentloaded
agent-browser --session "$SESSION" eval "localStorage.clear(); localStorage.setItem('spellingbeast:locale','en'); location.reload(); 'empty'" >/dev/null
agent-browser --session "$SESSION" wait 350
agent-browser --session "$SESSION" get count '.fantasy-hub' | grep -x '1'
agent-browser --session "$SESSION" get count '.cloud-level-list' | grep -x '0'
agent-browser --session "$SESSION" get count '#change-word-bank' | grep -x '0'
agent-browser --session "$SESSION" get text '#play-adventure' | grep -F 'Play'
agent-browser --session "$SESSION" scrollintoview '#play-adventure'
agent-browser --session "$SESSION" click '#play-adventure'
agent-browser --session "$SESSION" wait 150
agent-browser --session "$SESSION" get count '#add-list' | grep -x '1'
agent-browser --session "$SESSION" get count '#start-practice' | grep -x '0'

# Create the first bank through the existing textarea flow.
agent-browser --session "$SESSION" click '#add-list'
agent-browser --session "$SESSION" fill '#list-name' 'First Words'
agent-browser --session "$SESSION" fill '#words' 'ant'
agent-browser --session "$SESSION" scrollintoview '#import-form button[type="submit"]'
agent-browser --session "$SESSION" click '#import-form button[type="submit"]'
agent-browser --session "$SESSION" wait 250
agent-browser --session "$SESSION" get text body | grep -F 'First Words'
agent-browser --session "$SESSION" get text body | grep -F '1 word'
agent-browser --session "$SESSION" get text body | grep -F '1 list'

# A confirmed one-star result keeps singular copy and the existing replay route truthful.
agent-browser --session "$SESSION" eval "const list=JSON.parse(localStorage.getItem('spellingbeast:word-lists'))[0]; localStorage.setItem('spellingbeast:level-progress',JSON.stringify([{wordListId:list.id,levelNumber:1,bestStars:1}])); location.reload(); 'one-star'" >/dev/null
agent-browser --session "$SESSION" wait 250
agent-browser --session "$SESSION" get text body | grep -F '1 star'
agent-browser --session "$SESSION" get text '#play-adventure' | grep -F 'Replay last level'

# Seed two lists and confirmed progress to verify active-bank scoped chips/states.
agent-browser --session "$SESSION" eval "const stamp='2026-01-01T00:00:00.000Z'; const wordsA=Array.from({length:15},(_,i)=>'word'+(i+1)); const wordsB=['moon','star','cloud','bee','rainbow']; localStorage.setItem('spellingbeast:word-lists',JSON.stringify([{id:'bank-a',name:'Sky Words',words:wordsA,createdAt:stamp,updatedAt:stamp},{id:'bank-b',name:'Night Words',words:wordsB,createdAt:stamp,updatedAt:stamp}])); localStorage.setItem('spellingbeast:level-progress',JSON.stringify([{wordListId:'bank-a',levelNumber:1,bestStars:2},{wordListId:'bank-b',levelNumber:1,bestStars:3}])); localStorage.removeItem('spellingbeast:active-word-list:local'); location.reload(); 'seeded'" >/dev/null
agent-browser --session "$SESSION" wait 350
agent-browser --session "$SESSION" get text body | grep -F 'Sky Words'
agent-browser --session "$SESSION" get text body | grep -F '2 stars'
agent-browser --session "$SESSION" get text body | grep -F '15 words'
agent-browser --session "$SESSION" get text body | grep -F '2 lists'
agent-browser --session "$SESSION" get text '#play-adventure' | grep -F 'Resume'
agent-browser --session "$SESSION" get count '.level-card--completed' | grep -x '1'
agent-browser --session "$SESSION" get count '.level-card--recommended' | grep -x '1'
agent-browser --session "$SESSION" get count '.level-card--locked' | grep -x '1'
agent-browser --session "$SESSION" eval "document.querySelector('.level-card--locked .level-button').disabled && document.querySelector('.level-card--locked .level-button').tabIndex===-1 && document.querySelector('.level-card--locked .level-button').getAttribute('aria-label').includes('locked')" | grep -x 'true'
agent-browser --session "$SESSION" eval "document.querySelector('.fantasy-scene').getAttribute('aria-hidden')==='true' && getComputedStyle(document.querySelector('.fantasy-scene')).pointerEvents==='none'" | grep -x 'true'
agent-browser --session "$SESSION" eval "!/(coins?|gems?|hearts?|lives?|energy|streak|points?)/i.test(document.body.innerText)" | grep -x 'true'

# Switch to another bank, verify actual scoped counters and saved selection.
agent-browser --session "$SESSION" scrollintoview '#change-word-bank'
agent-browser --session "$SESSION" click '#change-word-bank'
agent-browser --session "$SESSION" wait 120
agent-browser --session "$SESSION" click '.adventure-list[data-list-id="bank-b"]'
agent-browser --session "$SESSION" wait 150
agent-browser --session "$SESSION" get text body | grep -F 'Night Words'
agent-browser --session "$SESSION" get text body | grep -F '3 stars'
agent-browser --session "$SESSION" get text body | grep -F '5 words'
agent-browser --session "$SESSION" get text '#play-adventure' | grep -F 'Replay last level'
agent-browser --session "$SESSION" eval "localStorage.getItem('spellingbeast:active-word-list:local')==='bank-b'" | grep -x 'true'
agent-browser --session "$SESSION" reload
agent-browser --session "$SESSION" wait 300
agent-browser --session "$SESSION" get text body | grep -F 'Night Words'

# Return to the progressing bank and ensure Play starts its recommended level directly.
agent-browser --session "$SESSION" scrollintoview '#change-word-bank'
agent-browser --session "$SESSION" click '#change-word-bank'
agent-browser --session "$SESSION" wait 120
agent-browser --session "$SESSION" click '.adventure-list[data-list-id="bank-a"]'
agent-browser --session "$SESSION" wait 150
agent-browser --session "$SESSION" get text '#play-adventure' | grep -F 'Resume'
agent-browser --session "$SESSION" scrollintoview '#play-adventure'
agent-browser --session "$SESSION" click '#play-adventure'
agent-browser --session "$SESSION" wait 200
agent-browser --session "$SESSION" get count '.adventure-practice-scene' | grep -x '1'
agent-browser --session "$SESSION" get count '#start-practice' | grep -x '0'
agent-browser --session "$SESSION" get text '.practice-question' | grep -F 'Level 2'
agent-browser --session "$SESSION" fill '#answer' 'not-the-word'
agent-browser --session "$SESSION" click '#submit-answer'
agent-browser --session "$SESSION" wait 100
agent-browser --session "$SESSION" get text '#feedback' | grep -F 'Try again.'

# Complete the existing five-word loop and confirm its completion route.
n=1
while [ "$n" -le 5 ]; do
  if [ "$n" -gt 1 ]; then
    agent-browser --session "$SESSION" fill '#answer' 'not-the-word'
    agent-browser --session "$SESSION" click '#submit-answer'
    agent-browser --session "$SESSION" wait 50
  fi
  agent-browser --session "$SESSION" click '#next-word'
  agent-browser --session "$SESSION" wait 90
  n=$((n + 1))
done
agent-browser --session "$SESSION" get text body | grep -F 'Keep going!'
agent-browser --session "$SESSION" get count '#level-map' | grep -x '1'
agent-browser --session "$SESSION" click '#level-map'
agent-browser --session "$SESSION" wait 150
agent-browser --session "$SESSION" get count '.level-card--recommended' | grep -x '1'

# Bilingual and responsive/accessibility checks.
agent-browser --session "$SESSION" focus '#language-toggle'
agent-browser --session "$SESSION" press Enter
agent-browser --session "$SESSION" wait 120
agent-browser --session "$SESSION" eval "document.documentElement.lang==='zh' && document.body.innerText.includes('单词库') && document.body.innerText.includes('云朵城堡')" | grep -x 'true'
for viewport in '320 568' '390 844' '1280 800'; do
  set -- $viewport
  agent-browser --session "$SESSION" set viewport "$1" "$2"
  agent-browser --session "$SESSION" wait 80
  agent-browser --session "$SESSION" eval "document.documentElement.scrollWidth<=innerWidth && document.querySelector('.hub-play-button').getBoundingClientRect().height>=48 && document.querySelector('#word-bank').getBoundingClientRect().height>=48 && [...document.querySelectorAll('.level-button')].every(n=>n.getBoundingClientRect().height>=48)" | grep -x 'true'
done
agent-browser --session "$SESSION" set media light reduced-motion
agent-browser --session "$SESSION" eval "matchMedia('(prefers-reduced-motion: reduce)').matches && getComputedStyle(document.querySelector('.hub-play-button')).animationName==='none' && getComputedStyle(document.querySelector('.fantasy-scene')).animationName==='none'" | grep -x 'true'

echo 'fantasy hub v2.4 UI E2E test passed'
