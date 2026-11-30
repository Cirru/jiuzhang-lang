
import { main_$x_, reload_$x_ } from "./js-out/app.test.mjs"

main_$x_()

// if (module.hot) {
//   module.hot.accept('./js-out/app.test.mjs', (main) => {
//     console.log("Reload test")
//     reload_$x_()
//   })
// }

// 固定宿主转换及未知名称保持解释器原有分派语义。
const { strict: assert } = await import('node:assert');
const c = await import('./js-out/calcit.core.mjs');
const { run_program } = await import('./js-out/app.program.mjs');
const converted = run_program('得 $ clj/九章->js 一\n得 $ clj/js->九章 二');
assert.equal(c.option_$o_unwrap(c.nth(converted, 1)), '\n一\n|2');
assert.throws(() => run_program('得 $ clj/未知 一'), /不知其术: clj\/未知 nil/);
