CXX = c++
CFLAGS = -Wall -Wextra -Werror -std=c++98
NAME = btc

SRCS =  main.cpp \
		BitcoinExchange.cpp

OBJTS = ${SRCS:.cpp=.o}

%.o : %.cpp
	${CXX} ${CFLAGS} -c $< -o $@

all : ${NAME}

${NAME} : ${OBJTS}
	${CXX} ${CFLAGS} ${OBJTS} -o ${NAME}

clean :
	rm -rf ${OBJTS}

fclean : clean
	rm -rf ${NAME}

re : fclean all

.PHONY : all fclean clean re
