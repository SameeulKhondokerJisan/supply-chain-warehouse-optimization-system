CC ?= cc
CFLAGS ?= -std=c11 -O2 -Wall -Wextra -Wpedantic
TARGET = supply_chain_system
SRC = supply_chain_system.c

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $@ $(SRC) -lm

run: $(TARGET)
	./$(TARGET)

test: $(TARGET)
	sh tests/smoke_test.sh ./$(TARGET)

clean:
	rm -f $(TARGET)

.PHONY: run test clean
