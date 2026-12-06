Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596433;
	b=2xRvnbIMijrEwUBjnGwn7ueaHqIZ1GKGxeuy2CYxcGe4j2MNbQtEBH9+jDlr451VhU13
	 /NC8pHFgpjHo5gD7ylXPpEMvJpgfFOgSmhEtmOddcCghKJCRN7/GyIBLmgXhLWKlWwe2d
	 utBuTlzLaqzRxiGYrqV5fjYrrAup6YiVnqWnDqpUC3LAT/sCbGATlBquTFQcxYPtTS0Dp
	 S3zfOjFBhqnvKzmqqs3wnFm1aJ0645F9za/m5AQcRXvwYcBSI8zfDovkLG67L6V6nM7EP
	 XlgZfvEtMCKvIUvXah+RwrO5JJpKnRhUKVtRFYPqPKJoH6igg2D4QXqtn3hPjy9vtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
	b=Srd+M0G2RTsWvLT9OApJluezXLYhwng7ZxZGvTth6/cTPlKeSlqAH3SoZXcCnaPsXMWQ
	 YLOIAnfwpfGJ+c+DAkgNinS/UNI/wNYLU6mjMILGBDgImmgSfjWk/7866Cj0PGqkRICfp
	 sRr+0J8wsKvhPiJbgoCwnmCbEejIuIhN8F0OqHIfXmewUVn7klZ8l9JLqCfLTTraoTegQ
	 5H+0yy7e1KfnsTNg2PAQxZ9/2IqTTLwiV6ohJKFyLq0uBdCLyKKC/FuQnL/oBfwb3hSoQ
	 njydAn0KnyjoRUzlN3BGqcXJQgF4HTLJDcu1VEHKl40kMsFeHGRqLT3Pq7zIUJXR5xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s0PXpfK4;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17173606A321
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 22:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17173606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=s0PXpfK4
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b3402105b9so16978217b3.0
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 14:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596432; x=1797201232; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
        b=s0PXpfK4P4YGQzrfxLQdVC5KjvrkmyONtz4Ozy9leeWYl2oOttPhitGKkR1Le4bdeI
         OrFcnjOVEXZSFYxkV9Zipy0bgqtbwd983yifNzW0aIsCWJ9HHakwLgyFvbLdDHdwC9ui
         dUa46THbEkaLYhKOlcIILuRaRauBGS3r6IJyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596432; x=1797201232;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8llystZp3WsJJmy9NGsDeFSmdtURSRXAs5s9gq9UOZQ=;
        b=sKaty+zOy8u0rBd1gqyjxGY1kvRcfD4pnnHZjT51VOfdiROUB9wTqdnTAvtp+cX/0S
         UmDBVjhb4au2a50txPc2B45o7SuExuK8PHJhihJ/fVvM758UZWUiN2Ku5CR1E53r5TRU
         tdjWL40BhPupWVEl8NfIH/MIR0bI/cQoyRX4OfkG7gzlRdOtiwqRLqZnikhtdLvEir/e
         5F9AN3430Q66IrKjptQqquRxcopyNqpsJf/58rqtlk6bJ4MjksKB0ysdYQfz+ipnFAc1
         VpyfB6AofdwNTU5a5ERBgqlED4ZUqzgyowrZTfo99kwF4xfrqbQH8Oh6MELhcf5bmMz4
         UcmQ==
X-Forwarded-Encrypted: i=1; AL+hErEfEYbDYLmST0kOwBSlzATc2fjUIeF2dE9K/Jvhyl8TXirByNjlzh+bPbd/MtJvx4nGqp4GGqKk@vger.kernel.org
X-Gm-Message-State: AB4q+uGdoscfk9LACDqRcSIlBUqOB/vc4Z1lNw/0UleszV9bsQOfNHEh
	gJM0AoJ30XPkz2KGt2xJIDhAZTx/gMd5C8fZULieeUuBJ2P93QV679Vt19dosk3589s=
X-Gm-Gg: AZFdTZfSvCre9kC+N2AZ2oWuRAE8L8pjsE3uS/5lW2UDnsIG534GQw64EErpH2e0tB7
	tJ3bwGc0U9VQVV8bvNkyUdRqRMkDEpfHfRLYZkS09niY5Q+Ofv7xF8jHro5wIVFzJhpNQ+3wPw3
	VTv16IvT44h9LXYW18ObR78evRF8BAxBDBPuUYMON5WEoG4YRpCScsMn85WYNIj0XYDxVYQUw+t
	wzZP2AF2sDbN6hsAc1N4Q6SavzTLwm5If/D6EnnX1A9S9KhO5I93jCgUo7oEaf7Erc6p/EzsV6o
	XnOJrA3GGJkEXrnw5MzbFeSxC7hvq+6AuIgjKr1frzvzuOfv1b9+sBCIHXFAVMCjQReAazQJeZs
	KDZB6FJRa4SFFCbRLPK/yQYJEPABF4jevAhEoEuu8qDHFFxSwwMwkUwj8ieDmFZNCpG3/Z21Rij
	ocoHgVwpOVSZbnPER0le1K48+Xn4RmU+sFwndStdG3Tc4Ot5X/KfzCN9mZB5fQSrlOA58WPY+gH
	N5oaXetEb+fcCAGQGZH8AQg6OQoMf0+sJpl26rXRAB3CB1AyPGgDU1XOde50MDoxuEb6oARtm/e
	HALUg4oxsUead8IhV5G+tL1k8aizi5/nmT1JUM+A4YyR9H2fCcMiY7s1fWC+lQcF8vKt8UMXxkk
	va2pHWJXUCBeyYk0mXSMp+ELAwA3aTb2LmvEr7Mtos9Ua/KAqTNa3qsV4DO+eMTKwgjP5sHoPgq
	zzEFiULj32TnyiOx57mnGn2oMHGHeJLeiQaWOgM2cHxVcZhw7T9gOTeC3GrzQYpC1wzHS9qheUk
	B0T4z78lnTNNvfBABx4KuOd
X-Received: by 2002:a05:690c:6f8e:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b660d5a793mr33309567b3.51.1796596432122;
        Sun, 06 Dec 2026 14:33:52 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547ffsm38380287b3.16.2026.12.06.14.33.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:33:50 -0800 (PST)
Date: Sun, 06 Dec 2026 14:33:48 -0800
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Dave Chinner <david@fromorbit.com>, Kairui Song <kasong@tencent.com>,
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
Message-ID: <axXizDYakr9fde5J@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Thanks, I reproduced the leak and this patch fixes it.

Johannes Weiner writes:
>empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
>page cache allocates a node under memory pressure.

Hmm, the page cache path stores into shadow_nodes, which is never
destroyed, so it can't be what shows at umount, no? I am not an expert on
that though, maybe I missed something?

But my confusion notwithstanding:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris
