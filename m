Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839966;
	b=FL6W2g6b8kU+/TyVOUm9EYNb9a73Gm8ucbK9VcEjc40QtAtxKdUVp+JFlPFgtQKi6fNr
	 wWrTapEKf6k9w1iXc17bbkWy25UJO3TxpnZbROgqonrknnaZk5mjPTLzXYRKtX2na28XP
	 8LZWY+N9W0Y5lysBAYUJsxzzxKYPG0DcSAwxjLbbCHkeB/6ek9Puz5SjPQBEI0+nTU9OX
	 k6ZJWcunt/+7O2ZQAFpH/XNj5GrxCRis4HXzmSd4Y8z9JIuDkJqU9CrRx31pWlmK5G6Oz
	 vP2DS93uFu6KXQwkWohCVJ3aZlbG/4ZdybQxIIUM/e5O+GmIHFmkdIVj6mbE7lM7n4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839966;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5qK5nlRtUFXDb8Xjr0iV53E0U9In5q/me2vHMs2o2T8=;
	b=xAtRc3H2aEAOEHzq0JJR93sWiDbqsuqxBCApkSQyarBO3hUDigb8jMqLvOpy+t6ZZbNu
	 D8nYgF11UkkwdA4E+ms2/PNBgTM2Do/0yED4ZeEaLaiAErsTan9279oDEUutqRqjq4T6b
	 P9BJeCKnTanAuPhbUcOoHAEGrT3qEdhhxzNdpqtugcxTwOtEfDxewdosoQxROH8J9+99O
	 WOA4/tWSp2H66f13REY2BhC8FHISLx96aHb0SxgBRgJJ6KuF0wqPylPUCZwTpPlYtYkFf
	 HcCpqxetBpkBR8oCrTGS2fNWE7I/XxC+if5p+dNr+gX4UcNLnx45oOP793MzNTb9ahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSKA3z30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7403F606A31D;
	Wed,  9 Dec 2026 18:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSKA3z30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0CE1F0092B;
	Wed,  9 Dec 2026 18:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839966;
	bh=5qK5nlRtUFXDb8Xjr0iV53E0U9In5q/me2vHMs2o2T8=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KSKA3z30tfpbEpmZQCBR051PAbS7YvX68cc9SKbMZ6SqC5rr/X+G9P4JSKTj756+P
	 +4w9JYuICmBbK5htLnnPevcLnVfVYK9LSH3zhwiZ2BBRYE0RgnuAOIGJsaQUlCFq9Q
	 YYgIIqEmJr11Z1G6SuDDGc0lPjwuPFmgZzjUGd5sSfDXgQS63xI+dHngx5UwKVWRE3
	 mCgfBLFE9rY1Xt0Zf68j9KQuvIz3iUBBsEzGZSAAc3XdHvzJx8/mF2xEitl/twcUFU
	 vPsWjwHfeAygt80jQlOVwy8q9TMIci+c02lcpvTEIVsDXUoRDUPzYI4loqGjtnTIO+
	 xkJsnwxWry7TQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 0E598CE054B; Wed,  9 Dec 2026 10:12:46 -0800 (PST)
Date: Wed, 9 Dec 2026 10:12:46 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Tejun Heo <tj@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH 1/3] rculist: introduce list_next_entry_circular_rcu()
Message-ID: <8a6a6b63-33a2-48d7-8180-ad8e5fb8a216@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axlw_LXTGRZynZLK@redhat.com>
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axlw_LXTGRZynZLK@redhat.com>

On Wed, Dec 09, 2026 at 04:17:16PM +0100, Oleg Nesterov wrote:
> Add list_next_entry_circular_rcu(), an RCU-safe version of
> list_next_entry_circular(). The next patch will add a user.
> 
> Signed-off-by: Oleg Nesterov <oleg@redhat.com>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

My guess is that you would like this one to go with the other two rather
than via the RCU path.

							Thanx, Paul

> ---
>  include/linux/rculist.h | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)
> 
> diff --git a/include/linux/rculist.h b/include/linux/rculist.h
> index e3bc44225692..b50175d07709 100644
> --- a/include/linux/rculist.h
> +++ b/include/linux/rculist.h
> @@ -422,6 +422,28 @@ static inline void list_splice_tail_init_rcu(struct list_head *list,
>   * See list_first_or_null_rcu for an alternative.
>   */
>  
> +/**
> + * list_next_entry_circular_rcu - get the next element in list
> + * @pos:	the type * to cursor.
> + * @head:	the list head to take the element from.
> + * @member:	the name of the list_head within the struct.
> + *
> + * Wraparound if pos is the last element (return the first element).
> + *
> + * This primitive may safely run concurrently with the _rcu list-mutation
> + * primitives such as list_add_rcu() as long as it's guarded by rcu_read_lock(),
> + * @head cannot become empty, and @pos is on @head or removed only via
> + * list_del/replace_rcu() within the same RCU critical section.
> + */
> +#define list_next_entry_circular_rcu(pos, head, member)			\
> +({									\
> +	const struct list_head *__head = (head);			\
> +	struct list_head *__next = READ_ONCE((pos)->member.next);	\
> +	if (__next == __head)						\
> +		__next = READ_ONCE(__head->next);			\
> +	list_entry(__next, typeof(*(pos)), member);			\
> +})
> +
>  /**
>   * list_first_or_null_rcu - get the first element from a list
>   * @ptr:        the list head to take the element from.
> -- 
> 2.55.0
> 
> 
