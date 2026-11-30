import projected from 'virtual:panel-locales';
import { FluentBundle, FluentResource, type FluentVariable } from '@fluent/bundle';
import { createContext, useContext } from 'react';

/** The panel's messages of `locales/<tag>.ftl`, by tag. */
const SOURCES = new Map(Object.entries(projected));

function bundle(tag: string): FluentBundle {
    const made = new FluentBundle(tag, { useIsolating: false });
    made.addResource(new FluentResource(SOURCES.get(tag) ?? ''));
    return made;
}

const ENGLISH = bundle('en');

export type T = (id: string, args?: Record<string, FluentVariable>) => string;

/** The app's language: its tag, for numbers, and its captions. */
export type Words = { tag: string; t: T };

/** Captions in `tag`, English for a message it lacks and for a language the panel does not ship. */
export function texts(tag: string): Words {
    const bundles = SOURCES.has(tag) && tag !== 'en' ? [bundle(tag), ENGLISH] : [ENGLISH];
    const t: T = (id, args) => {
        for (const source of bundles) {
            const message = source.getMessage(id);
            if (message?.value) return source.formatPattern(message.value, args);
        }
        return id;
    };
    return { tag, t };
}

export const Texts = createContext<Words>(texts('en'));

export const useT = (): T => useContext(Texts).t;

export const useLanguage = (): string => useContext(Texts).tag;
