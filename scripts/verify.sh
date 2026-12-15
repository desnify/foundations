#!/bin/zsh
# Checks that the built outputs in dist/ agree with each other.
# Run after `npm run build`:   zsh scripts/verify.sh
#
# Update EXPECTED_* whenever tokens are added or removed on purpose.
EXPECTED_TOTAL=352   # tokens per platform (CSS :root, Android light, Swift)
EXPECTED_JOINED=6    # web-only joined values (--ds-shadow-<size>, --ds-focus-ring)
EXPECTED_SCSS=5      # breakpoints in web/breakpoints.scss
EXPECTED_DARK=116    # dark-mode overrides (CSS [data-theme="dark"], Android night)

set -e
cd "${0:A:h}/../dist"
S=$(mktemp -d)
trap 'rm -rf $S' EXIT
fail=0

awk '/^:root/{m=1;next} /^\[data-theme="dark"\]/{m=2;next} /^}/{m=0} m==1 && /--ds-/{sub(/^ *--/,"");sub(/:.*/,"");print}' web/tokens.css | sort > $S/css_all
joined='^ds-(shadow-[a-z]+|focus-ring)$'
grep -E  "$joined" $S/css_all > $S/css_joined || true
grep -vE "$joined" $S/css_all > $S/css_root
awk '/^\[data-theme="dark"\]/{m=1;next} /^}/{m=0} m && /--ds-/{sub(/^ *--/,"");sub(/:.*/,"");print}' web/tokens.css | sort > $S/css_dark
grep -oE 'name="ds_[a-z0-9_]+"' android/tokens.xml       | sed -E 's/name="//;s/"//;s/_/-/g' | sort > $S/and
grep -oE 'name="ds_[a-z0-9_]+"' android/tokens-night.xml | sed -E 's/name="//;s/"//;s/_/-/g' | sort > $S/and_night
swift=$(grep -cE '^    static (let|var) ' ios/DesignTokens.swift)

check() { # label actual expected
  if [[ $2 == $3 ]]; then echo "ok    $1: $2"; else echo "FAIL  $1: $2 (expected $3)"; fail=1; fi
}
check "CSS :root"      $(wc -l < $S/css_root  | tr -d ' ') $EXPECTED_TOTAL
check "Android light"  $(wc -l < $S/and       | tr -d ' ') $EXPECTED_TOTAL
check "Swift"          $swift                              $EXPECTED_TOTAL
check "CSS joined"     $(wc -l < $S/css_joined | tr -d ' ') $EXPECTED_JOINED
check "SCSS breakpoints" $(grep -c '^.ds-breakpoint-' web/breakpoints.scss) $EXPECTED_SCSS
check "CSS dark"       $(wc -l < $S/css_dark  | tr -d ' ') $EXPECTED_DARK
check "Android night"  $(wc -l < $S/and_night | tr -d ' ') $EXPECTED_DARK

compare() { # label fileA fileB
  local d; d=$(diff $2 $3 || true)
  if [[ -z $d ]]; then echo "ok    $1"; else echo "FAIL  $1:"; echo "$d"; fail=1; fi
}
compare "CSS :root names = Android light names" $S/css_root $S/and
compare "CSS dark names = Android night names"  $S/css_dark $S/and_night
missing=$(comm -13 $S/css_root $S/css_dark)
if [[ -z $missing ]]; then echo "ok    every dark token also exists in light"; else echo "FAIL  dark tokens missing from light:"; echo "$missing"; fail=1; fi

exit $fail
