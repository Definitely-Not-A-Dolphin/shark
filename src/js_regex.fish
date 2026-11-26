# So we can use JS's regex engine
function js_regex
  echo (deno ./src/regex.ts $args)
end
