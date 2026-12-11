Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966558;
	b=hrPGI5npBCigFBfQVG7H9oVcKCaF69bBNmfqxBjKeuE0y7e7PqCBOIQ+iJX6sgLJ9+4P
	 cnG5bmuyGug2Xj+2s/LsFmnT2hW/jvyG9JuG7hpSK7Y+7jV2YnWeZAvyMinkQPVlzqmMK
	 +YNnPMF2ZZxxxJ69EDVOelfiZULig63DzNQgchE28+BeTWNsU1xFWWGuKDb6CVqrjVypp
	 CU/lu18YZ3TOWYjlSycZv70AZS1/bxEPFWwAQz3AAQXwedJs8IJIOHNZinW5+f2kDkC7H
	 tEo4yZaeKolFmbECeUOQmKaQkp/sHu6f5qfAKWzw9KnrhreoWTdBxy5jiS9yfesloSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966558;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
	b=TXyWE86GKSjf2zjPggEUU3hboxbcNik7ao6llUoMMcPby9pR41ubyIIq0y6Sk1REnAev
	 LG8cNmjZjPwblKfWpXI0XJvTaafumrH9/nuVRzhnhe2SRRNqHV7CTCIONEvQNc6KlzFFn
	 axOxy7IFIMoQqqJyJ2CDy8z+KQwq6o1SxrFNFptLtm+L15KI7duzYfnpa42CvR6nvxxRt
	 kkLMzGUMe9JY1uEsfSZ9Nfw5djLu6+a1ui01FYaNVcELhFHreTsaV1HS9y/ACITr4LilT
	 /vYtm6EXjuNa35gVHKy3eTxiDD7suL/i50HIYxWitDBqaqRsvd+DvFK0R+vfCGUtlEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="Y/vqRSic";
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54D2606A31D
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 05:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Y/vqRSic
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b51389f58cso5382597b3.3
        for <cgroups@vger.kernel.org>; Thu, 10 Dec 2026 21:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966556; x=1797571356; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
        b=Y/vqRSickQcOCforj6D7Ee7e5QyI29jmsRZ7IMXxv/ia85jn6h4F3jhevpUtMK7tUL
         qy0FrVv4NM2cFthrkVgiB6C2IbMNrr7isTizYBJdrL66ceoWZC50GsXxO0edy8TkFCZT
         pPYDnjQIT4THfbI/7f/WmH1Aeug7CEx3vAy7s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966556; x=1797571356;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsrtZJrnpRd9GWl+NZRR8jk0HIKOXUqgA7GKj8fMfRs=;
        b=LyjHlxKiOIOdOKLUBBcPcA+fNSoHIQrn+st2lE78KlW2Go27p+XYEfLCQYbE25gqDC
         bP/jy3mlVlB5rX1utH08+qRUsvKhtTVkatS+6iz8FqKnnI09J9ybZpKoQeZ7YrhOeF+J
         6qXGfRpQleYlh7IerzGR4KpK/gbT3WI3GJw+09kUhwffOUp55H0xBATOMGEQMHtsWNRD
         3CXP1LVUBAaUtnBMd7Q5f5PbLx0dZnzrTEjUSJU8DdBGUqgPf7SPsrkznV+1xmpeoJGM
         oIRiV0eIgqVzVREj1aPG6i3bxZw1VfP3xDKEHIwN1wobSMXmYtHzPu6cOjwsm5LFbvec
         KWHA==
X-Forwarded-Encrypted: i=1; AL+hErE6j46bD2zHhblhJETcRqPNtVrEwlK5dsqCIf0vMTY1jAkfofwEM6rqH0ASoaS2dXKUtl2MaaRP@vger.kernel.org
X-Gm-Message-State: APuU4Z9mUOrY02HckqvWO8fqKKlrSqjImH97npsgPMoO3FP2eKqj/bsH
	BVtaBAEj+lqCkCsv1fXSDca6pnIgZWot18hpnSQc7CvKeWA4XfM3j9TmPaM3stgiWls=
X-Gm-Gg: AZFdTZfJa0YnqeOKI1IMKxcyp/hheHHVycx5y33IHvdHKc7TQ59t/lPPNAQXAvdBFBc
	/vAeOlv7mwPedhEGGxo7Pmh+zu4LhS2CaUy+O1hnmlFLTc4+cPovV78Clp7o66L8qf0sW3ifpwT
	c0wSu9OxOAMN8y2by0LHhsYn9YgRBLXveDyoDpELDHhaDtW6LLfOS/cT+KtwUsum4ha1qXhqaZ1
	/glWcwPOkCDdNkPMtrENUaNpXIIwYuT3lhm+4rpWvB941ef3aKUe7xzXZxMLzhyr+Ual9ve1057
	lrdpNYB2U6zPMNpQ5YQi2omzfofOiv0xgS4jkjT4IQMB48CRtyK2OQxn5KErgerf2AhawqMeO0x
	0uz1JqCSYTASZ0tyTqw7qfRKaoJNPFbedJL3yhn+w4TjGhdMzbtVYRxiHN9nopjItcPDKv5IWiS
	0+uJY357Rv04huF+h6KAQ6nFKsgezsYy91eljiaz+kcIb2gdgnwBXTzDHq1bgs17FxOl9hbbpsJ
	5IWXcZDpRPo170x6/nJl/ChHmwks2EcUlRZkAvGeim+mwcofwAidsp1ToVBC2Rm+BJBkP/csxAZ
	8SWw+W+skeSXa5Qh6YAtuRQNcn3PBwfmlNg2F5yrM00O1Uwpnqn9Y0LunvYKLKV1mla1pSSpHn+
	uvccMl0SPg0BMXBbQ0z3A0Rh3T4GK8xJMO//AuRL+dAKXZYDBiMTlLBm79TWTU78Mw0OfKc9ulL
	iYMUV9KHAF1k1Q5WFsLeWAuPFkH+YjU/d96wU4IlDBAaihvUlZT596n04m+0tJ46Cw1nUKvj17F
	UXNoOaCDsuN2AHJ/jk=
X-Received: by 2002:a05:690c:a41a:10b0:8ae:4420:20ed with SMTP id 00721157ae682-8b75eb01302mr4890967b3.45.1796966556511;
        Thu, 10 Dec 2026 21:22:36 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb683d9sm6008437b3.15.2026.12.10.21.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:22:35 -0800 (PST)
Date: Fri, 11 Dec 2026 00:22:32 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Balbir Singh <balbirs@nvidia.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 5/7] mm/memcontrol: move memory stock to page
 counters
In-Reply-To: <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-6-joshua.hahnjy@gmail.com>
Message-ID: <axuImGBdCaML7BMY@chrisdown.name>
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

Hi Joshua,

Joshua Hahn writes:
>+	/*
>+	 * With separate stocks, raw memory can exceed raw memsw, so memory can
>+	 * fail first even when equal limits leave no room for swap. Don't swap
>+	 * in that case, as if memsw had failed.
>+	 */
>+	if (READ_ONCE(memcg->memory.max) >= READ_ONCE(memcg->memsw.max))
>+		return 0;

Not that we care much about cgroup v1 any more, but this is another user
visible v1 change from the separate stocks, so it's probably worth
mentioning in the commit message next to the usage_in_bytes one.

But other than that looks good to me, so:

Reviewed-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
