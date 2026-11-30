CXX = g++
CXXFLAGS = -std=c++17 -Wall -Wextra -MMD -MP
DEBUGFLAGS = -g -O0

SRCS = Cpu.cpp InstDecoder.cpp Control.cpp AluControl.cpp Alu.cpp Memory.cpp Main.cpp
OBJS = $(SRCS:.cpp=.o)
DEPS = $(OBJS:.o=.d)

simulator: $(OBJS)
	$(CXX) $(CXXFLAGS) $(OBJS) -o simulator

debug: CXXFLAGS += $(DEBUGFLAGS)
debug: clean simulator

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

-include $(DEPS)

clean:
	rm -f $(OBJS) $(DEPS) simulator

.PHONY: debug clean