.PHONY: build test verify backend-build backend-test frontend-verify clean

build: backend-build

backend-build:
	$(MAKE) -C backend all

backend-test:
	$(MAKE) -C backend test

frontend-verify:
	cd frontend && flutter pub get && flutter analyze && flutter test

test: backend-test

verify: backend-test
	./backend/build/checkiva_server.exe --self-test

clean:
	$(MAKE) -C backend clean
