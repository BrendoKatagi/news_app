class MockNewsResult {
  static Map<String, dynamic> get successResponse => {
        "status": "ok",
        "totalResults": 5225,
        "articles": [
          {
            "source": {"id": null, "name": "Gizmodo.com"},
            "author": "Kyle Torpey",
            "title": "Popular Musician Loses Life Savings Through Malicious Crypto Wallet in Apple's App Store",
            "description": "The theft apparently combined a counterfeit app with a critical mistake by the musician.",
            "url": "https://gizmodo.com/popular-musician-loses-life-savings-through-malicious-crypto-wallet-in-apples-app-store-2000745902",
            "urlToImage": "https://gizmodo.com/app/uploads/2026/04/g-love-crypto-theft-1200x675.jpg",
            "publishedAt": "2026-04-13T21:25:17Z",
            "content": "Musician G. Love lost his life savings after downloading a fake Ledger Live app from Apple's Mac App Store."
          }
        ]
      };
}
