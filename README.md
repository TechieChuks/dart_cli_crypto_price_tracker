# Crypto Price CLI in Dart

A simple **command-line tool** to fetch real-time cryptocurrency prices using the **CoinGecko API**.
Built with Dart and the `http` package, this project demonstrates **HTTP requests**, **JSON parsing**, and **interactive CLI development**.

---

## Features

* Fetch live cryptocurrency prices in **USD**
* Interactive CLI (enter coin name at runtime)
* Error handling for invalid inputs and failed API calls
* Lightweight and fast

---

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/TechieChuks/dart_cli_crypto_price_tracker.git
cd dart_cli_crypto_price_tracker
```

### 2. Install Dependencies

Make sure you have Dart SDK installed. Then run:

```bash
dart pub get
```

### 3. Run the Application

```bash
dart run bin/dart_cli_crypto_price_tracker
```

---

##  Example Usage

```
Enter cryptocurrency symbol (e.g., bitcoin, ethereum): bitcoin
Current price of bitcoin: $64000 USD
```

```
Enter cryptocurrency symbol (e.g., bitcoin, ethereum): dogecoin
Current price of dogecoin: $0.23 USD
```

```
Enter cryptocurrency symbol (e.g., bitcoin, ethereum): abcxyz
Cryptocurrency 'abcxyz' not found.
```

---

## Concepts Practiced

* Dart CLI input/output (`stdin`, `stdout`)
* HTTP requests with `http` package
* JSON parsing with `dart:convert`
* Exception handling
* API integration

---

## API Reference

Powered by the free [CoinGecko API](https://www.coingecko.com/en/api).
Endpoint used:

```
https://api.coingecko.com/api/v3/simple/price?ids={symbol}&vs_currencies=usd
```

---

