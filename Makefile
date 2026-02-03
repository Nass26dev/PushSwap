# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nyousfi <nyousfi@student.42.fr>            +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2024/12/12 17:20:57 by nass              #+#    #+#              #
#    Updated: 2026/02/03 16:51:48 by nyousfi          ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = push_swap
BONUS_NAME = checker

CC = cc
CFLAGS = -Wall -Werror -Wextra -MMD -MP
SRCS = srcs/push_swap/creation/create_stack.c \
			srcs/push_swap/creation/error.c \
			srcs/push_swap/creation/free_launcher_one_arg.c \
			srcs/push_swap/creation/free_launcher.c \
			srcs/push_swap/creation/init_b.c \
			srcs/push_swap/creation/launcher.c \
			srcs/push_swap/rules/push.c \
			srcs/push_swap/rules/reverse_rotate.c \
			srcs/push_swap/rules/rotate.c \
			srcs/push_swap/rules/swap.c \
			srcs/push_swap/sort_cpy/rules_ww/push_ww.c \
			srcs/push_swap/sort_cpy/rules_ww/reverse_rotate_ww.c \
			srcs/push_swap/sort_cpy/rules_ww/rotate_ww.c \
			srcs/push_swap/sort_cpy/rules_ww/swap_ww.c \
			srcs/push_swap/sort_cpy/do_rotations_ww.c \
			srcs/push_swap/sort_cpy/sort_cpy.c \
			srcs/push_swap/utils/cost.c \
			srcs/push_swap/utils/find.c \
			srcs/push_swap/utils/find2.c \
			srcs/push_swap/utils/ft_split.c \
			srcs/push_swap/utils/verification.c \
			srcs/push_swap/do_rotations.c \
			srcs/push_swap/driver.c \
			srcs/push_swap/sort.c

BONUS = srcs/checker/create_stack.c \
			srcs/checker/driver.c \
			srcs/checker/error.c \
			srcs/checker/launcher.c \
			srcs/checker/gnl/get_next_line.c \
			srcs/checker/gnl/get_next_line_utils.c \
			srcs/checker/verification.c \
			srcs/checker/ft_split.c \
			srcs/checker/init_b.c \
			srcs/checker/free_launcher_one_arg.c \
			srcs/checker/free_launcher.c \
			srcs/checker/rules/push.c \
			srcs/checker/rules/reverse_rotate.c \
			srcs/checker/rules/rotate.c \
			srcs/checker/rules/swap.c

MAKEDIR = .make
OBJDIR = .make/objs
DEPDIR = .make/deps
BONUS_OBJDIR = .make/bonus_objs
BONUS_DEPDIR = .make/bonus_deps

OBJS = $(patsubst srcs/%.c,$(OBJDIR)/%.o,$(SRCS))
DEPS = $(patsubst srcs/%.c,$(DEPDIR)/%.d,$(SRCS))
BONUS_OBJS = $(patsubst srcs/%.c,$(BONUS_OBJDIR)/%.o,$(BONUS))
BONUS_DEPS = $(patsubst srcs/%.c,$(BONUS_DEPDIR)/%.d,$(BONUS))

HEADER = includes/push_swap/push_swap.h \
			includes/push_swap/rules.h \
			includes/push_swap/rules_ww.h

BONUS_HEADER = includes/checker/checker.h \
					includes/checker/get_next_line.h \
					includes/checker/rules.h

COMPILED = 0
MESSAGE_COLOR_GREEN = \033[1;32m
MESSAGE_COLOR_BLUE = \033[1;34m
MESSAGE_COLOR_YELLOW = \033[1;33m
MESSAGE_COLOR_RED = \033[1;31m
MESSAGE_RESET = \033[1;0m

all: $(NAME) visualizer
	@if [ $(COMPILED) -eq 1 ]; then \
		echo "$(MESSAGE_COLOR_BLUE)compilation done 🎉$(MESSAGE_RESET)"; \
	else \
		echo "$(MESSAGE_COLOR_BLUE)everything is already up to date 😉$(MESSAGE_RESET)"; \
	fi

$(NAME): $(OBJS)
	@$(CC) $(CFLAGS) $(OBJS) -o $(NAME)
	@$(eval COMPILED := 1)

$(OBJDIR)/%.o: srcs/%.c $(HEADER)
	@echo "$(MESSAGE_COLOR_YELLOW)Compiling $@... 🛠️$(MESSAGE_RESET)"
	@mkdir -p $(dir $@) $(dir $(DEPDIR)/$*.d)
	@$(CC) $(CFLAGS) -Iincludes -c $< -o $@
	@mv -f $(OBJDIR)/$*.d $(DEPDIR)/$*.d
	@$(eval COMPILED := 1)
	@echo "$(MESSAGE_COLOR_GREEN)Compilation of $@ done! ✅$(MESSAGE_RESET)"

-include $(DEPS)

bonus: $(BONUS_NAME)
	@if [ $(COMPILED) -eq 1 ]; then \
		echo "$(MESSAGE_COLOR_BLUE)bonus compilation done 🎉$(MESSAGE_RESET)"; \
	else \
		echo "$(MESSAGE_COLOR_BLUE)bonus already up to date 😉$(MESSAGE_RESET)"; \
	fi

$(BONUS_NAME): $(BONUS_OBJS)
	@$(CC) $(CFLAGS) $(BONUS_OBJS) -o $(BONUS_NAME)
	@$(eval COMPILED := 1)

$(BONUS_OBJDIR)/%.o: srcs/%.c $(BONUS_HEADER)
	@echo "$(MESSAGE_COLOR_YELLOW)Compiling $@... 🛠️$(MESSAGE_RESET)"
	@mkdir -p $(dir $@) $(dir $(BONUS_DEPDIR)/$*.d)
	@$(CC) $(CFLAGS) -Iincludes -c $< -o $@
	@mv -f $(BONUS_OBJDIR)/$*.d $(BONUS_DEPDIR)/$*.d
	@$(eval COMPILED := 1)
	@echo "$(MESSAGE_COLOR_GREEN)Compilation of $@ done! ✅$(MESSAGE_RESET)"

-include $(BONUS_DEPS)

visualizer:
	@echo "$(MESSAGE_COLOR_YELLOW)Building visualizer... 🎨$(MESSAGE_RESET)"
	@if [ ! -d visualizer ]; then \
		echo "$(MESSAGE_COLOR_RED)Error: visualizer directory not found$(MESSAGE_RESET)"; \
		exit 1; \
	fi
	@mkdir -p visualizer/build
	@cd visualizer/build && cmake .. && make
	@echo "$(MESSAGE_COLOR_GREEN)Visualizer built successfully! ✅$(MESSAGE_RESET)"
	@echo "$(MESSAGE_COLOR_BLUE)Run with: cd visualizer/build && ./push_swap_visualizer$(MESSAGE_RESET)"

both: all bonus

clean:
	@if [ -d $(MAKEDIR) ]; then \
		rm -rf $(MAKEDIR); \
		echo "$(MESSAGE_COLOR_RED)all object files are deleted 🗑️$(MESSAGE_RESET)"; \
	else \
		echo "$(MESSAGE_COLOR_GREEN)object files already deleted 😉$(MESSAGE_RESET)"; \
	fi
	@if [ -d visualizer/build ]; then \
		rm -rf visualizer/build; \
		echo "$(MESSAGE_COLOR_RED)visualizer build files deleted 🗑️$(MESSAGE_RESET)"; \
	fi

fclean: clean
	@if [ -f $(NAME) ] || [ -f $(BONUS_NAME) ]; then \
		rm -f $(NAME) $(BONUS_NAME); \
		echo "$(MESSAGE_COLOR_RED)executables deleted 🗑️$(MESSAGE_RESET)"; \
	fi

re: fclean all

.PHONY: all bonus both visualizer clean fclean re