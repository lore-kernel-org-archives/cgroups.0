Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852716;
	b=5jH9sBiko/etD4sqlen4XEd/+yIBfC7V/uM3Vwc23wJpu8j9BKfU8nJn08mL2wT5PqDY
	 OKGeXDP08mFv9hVvr4SAYkfsh/H6mbYIbY9w8o7sSVRtRN/LZ/61aUVM2m0PUveUuUaM9
	 hvoGFLLNOWY6UNS/XmGGpbTkxgpRQK2uXkvCOeYQpWI4WQEAnXuQ+yId4PjyKLaKnLNYK
	 jeZCIFpCkPD8EGwCTj6PXkGyDyBKCK8f1KoQApYhc3p8dDZklw2VSLVJBifYfFvvK7sfO
	 zcf/bvGmzW13bq5zodQIe/rPY9fa1Y9gT6Q0cWUPaC1/YWc94lyJ5XpJOTnogX1axSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
	b=jFpIHGtrToQBkUfQMtkOe5kl9Wz7aHKYoTngcyNFznO+TDSwKAlPKNYGTEb/rlWZ2hdi
	 57h77XUXrE8wqBNkC0P/nzcHGazp1tbjuz/jd2LsH7ZL9MkbAEq+JW8kgJKzWMl1jY72T
	 Vh0P7wMMWLYdxf7fjuRlRNzgWHmQWJp3ZYNOotgrh+Zkkjk6eDappeJRcx+2NN4VznehT
	 6q/Jkr/ZOd0lvyhKTkrhF24VifMc4uQoalndPpl5who1O89vJki58kld692SQurCscrZS
	 UioYYJs+aSczbslJEjt+U8zOIh0hrvBOEqKR9sI3/XFhiqCYhOwcZphg5VunNZoUDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPS7ZoFW;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32EA606A31A
	for <cgroups@vger.kernel.org>; Wed,  9 Dec 2026 21:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EPS7ZoFW
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5981c4834so12748867b3.2
        for <cgroups@vger.kernel.org>; Wed, 09 Dec 2026 13:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796852715; x=1797457515; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=EPS7ZoFWVx/Sk2pstERjTQRfxDfby45TwoQN+c7QyHo7WZtquQE0QLhCganGeSxqE4
         T6/4jJbZOGFxLRKx4BfWdpIqMoQoqFDBqurjZxi4xhiCUPCiIyFPgjLxAxqtrVsUJbr4
         7DrBmPwU131ixi9fQLXVVDsiMqXas+FXZR3pc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852715; x=1797457515;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2spvMWuUKu2hQlOs8cP/95NdOuEvMB4H3QygIr8bXko=;
        b=YCqzxiHyQ6pVISYxWnz8terMifq5/wHSKz7PYBjjbCnyJlBJo48SQL++sab9LN77T2
         ATx56nvVxOenYXZaXNnLPUINb7ntnjyja9UVH2rPANlToe14NirfZzuXajY7+Y7Cd/mZ
         795etxIQR0gzqw/Zz0zwU5Firnka2Ik+5ET+xWeWA/JmZg+OHRVs4AFT8YiJUUK0tzSM
         2KGhkQXaMiLutHWAXeCuuTJxw/yWyzFzvPFGPVnbBpsC+yy32HLoI9tqo3/Dn2HHxcc0
         IRI08rg8VuEdYwCKEJ0idXo/DaqGJyOyiGKtdyFY5T69FA4L0ELMx6FCSDWdQ+Q85Jz9
         UshQ==
X-Forwarded-Encrypted: i=1; AL+hErHza6LomnzWeTMbG8xsT/Y2gXVsB9zydY1RUdScl5FK6oIg75ZQc+OnvL3HAOKX3yeSDCanR6Zq@vger.kernel.org
X-Gm-Message-State: APuU4Z/6+6i9CfODZd2a+zccUQGUfR4Xpd8BCv7ysl5fdEKb1xtrUr5O
	LIcjixcuqZWNyOMS+AEXzBeRvyVCOjxIbmoK5jRh/A2wkVt+rG8vv42i1R3XiuPWFpA=
X-Gm-Gg: AZFdTZetV3BjaMPNat4r2sJ8xGqKP4+qk3maJMUhrVvnGKKIcwN9yRw8lZaW0xY9wHT
	zwtLloxd74K883a3T7WpUTHITMWqy+sSBlMLI7YsSZBFvoP2S0xVKLx2aZdWMjc43XWz+SxySM8
	Dg6evUG2D8OU7kgXKrrIWd7Ggbr/48Ybl3AbS3OSk9KGTxpzfmzuG62G/AtTQ5tGmQFXNgy7TYD
	jBJ9lXXQRmFx9tdNAUnnlGNqz3HKFqXn7kGAJGAjZxWNU2qMc0rrNEKvJO3/xuh+CQjR2Ur8RzS
	aGwSACVJwuIvpU9wcj50MHq5dZsCe55qce49VMMC3cdf1jhKDtcKrGyzP9isfwVNoPbJ7+VPOLH
	e8wJd8qw6ji9hKmyeYxpEMdiKQ2WJCbCGGK/3IBl2RM6SNHiP5ilx2PtvjipCXAhw5CzP+ivq8R
	3iiFl6ulCM195n9KO1r8vd4xbLgCv9vW6tO15S5jDj464zsrwGNegReHF9BAas27f5YhGhH1m3X
	9fgxaqMbsZa/nt5n7dH2Mq6lguR/xdwBJPJVyoJLVWKdoV/NCsw9ddhEMPYdYGfw/gE8N0ugr2/
	0dFpZ7vapVjJ/832r86GrMpqgL2wgp5SbTjosXjuiif7ylL0ngjlq9Rz1ZxHwaevbkjUlQ9Xpqy
	SgproOCe5XwG2N+x26cILvtSEOqWAVE9jeZKGitj0488CE6ItepVTWvxuZc72Bc0YcejuSUFNXV
	wIgajwrpwkjoilxM0eF/nxIYsSxfzorqfmfcnK+zpW4ErrjWMB6kCQv6+LfDAmW2H89lOdtge+N
	spD45YgfQsY68yIsd4=
X-Received: by 2002:a05:690c:e3e7:b0:8b4:fa71:acaa with SMTP id 00721157ae682-8b735a461e9mr22545727b3.17.1796852714795;
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364eb5fbsm15674747b3.6.2026.12.09.13.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:45:14 -0800 (PST)
Date: Wed, 09 Dec 2026 16:45:12 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] selftests/cgroup: wait for removed cgroups in
 test_kmem_memcg_deletion
In-Reply-To: <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
References: <cover.1796765403.git.chris@chrisdown.name>
 <1472e6e838629cf2cb1241095d895e772c01fe54.1796765403.git.chris@chrisdown.name>
 <20261209105519.3155944-6-joshua.hahnjy@gmail.com>
Message-ID: <axnL6JvXz9-1dVEX@chrisdown.name>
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

Joshua Hahn writes:
>You probably already did test for this, but I was wondering if you still
>saw any failures at all with this fix, but also with the remainder of
>the series (I guess they are kind of competing forces?)

I did indeed, and it doesn't fail at all with this fix. From another quick
run in a 2 CPU guest since I seem to have misplaced my old results:

                                         mm-new  with the series
    old test failed                        5/32             2/40
    new test failed                        0/32             0/40
    new test passed on its second look     5/32             2/40
    pages over at first look, median        104               90

Thanks again for the review!

Chris
