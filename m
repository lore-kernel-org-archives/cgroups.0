Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999157;
	b=HcN92aCaO0QMoEXOYe0cyVpEQthTfqOBzLc+q7xfqdCT6phsLI1ACbEW5sOeqeWkCVLC
	 FQktT9G9OrisgJut7KH3RDEtX02cFFiP+VNJzFtEo1lyOpNDyFwkrf5KANpuxu3VT0Ai2
	 q09lTfcB+YlVKZBWMi7iXEnep9a1Ufcbp623mo1JRxWONkrgiXLFRDjIiX2AqjQ4uVygJ
	 UWaqCAAti/NAipZycSfgC3TrPeskV9aYcvz04mPx3sm2XRsS/yWXS+E/eSb/YPoec35g6
	 g8pbjBXpu55cRCBoPR6tixOGn0SmHLxpFR1a2vW65r/u4ri2oSp0MbW5Zq2kUC2UtSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
	b=FW5Inkprj0OQ3bHWU9MKxdFhE990YlD984DlOZvubUedmxIq0DRqectVnS3az3R9IN5H
	 6vhukq39XQYi+N1oehQuIaaUC5bOXbJZzfB5By6ia5XGDZN3i/OQ8awGj3DuiMnKu9Fz1
	 y6JcCa8OsnAIMo3+DuincPnpKqFl635NCrFebrcJm0oZNs6vWqag+wsLdla7kyO59KzNN
	 KbycqNDa79IPtnajWIMoyY1W0v/i9UcyVAmx8TdQp0l0yF9Ig3hJWJT2O8GTnaAOD+NN9
	 Rx7ewe00nnj6lZBTqTZ11KztPc6/ume7EjzsD8Kn1RuIHQ87Caa4BktyBUxP+rMXO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0Pn4wZ2/";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65164606A327
	for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 14:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65164606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Pn4wZ2/
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b30ed75a1so610294eaf.0
        for <cgroups@vger.kernel.org>; Fri, 11 Dec 2026 06:25:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999155; x=1797603955; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
        b=0Pn4wZ2/Wf6F4sDjwTEiOY8NTAwM4x9YbgTOfObbCCUCiPMI59vLHr0fhNOIGjaCW6
         4uYREm7by0RfkCd27OzCuleZjRiVqGNN8PdWWKkPyqKX66mW1LcEAOoUeVq9SpDi7C9u
         yi/TTbcgIKAf7Zcj0dySilrAJ+B7o1+gyl90bCUvFudBm7xUIqQUFJ1wxHvI1EznfhZ1
         Js9XjQaSoZYV6r7FBs91BefwhedayLrb/ppOgOpUjcbnGC9h3DveXeSllijofCOr2soS
         U1zuxfA2ASf68LiUoa6tUwH+BTnfCODsIU8e1zfxU4XDsoUi69KGXZ7rCAKq6ZVYtrpY
         1gMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999155; x=1797603955;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ldiDKMzANgvfLwi1RqE+yRCdqL8LTDvHil7ZCBz/M4=;
        b=AZyiljH0SH95R1MfZefVD6mN9/SU8WDFqMrbwNEbU8F2CwTsAaUknstT8vhQuhoWjL
         1UQPVYL+x8GkvzwNWQmEyFHzdqfXNofl9L7/T+CWT5cgqlxQm0/pUr1Di05FuynLpr9a
         NNXAFzcga9066u8ZlQjkUsMjYJFIDDEWJe/MX6CstmTAnF+wZtHW37szOG6Z9VOTPAn1
         36otk+FPOfUzYgH85vi6b+CqyMNthGZOzoHYOM8QEJZBxY5m7mi0axY0qDbETeB5kAp9
         L6gxRwkJ0W9xBySqNCa88JiN14wHmnM3vWyniOBXxt9FM8iHZ9LbsUur2G1g+fs3sTGF
         UrKw==
X-Forwarded-Encrypted: i=1; AL+hErGwBtlKEZY7x3GlmUMpM9gWKImIRPXmpQBDFrDCoJs3PoRGvoTFszqWIJ3dBdNjwpClNu7CoHJS@vger.kernel.org
X-Gm-Message-State: APuU4Z/uX49Y6JaTOa2ghgFtwVvzPd6+OXkZ6GJ0PmyMjHKCy2uQmC0b
	/X8Gi8LoJ7gpdXhtmFziFIvVJWgT8tUXRxrpWIXrBGsdWKAKpoorRMT+
X-Gm-Gg: AZFdTZcY4nDxOcE8ZUpPkTXtbswL86Thc48u63aBPPIa3TEEQi7+EGRd5xcsLzO8HGB
	k7TErhtEjKDxC0vMM0wB45byADTg0qrr6t24J1B9XY3dOrJYyCyhkIKjCsCrbGk53SbPiN8us88
	PJ0qBLhkW7Q+GmfQyEwDJlF/2m9Mud6eMtAZNQ/M1lwnjPnmtUsn63aQf/+LPY2A1MHpsRp8Ar8
	Ea7IJxt2WlxctyM4vHs7IYEUQ5bE0n/UT5zP7a2LlBA4Q+bwURLiCg09ZOt3TpNgFXZ0YBFHhbt
	tsnsHIkpOjjDAkBJ1LU571WwfiuXdygDFH2dr1rOfq0NTQXeSLtpQsWdJNyD0h2V+klkl5vRt49
	DvvCt+HeHc4gq0jzbL7jGnR/QmySFgw1I6pqTxUUIjx4KHVQJRwTb5KDOKA+vzBfjNdTtb/I/LH
	yGlFp2RiyGm0f2ZfZ/ojTuAws8Yixv6K1BMlNfZX0z9sQq1b1kt+qm5RxTgPuU/pQ/wEa9/Hqfd
	b53VEa4kZ7hYfejQD3jUi32FAvztFG+3D0aWujQOwQEdo7gAH2UxaKS9B0kXWq7Rb86INDSuyNR
	Q73mmqxgi1HMeWnG2sLDeukW0TJ/ku1oeuxfL0K+0vg63KghIh0mNieMdsec
X-Received: by 2002:a05:6820:4d0b:b0:71b:1653:93cf with SMTP id 006d021491bc7-71c4cf503dbmr1928288eaf.51.1796999155256;
        Fri, 11 Dec 2026 06:25:55 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:71::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c507e74bcsm1981482eaf.14.2026.12.11.06.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:54 -0800 (PST)
Date: Fri, 11 Dec 2026 06:25:54 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>, 
	Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
	Balbir Singh <balbirs@nvidia.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
Message-ID: <20261211142527.3155944-20-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
 <axuIm4UC2XZLBcc0@chrisdown.name>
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
In-Reply-To: <axuIm4UC2XZLBcc0@chrisdown.name>

On Fri, Dec 11, 2026 at 12:22:35AM -0500, Chris Down wrote:
> Hi Joshua,
> 
> Thanks, this looks cracking. I tested the semantics under KASAN and lockdep
> and all looks good.
> 
> As such feel free to add:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

Wow, thanks a lot for testing the code. I really appreciate that!
I hope you have a great day Chris!!!
Joshua

> Thanks!
> 
> Chris
