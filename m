Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440733;
	b=wGF9sOuC5buWDpXP6v0vMDn1dixwE+mw9V5uETO47OtZgBi+5KtyWgyZ/hU6JjGfTCI5
	 cTsm06Lrt4R3D2OcGsQ4e1WP9Bkqi+fEUXSpCYRRGRpZSBWbEJm8FgJE4liP1z7BX9vfo
	 Kbie6eKeq/LYL6UtpHlnIAvbV4MKsXCg/C83b4hnZnap9uyUTtaP5q1iviYkFnP4zjK7a
	 8T+azAdVEADU7yJv0cW6nRqTCaWPfqnHKuwEj+1SDN1gxdLzPBltFP0NDaj/YLmhjRbS6
	 wbOZisZKpYQrvyin6pJvZu/w1/wMLTHdWVyZubOviyJyeATv/IVxjnGxatsXAI9Bnhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440733;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	b=3qlJfblSiFdt29/kco/SInxn4HzbhK4e6LDvUgDUpHWBtdJApsgn33z78kL8SxsHsZXr
	 SuLucBb7Fvanw13BfbJUcS797WUeCxYr391dhf04UUA8S0Uz2h62lkm3fFTc2qdrr2m+D
	 JALnbg/j7vbKAT0GJwuk+bklNMZr9a93zg14164KUmm9ecLv02cqMXaXeCxmu/XRoOY/E
	 MILIowpICyTSw65fLQdog1MmGTulHNlZNTl4jScLMFqC5LsklWOAyI+tgnOtw1f8I/sIU
	 eSX1dEMBkX+icCOXjmd8OsmCWORKH8/OReXBO6zI+NlFrzcLOm7avGC6PaWFRHNSbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A0C606A32C
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1F01F0156F
	for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440732;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=flkTZqO3LlBIkAWbchrQLskKzXerWT56b9EAHPesU0dt2HteMJaKaBlhNzhQg7xsL
	 dXsI6sSDRofrr1VSIkmMCVa+Vie6J1ijDTgPGtt14UjnTTxoLs+LE9eXCJYTeB7KOt
	 qxBxKR4mbjBMnKhT5SZ/sL3oe4H8dzGjx5obttSw3gyOhGkLF7xHJhzaCKqjymz7/I
	 nI/p/37SDNLmmQbRzrCC5YiUclf1znq2fkFDjmdH20/wsQFY2WuNPWl/UGrHdZUfgh
	 b6Qkeetu3lG69dPPqVWGZ4xmRLqEtj1lZB6EY5VYpmPnwwYQTi42LMoySvdj0us3zN
	 ww7yUXiHZ6x3g==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d28f75d62so325262566b.0
        for <cgroups@vger.kernel.org>; Wed, 16 Dec 2026 09:05:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWhfbn9gG50d4qPOid895cnHdM5i5H8H4JnkGgQBJDTyuGL5+wFX4X7ZWFkKZVrYQJaVmTA6Ng@vger.kernel.org
X-Gm-Message-State: AB4q+uHWB0cmrvfZDkV7P+OkwuzGYz4YX3olZroph9wW8HBYb945315I
	ikjPNuFWR0lL5hQEHYT+7jnNJnCwJG0NyPl9E5CE2nhDP/Q32qCKnf2mkHDgIkQaQitQFezpq9P
	tTHp7cQYQKqQoT+B9u5BnpQp/TF9PuLM=
X-Received: by 2002:a17:907:7290:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c5675187cc7mr237574566b.24.1797440731570; Wed, 16 Dec 2026
 09:05:31 -0800 (PST)
X-Mailing-List: cgroups@vger.kernel.org
List-Id: <cgroups.vger.kernel.org>
List-Post: <mailto:cgroups@vger.kernel.org>
List-Help: <mailto:cgroups+help@vger.kernel.org>
List-Subscribe: <mailto:cgroups+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:cgroups+unsubscribe@vger.kernel.org>
List-Owner: <mailto:cgroups+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com> <ayLEDoS37zHr3qJ6@linux.dev>
In-Reply-To: <ayLEDoS37zHr3qJ6@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 09:05:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOEGUYt-StE43ej6zdA4Gvrwm1RF2QxrkZwOWi2pcKSIl3JpjhTXyNv_E
Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> > while locking the swap cluster.
>
> Yes, shmem_replace_folio don't need IRQ disabling and even
> __folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
> this cleanup after 7.5-rc1.

Thanks for checking. I agree this should be done after 7.5-rc1.
