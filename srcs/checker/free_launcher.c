/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   free_launcher.c                                    :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: nyousfi <nyousfi@student.42.fr>            +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/12/14 12:22:41 by nass              #+#    #+#             */
/*   Updated: 2026/02/03 16:37:21 by nyousfi          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "../../includes/checker/checker.h"

void	case_b(t_stack *a)
{
	while (a->top != -1)
		free(a->arr[a->top--]);
	free(a->arr);
	free(a);
	exit_program();
}

void	case_dup(t_stack *a, t_stack *b, int argc)
{
	free_all(a, b, argc);
	exit_program();
}
