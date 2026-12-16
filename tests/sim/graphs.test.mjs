import test from 'node:test';
import assert from 'node:assert/strict';

// Inputs and rounded results from the worked examples, in the units shown on each axis.
const examples = {
  'dao-ham': [0.5, 4.5],
  'tich-phan': [4, 0.46875],
  'dai-so-tuyen-tinh': [3, 4],
  'bat-dinh-do': [4, 5],
  'he-mat-troi': [4, 8],
  'ban-do-va-toa-do': [60, 55.60, 0.005],
  'trai-dat-tu-quay': [45, 3],
  'trai-dat-quay-mat-troi-mua': [10, 60],
  'kien-tao-mang': [20, 600],
  'dong-dat-va-nui-lua': [10, 84],
  'khi-quyen': [8, 372.66, 0.005],
  'khi-hau-va-dai-khi-hau': [60, 680.5],
  'vong-tuan-hoan-nuoc': [120, 25],
  'thuy-trieu-va-dong-bien': [6.21, -1.5],
  'dat-va-sinh-quyen': [0.30, 150],
  'dan-so-va-do-thi': [50, 690.57, 0.005],
  'bien-doi-khi-hau': [0.30, 255, 0.5],
  'gio-mua': [10, 2.44, 0.005],
  'giao-thoa-anh-sang': [90, 0.5],
  'quang-dien-va-photon': [400, 3.10],
  'nguyen-tu-bo-quang-pho': [3, 656.47, 0.005],
  'luong-tinh-song-hat': [100, 0.1226],
  'nguyen-ly-bat-dinh': [1, 0.5],
  'hat-trong-hop': [3, 9],
  'obitan-va-bang-tuan-hoan': [2, 10],
  'hieu-ung-duong-ham': [1, 0.1353, 0.00005],
  'dai-nang-luong-va-led': [2, 620],
  'laze': [1, 2.718, 0.0005],
  'may-tinh-luong-tu': [90, 0.5],
};
for (const [slug, [input, expected, tolerance = 1e-10]] of Object.entries(examples)) {
  test(slug + ' matches the worked example', async () => {
    const { evaluate } = await import('../../web/static/assets/scenes/' + slug + '.js');
    const actual = evaluate(input);
    assert.ok(Math.abs(actual - expected) <= tolerance, actual + ' vs ' + expected);
  });
}
