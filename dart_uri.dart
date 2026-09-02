void main() {
  var uri = 'https://example.org/api?foo=some message with spaces';

  print("Uri is : $uri");


  //***Parsing URIs
  Uri parsedUri = Uri.parse(uri); // from raw string to Uri object
  print(parsedUri.scheme); // https
  print(parsedUri.host); // example.org
  print(parsedUri.path); // /api
  print(parsedUri.query); // foo=some message


// ============================================================


  //***Encoding and decoding fully qualified URIs
  var encode = Uri.encodeFull(uri); // encode the full URI
  print(
    "Encoded Uri is : $encode",
  ); //  https://example.org/api?foo=some%20message
  var decode = Uri.decodeFull(uri); // decode the full URI
  print("Decoded Uri is : $decode");

// ============================================================

  //***Encoding and decoding URI components 
  //URL တွေမှာ Space (နေရာလွတ်) တွေ၊ မြန်မာစာတွေ၊ @ ဒါမှမဟုတ် & လို သင်္ကေတတွေကို တိုက်ရိုက် ရေးလို့မရပါဘူး။ အဲ့ဒီလိုရေးမိရင် Link ကြီး ပျက်သွားတတ်ပါတယ်။ ဒါကို ကာကွယ်ဖို့ Uri.encodeComponent ကို သုံးပြီး URL က နားလည်တဲ့ သင်္ကေတတွေအဖြစ် ပြောင်းပေးရပါတယ်။
  var encodeComponent = Uri.encodeComponent(uri); // encode the URI component
  print(
    "Encoded Uri Component is : $encodeComponent",
  ); // https%3A%2F%2Fexample.org%2Fapi%3Ffoo%3Dsome%20
  var decodeComponent = Uri.decodeComponent(
    encodeComponent,
  ); // decode the URI component
  print(
    "Decoded Uri Component is : $decodeComponent",
  ); // https://example.org/api? foo=some message
  // assert(
  //   encodeComponent == 'https%3A%2F%2Fexample.org%2Fapi%3Ffoo%3Dsome%20message',
  // );


// ============================================================

  // Building URIs
  var builtUri = Uri(
    scheme: 'https',
    host: 'example.org',
    path: '/api',
    query: 'foo=some message with spaces'
  );
  print("Built Uri is : $builtUri");
  print("Built Uri is : ${builtUri.toString()}"); // https://example.org/api?foo=some%20message%20with%20spaces
}
