import { act, cleanup, render, screen } from '@testing-library/preact';
import { afterEach, expect, it } from 'vitest';

import { VERSION } from '@/api';
import { opened, receive } from '@/session/store';

import { App } from './app';

afterEach(async () => {
    await act(cleanup);
    document.documentElement.lang = 'en';
    document.documentElement.style.removeProperty('--deck-accent');
});

it('uses Japanese captions and document language after the desktop sends ja', () => {
    render(<App />);
    act(() => {
        opened();
        receive({ type: 'hello', version: VERSION, language: 'ja', accent: '#b4f000' });
    });

    expect(document.documentElement.lang).toBe('ja');
    expect(screen.getByText('ゲームを選択')).toBeTruthy();
    expect(screen.getByRole('button', { name: 'ライブラリを開く' })).toBeTruthy();
});
