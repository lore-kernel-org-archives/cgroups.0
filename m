Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571607;
	b=io8J/+zdlnIFKX+dAJpE7LCY2R1PKxCKC1IirbIJIbSQimqKpuxW3xEpVJr0grtIGjTA
	 mfwEdAdkcJlTM9p7ulhjW9odCwPI58Kad9satAdkPWvxOp+d/2nqNLYJmd+0Q5qL2t3VL
	 jSweUkqVI/8qr4oY5pDjxA5lQZWY1RD6BE0j5JRMhQhBzNbOnFnBUqzP7hUwPYL7Es4XA
	 X7jGKnYmk8UVUnw/mecc6CEvlyh2m2rD4mUguHBIfOfSL7aVCiARWn54P+pnfxx45godC
	 2//v69sNzP+q6Z9wHEFUfmw1NOa9ux4E/Fswn6QIpKlXMGHbGeN2/QcsHEWdDLljzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
	b=Nb0QrNaTwGSEjBpGNBql7dF38yvOorzEegvNZf+kQDxff8n2zTTaW/KFChtCfxrVZZW+
	 uP184Hn8uyZJZ3JnPBy6Fi/+7ktR1/31E6gmAQ97jff1giU8U1VWP+sylgP02MbDaLZev
	 63ug9veANwntvJXPCpMCw4ASpPIb1Hf8LDN8smq+hG3VLJrAnHM3KnyRgXsmw3WA4LvkA
	 XKiK9RjOuZcMHZsvDeoo6DiQvWdKHY76AdKlLDYr26i0oRqMoAsaJaDzw2GUXpVClzmUn
	 jr6ZSUYe9SFe+THIRin+AMWi5YMXaJlt3ca7EwKBu9s0wlkcBtvJsLWBqeDnEHJLXcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmpxchg.org;
	spf=pass smtp.mailfrom=cmpxchg.org;
	dkim=pass header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=j603QwZH;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 224EE606A31F
	for <cgroups@vger.kernel.org>; Sun,  6 Dec 2026 15:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 224EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmpxchg.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=j603QwZH
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db23d8892so2328895d50.2
        for <cgroups@vger.kernel.org>; Sun, 06 Dec 2026 07:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796571605; x=1797176405; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
        b=j603QwZH4lPxh/ugFgXKAJufgYNyyTtHxYvnN9Bm3TMu928nL5WynL1tQRoY5uB4nX
         f6jccU7Q8dkdcdJ8zInXpnE6He8857C3dgECJ3tWPUdQmfby61xW66uoUK0eg97dpUo8
         t+xMXxlhBzf7Bmz1RNf8MeY3hTZRrAEwp5bY2tX/3R65F0y2xvzzlUFDZ4W5/w1HIfdt
         h1/4qi+YqkCWVXevlYgyP/TTNzDs59ylwh+Bslp+Q8Xu+NqPtupBG4boBSb7PSSUwws0
         kUpX2alHkT9vnsRX+1tdtPWW4CJCApCq8LbNYUZ23qC0TDl1DGZhU6vnSfXjU4MuqFwW
         ev7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571605; x=1797176405;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GEdOhJqLSt8YEs8oZ3eg+DTzww4b9mPDwqFZAIaTGo=;
        b=jOgyXLhEhP92PkGz8up3x+zsjK4GqJLURwyCK/GOXsCkTSvcUfKsoI/CtFPtu0XbDB
         YLQpzz+HMzNq89cNtKWQrWo4GC1nQgR3S/Z+18c8y7G82oL34gJgJH6qUL2nNOxdnpwt
         /3EZUSc8jlugaRKCIcXaSob30NIfqC3TH+WGLXtoiyUSjwX+4BPznxgwCDqmGNU7GRkB
         un6ha6aU6kmm13huzUMcNs28JUXmgijsBewsuvF/wjkwc6ihxuRkXU5YzyNbKNK0n8Yq
         CoHPdwZstZBU5ClNNucFxPdwAwds88fW84ZR86xdcbYWK0Nm4nTcPH0cjmC4ip42nVmt
         t5fw==
X-Forwarded-Encrypted: i=1; AL+hErFOTejqiQ9XGRr6a1EKsVlAspOihVi+7GYOW3It7JSuCZGF8/bcfvbgsaX5nAm72wij1nbiNqM5@vger.kernel.org
X-Gm-Message-State: AB4q+uHfkvnpJ2r9z2skS2jW9Im4q4BlT4/k3TfcGOt/2MuSoA5j/Fk8
	1LpGefuM1V/Fjs4Gl8xPxunb4PcHNM/tLBQdF4uOINp2a7+XYwC869BZMOiOQ48bscw=
X-Gm-Gg: AZFdTZeD1iRElndnFloQ/+8hVm/TW/iqABLkEE9m36hsCQ3/zEx3DxZPZmr0GEUfnLa
	g4KzMEpOtN1Wu6Hr0C0rury5gf52PKh5Ad0siqJmjIthBva+vtDWHaA/jaP3bFrS0pC6nrV6ESy
	erE9Y3EqvzhGC7ne7OECL6MxdwcqsSOIzE715Vit2v/kifQpQDY4FOoQvQDKYWOfc335YfalUfd
	JoUvbkGD6cgRF4SJhbQ5pPe45TQ+AtwovFWgDi23dR3WDJ25C5sEuBZfLN98/uVIx9tRBp3EZKY
	eSXRE+Z0EBDwyUFFNf3sAO7hfMm1vO4M10ZBjpFtV+Wu9hd7MvnXTsyA9pz4P5pyTk3IlFp9g4B
	2Jx+uf8YOdCA4yHeFV6XoQDj15vePcrNtByNA7vG8yv6vGQ81JyYjIqvBmJiQ0iAunt4cjEd8pT
	KB7ozh+5+KJ1bsxnjP7OccfPYuodd1dhBcFjidgJ/GZ5HR04NrmXlLzMNtd76rUZoPBLbr//sTO
	liquuZso0zzecOded+gOe3PZLqJSYMtq0BXyohMG9xBKHqJES/Swy7UTGQB6rnCusmhmCae+pAa
	n8ZCHYf6fVjCmvV7xUcXDkSWnQ==
X-Received: by 2002:a05:690e:144c:b0:67d:c1b2:3e3b with SMTP id 956f58d0204a3-67f6a3c2ebbmr5609876d50.1.1796571604805;
        Sun, 06 Dec 2026 07:40:04 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08479asm3584794d50.8.2026.12.06.07.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:40:04 -0800 (PST)
Date: Sun, 6 Dec 2026 10:40:03 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/2] MAINTAINERS: add myself as reviewer for the page
 allocator
Message-ID: <axWB03jppnIXlr1F@cmpxchg.org>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>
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
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-1-afaab853ab3a@kernel.org>

On Tue, Dec 01, 2026 at 04:04:18PM +0000, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

\o/

Acked-by: Johannes Weiner <hannes@cmpxchg.org>
