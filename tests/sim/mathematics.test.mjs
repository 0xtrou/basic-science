import test from 'node:test';
import assert from 'node:assert/strict';
import { models } from '../../web/static/assets/js/math-models.js';
import { mathModules } from '../../scripts/math-modules.mjs';
import { K } from './_k.mjs';

test('Mathematics modules cover the entire published sequence', () => {
  const course = K.lessons.filter(l=>l.subject==='toan').sort((a,b)=>a.order-b.order);
  assert.equal(course.length, mathModules.at(-1).end);
  assert.deepEqual(course.map(l=>l.order), Array.from({length:course.length},(_,i)=>i+1));
  assert.equal(course[mathModules[7].end].slug, 'bang-chan-tri-va-tinh-thoa-duoc');
  for (const [slug, [[min,max,start,step], evaluate]] of Object.entries(models)) {
    const lesson = course.find(l=>l.slug===slug);
    assert.ok(lesson,slug);
    assert.ok(start>=min && start<=max,slug);
    for(let i=0;i<=Math.round((max-min)/step);i++)
      assert.ok(Number.isFinite(evaluate(Number((min+i*step).toFixed(8)))),slug);
    const answers = lesson.selfCheck.slice(-2).flatMap(q=>[...q.a.en.matchAll(/(?:=|\\approx)\s*(-?[0-9.]+)/g)].map(m=>Number(m[1])));
    assert.equal(answers.length,3,slug);
    for(const [i,x] of [start,min,max].entries())
      assert.ok(Math.abs(evaluate(x)-answers[i])<=0.00000501,slug);
  }
});

test('Equality and graph examples distinguish their objectives', () => {
  const sum = models['giai-phuong-trinh-bang-bat-dang-thuc'][1];
  assert.equal(sum(2),2*Math.sqrt(3));
  for(const x of [-1,1,3,5]) assert.ok(sum(x)<sum(2));
  assert.equal(models['duong-di-ngan-nhat-voi-trong-so-khong-am'][1](8),7);
  assert.equal(models['cay-khung-nho-nhat'][1](8),9);
  assert.equal(models['bac-dinh-va-dinh-ly-bat-tay'][1](5),10);
});
