Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596436;
	b=KO448InadnUcPYB85zVkyQxAbnvj28W1viozJmFrU4lEmjJUGtYTUNSxmz3Vk8uniVPt
	 47Dhx6TmMLvZ/7tgN2wU8yD3KKGd/f+WkfmwTyIoYHUcPzOH/o4TOtiEJ43Qk/v0C6c+O
	 j3lW37LZ6ik6HjpeZAX7iimhisTeB9JUSs7Y5jgoP8mlMHWuUQFuybocP4wh73tK3iAqh
	 ScmCzn+HKS8B66yXaQlfeX3m7Ccm1zwnDq906uFipjeqiUvOb3Zw5ljLM1MMNHV2CkxPa
	 Mq+IOhoL6t9RONMJbOLtxMaeAKmW7heNInGoVN+vfICY01HHeswNiCbHZ6C2dOC2HXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
	b=KXTV18GGY4S+6E2CEcNMxTDiJIF/EvRz+p3CqJJw0TwkzVKNtd1HlEN5OdYFPWcbv5IX
	 avketq11K3WsHhf0nO49QKCOTHpkMJ9ACdgB80P/kl7evXXEOV/oTXcNowMAVGlID0PiU
	 Iu3ZFymxkMlFQGA3tum8sJULC4N5z+wvV8RK44zY6maMd7UAq5oEL0/hxImcM855kTNBQ
	 rLeq4nGZYDYLEumU6Prt6nIMOYv/aM37efgi1YVSXmTiuHnC9j7U44NB1VTSZL/3htN5L
	 7s8Y8TFrN/bxv9Yw25/f+U/+63M2ZWC1d6Ak3vVujCbaMTIrDRGDxz+HA2tHZfNCEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U8lThDVm;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77A6606A333
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 22:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77A6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=U8lThDVm
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b360828905so22785277b3.2
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 14:33:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596435; x=1797201235; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
        b=U8lThDVmfbo5AFRptjgB3d5cKRqXPis+de3UCvTpxTMlizG/nQp75zxjEdqi6tsLU0
         Gu0MpdZQ4pt1BZYOdOQBqkvXh3Jg6hTdlIcx9OSJHG+GBTnKExzvuCbKWOK0+Blpb7JN
         9ss0HNJesqvdSokVYZnzb3y+dQ0eAtOBfUtcE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596435; x=1797201235;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BA/vbGtD5ap4muy3JzD8LasAnC92En7I5TeMOLswM4U=;
        b=AMnZiUKhM+Bp/VLuhGIACSWkVsDMLPgf94P9oUlE6NXs2p73zrA7+4mT3ixCWEKKGw
         Y3j29B9Z1dFKY64Uk5AZQslWuRTtdvKsSs/33JaEPDxqLBAyXHM3+J6BZs4PYGhERIkQ
         Ma+ibCYlB64juqTAsLOM0CsqhWG/dDSt89eqjINXR5+NPpXlkXbvxaGL9jwsRc8AoMJK
         ux6O/pAK1x+1Ohy/5sUo/VKn7O8EuKz8T+tUSqhzMtFag0P6w/k44d9YBaZ35ZwFqTha
         YfpDNFZ2QMsKkTzgp2Fk0oMGshgVbjbYJ6Vs+nqGRUyiS4wUIDD64tfRgxCcDX80ys5u
         fVfw==
X-Forwarded-Encrypted: i=1; AL+hErEfokD0388GQ36A5pJ6fHwb2v1eppMiFCyFcQEUXmvNr8UjqRC8BRahGNTfULggeSI7404FVrgG@vger.kernel.org
X-Gm-Message-State: AB4q+uH4LGxrhhX2y3XDZo8FwafTbHYeojx5FH1nRc1emg0K0lklQ1gr
	X1E0LmVDvhp5lNrONZwz2NuUANGA8HSwwnrhvW8cR2KGpHQwmYMfZ/9Tw+vtoEmOK4g=
X-Gm-Gg: AZFdTZeYCW9hk8BjXy/RQkzU3WmYBzHnbxBx39+3nL2yVNlpzd/+moW1lrBiEnwymkJ
	kgpU0ZcGqknkzhiHDx8ibBc0tMJnyKJ+W/pKOQLBAM0VaxBaVKUhPJYkf9N4vHoj7YhbfhGWsOe
	XAw8cdf0+/AC0aRQYJKGoVSn27KQOuB3sYDkDIQdUpOz4ntg/dxtpbrwmLJVXk9GuOMvHNk7ucl
	LTfySuldIEeMo7H+epMpHQ9T5pT23hn29axtD02iWc3tSFNbJjaNDTQ/VayJirUOYkMj5VROJdZ
	RFTtISoPRxuC6T1GM3GilSogDPyws1ZISYWX0G4IPhZLTuCKMfLIFmhJybhE5JReWPDaOPa3UKZ
	FrcoEueoE2dvEMR5gQByoan/yp24jj2QqUNnFHzlexxYQfp54VoEzQKsw5WCRrt4suCWkSLSQs9
	e61vHOsCcHrRqnMEPD86wIk2uWzoJSO0MTwPu+irfr0AFif1zGTN4awgRey2OU97f6NZ0CUf/f5
	HPkKhWBCoY557BrOxLwL36whOQmFDts9+DyFPnmN/Ru5A4Ddpomae2eYadH6pabq9YAdYWmXe62
	Eo6elhu8YBEivARXJlnTstgklBuJV6e3Jd7divpe4i0mFat+zAAZOTcSLrZ6sZwLwwjlfAw9zNE
	oNdUbQPYjtRd3xFEJ5PjS8VDmP1jQDIuOli4KQq18gx8cj+djF53jpqDbqzrWton/AGjs5tYfM5
	bihanPk3SGa5VOq/I5SJQus8P///D0EEVobGebjoqgiaoJ8Mxuf/fjKM4YvjI5JPuMcjyV1Orbj
	vgM7xcb/3Sr/SIF7Pa/Whk=
X-Received: by 2002:a05:690c:3391:b0:8b3:8d8:e997 with SMTP id 00721157ae682-8b660d7ad20mr36366847b3.81.1796596434911;
        Sun, 06 Dec 2026 14:33:54 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm37595697b3.4.2026.12.06.14.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:33:53 -0800 (PST)
Date: Sun, 06 Dec 2026 14:33:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Chinner <david@fromorbit.com>, Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>, Kairui Song <kasong@tencent.com>,
	Matthew Wilcox <willy@infradead.org>, Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>, Qinyun Tan <qinyuntan@linux.alibaba.com>,
	Vlastimil Babka <vbabka@kernel.org>, Zi Yan <ziy@nvidia.com>
Subject: Re: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
In-Reply-To: <20261204173929.2355221-2-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
	<20261204173929.2355221-2-hannes@cmpxchg.org>
Message-ID: <axXiz0f-iq6HvQXU@chrisdown.name>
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

I've also tested this and it works nicely, so:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
