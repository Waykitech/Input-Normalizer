'use strict';

const fs = require('fs');
const path = require('path');
const vm = require('vm');
const assert = require('assert');

const source = fs.readFileSync(path.join(__dirname, '..', 'src', 'static-files', 'apex_input_normalizer.js'), 'utf8');
const sandbox = {};
vm.runInNewContext(source + '\nthis.apexInputNormalizer = apexInputNormalizer;', sandbox);
const N = sandbox.apexInputNormalizer;

let passed = 0;
let failed = 0;

function test(name, fn) {
    try {
        fn();
        passed++;
    } catch (e) {
        failed++;
        console.log('FAIL ' + name + '\n  ' + e.message);
    }
}

function eq(value, settings, expected) {
    assert.strictEqual(N.normalize(value, settings), expected);
}

const SAFE = { preset: 'safe' };
const OFFICE = { preset: 'office' };
const ID = { preset: 'identifier' };

test('safe trims', () => eq('  hello  ', SAFE, 'hello'));
test('safe NBSP to space', () => eq('a\u00A0b', SAFE, 'a b'));
test('safe narrow NBSP to space', () => eq('a\u202Fb', SAFE, 'a b'));
test('safe removes zero width', () => eq('a\u200Bb\uFEFF', SAFE, 'ab'));
test('safe removes soft hyphen', () => eq('co\u00ADop', SAFE, 'coop'));
test('safe NFC composes', () => eq('Jose\u0301', SAFE, 'Jos\u00E9'));
test('safe keeps inner spaces', () => eq('a   b', SAFE, 'a   b'));
test('safe keeps quotes', () => eq('\u201Cx\u201D', SAFE, '\u201Cx\u201D'));
test('safe keeps line breaks', () => eq('a\nb', SAFE, 'a\nb'));
test('default preset is safe', () => eq('  x ', {}, 'x'));
test('unknown preset is safe', () => eq('  x ', { preset: 'nope' }, 'x'));
test('null settings is safe', () => eq('  x ', null, 'x'));
test('preset is case-insensitive', () => eq('a\u2013b', { preset: 'OFFICE' }, 'a-b'));

test('office collapses spaces and tabs', () => eq('a  \t b', OFFICE, 'a b'));
test('office smart quotes', () => eq('\u2018it\u2019s\u2019 \u201Cok\u201D \u201Ex\u201C', OFFICE, '\'it\'s\' "ok" "x"'));
test('office dashes', () => eq('a\u2013b\u2014c\u2212d\u2011e', OFFICE, 'a-b-c-d-e'));
test('office ellipsis', () => eq('wait\u2026', OFFICE, 'wait...'));
test('office keeps line breaks', () => eq('a\r\nb', OFFICE, 'a\r\nb'));
test('office keeps accents', () => eq('caf\u00E9', OFFICE, 'caf\u00E9'));
test('office excel cell paste', () => eq('\u00A0Smith\u00A0 \u2013 Jones\u200B\t', OFFICE, 'Smith - Jones'));

test('identifier basic', () => eq('Customer Name', ID, 'CUSTOMER_NAME'));
test('identifier accents', () => eq('Caf\u00E9 Ol\u00E9 2', ID, 'CAFE_OLE_2'));
test('identifier enye', () => eq('a\u00F1o fiscal', ID, 'ANO_FISCAL'));
test('identifier symbols collapse', () => eq('--a.b//c--', ID, 'A_B_C'));
test('identifier keeps underscores', () => eq('my__var_', ID, 'MY_VAR'));
test('identifier line breaks', () => eq('first\nsecond', ID, 'FIRST_SECOND'));
test('identifier empty result', () => eq('***', ID, ''));

const CUSTOM_ALL_OFF = { preset: 'custom' };
test('custom with nothing on is identity', () => eq('  a\u00A0\u2013  b ', CUSTOM_ALL_OFF, '  a\u00A0\u2013  b '));
test('custom trim only', () => eq('  a  b ', { preset: 'custom', trim: true }, 'a  b'));
test('custom Y flags accepted', () => eq('  a  b ', { preset: 'custom', trim: 'Y', collapseSpaces: 'Y' }, 'a b'));
test('custom N flags ignored', () => eq(' a ', { preset: 'custom', trim: 'N' }, ' a '));
test('custom single line', () => eq('a \r\n  b\nc', { preset: 'custom', singleLine: true }, 'a b c'));
test('custom single line multiple breaks', () => eq('a\n\n\nb', { preset: 'custom', singleLine: true }, 'a b'));
test('custom remove accents only', () => eq('\u00C1rbol \u00FC', { preset: 'custom', removeAccents: true }, 'Arbol u'));
test('custom upper', () => eq('abc', { preset: 'custom', letterCase: 'upper' }, 'ABC'));
test('custom lower', () => eq('ABC', { preset: 'custom', letterCase: 'lower' }, 'abc'));
test('custom invalid case ignored', () => eq('Abc', { preset: 'custom', letterCase: 'title' }, 'Abc'));
test('custom typographic', () => eq('\u201Cx\u201D\u2026', { preset: 'custom', typographic: true }, '"x"...'));
test('custom clean invisible', () => eq('a\u200Bb', { preset: 'custom', cleanInvisible: true }, 'ab'));

test('non-string untouched', () => assert.deepStrictEqual(N.normalize(['a '], SAFE), ['a ']));
test('empty string untouched', () => eq('', OFFICE, ''));
test('idempotent office', () => {
    const once = N.normalize('\u00A0 x \u2013 \u201Cy\u201D\u2026 ', OFFICE);
    eq(once, OFFICE, once);
});
test('idempotent identifier', () => {
    const once = N.normalize(' Caf\u00E9 - 1 ', ID);
    eq(once, ID, once);
});

test('resolveRules identifier', () => {
    const r = N.resolveRules(ID);
    assert.strictEqual(r.identifier, true);
    assert.strictEqual(r.letterCase, 'upper');
});
test('resolveRules custom ignores identifier', () => {
    assert.strictEqual(N.resolveRules({ preset: 'custom', identifier: true }).identifier, false);
});

console.log(passed + ' passed, ' + failed + ' failed');
process.exit(failed ? 1 : 0);
