const results = Deno.args[0].matchAll(new RegExp(Deno.args[1], "g"));

for (const result of results) console.log(JSON.stringify(result[0]));
