class getBaseUrl {
  static const development =
      "https://vms-dev-backend.azurewebsites.net/api/v1/";

  static const production = "https://vms-prd-backend.azurewebsites.net/api/v1/";

  static const render = "https://vmsbackend-ql8i.onrender.com/api/v1/";

  static const vercel = 'https://andersenvms.vercel.app/api/v1/';
}

String get baseUri => getBaseUrl.development;
