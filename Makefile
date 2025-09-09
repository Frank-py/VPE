.PHONY: test clean
CFLAGS = -std=c++17 -O2 -g
LDFLAGS = -lglfw -lvulkan -ldl -lpthread -lX11 -lXxf86vm -lXrandr -lXi
Engine: main.cpp
	g++ $(CFLAGS) -o Engine main.cpp $(LDFLAGS)

test: Engine
	./Engine

clean:
	rm -f Engine
