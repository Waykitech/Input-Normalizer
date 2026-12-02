/*! Input Normalizer v1.1.0 | (c) Waykitech | MIT License */
var apexInputNormalizer = (function () {
    'use strict';

    var EVENT_NAME = 'input-normalizer-change';

    var PRESETS = {
        safe: {
            cleanInvisible: true,
            trim: true
        },
        office: {
            cleanInvisible: true,
            typographic: true,
            collapseSpaces: true,
            trim: true
        },
        identifier: {
            cleanInvisible: true,
            singleLine: true,
            typographic: true,
            removeAccents: true,
            letterCase: 'upper',
            identifier: true,
            collapseSpaces: true,
            trim: true
        }
    };

    function toBoolean(value) {
        return value === true || value === 'Y' || value === 'true';
    }

    function resolveRules(settings) {
        var preset = String((settings && settings.preset) || 'safe').toLowerCase();
        var rules;

        if (PRESETS[preset]) {
            rules = PRESETS[preset];
        } else if (preset === 'custom') {
            rules = {
                cleanInvisible: toBoolean(settings.cleanInvisible),
                singleLine: toBoolean(settings.singleLine),
                typographic: toBoolean(settings.typographic),
                removeAccents: toBoolean(settings.removeAccents),
                letterCase: settings.letterCase,
                collapseSpaces: toBoolean(settings.collapseSpaces),
                trim: toBoolean(settings.trim)
            };
        } else {
            rules = PRESETS.safe;
        }

        return {
            cleanInvisible: !!rules.cleanInvisible,
            singleLine: !!rules.singleLine,
            typographic: !!rules.typographic,
            removeAccents: !!rules.removeAccents,
            letterCase: rules.letterCase === 'upper' || rules.letterCase === 'lower' ? rules.letterCase : 'none',
            identifier: !!rules.identifier,
            collapseSpaces: !!rules.collapseSpaces,
            trim: !!rules.trim
        };
    }

    function cleanInvisible(value) {
        value = value.replace(/[\u00A0\u2007\u202F]/g, ' ');
        value = value.replace(/[\u00AD\u200B-\u200D\u2060\uFEFF]/g, '');
        return value.normalize ? value.normalize('NFC') : value;
    }

    function singleLine(value) {
        return value.replace(/[ \t]*(?:\r\n|\r|\n|\u2028|\u2029)+[ \t]*/g, ' ');
    }

    function typographic(value) {
        return value
            .replace(/[\u2018\u2019\u201A\u201B\u2032]/g, '\'')
            .replace(/[\u201C\u201D\u201E\u201F\u2033]/g, '"')
            .replace(/[\u2010-\u2015\u2212]/g, '-')
            .replace(/\u2026/g, '...');
    }

    function removeAccents(value) {
        if (!value.normalize) {
            return value;
        }
        return value.normalize('NFD').replace(/[\u0300-\u036F]/g, '').normalize('NFC');
    }

    function toIdentifier(value) {
        return value
            .replace(/[^A-Za-z0-9_]+/g, '_')
            .replace(/_{2,}/g, '_')
            .replace(/^_+|_+$/g, '');
    }

    function collapseSpaces(value) {
        return value.replace(/[ \t\f\v]+/g, ' ');
    }

    function applyRules(value, rules) {
        if (typeof value !== 'string' || value === '') {
            return value;
        }

        if (rules.cleanInvisible) {
            value = cleanInvisible(value);
        }
        if (rules.singleLine) {
            value = singleLine(value);
        }
        if (rules.typographic) {
            value = typographic(value);
        }
        if (rules.removeAccents) {
            value = removeAccents(value);
        }
        if (rules.letterCase === 'upper') {
            value = value.toUpperCase();
        } else if (rules.letterCase === 'lower') {
            value = value.toLowerCase();
        }
        if (rules.identifier) {
            value = toIdentifier(value);
        }
        if (rules.collapseSpaces) {
            value = collapseSpaces(value);
        }
        if (rules.trim) {
            value = value.trim();
        }

        return value;
    }

    function normalize(value, settings) {
        return applyRules(value, resolveRules(settings));
    }

    function normalizeItem(element, rules, preset) {
        var itemId = element && element.id;

        if (!itemId) {
            return false;
        }

        var item = apex.item(itemId);

        if (!item || !item.node || typeof item.getValue !== 'function') {
            return false;
        }

        var before = item.getValue();

        if (typeof before !== 'string') {
            return false;
        }

        var after = applyRules(before, rules);

        if (after === before) {
            return false;
        }

        item.setValue(after);

        apex.jQuery(item.node).trigger(EVENT_NAME, {
            preset: preset,
            before: before,
            after: after
        });

        return true;
    }

    function init(settings, daContext) {
        var context = daContext || this;
        var rules = resolveRules(settings);
        var preset = String((settings && settings.preset) || 'safe').toLowerCase();

        if (!context || !context.affectedElements) {
            return;
        }

        context.affectedElements.each(function () {
            normalizeItem(this, rules, preset);
        });
    }

    return {
        init: init,
        normalize: normalize,
        resolveRules: resolveRules
    };

})();
