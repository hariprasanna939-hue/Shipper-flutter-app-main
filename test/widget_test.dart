import 'dart:io';
import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shipper_app/main.dart';
import 'package:shipper_app/screens/chat_booking_screen.dart';
import 'package:shipper_app/screens/booking_recommendation_screen.dart';
import 'package:shipper_app/screens/live_tracking_screen.dart';
import 'package:shipper_app/screens/driver_dashboard_screen.dart';
import 'package:shipper_app/screens/warehouse_dashboard_screen.dart';
import 'package:shipper_app/screens/operations_timeline_screen.dart';
import 'package:shipper_app/screens/delivery_completion_screen.dart';

void main() {
  setUpAll(() {
    HttpOverrides.global = TestHttpOverrides();
  });

  testWidgets('App loads and renders all screens', (WidgetTester tester) async {
    await tester.pumpWidget(const RailSyncApp());
    await tester.pumpAndSettle();

    // Verify first screen
    expect(find.byType(ChatBookingScreen), findsOneWidget);

    // Tap second tab (Match)
    await tester.tap(find.byIcon(Icons.recommend));
    await tester.pumpAndSettle();
    expect(find.byType(BookingRecommendationScreen), findsOneWidget);

    // Tap third tab (Track)
    await tester.tap(find.byIcon(Icons.location_on_outlined));
    await tester.pumpAndSettle();
    expect(find.byType(LiveTrackingScreen), findsOneWidget);

    // Tap fourth tab (Driver)
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.byType(DriverDashboardScreen), findsOneWidget);

    // Tap fifth tab (Warehouse)
    await tester.tap(find.byIcon(Icons.warehouse_outlined));
    await tester.pumpAndSettle();
    expect(find.byType(WarehouseDashboardScreen), findsOneWidget);

    // Tap sixth tab (Timeline)
    await tester.tap(find.byIcon(Icons.timeline));
    await tester.pumpAndSettle();
    expect(find.byType(OperationsTimelineScreen), findsOneWidget);

    // Tap seventh tab (Done)
    await tester.tap(find.byIcon(Icons.check_circle_outline));
    await tester.pumpAndSettle();
    expect(find.byType(DeliveryCompletionScreen), findsOneWidget);
  });
}

class TestHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return _MockHttpClient();
  }
}

class _MockHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getUrl ||
        invocation.memberName == #get ||
        invocation.memberName == #openUrl ||
        invocation.memberName == #open) {
      return Future.value(_MockHttpClientRequest());
    }
    return null;
  }
}

class _MockHttpClientRequest implements HttpClientRequest {
  @override
  final HttpHeaders headers = _MockHttpHeaders();

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #close) {
      return Future.value(_MockHttpClientResponse());
    }
    if (invocation.memberName == #done) {
      return Future.value(_MockHttpClientResponse());
    }
    return null;
  }
}

class _MockHttpHeaders implements HttpHeaders {
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _MockHttpClientResponse extends Stream<List<int>> implements HttpClientResponse {
  static const List<int> _transparentImage = [
    0x47, 0x49, 0x46, 0x38, 0x39, 0x61, 0x01, 0x00, 0x01, 0x00, 0x80, 0x00,
    0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0x21, 0xf9, 0x04, 0x01, 0x00,
    0x00, 0x00, 0x00, 0x2c, 0x00, 0x00, 0x00, 0x00, 0x01, 0x00, 0x01, 0x00,
    0x00, 0x02, 0x01, 0x44, 0x00, 0x3b
  ];

  @override
  int get statusCode => 200;

  @override
  int get contentLength => _transparentImage.length;

  @override
  final HttpHeaders headers = _MockHttpHeaders();

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return Stream<List<int>>.fromIterable([_transparentImage]).listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #compressionState) {
      return HttpClientResponseCompressionState.notCompressed;
    }
    return null;
  }
}
