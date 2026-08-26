# Ewidencja E2 / H1 — wersja online

Ta wersja korzysta z Supabase (baza PostgreSQL + logowanie) i może być opublikowana jako statyczna strona na Vercel lub Netlify.

## 1. Utwórz projekt Supabase
1. Wejdź na https://supabase.com i utwórz projekt.
2. Otwórz **SQL Editor**.
3. Wklej całą zawartość pliku `supabase-schema.sql` i uruchom skrypt.
4. W **Authentication** ustaw logowanie e-mail/hasło. Możesz pozostawić potwierdzanie e-mail albo je wyłączyć dla kont pracowników.

## 2. Podłącz aplikację
1. W Supabase znajdź **Project URL** oraz **Publishable key**.
2. Otwórz `config.js` i wpisz te dwie wartości.
3. Nie wpisuj do aplikacji `service_role` / secret key. Do przeglądarki trafia wyłącznie publishable key.

## 3. Uruchom
Pliki potrzebne online:
- `index-online.html`
- `config.js`

Dla wygody przed publikacją możesz zmienić nazwę `index-online.html` na `index.html`.

## 4. Publikacja na Vercel / Netlify
Prześlij katalog z `index.html` i `config.js` jako statyczną stronę. Nie jest potrzebny osobny serwer aplikacji — Supabase obsługuje bazę i uwierzytelnianie.

## Funkcje
- logowanie i zakładanie kont,
- wspólna baza dla wszystkich zalogowanych użytkowników,
- firmy i saldo początkowe E2/H1,
- dokument dostawy, data, przyjęte i oddane E2/H1,
- automatyczne saldo dla firmy,
- rozliczenie według zakresu dat,
- ręczny "Stan pojemników w Twojej firmie" E2/H1,
- eksport CSV,
- edycja i usuwanie wpisów.

## Bezpieczeństwo
Tabele mają włączone Row Level Security. Niezalogowana osoba nie ma dostępu do danych. Obecna konfiguracja celowo daje wszystkim zalogowanym użytkownikom wspólny dostęp do tych samych danych.
