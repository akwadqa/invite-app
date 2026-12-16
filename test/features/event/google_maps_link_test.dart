import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:invit/features/event/domain/model/google_maps_link/google_maps_link.dart';

/// Real addresses that `maps.app.goo.gl` / `goo.gl/maps` share links
/// redirect to (query tails trimmed where they carry no place data).
void main() {
  GoogleMapsLinkTarget parse(String link) =>
      GoogleMapsLink.parse(Uri.parse(link));

  group('find', () {
    test('Android share text: place name, new line, link', () {
      expect(
        GoogleMapsLink.find(
          'Museum of Islamic Art\nhttps://maps.app.goo.gl/q879H49zMHRz7vV69?g_st=aw',
        ),
        Uri.parse('https://maps.app.goo.gl/q879H49zMHRz7vV69?g_st=aw'),
      );
    });

    test('iOS share link', () {
      expect(
        GoogleMapsLink.find(
          'https://maps.app.goo.gl/q879H49zMHRz7vV69?g_st=ic',
        ),
        Uri.parse('https://maps.app.goo.gl/q879H49zMHRz7vV69?g_st=ic'),
      );
    });

    test('Arabic text around the link and no scheme', () {
      expect(
        GoogleMapsLink.find(
          'متحف الفن الإسلامي maps.app.goo.gl/q879H49zMHRz7vV69',
        ),
        Uri.parse('https://maps.app.goo.gl/q879H49zMHRz7vV69'),
      );
    });

    test('drops punctuation that ends the sentence', () {
      expect(
        GoogleMapsLink.find('(see https://goo.gl/maps/KPGufL1LiC19fYiZA).'),
        Uri.parse('https://goo.gl/maps/KPGufL1LiC19fYiZA'),
      );
    });

    test('browser address on a country domain', () {
      expect(
        GoogleMapsLink.find(
          'https://www.google.com.qa/maps/place/Doha/@25.28,51.53,12z',
        )?.host,
        'www.google.com.qa',
      );
    });

    test('ignores text and other Google links', () {
      expect(GoogleMapsLink.find('مطعم في الدوحة'), isNull);
      expect(
        GoogleMapsLink.find('https://www.google.com/search?q=doha'),
        isNull,
      );
    });
  });

  test('isShortLink', () {
    expect(
      GoogleMapsLink.isShortLink(Uri.parse('https://maps.app.goo.gl/abc')),
      isTrue,
    );
    expect(
      GoogleMapsLink.isShortLink(Uri.parse('https://goo.gl/maps/abc')),
      isTrue,
    );
    expect(
      GoogleMapsLink.isShortLink(Uri.parse('https://www.google.com/maps/@1,2')),
      isFalse,
    );
  });

  group('coordinatesFrom', () {
    test('reads lat, lng', () {
      expect(
        GoogleMapsLink.coordinatesFrom('25.2854473, 51.5310398'),
        const LatLng(25.2854473, 51.5310398),
      );
      expect(
        GoogleMapsLink.coordinatesFrom('-33.343092,+18.162681'),
        const LatLng(-33.343092, 18.162681),
      );
    });

    test('rejects text and out of range values', () {
      expect(GoogleMapsLink.coordinatesFrom('91, 10'), isNull);
      expect(GoogleMapsLink.coordinatesFrom('10, 181'), isNull);
      expect(GoogleMapsLink.coordinatesFrom('restaurant 25'), isNull);
    });
  });

  group('parse', () {
    test('place from the browser: the pin, not the map centre', () {
      final target = parse(
        'https://www.google.com/maps/place/Klaustor+Coworking+%26+Seminarraum/'
        '@51.4825388,11.9614988,17z/data=!3m1!4b1!4m6!3m5!1s0x47a66388d80334d7:'
        '0x21e6924e31c12a75!8m2!3d51.4825388!4d11.9640737!16s%2Fg%2F11ts9h8g30'
        '?entry=tts',
      );
      expect(target.latLng, const LatLng(51.4825388, 11.9640737));
      expect(target.name, 'Klaustor Coworking & Seminarraum');
    });

    test('Arabic place name without direction marks', () {
      final target = parse(
        'https://www.google.com/maps/place/%D8%AC%D8%A7%D9%85%D8%B9%D8%A9+'
        '%D8%A7%D9%84%D9%83%D9%88%D9%8A%D8%AA+%D9%83%D9%84%D9%8A%D8%A9+'
        '%D8%A7%D9%84%D8%B9%D9%84%D9%88%D9%85%E2%80%AD/@29.2555892,47.8959325,17z'
        '/data=!4m6!3m5!1s0x3fcf91369cf5a211:0x1ec9f5e97410be40!8m2'
        '!3d29.2544215!4d47.8955053!16s%2Fg%2F11h7vlmwk4?entry=tts',
      );
      expect(target.latLng, const LatLng(29.2544215, 47.8955053));
      expect(target.name, 'جامعة الكويت كلية العلوم');
    });

    test('dropped pin', () {
      final target = parse(
        'https://www.google.com/maps/search/-33.343092,+18.162681?entry=tts',
      );
      expect(target.latLng, const LatLng(-33.343092, 18.162681));
      expect(target.name, isNull);
    });

    test('dropped pin shared from the app', () {
      final target = parse(
        'https://www.google.com/maps/place/24.488861,54.372055/data=!4m6!3m5'
        '!1s0!7e2!8m2!3d24.4888609!4d54.3720547?utm_source=mstt_1&entry=gps',
      );
      expect(target.latLng, const LatLng(24.488861, 54.372055));
    });

    test('place shared from the app: name only', () {
      final target = parse(
        'https://www.google.com/maps/place/25+Whiting+Square,+Boston+PE21+9JW,+UK'
        '/data=!4m2!3m1!1s0x48780a4053230139:0x5ccd92239715c1dc'
        '?utm_source=mstt_1&entry=gps',
      );
      expect(target.latLng, isNull);
      expect(target.name, '25 Whiting Square, Boston PE21 9JW, UK');
    });

    test('Arabic place shared from the app: name only', () {
      final target = parse(
        'https://www.google.com/maps/place/Al+Nahrayn+Compony+-+75+4C+St+-+'
        '%D8%A7%D9%84%D9%83%D8%B1%D8%A7%D9%85%D8%A9+-+%D8%AF%D8%A8%D9%8A%E2%80%AD'
        '/data=!4m2!3m1!1s0x3e5f4300088919d1:0xc6f4e93c06cd809f?entry=gps',
      );
      expect(target.latLng, isNull);
      expect(target.name, 'Al Nahrayn Compony - 75 4C St - الكرامة - دبي');
    });

    test('q= with a place name and ftid', () {
      final target = parse(
        'https://maps.google.com/?q=Tadawa+Healthcare,+Maggie+Complex,+Ibn+Khaldoun'
        '+street,+2nd+floor+19,+Amman&ftid=0x151ca1a901ba8c4d:0xc83fd66b36885abd'
        '&entry=gps',
      );
      expect(target.latLng, isNull);
      expect(
        target.name,
        'Tadawa Healthcare, Maggie Complex, Ibn Khaldoun street, 2nd floor 19, Amman',
      );
    });

    test('q= with coordinates', () {
      expect(
        parse(
          'https://maps.google.com/?q=53.166175,158.420236&entry=gps',
        ).latLng,
        const LatLng(53.166175, 158.420236),
      );
    });

    test('the link the app saves for events', () {
      expect(
        parse(
          'https://www.google.com/maps/search/?api=1&query=25.2854473,51.5310398',
        ).latLng,
        const LatLng(25.2854473, 51.5310398),
      );
    });

    test('map view', () {
      expect(
        parse('https://www.google.com/maps/@37.509345,-121.9596665,12z').latLng,
        const LatLng(37.509345, -121.9596665),
      );
    });

    test('street view: the place pin', () {
      final target = parse(
        'https://www.google.com/maps/place/Hippocrates+Square/@36.4436489,'
        '28.2282899,3a,75y,90t/data=!3m8!1e2!3m6!1sCIHM0ogKEICAgIDJu8zrEg!2e10'
        '!3e12!7i3280!8i2464!4m7!3m6!1s0x149561e9e97c1889:0x301433c814edf1b7'
        '!8m2!3d36.4436489!4d28.2282899!10e5?entry=tts',
      );
      expect(target.latLng, const LatLng(36.4436489, 28.2282899));
      expect(target.name, 'Hippocrates Square');
    });

    test('directions to coordinates: the destination', () {
      final target = parse(
        'https://www.google.com/maps/dir/14.4763294,121.0418449/14.469511,'
        '121.034821/data=!4m10!4m9!1m1!4e1!1m1!4e1!2m3!1b1!2b1!3b1!3e0',
      );
      expect(target.latLng, const LatLng(14.469511, 121.034821));
    });

    test('directions to a place: its name, not the map centre', () {
      final target = parse(
        'https://www.google.com/maps/dir/University+of+Houston,+4800+Calhoun+Rd,'
        '+Houston,+TX+77004/The+Houston+Museum+of+Natural+Science/@29.7185116,'
        '-95.3835345,14z/am=t/data=!3m1!4b1!4m14!4m13!1m5!1m1!1s0x8640be5a8ebea199'
        ':0xc9f387eca8247e7!2m2!1d-95.3422334!2d29.7199489!3e0',
      );
      expect(target.latLng, isNull);
      expect(target.name, 'The Houston Museum of Natural Science');
    });

    test('old preview link with the place in the fragment', () {
      final target = parse(
        'https://www.google.com/maps/preview#!q=1017+Keeble+Ct%2C+San+Jose%2C+CA'
        '+95126&data=!4m15!2m14!1m13!1s0x808fcb5d006ba55f%3A0xd76408d13f211ebd'
        '!3m8!1m3!1d5106!2d-121.9103416!3d37.3306229!3m2!1i1440!2i1236!4f13.1'
        '!4m2!3d37.330785!4d-121.910406',
      );
      expect(target.latLng, const LatLng(37.330785, -121.910406));
      expect(target.name, '1017 Keeble Ct, San Jose, CA 95126');
    });

    test('saved lists and My Maps have no place', () {
      expect(
        parse(
          'https://www.google.com/maps/@/data=!4m3!11m2!2sf7qlAxgrSsuP9tEcf5cMdw!3e3',
        ).isEmpty,
        isTrue,
      );
      expect(
        parse(
          'https://www.google.com/maps/d/viewer?mid=1XDu_aM5NkJEVxvkybqLY9RkHf-q_NLT-',
        ).isEmpty,
        isTrue,
      );
    });
  });
}
