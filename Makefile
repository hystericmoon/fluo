.PHONY: check analyze test mac apk dmg clean

check:
	flutter analyze
	flutter test --reporter=compact

analyze:
	flutter analyze

test:
	flutter test --reporter=compact

mac:
	flutter run -d macos

apk:
	flutter build apk --debug

dmg:
	./tool/make_dmg.sh

clean:
	flutter clean
	rm -rf android/.gradle android/.kotlin android/build
