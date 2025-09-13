.PHONY: test clean
CFLAGS = -std=c++17 -O2 -g
LDFLAGS = -lglfw -lvulkan -ldl -lpthread -lX11 -lXxf86vm -lXrandr -lXi
Engine: src/main.cpp
	g++ $(CFLAGS) -o bin/Engine src/main.cpp $(LDFLAGS)

test: Engine
	./bin/Engine

clean:
	rm -f bin/Engine
