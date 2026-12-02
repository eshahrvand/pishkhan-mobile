import '../../../../../support/snackbar_test_support.dart';

import 'package:pishkhan_mobile/features/auth/presentation/login/widgets/auth_services_sheet.dart';
import 'package:pishkhan_mobile/core/config/constant.dart';

import 'dart:async';

import 'package:pishkhan_mobile/core/result/result.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';
import 'package:pishkhan_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:pishkhan_mobile/features/auth/domain/entities/login_identity.dart';

import '../../../../../support/auth_test_dependencies.dart';

import 'package:pishkhan_mobile/core/di/injection_container.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../../../../support/auth_ui_finders.dart';
import '../../../../../support/router_test_app.dart';

import 'dart:io';
import 'dart:ui' as ui;

import 'package:avp_ui/avp_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/screens/auth_screen.dart';
import 'package:pishkhan_mobile/features/auth/presentation/login/cubit/auth_cubit.dart';
import 'package:pishkhan_mobile/generated/l10n.dart';

const previewKey = Key('auth_preview');

void main() {
  setUp(configureAuthTestDependencies);
  tearDown(() => getIt.reset());
  setUpAll(() async {
    final fonts = FontLoader(AppTypography.defaultFontFamily);
    for (final weight in ['Regular', 'Medium', 'DemiBold', 'Bold']) {
      fonts.addFont(
        rootBundle.load(
          'packages/avp_ui/assets/fonts/IRANYekanXFaNum-$weight.ttf',
        ),
      );
    }
    await fonts.load();
  });

  Future<AuthCubit> mount(
    WidgetTester tester, {
    AuthState state = const AuthState.initial(),
    bool keyboard = true,
    VoidCallback? onAuthenticated,
    ValueChanged<String>? onGuestServiceRequested,
  }) async {
    tester.view.physicalSize = const Size(375, 814);
    tester.view.devicePixelRatio = 1;
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 40);
    tester.view.padding = FakeViewPadding(top: 24, bottom: keyboard ? 0 : 40);
    tester.view.viewInsets = FakeViewPadding(bottom: keyboard ? 315 : 0);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      RepaintBoundary(
        key: previewKey,
        child: TestRouterApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          locale: const Locale('fa'),
          supportedLocales: S.delegate.supportedLocales,
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          builder: (context, child) =>
              Directionality(textDirection: TextDirection.rtl, child: child!),
          home: AuthScreen(
            initialState: state,
            onAuthenticated: onAuthenticated,
            onGuestServiceRequested: onGuestServiceRequested,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      final context = tester.element(find.byType(AuthScreen));
      await precacheImage(
        const AssetImage('${AppConstants.baseImage}auth_background.png'),
        context,
      );
      await precacheImage(
        const AssetImage('${AppConstants.baseImage}auth_captcha.png'),
        context,
      );
    });
    await tester.pumpAndSettle();
    final cubit = tester
        .element(find.byType(BlocBuilder<AuthCubit, AuthState>).first)
        .read<AuthCubit>();
    if (state.captcha.isNotEmpty) {
      cubit.updateCaptcha(state.captcha);
      await tester.pumpAndSettle();
    }
    return cubit;
  }

  Future<void> preview(
    WidgetTester tester,
    String name, {
    bool keyboard = true,
  }) async {
    if (Platform.environment['UPDATE_LOGIN_PREVIEWS'] != '1') return;
    await tester.runAsync(() async {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(previewKey),
      );
      final full = await boundary.toImage(pixelRatio: 1);
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      final height = keyboard ? 475 : 750;
      canvas.drawImageRect(
        full,
        Rect.fromLTWH(0, 24, 375, height.toDouble()),
        Rect.fromLTWH(0, 0, 375, height.toDouble()),
        Paint(),
      );
      final picture = recorder.endRecording();
      final image = await picture.toImage(375, height);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final directory = Directory('build/previews/login');
      await directory.create(recursive: true);
      await File('${directory.path}/$name.png')
          .writeAsBytes(bytes!.buffer.asUint8List());
      image.dispose();
      full.dispose();
      picture.dispose();
    });
  }

  const filled = AuthState.initial(
    nationalId: '0081234562',
    phoneNumber: '09121127934',
    captcha: '011759',
    canRequestOtp: true,
    isNationalIdValid: true,
    isPhoneNumberValid: true,
    isCaptchaValid: true,
    maskedPhone: '0912*******34',
  );
  final loginOtp = filled.copyWith(
    step: AuthStep.loginOtp,
    remainingSeconds: 60,
    challenge: testOtpChallenge,
  );
  final changePhone = filled.copyWith(step: AuthStep.changePhone);
  final changePhoneOtp = changePhone.copyWith(
    step: AuthStep.changePhoneOtp,
    remainingSeconds: 60,
    challenge: testOtpChallenge,
  );
  final cases = <(String, AuthState)>[
    ('phase1-empty', const AuthState.initial()),
    ('phase1-filled', filled),
    ('phase1-wait-otp', loginOtp),
    (
      'phase1-enter-otp',
      loginOtp.copyWith(otp: '234567', canSubmitLogin: true),
    ),
    ('phase3-empty', const AuthState.initial(step: AuthStep.changePhone)),
    ('phase3-filled', changePhone),
    ('phase3-wait-otp', changePhoneOtp),
    (
      'phase3-enter-otp',
      changePhoneOtp.copyWith(otp: '234567', canSubmitLogin: true),
    ),
  ];

  testWidgets(
    'valid identity input advances focus without submitting or moving the fields',
    (tester) async {
      await mount(tester, keyboard: false);
      EditableText editable(String name) => tester.widget<EditableText>(
        find.descendant(
          of: authControl(tester, name),
          matching: find.byType(EditableText),
        ),
      );
      final national = authControl(tester, 'login-national-id');
      final phone = authControl(tester, 'login-phone');
      final captcha = authControl(tester, 'login-captcha');
      await tester.enterText(national, '008123456');
      await tester.pump();
      expect(editable('login-national-id').focusNode.hasFocus, isTrue);
      await tester.enterText(national, '0081234562');
      await tester.pump();
      expect(editable('login-phone').focusNode.hasFocus, isTrue);
      await tester.enterText(phone, '0912123456');
      await tester.pump();
      expect(editable('login-phone').focusNode.hasFocus, isTrue);
      await tester.enterText(phone, '09121234567');
      await tester.pump();
      expect(editable('login-captcha').focusNode.hasFocus, isTrue);
      await tester.enterText(captcha, '123456');
      await tester.pump();
      expect(editable('login-captcha').focusNode.hasFocus, isTrue);
      expect((getIt<AuthRepository>() as FakeAuthRepository).otpCalls, 0);
    },
  );

  for (final (name, state) in cases) {
    testWidgets('$name matches the frame layout and available actions', (
      tester,
    ) async {
      final priorShadowSetting = debugDisableShadows;
      debugDisableShadows = false;
      addTearDown(() => debugDisableShadows = priorShadowSetting);
      var submitted = false;
      await mount(
        tester,
        state: state,
        onAuthenticated: () => submitted = true,
      );
      expect(tester.takeException(), isNull);
      for (final input in tester.widgetList<TextField>(
        find.byType(TextField),
      )) {
        expect(input.textDirection, TextDirection.rtl);
        expect(input.textAlign, TextAlign.start);
      }
      expect(tester.getTopLeft(authControl(tester, 'auth_menu_button')).dy, 28);
      if (state.step == AuthStep.loginOtp ||
          state.step == AuthStep.changePhoneOtp) {
        expect(find.text('کد ارسال شد.'), findsOneWidget);
        final submit = authControl(tester, 'submit_otp_button');
        expect(tester.getSize(submit).height, 44);
        expect(tester.getTopLeft(submit).dy, 248);
        final otp = authControl(tester, '${state.step.name}-otp');
        expect(tester.getSize(otp).width, 188);
        expect(tester.getTopLeft(otp).dy, 180);
        await preview(tester, name);
        await tester.tap(submit);
        await tester.pump();
        expect(submitted, name.endsWith('enter-otp'));
      } else {
        final nationalId = authControl(
          tester,
          '${state.step.name}-national-id',
        );
        expect(tester.getSize(nationalId).height, 44);
        expect(
          tester.getTopLeft(nationalId).dy,
          (state.step == AuthStep.changePhone ||
                  state.step == AuthStep.changePhoneOtp)
              ? 200
              : 180,
        );
        expect(
          tester.getSize(authControl(tester, 'auth_captcha_image')).width,
          148,
        );
        final submit = authControl(tester, 'request_otp_button');
        expect(tester.getSize(submit).height, 40);
        expect(
          tester.getTopLeft(submit).dy,
          (state.step == AuthStep.changePhone ||
                  state.step == AuthStep.changePhoneOtp)
              ? 456
              : 412,
        );
        await preview(tester, name);
      }
      debugDisableShadows = priorShadowSetting;
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets(
    'phase2 guest sheet matches the layout and forwards service selections',
    (tester) async {
      final priorShadowSetting = debugDisableShadows;
      debugDisableShadows = false;
      addTearDown(() => debugDisableShadows = priorShadowSetting);
      String? selected;
      await mount(
        tester,
        keyboard: false,
        onGuestServiceRequested: (id) => selected = id,
      );
      await tester.tap(authControl(tester, 'auth_menu_button'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final sheet = authControl(tester, 'auth_services_sheet');
      expect(tester.getTopLeft(sheet).dy, 246);
      expect(tester.getSize(sheet).height, 528);
      expect(find.text('نکات امنیتی'), findsOneWidget);
      expect(find.text('راهنمای بروزرسانی'), findsOneWidget);
      await preview(tester, 'phase2-guest-services', keyboard: false);
      await tester.tap(find.text('گزارش تمکن'));
      await tester.pumpAndSettle();
      expect(selected, 'deposits.assetReport');
      expect(authControl(tester, 'auth_services_sheet'), findsNothing);
      debugDisableShadows = priorShadowSetting;
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('OTP request loading blocks repeat taps, edits and Back', (
    tester,
  ) async {
    final repository = getIt<AuthRepository>() as FakeAuthRepository;
    repository.otpResponse = Completer<Result<LoginOtpChallenge>>();
    final cubit = await mount(tester, state: filled, keyboard: false);
    await tester.tap(authControl(tester, 'request_otp_button'));
    await tester.pump();
    expect(
      tester
          .widget<AppButton>(authControl(tester, 'request_otp_button'))
          .isLoading,
      isTrue,
    );
    final refresh = tester.widget<AppButton>(
      find.byWidgetPredicate(
        (widget) =>
            widget is AppButton && widget.tooltip == S.current.refreshCaptcha,
      ),
    );
    expect(refresh.isLoading, isFalse);
    expect(refresh.isActive, isFalse);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is AppButton && widget.isLoading,
      ),
      findsOneWidget,
    );
    expect(
      tester
          .widget<AppTextField>(authControl(tester, 'login-national-id'))
          .enabled,
      isFalse,
    );
    await tester.tap(authControl(tester, 'request_otp_button'));
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(repository.otpCalls, 1);
    expect(
      tester
          .widget<PopScope>(
            find.byWidgetPredicate((widget) => widget is PopScope).first,
          )
          .canPop,
      isFalse,
    );
    expect(cubit.state.step, AuthStep.login);
    repository.otpResponse!.complete(const Success(testOtpChallenge));
    await tester.pumpAndSettle();
    expect(cubit.state.step, AuthStep.loginOtp);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'CAPTCHA refresh blocks Back until the new image/session arrives',
    (tester) async {
      final repository = getIt<AuthRepository>() as FakeAuthRepository;
      final cubit = await mount(tester, state: filled, keyboard: false);
      final captcha = cubit.state.captchaImage!;
      repository.captchaResponse = Completer();
      final refresh = find.byWidgetPredicate(
        (widget) =>
            widget is AppButton && widget.tooltip == S.current.refreshCaptcha,
      );
      await tester.tap(refresh);
      await tester.pump();
      expect(cubit.state.captchaImage, isNull);
      expect(cubit.state.canRequestOtp, isFalse);
      expect(
        tester
            .widget<PopScope>(
              find.byWidgetPredicate((widget) => widget is PopScope).first,
            )
            .canPop,
        isFalse,
      );
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(cubit.state.step, AuthStep.login);
      expect(repository.captchaCalls, 2);
      repository.captchaResponse!.complete(Success(captcha));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<PopScope>(
              find.byWidgetPredicate((widget) => widget is PopScope).first,
            )
            .canPop,
        isTrue,
      );
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'initial CAPTCHA failure reaches the message listener and refresh recovers',
    (tester) async {
      final repository = getIt<AuthRepository>() as FakeAuthRepository;
      repository.captchaFailure = const DataFailure('network.connection');
      final cubit = await mount(tester, keyboard: false);
      expect(find.byType(AvpSnackBar), findsOneWidget);
      expect(
        tester.widget<AvpSnackBar>(find.byType(AvpSnackBar)).type,
        AvpSnackBarType.error,
      );
      expect(
        find.text('ارتباط با سرور برقرار نشد. دوباره تلاش کنید.'),
        findsOneWidget,
      );
      await dismissAvpSnackBar(tester);
      await tester.pumpAndSettle();

      repository.captchaFailure = null;
      await tester.tap(
        find.byWidgetPredicate(
          (widget) =>
              widget is AppButton && widget.tooltip == S.current.refreshCaptcha,
        ),
      );
      await tester.pumpAndSettle();
      expect(cubit.state.failure, isNull);
      expect(
        cubit.state.message,
        'ارتباط با سرور برقرار نشد. دوباره تلاش کنید.',
      );
      expect(cubit.state.captchaImage, isNotNull);
      expect(find.byType(AvpSnackBar), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'verification loading blocks duplicates and failure permits retry',
    (tester) async {
      final repository = getIt<AuthRepository>() as FakeAuthRepository;
      repository.loginResponse = Completer<Result<AuthenticatedCustomer>>();
      var completed = 0;
      final cubit = await mount(
        tester,
        state: loginOtp,
        keyboard: false,
        onAuthenticated: () => completed++,
      );
      final otp = find.descendant(
        of: authControl(tester, 'loginOtp-otp'),
        matching: find.byType(TextField),
      );
      await tester.enterText(otp, '123456');
      await tester.pumpAndSettle();
      await tester.tap(authControl(tester, 'submit_otp_button'));
      await tester.pump();
      expect(
        tester
            .widget<AppTextField>(authControl(tester, 'loginOtp-otp'))
            .enabled,
        isFalse,
      );
      await tester.tap(authControl(tester, 'submit_otp_button'));
      await tester.pump();
      expect(repository.loginCalls, 1);
      expect(completed, 0);
      expect(
        tester
            .widget<AppButton>(authControl(tester, 'otp_timer_button'))
            .isLoading,
        isFalse,
      );
      expect(
        tester
            .widget<AppButton>(authControl(tester, 'otp_timer_button'))
            .isActive,
        isFalse,
      );
      expect(
        find.byWidgetPredicate(
          (widget) => widget is AppButton && widget.isLoading,
        ),
        findsOneWidget,
      );
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(cubit.state.step, AuthStep.loginOtp);
      repository.loginResponse!.complete(
        const Err(DataFailure('auth.otp_rejected')),
      );
      await tester.pumpAndSettle();
      expect(find.text(S.current.authOtpRejected), findsOneWidget);
      expect(completed, 0);
      await dismissAvpSnackBar(tester);
      await tester.pumpAndSettle();
      repository.loginResponse = null;
      await tester.tap(authControl(tester, 'submit_otp_button'));
      await tester.pumpAndSettle();
      expect(completed, 1);
      expect(
        cubit.state.message,
        'رمز تأیید صحیح نیست یا اعتبار آن تمام شده است.',
      );
      expect(find.byType(AvpSnackBar), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('unconnected change-phone keeps its existing inline feedback', (
    tester,
  ) async {
    final repository = getIt<AuthRepository>() as FakeAuthRepository;
    final cubit = await mount(tester, state: changePhone, keyboard: false);
    await tester.tap(authControl(tester, 'request_otp_button'));
    await tester.pumpAndSettle();
    expect(repository.otpCalls, 0);
    expect(cubit.state.message, isNull);
    expect(cubit.state.effect, isNull);
    expect(find.byType(AvpSnackBar), findsNothing);
    expect(find.text(S.current.authChangePhoneUnavailable), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets(
    'guest inline feedback replaces an old API message and refresh dismisses it',
    (tester) async {
      final repository = getIt<AuthRepository>() as FakeAuthRepository;
      final cubit = await mount(tester, state: changePhone, keyboard: false);
      repository.captchaFailure = const DataFailure('network.connection');
      await cubit.fetchCaptcha();
      await tester.pumpAndSettle();
      expect(find.byType(AvpSnackBar), findsOneWidget);
      await dismissAvpSnackBar(tester);
      await tester.pumpAndSettle();

      repository.captchaFailure = null;
      await cubit.fetchCaptcha();
      cubit.updateCaptcha('123456');
      await tester.pumpAndSettle();
      expect(
        cubit.state.message,
        'ارتباط با سرور برقرار نشد. دوباره تلاش کنید.',
      );
      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(repository.otpCalls, 0);
      expect(cubit.state.message, isNull);
      expect(find.byType(AvpSnackBar), findsNothing);
      expect(find.text(S.current.authChangePhoneUnavailable), findsOneWidget);

      await cubit.fetchCaptcha();
      await tester.pumpAndSettle();
      expect(find.text(S.current.authChangePhoneUnavailable), findsNothing);
      expect(find.byType(AvpSnackBar), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'request messages are shown once per event, including identical retries',
    (tester) async {
      final repository = getIt<AuthRepository>() as FakeAuthRepository;
      repository.otpFailure = const DataFailure('auth.wrong_captcha');
      final cubit = await mount(tester, state: filled, keyboard: false);

      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(find.byType(AvpSnackBar), findsOneWidget);
      expect(find.text('کد امنیتی اشتباه است.'), findsOneWidget);

      await dismissAvpSnackBar(tester);
      await tester.pumpAndSettle();
      await tester.tap(authControl(tester, 'auth_menu_button'));
      await tester.pumpAndSettle();
      expect(find.byType(AuthServicesSheet), findsOneWidget);
      expect(cubit.state.message, 'کد امنیتی اشتباه است.');
      expect(find.byType(AvpSnackBar), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(AuthServicesSheet), findsNothing);

      cubit.updateCaptcha('654321');
      await tester.pumpAndSettle();
      expect(find.byType(AvpSnackBar), findsNothing);

      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(find.byType(AvpSnackBar), findsOneWidget);
      expect(find.text('کد امنیتی اشتباه است.'), findsOneWidget);

      await dismissAvpSnackBar(tester);
      repository.otpFailure = null;
      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(cubit.state.step, AuthStep.loginOtp);
      await tester.pump(const Duration(seconds: 2));
      expect(find.byType(AvpSnackBar), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'identity errors appear from the first digit and clear on valid input',
    (tester) async {
      final cubit = await mount(tester, keyboard: false);
      final national = find.descendant(
        of: authControl(tester, 'login-national-id'),
        matching: find.byType(TextField),
      );
      final phone = find.descendant(
        of: authControl(tester, 'login-phone'),
        matching: find.byType(TextField),
      );
      expect(cubit.state.isNationalIdError, isFalse);
      expect(cubit.state.isPhoneNumberError, isFalse);

      await tester.enterText(national, '۰');
      await tester.pump();
      expect(cubit.state.isNationalIdError, isTrue);
      expect(find.text(S.current.authInvalidNationalId), findsOneWidget);
      await tester.enterText(national, '۰۰۸۱۲۳۴۵۶۲');
      await tester.pump();
      expect(cubit.state.isNationalIdError, isFalse);
      expect(find.text(S.current.authInvalidNationalId), findsNothing);

      await tester.enterText(phone, '۰');
      await tester.pump();
      expect(cubit.state.isPhoneNumberError, isTrue);
      expect(find.text(S.current.authInvalidPhone), findsOneWidget);
      await tester.enterText(phone, '۰۹۱۲۱۱۲۷۹۳۴');
      await tester.pump();
      expect(cubit.state.isPhoneNumberError, isFalse);
      expect(find.text(S.current.authInvalidPhone), findsNothing);
      await tester.enterText(phone, '۰۹');
      await tester.pump();
      expect(cubit.state.isPhoneNumberError, isTrue);
      expect(find.text(S.current.authInvalidPhone), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets(
    'normalizes Persian input, validates submission and preserves fields on back',
    (tester) async {
      final cubit = await mount(tester);
      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(
        [
          cubit.state.isNationalIdError,
          cubit.state.isPhoneNumberError,
          cubit.state.isCaptchaError,
        ],
        [false, false, false],
      );
      for (final (field, value) in [
        ('national-id', '۰۰۸۱۲۳۴۵۶۲'),
        ('phone', '۰۹۱۲۱۱۲۷۹۳۴'),
        ('captcha', '۰۱۱۷۵۹'),
      ]) {
        final finder = find.descendant(
          of: authControl(tester, 'login-$field'),
          matching: find.byType(TextField),
        );
        await tester.ensureVisible(finder);
        await tester.enterText(finder, value);
      }
      await tester.pumpAndSettle();
      expect(cubit.state.nationalId, '0081234562');
      expect(
        [
          cubit.state.isNationalIdError,
          cubit.state.isPhoneNumberError,
          cubit.state.isCaptchaError,
        ],
        [false, false, false],
      );
      await tester.ensureVisible(authControl(tester, 'request_otp_button'));
      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(cubit.state.step, AuthStep.loginOtp);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(cubit.state.step, AuthStep.login);
      expect(find.text('0081234562'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  for (final changePhone in [false, true]) {
    testWidgets(
      'request OTP requires valid identity and complete captcha (changePhone: $changePhone)',
      (tester) async {
        final cubit = await mount(
          tester,
          keyboard: false,
          state: changePhone
              ? const AuthState.initial(step: AuthStep.changePhone)
              : const AuthState.initial(),
        );
        final step = changePhone ? 'changePhone' : 'login';
        final button = authControl(tester, 'request_otp_button');
        Finder input(String field) => find.descendant(
          of: authControl(tester, '$step-$field'),
          matching: find.byType(TextField),
        );
        void expectActive(bool active) {
          expect(tester.widget<AppButton>(button).isActive, active);
          expect(
            tester
                .widget<InkWell>(
                  find.descendant(of: button, matching: find.byType(InkWell)),
                )
                .onTap,
            active ? isNotNull : isNull,
          );
        }

        expectActive(false);
        await tester.tap(button);
        await tester.pump();
        expect(
          cubit.state.step,
          changePhone ? AuthStep.changePhone : AuthStep.login,
        );
        expect(cubit.state.isNationalIdError, isFalse);

        await tester.enterText(input('captcha'), '۱۲۳۴۵');
        await tester.enterText(input('national-id'), '۰۰۸۱۲۳۴۵۶۲');
        await tester.enterText(input('phone'), '۰۹۱۲۱۱۲۷۹۳۴');
        await tester.pump();
        expectActive(false);

        await tester.enterText(input('captcha'), '۱۲۳۴۵۶');
        await tester.pump();
        expectActive(true);

        await tester.enterText(input('national-id'), '۰۰۸۱۲۳۴۵۶۳');
        await tester.pump();
        expectActive(false);
        await tester.enterText(input('national-id'), '۰۰۸۱۲۳۴۵۶۲');
        await tester.pump();
        expectActive(true);

        await tester.enterText(input('phone'), '۰۸۱۲۱۱۲۷۹۳۴');
        await tester.pump();
        expectActive(false);
        await tester.enterText(input('phone'), '۰۹۱۲۱۱۲۷۹۳۴');
        await tester.pump();
        expectActive(true);

        await cubit.fetchCaptcha();
        await tester.pump();
        expectActive(false);
        expect(cubit.state.captcha, isEmpty);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }

  testWidgets('keyboard submission respects identity eligibility', (
    tester,
  ) async {
    final cubit = await mount(tester, keyboard: false);
    final captcha = find.descendant(
      of: authControl(tester, 'login-captcha'),
      matching: find.byType(TextField),
    );
    await tester.enterText(captcha, '123456');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(cubit.state.step, AuthStep.login);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('OTP timer displays minutes and seconds from remaining state', (
    tester,
  ) async {
    for (final (seconds, label) in [
      (125, '02:05'),
      (60, '01:00'),
      (59, '00:59'),
      (1, '00:01'),
    ]) {
      await mount(tester, state: loginOtp.copyWith(remainingSeconds: seconds));
      expect(
        tester.widget<AppButton>(authControl(tester, 'otp_timer_button')).label,
        label,
      );
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets(
    'expiry disables keyboard submission and Back cancels the timer',
    (tester) async {
      final cubit = await mount(tester, state: filled, keyboard: false);
      expect(cubit.state.canRequestOtp, isTrue);
      await tester.tap(authControl(tester, 'request_otp_button'));
      await tester.pumpAndSettle();
      expect(cubit.state.step, AuthStep.loginOtp);
      final otp = find.descendant(
        of: authControl(tester, 'loginOtp-otp'),
        matching: find.byType(TextField),
      );
      await tester.enterText(otp, '123456');
      await tester.pump();
      expect(cubit.state.canSubmitLogin, isTrue);
      await tester.pump(const Duration(seconds: 60));
      expect(cubit.state.remainingSeconds, 0);
      expect(cubit.state.canSubmitLogin, isFalse);
      expect(cubit.state.canResendOtp, isTrue);
      expect(
        tester
            .widget<AppButton>(authControl(tester, 'submit_otp_button'))
            .isActive,
        isFalse,
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(cubit.state.effect, isNot(isA<AuthCompleted>()));
      await tester.tap(authControl(tester, 'otp_timer_button'));
      await tester.pump();
      expect(cubit.state.step, AuthStep.login);
      expect(cubit.state.remainingSeconds, 0);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(cubit.state.step, AuthStep.login);
      final identityState = cubit.state;
      await tester.pump(const Duration(seconds: 61));
      expect(cubit.state, identityState);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('successful keyboard login disables input and repeat taps', (
    tester,
  ) async {
    var completed = 0;
    await mount(
      tester,
      state: loginOtp,
      keyboard: false,
      onAuthenticated: () => completed++,
    );
    final otp = find.descendant(
      of: authControl(tester, 'loginOtp-otp'),
      matching: find.byType(TextField),
    );
    await tester.enterText(otp, '123456');
    await tester.pump();
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(completed, 1);
    final input = tester.widget<AppTextField>(
      authControl(tester, 'loginOtp-otp'),
    );
    expect(input.enabled, isFalse);
    expect(input.onSubmitted, isNull);
    await tester.tap(authControl(tester, 'submit_otp_button'));
    await tester.pump();
    expect(completed, 1);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('expired OTP returns to identity and fetches a fresh CAPTCHA', (
    tester,
  ) async {
    final cubit = await mount(
      tester,
      state: loginOtp.copyWith(
        otp: '234567',
        isOtpValid: true,
        remainingSeconds: 0,
        canResendOtp: true,
      ),
    );
    expect(
      tester
          .widget<AppButton>(authControl(tester, 'submit_otp_button'))
          .isActive,
      isFalse,
    );
    await tester.tap(authControl(tester, 'otp_timer_button'));
    await tester.pumpAndSettle();
    expect(cubit.state.step, AuthStep.login);
    expect(cubit.state.otp, isEmpty);
    expect(cubit.state.captcha, isEmpty);
    expect(cubit.state.challenge, isNull);
    expect(cubit.state.remainingSeconds, 0);
    expect(cubit.state.canRequestOtp, isFalse);
    expect(find.text('09121127934'), findsOneWidget);
    expect(find.text('0081234562'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets(
    'small viewports keep the phone form and last guest service reachable',
    (tester) async {
      String? selected;
      await mount(
        tester,
        keyboard: false,
        state: const AuthState.initial(step: AuthStep.changePhone),
        onGuestServiceRequested: (id) => selected = id,
      );
      tester.view.physicalSize = const Size(320, 480);
      await tester.pumpAndSettle();
      await tester.ensureVisible(authControl(tester, 'request_otp_button'));
      expect(tester.takeException(), isNull);
      await tester.tap(authControl(tester, 'auth_menu_button'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text('نکات امنیتی'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('نکات امنیتی'));
      await tester.pumpAndSettle();
      expect(selected, 'links.security');
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
