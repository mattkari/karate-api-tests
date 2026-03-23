function fn() {
  var config = {
    baseUrl: 'https://ecohavenboots.co.uk/api'
  };

  karate.configure('ssl', true);
  karate.configure('connectTimeout', 10000);
  karate.configure('readTimeout', 30000);

  return config;
}
