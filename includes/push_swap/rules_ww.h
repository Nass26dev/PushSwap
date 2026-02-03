/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   rules_ww.h                                         :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: nyousfi <nyousfi@student.42.fr>            +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/12/20 18:01:46 by nass              #+#    #+#             */
/*   Updated: 2026/02/03 16:38:58 by nyousfi          ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#ifndef RULES_WW_H
# define RULES_WW_H

# include "push_swap.h"

// swap.c
void	sa_ww(t_stack *a);
void	sb_ww(t_stack *b);
void	ss_ww(t_stack *a, t_stack *b);
// push.c
void	pa_ww(t_stack *a, t_stack *b);
void	pb_ww(t_stack *a, t_stack *b);
// rotate.c
void	ra_ww(t_stack *a);
void	rb_ww(t_stack *b);
void	rr_ww(t_stack *a, t_stack *b);
// reverse_rotate.c
void	rra_ww(t_stack *a);
void	rrb_ww(t_stack *b);
void	rrr_ww(t_stack *a, t_stack *b);

#endif